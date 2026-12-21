package com.kannova.app;

import android.app.DownloadManager;
import android.content.Context;
import android.net.ConnectivityManager;
import android.net.LinkProperties;
import android.net.Network;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.net.NetworkCapabilities;
import android.os.Build;
import android.os.Environment;
import android.os.SystemClock;
import android.database.Cursor;
import java.io.*;
import java.net.CookieHandler;
import java.net.Proxy;
import java.net.ProxySelector;
import java.net.URI;
import java.net.URL;
import java.util.*;
import java.util.concurrent.*;
import javax.net.ssl.HttpsURLConnection;

/** Explicitly user-consented fallback for unmetered but not validated Wi-Fi, or an
 * on-device HTTPS media server when no network exists and Wi-Fi-only is disabled.
 * It never installs custom trust, uses credentials, follows redirects, extracts playlists,
 * reassembles streams or decrypts protected content. Existing DownloadManager remains normal.
 */
final class MediaRecovery399 {
    static final long LIMIT=2L*1024*1024*1024, RESERVE=64L*1024*1024;
    private static final long MAX_TIME=6L*60*60*1000;
    private static final String TEMP_DIR="kannova-recovery-v1";
    private static final Object LOCK=new Object();
    private static final Map<Long,Task> pending=new LinkedHashMap<>();
    private static long serial=-1;
    private static final Set<String> cleanedDirs=new HashSet<>();
    private static final ThreadPoolExecutor pool=new ThreadPoolExecutor(1,1,20,TimeUnit.SECONDS,
            new ArrayBlockingQueue<>(2),r->new Thread(r,"kannova-explicit-save"));
    static {pool.allowCoreThreadTimeOut(true);}

