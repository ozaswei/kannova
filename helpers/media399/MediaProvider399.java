package com.kannova.app;

import android.app.DownloadManager;
import android.database.Cursor;
import android.net.Uri;
import android.os.Environment;
import java.io.IOException;
import java.util.ArrayList;
import java.util.UUID;
import java.util.concurrent.*;

/** Isolate potentially slow OS DownloadManager IPC and destination setup from the UI.
 * A bounded, idle-expiring worker is created only on explicit download/library use.
 * Existing network and content policies still apply; no extra headers, credentials,
 * custom TLS, or protected-stream extraction.
 */
final class MediaProvider399 {
    private static final ThreadPoolExecutor work=new ThreadPoolExecutor(1,1,15,TimeUnit.SECONDS,
        new ArrayBlockingQueue<>(4),r->new Thread(r,"kannova-download-provider"));
    static {work.allowCoreThreadTimeOut(true);}
    static boolean submit(Runnable task){
        try{work.execute(task);return true;}catch(RejectedExecutionException full){return false;}
    }
    static void tell(Downloads d,String message){
        ((android.app.Activity)d.a).runOnUiThread(()->{if(MediaRecovery399.allowed(d.a))d.a.toast(message);});
    }
    static void save(Downloads d,String url,String title,String mime,boolean wifiOnly){
        if(!MediaRecovery399.allowed(d.a))return;
        if(!MediaPolicy.https(url)||MediaPolicy.restricted(url)){tell(d,"Download URL unavailable.");return;}
        tell(d,"Preparing download…");
        if(!submit(()->{
            if(!MediaRecovery399.allowed(d.a))return;
            try{
                if(MediaRecovery399.tryStart(d,url,title,mime,wifiOnly))return;
                if(!MediaRecovery399.allowed(d.a))return;
                DownloadManager.Request request=new DownloadManager.Request(Uri.parse(url));
                request.setTitle(title);
                request.setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED);
                if(mime!=null&&!mime.isEmpty())request.setMimeType(mime);
                request.setAllowedOverRoaming(false);
                if(wifiOnly){
                    request.setAllowedNetworkTypes(DownloadManager.Request.NETWORK_WIFI);
                    request.setAllowedOverMetered(false);
                }
                request.setDestinationInExternalFilesDir(d.a,Environment.DIRECTORY_DOWNLOADS,
                    UUID.randomUUID().toString().substring(0,8)+"-"+title);
                if(!MediaRecovery399.allowed(d.a))return;
                long id=d.dm.enqueue(request);
                if(id<0)throw new IOException("No download ID");
                // Once accepted by the OS, an explicit normal download belongs to
                // DownloadManager and may finish when the app is not foreground.
                tell(d,"Download queued. View progress in Downloads.");
            }catch(Exception failure){tell(d,"Unable to start download: "+failure.getClass().getSimpleName());}
        }))tell(d,"Download service busy. Try again shortly.");
    }
    /** Strict snapshot: provider failure is not a successful empty library. */
    static ArrayList<Downloads.Item> snapshot(Downloads d)throws IOException{
        ArrayList<Downloads.Item> list=new ArrayList<>();
        try(Cursor c=d.dm.query(new DownloadManager.Query())){
            if(c==null)throw new IOException("Download list unavailable");
            final int id=c.getColumnIndexOrThrow(DownloadManager.COLUMN_ID);
            final int bytes=c.getColumnIndexOrThrow(DownloadManager.COLUMN_BYTES_DOWNLOADED_SO_FAR);
            final int total=c.getColumnIndexOrThrow(DownloadManager.COLUMN_TOTAL_SIZE_BYTES);
            final int status=c.getColumnIndexOrThrow(DownloadManager.COLUMN_STATUS);
            final int reason=c.getColumnIndexOrThrow(DownloadManager.COLUMN_REASON);
            final int title=c.getColumnIndexOrThrow(DownloadManager.COLUMN_TITLE);
            final int mime=c.getColumnIndexOrThrow(DownloadManager.COLUMN_MEDIA_TYPE);
            while(c.moveToNext()){
                Downloads.Item i=new Downloads.Item();
                i.id=c.getLong(id);i.bytes=c.getLong(bytes);i.total=c.getLong(total);
                i.status=c.getInt(status);i.reason=c.getInt(reason);
                i.title=c.getString(title);i.mime=c.getString(mime);
                if(i.title==null||i.title.trim().isEmpty())i.title="Download";
                MediaRecovery399.normalize(i);
                list.add(i);
            }
        }
        MediaRecovery399.append(d,list);
        list.sort((a,b)->Long.compare(b.id,a.id));
        return list;
    }
    static ArrayList<Downloads.Item> items(Downloads d){
        if(!MediaRecovery399.allowed(d.a))return new ArrayList<>();
        try{return snapshot(d);}
        catch(Exception e){tell(d,"Download list unavailable.");ArrayList<Downloads.Item> pending=new ArrayList<>();MediaRecovery399.append(d,pending);return pending;}
    }
    static void export(Downloads d,long id,Uri destination){
        if(!MediaRecovery399.allowed(d.a)||destination==null||id<0)return;
        if(!submit(()->MediaRecovery399.export(d,id,destination)))tell(d,"Download service busy. Reopen export when ready.");
    }
}
