package qa.kannova;

import android.app.Activity;
import android.app.Instrumentation;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.http.X509TrustManagerExtensions;
import android.os.Bundle;
import java.net.CookieHandler;
import java.net.Proxy;
import java.net.ProxySelector;
import java.net.Socket;
import java.net.URI;
import java.net.URL;
import java.security.KeyStore;
import java.security.MessageDigest;
import java.security.cert.Certificate;
import java.security.cert.CertificateException;
import java.security.cert.X509Certificate;
import java.text.SimpleDateFormat;
import java.util.List;
import java.util.Locale;
import java.util.TimeZone;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicReference;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.KeyManager;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLEngine;
import javax.net.ssl.TrustManager;
import javax.net.ssl.TrustManagerFactory;
import javax.net.ssl.X509ExtendedTrustManager;
import javax.net.ssl.X509TrustManager;

/** Lab-only, instrumented strict public HTTPS chain observation.
 * No new trust anchors, no altered hostname verification, no insecure retry,
 * no explicit alternate routes, no body read, no cookies, no redirect following.
 * Delegates every trust check to the platform default trust manager, preserves rejections.
 */
public final class WatchSeriesChain410 extends Instrumentation {
    private static final String HOST="watchseries.bar";
    private static final String URL_TEXT="https://"+HOST+"/home";
    private final AtomicReference<HttpsURLConnection> connection=new AtomicReference<>();
    private final AtomicBoolean observed=new AtomicBoolean(), rejected=new AtomicBoolean(), finished=new AtomicBoolean();
    void log(String s) {
        if(finished.get())return;
        Bundle b=new Bundle();b.putString("stream",s+"\n");sendStatus(0,b);
    }
    static String safe(String s) {
        if(s==null)return "(none)";
        StringBuilder b=new StringBuilder();for(int i=0;i<s.length()&&i<500;i++){
            char c=s.charAt(i);b.append(c>=' '&&c<='~'?c:'?');
        }
        return b.toString();
    }
    static String date(java.util.Date d) {
        SimpleDateFormat f=new SimpleDateFormat("yyyy-MM-dd HH:mm:ss 'UTC'",Locale.ROOT);
        f.setTimeZone(TimeZone.getTimeZone("UTC"));return f.format(d);
    }
    static String digest(X509Certificate c)throws Exception {
        byte[] h=MessageDigest.getInstance("SHA-256").digest(c.getEncoded());
        StringBuilder b=new StringBuilder(64);for(byte v:h)b.append(String.format(Locale.ROOT,"%02x",v&255));return b.toString();
    }
    void describe(X509Certificate[] chain){
        if(observed.getAndSet(true))return;
        log("Presented certificate chain count="+(chain==null?0:chain.length));
        if(chain==null)return;
        for(int i=0;i<Math.min(chain.length,10);i++)try{
            X509Certificate c=chain[i];
            log("Peer["+i+"] subject="+safe(c.getSubjectX500Principal().getName())
                +" issuer="+safe(c.getIssuerX500Principal().getName())
                +" sha256="+digest(c)
                +" valid_from="+date(c.getNotBefore())+" valid_to="+date(c.getNotAfter()));
        }catch(Exception e){log("Peer["+i+"] parse unavailable="+e.getClass().getSimpleName());}
    }
    void causes(String tag,Throwable error) {
        for(int i=0;error!=null&&i<8;i++,error=error.getCause())
            log(tag+" cause["+i+"] "+error.getClass().getName()+": "+safe(error.getMessage()));
    }
    private interface Check {void run()throws CertificateException;}
    static final class DiagnosticUnavailable extends CertificateException {
        DiagnosticUnavailable(String message){super(message);}
    }
    public final class ObservingTrust extends X509ExtendedTrustManager {
        final X509TrustManager delegate;
        final X509ExtendedTrustManager extended;
        final X509TrustManagerExtensions hostDelegate;
        ObservingTrust(X509TrustManager tm) {
            delegate=tm;extended=tm instanceof X509ExtendedTrustManager?(X509ExtendedTrustManager)tm:null;
            X509TrustManagerExtensions ex=null;
            try{ex=new X509TrustManagerExtensions(tm);}catch(IllegalArgumentException ignored){}
            hostDelegate=ex;
            if(extended==null&&hostDelegate==null)
                throw new IllegalArgumentException("Platform host-aware trust manager unavailable");
        }
        void check(X509Certificate[] chain,Check run)throws CertificateException {
            describe(chain);
            try{run.run();}
            catch(DiagnosticUnavailable e){causes("Diagnostic unavailable; no verifier verdict",e);throw e;}
            catch(CertificateException e){rejected.set(true);causes("Default verifier rejected",e);throw e;}
            catch(RuntimeException e){rejected.set(true);causes("Default verifier rejected",e);throw e;}
        }
        // Keep exact hostname in every server-check path; never fall back to
        // hostname-unaware acceptance if a host-aware delegate is unavailable.
        void hostCheck(X509Certificate[] chain,String auth,String hostname)throws CertificateException {
            if(!HOST.equalsIgnoreCase(hostname)||hostDelegate==null)
                throw new DiagnosticUnavailable("Required exact host-aware delegate unavailable");
            hostDelegate.checkServerTrusted(chain,auth,hostname);
        }
        @Override public void checkServerTrusted(X509Certificate[] chain,String auth)throws CertificateException {
            check(chain,()->hostCheck(chain,auth,HOST));
        }
        @Override public void checkServerTrusted(X509Certificate[] chain,String auth,Socket socket)throws CertificateException {
            check(chain,()-> {
                if(extended!=null)extended.checkServerTrusted(chain,auth,socket);
                else hostCheck(chain,auth,HOST);
            });
        }
        @Override public void checkServerTrusted(X509Certificate[] chain,String auth,SSLEngine engine)throws CertificateException {
            check(chain,()-> {
                if(extended!=null)extended.checkServerTrusted(chain,auth,engine);
                else hostCheck(chain,auth,HOST);
            });
        }
        // Android Conscrypt versions may use this documented host-aware shape.
        public List<X509Certificate> checkServerTrusted(X509Certificate[] chain,String auth,String hostname)throws CertificateException {
            describe(chain);
            try{
                if(!HOST.equalsIgnoreCase(hostname)||hostDelegate==null)throw new DiagnosticUnavailable("Required exact host-aware delegate unavailable");
                return hostDelegate.checkServerTrusted(chain,auth,hostname);
            }catch(DiagnosticUnavailable e){causes("Diagnostic unavailable; no verifier verdict",e);throw e;}
            catch(CertificateException e){rejected.set(true);causes("Default verifier rejected",e);throw e;}
        }
        @Override public void checkClientTrusted(X509Certificate[] chain,String auth)throws CertificateException {delegate.checkClientTrusted(chain,auth);}
        @Override public void checkClientTrusted(X509Certificate[] chain,String auth,Socket socket)throws CertificateException {
            if(extended!=null)extended.checkClientTrusted(chain,auth,socket);else delegate.checkClientTrusted(chain,auth);
        }
        @Override public void checkClientTrusted(X509Certificate[] chain,String auth,SSLEngine engine)throws CertificateException {
            if(extended!=null)extended.checkClientTrusted(chain,auth,engine);else delegate.checkClientTrusted(chain,auth);
        }
        @Override public X509Certificate[] getAcceptedIssuers(){return delegate.getAcceptedIssuers();}
    }
    void probe() {
        HttpsURLConnection c=null;
        try{
            log("Device time="+date(new java.util.Date()));
            ConnectivityManager cm=getTargetContext().getSystemService(ConnectivityManager.class);
            if(cm==null){log("Unavailable default network");return;}
            Network n=cm.getActiveNetwork();
            NetworkCapabilities caps=n==null?null:cm.getNetworkCapabilities(n);
            ProxySelector selector=ProxySelector.getDefault();
            if(n==null||selector==null){log("Unavailable default route");return;}
            List<Proxy> routes=selector.select(URI.create(URL_TEXT));
            if(routes==null||routes.isEmpty()){log("Unavailable default proxy selection");return;}
            StringBuilder p=new StringBuilder();
            for(Proxy route:routes)p.append(route.type()).append(' ');
            log("Normal Android route: default_proxy_configured="+(cm.getDefaultProxy()!=null)
                +" selected_types="+p+" validated="+(caps!=null&&caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_VALIDATED))
                +" vpn="+(caps!=null&&caps.hasTransport(NetworkCapabilities.TRANSPORT_VPN)));
            // Do not touch process CookieHandler or carry authenticated sessions in QA.
            if(CookieHandler.getDefault()!=null){log("Unavailable: process cookie handler is configured; refusing public probe");return;}
            TrustManagerFactory tmf=TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm());
            tmf.init((KeyStore)null);
            X509TrustManager tm=null;
            for(TrustManager x:tmf.getTrustManagers())if(x instanceof X509TrustManager){
                if(tm!=null){log("Unavailable: multiple default X509 managers");return;}tm=(X509TrustManager)x;
            }
            if(tm==null){log("Unavailable: no default X509 manager");return;}
            log("Default trust manager class="+safe(tm.getClass().getName()));
            SSLContext ctx=SSLContext.getInstance("TLS");
            ctx.init(new KeyManager[0],new TrustManager[]{new ObservingTrust(tm)},null);
            // Standard URL connection chooses the default configured network
            // and proxy. No use of NO_PROXY, alternate DNS, roots, or hostname verifier.
            c=(HttpsURLConnection)new URL(URL_TEXT).openConnection();
            connection.set(c);
            c.setRequestMethod("HEAD");c.setDoOutput(false);
            c.setUseCaches(false);c.setInstanceFollowRedirects(false);
            c.setConnectTimeout(6000);c.setReadTimeout(6000);
            c.setSSLSocketFactory(ctx.getSocketFactory());
            c.connect();
            Certificate[] peer=c.getServerCertificates();
            log("Strict ordinary platform TLS accepted host="+HOST+" peer count="+(peer==null?0:peer.length)
                +" cipher="+safe(c.getCipherSuite())+" default route unchanged="+n.equals(cm.getActiveNetwork()));
            if(!observed.get()&&peer!=null) {
                X509Certificate[] x=new X509Certificate[peer.length];for(int i=0;i<peer.length;i++)x[i]=(X509Certificate)peer[i];describe(x);
            }
            // Deliberately no getResponseCode(), getInputStream() or payload.
        }catch(Throwable e){causes("Strict platform HTTPS outcome",e);}
        finally{
            if(c!=null)try{c.disconnect();}catch(RuntimeException e){}
            connection.set(null);
        }
    }
    @Override public void onCreate(Bundle b){super.onCreate(b);start();}
    @Override public void onStart(){
        Thread worker=new Thread(()->probe(),"QA read-only TLS chain");
        worker.setDaemon(true);worker.start();
        try{worker.join(25000L);}catch(InterruptedException e){Thread.currentThread().interrupt();}
        if(worker.isAlive()){
            log("Bounded public chain diagnostic timeout; no repeat");
            worker.interrupt();
            HttpsURLConnection c=connection.getAndSet(null);
            if(c!=null){Thread close=new Thread(()->{try{c.disconnect();}catch(RuntimeException ignored){}});close.setDaemon(true);close.start();}
        }
        Bundle b=new Bundle();
        b.putString("stream","WATCHSERIES_CHAIN_410 presented_chain_observed="+observed.get()+" platform_rejection_observed="+rejected.get()+" complete="+!worker.isAlive()+" (diagnostic, not a website pass)\n");
        finished.set(true);finish(Activity.RESULT_OK,b);
    }
}