    static boolean allowed(MainActivity a){
        return a!=null&&!a.privateSession&&!a.isFinishing()&&!a.isDestroyed();
    }
    @SuppressWarnings("deprecation")
    private static Network eligible(MainActivity a){
        if(!allowed(a))return null;
        try {
            ConnectivityManager cm=(ConnectivityManager)a.getSystemService(Context.CONNECTIVITY_SERVICE);
            if(cm==null||cm.isActiveNetworkMetered()||cm.getDefaultProxy()!=null)return null;
            Network n=cm.getActiveNetwork(); if(n==null)return null;
            NetworkCapabilities c=cm.getNetworkCapabilities(n);
            LinkProperties lp=cm.getLinkProperties(n);
            if(c==null||lp==null||lp.getHttpProxy()!=null||!c.hasTransport(NetworkCapabilities.TRANSPORT_WIFI)
                    ||c.hasTransport(NetworkCapabilities.TRANSPORT_VPN)||!c.hasCapability(NetworkCapabilities.NET_CAPABILITY_NOT_VPN)
                    ||!c.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)||c.hasCapability(NetworkCapabilities.NET_CAPABILITY_VALIDATED)
                    ||!c.hasCapability(NetworkCapabilities.NET_CAPABILITY_NOT_METERED))return null;
            if(Build.VERSION.SDK_INT>=28&&!c.hasCapability(NetworkCapabilities.NET_CAPABILITY_NOT_ROAMING))return null;
            // Refuse this custom connection when process-wide credential handlers exist.
            if(CookieHandler.getDefault()!=null)return null;
            return n;
        }catch(RuntimeException e){return null;}
    }

    /** An on-device media server is reachable through OS loopback even when DownloadManager
     * cannot start because there is no Android network. Do not override a process-bound,
     * VPN, proxy or secondary network, Wi-Fi-only setting, DNS hostname, or credentials.
     * The numeric endpoint is never resolved through DNS; ordinary TLS trust and hostname
     * validation still apply. Non-local requests always use the normal network path.
     */
    @SuppressWarnings("deprecation")
    private static boolean localEligible(MainActivity a,String url,boolean wifiOnly){
        if(wifiOnly||!allowed(a))return false;
        try {
            URI target=new URI(url);
            String host=target.getHost();
            if(!"https".equalsIgnoreCase(target.getScheme())||target.getUserInfo()!=null
               ||!("127.0.0.1".equals(host)||"[::1]".equals(host)))return false;
            ConnectivityManager cm=(ConnectivityManager)a.getSystemService(Context.CONNECTIVITY_SERVICE);
            if(cm==null||cm.getActiveNetwork()!=null||cm.getBoundNetworkForProcess()!=null
                    ||cm.getDefaultProxy()!=null||CookieHandler.getDefault()!=null)return false;
            Network[] networks=cm.getAllNetworks();
            if(networks==null||networks.length!=0)return false;
            ProxySelector proxy=ProxySelector.getDefault();
            if(proxy!=null){
                List<Proxy> routes=proxy.select(target);
                if(routes==null||routes.isEmpty())return false;
                for(Proxy route:routes)if(route==null||route.type()!=Proxy.Type.DIRECT)return false;
            }
            return true;
        }catch(Exception e){return false;}
    }

    /** Returns true if recovery handled this user action, including queue-full rejection.
     * False preserves normal DownloadManager path, except private/closed requests are denied.
     */
    static boolean tryStart(Downloads d,String url,String title,String mime){
        return tryStart(d,url,title,mime,true);
    }
    static boolean tryStart(Downloads d,String url,String title,String mime,boolean wifiOnly){
        MainActivity a=d.a;
        if(!allowed(a))return true;
        if(!MediaPolicy.https(url)||MediaPolicy.restricted(url)||!MediaPolicy.directMedia(url,mime))return false;
        if(!MediaFormat399.directCompatible(url,mime))return false;
        Network n=eligible(a);
        if(n==null&&!localEligible(a,url,wifiOnly))return false;
        synchronized(LOCK){
            if(pending.size()>=3){tell(a,"Download queue full. Try again after another download finishes.");return true;}
            Task t=new Task(d,n,serial--,url,MediaPolicy.filename(title),mime,wifiOnly);
            pending.put(t.id,t);
            try {pool.execute(t);}
            catch(RejectedExecutionException e){pending.remove(t.id);tell(a,"Download queue full.");return true;}
        }
        tell(a,"Direct media download queued. Keep Kannova open until it completes.");
        return true;
    }

    private static void tell(MainActivity a,String msg){
        a.runOnUiThread(()->{if(allowed(a))a.toast(msg);});
    }
    static void normalize(Downloads.Item item) {
        item.bytes=MediaFormat399.completeDisplay(item.status,item.bytes,item.total);
    }
    static void export(Downloads d,long id,Uri destination) {
        if(!allowed(d.a)||destination==null||id<0)return;
        try {
            long expected;
            try(Cursor c=d.dm.query(new DownloadManager.Query().setFilterById(id))){
                if(c==null||!c.moveToFirst()||c.getInt(c.getColumnIndexOrThrow(DownloadManager.COLUMN_STATUS))!=DownloadManager.STATUS_SUCCESSFUL)
                    throw new IOException("Source is not a completed download");
                expected=c.getLong(c.getColumnIndexOrThrow(DownloadManager.COLUMN_TOTAL_SIZE_BYTES));
            }
            if(!allowed(d.a))throw new IOException("Export cancelled");
            try(InputStream in=new ParcelFileDescriptor.AutoCloseInputStream(d.dm.openDownloadedFile(id));
                OutputStream out=d.a.getContentResolver().openOutputStream(destination,"w")) {
                if(out==null)throw new IOException("No output stream");
                byte[] buf=new byte[64*1024];
                long copied=0;
                int count;
                while((count=in.read(buf))!=-1){
                    if(!allowed(d.a))throw new IOException("Export cancelled");
                    if(count==0)continue;
                    if(expected>=0&&count>expected-copied)throw new IOException("Source exceeds reported length");
                    out.write(buf,0,count);
                    copied+=count;
                }
                if(!allowed(d.a)||expected>=0&&copied!=expected)
                    throw new IOException("Incomplete export");
            }
        } catch(Exception e) {
            tell(d.a,"Export failed. Review any partial file at the selected destination.");
            return;
        }
        // Both streams have closed successfully. Never report success before close.
        d.a.runOnUiThread(()->{if(allowed(d.a))d.a.toast("Export complete.");});
    }
    static void append(Downloads owner,List<Downloads.Item> out){
        if(!allowed(owner.a))return;
        synchronized(LOCK){
            for(Task t:pending.values()){
                if(t.owner!=owner||t.cancelled)continue;
                Downloads.Item item=new Downloads.Item();
                item.id=t.id;item.title=t.title;item.mime=t.requestedMime;
                item.status=t.running?DownloadManager.STATUS_RUNNING:DownloadManager.STATUS_PENDING;
                item.bytes=t.bytes;item.total=t.total;
                out.add(item);
            }
        }
    }

    static boolean cancel(Downloads owner,Downloads.Item item){
        if(item.id>=0)return false;
        synchronized(LOCK){
            Task t=pending.get(item.id);
            if(t!=null&&t.owner==owner)cancelLocked(t);
        }
        return true;
    }
    static void cancelOwner(MainActivity activity){
        synchronized(LOCK){
            for(Task t:new ArrayList<>(pending.values()))if(t.owner.a==activity)cancelLocked(t);
        }
    }
    private static void cancelLocked(Task t){
        t.cancelled=true;
        if(pool.remove(t))pending.remove(t.id);
        // Connection handles are owned by worker. Closing on UI could block;
        // read/connect timeouts ensure worker notices cancellation quickly.
    }

    private static File directory(MainActivity a)throws IOException{
        File base=a.getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS);
        if(base==null)throw new IOException("No app download storage");
        File dir=new File(base,TEMP_DIR);
        if(!dir.isDirectory()&&!dir.mkdirs()&&!dir.isDirectory())throw new IOException("Cannot create download storage");
        if(!dir.getCanonicalFile().getParentFile().equals(base.getCanonicalFile()))throw new IOException("Invalid storage");
        synchronized(LOCK){
            String key=dir.getCanonicalPath();
            if(cleanedDirs.add(key)){
                File[] list=dir.listFiles((f,name)->name.endsWith(".k399part"));
                if(list!=null)for(File f:list)if(f.isFile())f.delete();
            }
        }
        return dir;
    }
    static void cleanupOnOpen(MainActivity a){
        // Cleanup runs only on demand/user opens library; recovery itself also cleans.
        // Do not launch worker thread just for a nonexistent directory.
        if(allowed(a)){
            File base=a.getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS);
            if(base!=null&&new File(base,TEMP_DIR).isDirectory()){
                try{directory(a);}catch(IOException|RuntimeException ignored){}
            }
        }
    }
    private static final class Task implements Runnable {
        final Downloads owner;final Network network;final long id;
        final String url,title,requestedMime;
        final boolean wifiOnly;
        volatile long bytes=0,total=-1;
        volatile boolean cancelled,running;
        Task(Downloads owner,Network n,long id,String url,String title,String mime,boolean wifiOnly){
            this.owner=owner;this.network=n;this.id=id;this.url=url;this.title=title;this.requestedMime=mime;this.wifiOnly=wifiOnly;
        }
        private void check(long start)throws IOException{
            if(cancelled||SystemClock.elapsedRealtime()-start>MAX_TIME
                    ||(network==null?!localEligible(owner.a,url,wifiOnly):!network.equals(eligible(owner.a))))
                throw new IOException("Download interrupted");
        }
        @Override @SuppressWarnings("deprecation") public void run() {
            running=true;
            HttpsURLConnection conn=null; File partial=null,saved=null; long completedId=-1;
            boolean success=false;
            long start=SystemClock.elapsedRealtime();
            try {
                check(start);
                File dir=directory(owner.a);
                URL target=new URL(url);
                // Network-specific URL connection uses the platform's default TLS/hostname validation;
                // no custom TLS context/verification or proxy is provided.
                conn=(HttpsURLConnection)(network==null?target.openConnection():network.openConnection(target,Proxy.NO_PROXY));
                conn.setConnectTimeout(12000);conn.setReadTimeout(12000);
                conn.setInstanceFollowRedirects(false);conn.setUseCaches(false);
                conn.setRequestMethod("GET");
                conn.setRequestProperty("Accept-Encoding","identity");
                if(conn.getResponseCode()!=200)throw new IOException("Unexpected response status");
                String encoding=conn.getContentEncoding();
                if(encoding!=null&&!encoding.equalsIgnoreCase("identity"))throw new IOException("Encoded response");
                String response=conn.getContentType();
                if(!MediaFormat399.responseCompatible(url,requestedMime,response))throw new IOException("Unsupported media response");
                total=conn.getContentLengthLong();
                // Exact known-length bounded transfer, no unknown or partial streams.
                if(total<=0||total>LIMIT||dir.getUsableSpace()<total+RESERVE)throw new IOException("File length or storage limit");
                partial=File.createTempFile("save-", ".k399part",dir);
                try(InputStream in=new BufferedInputStream(conn.getInputStream());
                    FileOutputStream out=new FileOutputStream(partial)){
                    byte[] head=new byte[64];
                    int h=0;
                    int need=(int)Math.min(total,head.length);
                    while(h<need){
                        check(start);
                        int n=in.read(head,h,need-h);if(n<=0)throw new EOFException("Short media header");h+=n;
                    }
                    if(!MediaFormat399.signature(response,head,h))throw new IOException("Media header mismatch");
                    out.write(head,0,h);bytes=h;
                    byte[] buf=new byte[64*1024];
                    long nextSpaceCheck=bytes;
                    while(bytes<total){
                        check(start);
                        int n=in.read(buf,0,(int)Math.min(buf.length,total-bytes));
                        if(n<=0)throw new EOFException("Unexpected end of file");
                        if(bytes>=nextSpaceCheck){
                            if(dir.getUsableSpace()<RESERVE)throw new IOException("Storage reserve");
                            nextSpaceCheck=bytes+4L*1024*1024;
                        }
                        out.write(buf,0,n);bytes+=n;
                    }
                    if(in.read()!=-1)throw new IOException("Response exceeds reported length");
                    out.getFD().sync();
                }
                check(start);
                if(partial.length()!=total)throw new IOException("Unexpected file length");
                saved=new File(dir,UUID.randomUUID().toString()+"-"+title);
                if(saved.exists()||!partial.renameTo(saved))throw new IOException("Cannot finalize file");
                partial=null;
                check(start);
                completedId=owner.dm.addCompletedDownload(title,"Kannova authorized direct media",false,
                    MediaFormat399.mime(response),saved.getAbsolutePath(),total,true);
                if(completedId<0)throw new IOException("Download registration failed");
                try(Cursor cur=owner.dm.query(new DownloadManager.Query().setFilterById(completedId))){
                    if(cur==null||!cur.moveToFirst()||cur.getInt(cur.getColumnIndexOrThrow(DownloadManager.COLUMN_STATUS))!=DownloadManager.STATUS_SUCCESSFUL)
                        throw new IOException("Download registration unavailable");
                }
                check(start);
                synchronized(LOCK){if(cancelled)throw new IOException("Cancelled");success=true;pending.remove(id);}
                notifyUi("Download complete. Open the Download Library.");
            }catch(Exception failure){
                // Do not expose URL, response body, token or credentials in messages.
                if(!cancelled&&allowed(owner.a))notifyUi("Direct download failed ("+failure.getClass().getSimpleName()+").");
            }finally{
                if(conn!=null)conn.disconnect();
                if(!success){
                    if(completedId>=0){try{owner.dm.remove(completedId);}catch(RuntimeException ignored){}}
                    if(saved!=null)saved.delete();
                }
                if(partial!=null)partial.delete();
                synchronized(LOCK){pending.remove(id);}
            }
        }
        void notifyUi(String message){
            owner.a.runOnUiThread(()->{if(allowed(owner.a))owner.a.toast(message);});
        }
    }
}
