package com.kannova.app;

import android.os.SystemClock;
import android.widget.TextView;
import android.widget.LinearLayout;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.HashSet;
import java.util.Set;
import java.util.concurrent.atomic.AtomicInteger;
import org.json.JSONObject;
import org.mozilla.geckoview.AllowOrDeny;
import org.mozilla.geckoview.GeckoResult;
import org.mozilla.geckoview.GeckoSession.NavigationDelegate.LoadRequest;
import org.mozilla.geckoview.WebRequestError;

/** Per-session guard; diagnostics stay in memory and never store source/query URL history. */
final class NavGuard39a {
    private static final String[] POPUP_EXCEPTION_SOURCES = {
        "adclick.g.doubleclick.net","box.com","clker.com","gamble.co.uk",
        "gokkeninonlinecasino.nl","labcorp.com","top5casinosites.co.uk"
    };
    private static volatile Set<String> popupHosts;
    private static final java.util.concurrent.atomic.AtomicBoolean hostsLoading=new java.util.concurrent.atomic.AtomicBoolean();
    private final GeckoBrowser b;
    private final NavigationPolicy39a policy=new NavigationPolicy39a();
    private SiteStorage399 storage;
    static GeckoResult<Integer> storageAccess(GeckoBrowser b,org.mozilla.geckoview.GeckoSession session,org.mozilla.geckoview.GeckoSession.PermissionDelegate.ContentPermission p) {
        NavGuard39a g=get(b);if(g.storage==null)g.storage=new SiteStorage399(b);return g.storage.request(session,p);
    }
    static void cancelStorage(GeckoBrowser b,boolean newDocument){if(b.nav39a!=null&&b.nav39a.storage!=null)b.nav39a.storage.cancel(newDocument);}
    private static final java.util.concurrent.atomic.AtomicBoolean secureRetryActive=new java.util.concurrent.atomic.AtomicBoolean();
    private int generation, documentGeneration, blockedPopup, blockedLoop, errorCode, errorCategory, mediaCode=-1;
    // One in-memory failed address only for explicit local strict retry; never stored or logged.
    private String failedSecureUrl;
    private String mediaStatus="",pageState="No page result yet", certificateDetail="";
    private long lastNotice, promptUntil;
    private ControlCenter promptPanel;
    private String pendingUrl,pendingSource,pendingDest;
    private NavGuard39a(GeckoBrowser b){this.b=b;policy.reset(SystemClock.elapsedRealtime());}
    private static NavGuard39a get(GeckoBrowser b) {
        if(b.nav39a==null) b.nav39a=new NavGuard39a(b);
        return b.nav39a;
    }
    static void warm(MainActivity a) {
        if(popupHosts!=null || !hostsLoading.compareAndSet(false,true))return;
        ContextLoader.schedule(a);
    }
    private static final class ContextLoader implements Runnable {
        private final android.content.Context ctx;
        ContextLoader(android.content.Context ctx){this.ctx=ctx;}
        static void schedule(MainActivity a){new Thread(new ContextLoader(a.getApplicationContext()),"Kannova popup rules").start();}
        public void run(){loadHosts(ctx);}
    }
    private static synchronized void loadHosts(android.content.Context ctx) {
        if(popupHosts!=null)return;
        HashSet<String> hosts=new HashSet<String>();
        try(BufferedReader reader=new BufferedReader(new InputStreamReader(ctx.getAssets().open("kannova-extension/popup-hosts.txt"),"UTF-8"))) {
            String line;int n=0;
            while((line=reader.readLine())!=null && n++<20000) {
                String h=line.trim();
                if(h.length()<=253 && h.matches("[a-z0-9.-]+") && h.indexOf('.')>=0)
                    hosts.add(h);
            }
        }catch(Exception ignored){}
        popupHosts=hosts;
    }
    private boolean knownPopup(String source,String dest,String sourceUrl) {
        MainActivity a=b.a;
        if(a.level<=0 || a.isException(sourceUrl) || a.challenge(sourceUrl) || MediaPolicy.googleLogin(sourceUrl))return false;
        for(String h:POPUP_EXCEPTION_SOURCES) if(NavigationPolicy39a.suffix(source,h))return false;
        // Exact observed unsolicited new-window destination. This is not a
        // claim that the host is malicious, and never blocks directly entered URLs.
        if(NavigationPolicy39a.observedAd(dest))return true;
        Set<String> hosts=popupHosts;
        if(hosts==null)return false; // unknown requests still require native confirmation
        for(String h=dest;!h.isEmpty();) {
            if(hosts.contains(h))return true;
            int dot=h.indexOf('.');
            if(dot<0)break;
            h=h.substring(dot+1);
        }
        return false;
    }
    private boolean validSession(){return !b.disposed && b.a.web==b && !b.a.isFinishing();}
    private boolean pending(long now) {
        if(pendingUrl==null)return false;
        if(now>promptUntil || (promptPanel!=null && b.a.activeControls!=promptPanel)) {
            rejectPrompt(true);return false;
        }
        return true;
    }
    private void rejectPrompt(boolean dismiss) {
        if(pendingSource!=null && pendingDest!=null)
            policy.decline(pendingSource,pendingDest,SystemClock.elapsedRealtime());
        cancelPrompt(dismiss);
    }
    private void cancelPrompt(boolean dismiss) {
        ControlCenter old=promptPanel;
        pendingUrl=null;pendingSource=null;pendingDest=null;promptPanel=null;promptUntil=0;
        if(dismiss && old!=null && b.a.activeControls==old)old.closeAll();
    }
    static void direct(GeckoBrowser b) {
        cancelStorage(b,true);
        NavGuard39a g=get(b);
        warm(b.a);
        g.cancelPrompt(true);
        g.generation++;g.documentGeneration++;g.certificateDetail="";g.failedSecureUrl=null;
        g.policy.reset(SystemClock.elapsedRealtime());
        g.errorCode=g.errorCategory=0;g.mediaCode=-1;g.mediaStatus="";
        g.pageState="Opening page";
    }
    static void dispose(GeckoBrowser b) {cancelStorage(b,true);if(b.nav39a!=null) {b.nav39a.cancelPrompt(false);b.nav39a.generation++;b.nav39a.documentGeneration++;b.nav39a=null;}}
    static GeckoResult<AllowOrDeny> load(GeckoBrowser b,LoadRequest r) {
        NavGuard39a g=get(b);MainActivity a=b.a;
        if(b.disposed)return GeckoResult.deny();
        final long now=SystemClock.elapsedRealtime();
        String safe=MainActivity.safeUrl(r.uri);
        if(safe!=null && !safe.equals(r.uri))safe=null;
        String trigger=r.triggerUri;
        if(trigger==null || NavigationPolicy39a.host(trigger).isEmpty())trigger=b.url;
        if(trigger==null)trigger="";
        String src=NavigationPolicy39a.host(trigger), dst=NavigationPolicy39a.host(safe);
        boolean newWindow=r.target==2;
        if (r.isDirectNavigation && !newWindow && !r.isRedirect) g.cancelPrompt(true);
        boolean filtering=a.level>0 && !a.isException(trigger)
                && !NavigationPolicy39a.protectedVerification(trigger)
                && !NavigationPolicy39a.protectedVerification(safe)
                && !MediaPolicy.googleLogin(trigger);
        String top=NavigationPolicy39a.host(b.url);
        boolean sitePolicy=filtering && !top.isEmpty() && !a.isException(b.url)
                && !a.challenge(b.url) && !NavigationPolicy39a.protectedVerification(b.url)
                && !MediaPolicy.googleLogin(b.url);
        boolean denyWindow=newWindow && filtering && (g.knownPopup(src,dst,trigger)
                || (sitePolicy && g.policy.silentNewWindow(a.level,top,dst)));
        int decision=g.policy.decide(now,safe!=null && !dst.isEmpty(),"about:blank".equals(r.uri),
            src,dst,newWindow,r.isDirectNavigation,r.hasUserGesture,r.isRedirect,
            denyWindow,g.pending(now),filtering);
        if(decision==NavigationPolicy39a.ALLOW) {
            if(safe!=null)a.applyDesktopFor(r.uri);
            return GeckoResult.allow();
        }
        if(decision==NavigationPolicy39a.ASK_POPUP && safe!=null) {
            g.ask(safe,src,dst,now,sitePolicy && !NavigationPolicy39a.same(top,dst)?top:"");return GeckoResult.deny();
        }
        if(decision==NavigationPolicy39a.BLOCK_POPUP) {
            g.blockedPopup=Math.min(9999,g.blockedPopup+1);
            if(a.stats) {AtomicInteger c=a.popups;if(c.get()<999999)c.incrementAndGet();}
            // Routine ad/popup denial is silent; keep diagnostics counters only.
        }else if(decision==NavigationPolicy39a.BLOCK_LOOP) {
            g.blockedLoop=Math.min(9999,g.blockedLoop+1);
            g.pageState="Redirect loop stopped";
            g.notice("Too many rapid redirects. Open the intended website directly.");
        }
        return GeckoResult.deny();
    }
    private void notice(final String s) {
        long now=SystemClock.elapsedRealtime();
        if(now-lastNotice<2500L)return;
        lastNotice=now;
        b.handler.post(new Runnable(){public void run(){if(validSession() && !b.a.inMenu)b.a.toast(s);}});
    }
    private void ask(String url,String source,final String host,long now,final String page) {
        if(pending(now))return;
        if(b.a.inMenu) {policy.decline(source,host,now);return;}
        pendingUrl=url;pendingSource=source;pendingDest=host;promptUntil=now+30000L;
        final int token=++generation;
        b.handler.post(new Runnable(){public void run() {
            if(!validSession() || generation!=token || !pending(SystemClock.elapsedRealtime()) || b.a.inMenu
                    || !b.a.hasWindowFocus()){if(generation==token)rejectPrompt(false);return;}
            final ControlCenter center=new ControlCenter(b.a);
            promptPanel=center;
            if(!center.start("Open linked website?",host)) {rejectPrompt(false);return;}
            addText(center,"This page requested a new window. Continue only if you expected this destination.");
            center.grid(page.isEmpty()?new String[]{"Stay on this page","Open link"}:
                    new String[]{"Stay on this page","Open link","Block external popups here this session"},null,null,new MainActivity.Choice(){
                public void pick(int choice) {
                    if(generation!=token)return;
                    if(!pending(SystemClock.elapsedRealtime()))return;
                    if(choice==2 && !page.isEmpty() && NavigationPolicy39a.same(page,NavigationPolicy39a.host(b.url)))policy.quiet(page);
                    String accepted=choice==1?pendingUrl:null;
                    if(accepted!=null)cancelPrompt(true);else rejectPrompt(true);
                    policy.suppress(SystemClock.elapsedRealtime());
                    if(accepted!=null && validSession()) b.a.open(accepted);
                }
            });
        }});
        // Drop transient link after decision period, even if no other events occur.
        b.handler.postDelayed(new Runnable(){public void run(){if(generation==token && pendingUrl!=null)rejectPrompt(true);}},30010L);
    }
    static boolean suppressPrompt(GeckoBrowser b,String message) {
        if(message==null || message.length()>2048 || b.disposed)return false;
        MainActivity a=b.a;String url=b.url;
        if(url==null || a.level<=0 || a.isException(url) || a.challenge(url)
                || NavigationPolicy39a.protectedVerification(url)
                || MediaPolicy.googleLogin(url) || b.protectedPage(url))return false;
        String src=NavigationPolicy39a.host(url);
        if(!get(b).policy.unwantedRecently(src,SystemClock.elapsedRealtime()))return false;
        String m=message.toLowerCase(java.util.Locale.ROOT).replaceAll("\\s+"," ");
        // Explicit permission lure only, correlated with a recently blocked/declined
        // popup. Never accept a dialog or bypass any genuine verification.
        return ((m.contains("click allow") || m.contains("click \"allow\"") || m.contains("press allow"))
                && (m.contains("not a robot") || m.contains("over 18") || m.contains("view the site")));
    }
    static void pageStart(GeckoBrowser b,String uri) {
        cancelStorage(b,true);
        NavGuard39a g=get(b);
        g.generation++;g.documentGeneration++;g.certificateDetail="";g.failedSecureUrl=null;
        g.cancelPrompt(true);
        g.errorCode=g.errorCategory=0;g.mediaCode=-1;g.mediaStatus="";
        g.pageState="Loading page";
    }
    static void location(GeckoBrowser b,String uri) {
        if(uri!=null && !uri.equals(b.url)) {cancelStorage(b,true);NavGuard39a g=get(b);g.mediaCode=-1;g.mediaStatus="";
            if(g.failedSecureUrl!=null && !uri.equals(g.failedSecureUrl))g.failedSecureUrl=null;
        }
    }
    // Never mutate a newer document or a detached browser from a delayed failed stop.
    private void clearFailedPage() {
        if(!validSession())return;
        b.loading=false;
        b.a.loadingTab=false;
        b.a.pageReady=false;
        b.a.mediaPlaying=false;
        b.a.applyAwake();
    }
    static void pageStop(GeckoBrowser b,boolean success) {
        final NavGuard39a g=get(b);
        if(success) {
            ++g.documentGeneration;
            g.pageState="Page loaded";g.errorCategory=g.errorCode=0;g.certificateDetail="";g.failedSecureUrl=null;
            return;
        }
        final int token=g.documentGeneration;
        b.handler.postDelayed(new Runnable(){public void run(){
            if(g.validSession() && g.documentGeneration==token && g.errorCode==0) {
                g.pageState="Page loading ended before completion";
                g.clearFailedPage();
                if(g.blockedLoop==0)g.notice("Page did not finish loading. See Main Control > Diagnostics.");
            }
        }},300L);
    }
    static String utc(long millis) {
        java.text.SimpleDateFormat f=new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss 'UTC'",java.util.Locale.ROOT);
        f.setTimeZone(java.util.TimeZone.getTimeZone("UTC"));
        return f.format(new java.util.Date(millis));
    }
    static String certificateInfo(java.security.cert.X509Certificate cert,long now) {
        String device="Device time: "+utc(now);
        if(cert==null)return device+". Certificate dates were not supplied by the engine. Check automatic date/time and network.";
        try {
            long from=cert.getNotBefore().getTime(),to=cert.getNotAfter().getTime();
            String verdict=now<from?"Certificate not yet valid":now>to?"Certificate expired":"Certificate dates include device time; trust or hostname may still be invalid";
            return device+"\n"+verdict+"\nValid from: "+utc(from)+"\nValid until: "+utc(to)
                +"\nPresented issuer: "+SecureRetry410.safeIssuer(cert)
                +"\nPresented certificate SHA-256: "+SecureRetry410.fingerprint(cert);
        }catch(RuntimeException e){return device+". Certificate dates unavailable.";}
    }
    // A read-only snapshot, sampled only when the diagnostics panel is opened.
    // Android's VALIDATED bit is a system probe result, not evidence that a
    // particular host, certificate, or video is accessible. No IP, SSID, DNS
    // server, proxy address, URL, identity or credential is collected.
    static String networkLabel(int state,boolean internet,boolean validated,boolean captive,
                               boolean vpn,int proxy,int privateDns) {
        String summary;
        if(state==0)summary="No active Android default network reported. Local connections may still work.";
        else if(state!=1)summary="Android default network status unavailable.";
        else if(captive)summary="Android reports a captive portal; complete the network's own sign-in if required.";
        else if(!internet)summary="Android does not report Internet capability for this default network. Local connections may still work.";
        else if(validated)summary="Android validated Internet connectivity. Individual sites may still fail.";
        else summary="Internet capability reported but Android validation not confirmed. This does not prove the Internet is offline.";
        return summary+"\nVPN: "+(state==1?(vpn?"Detected":"Not reported"):"Unknown")
                +"\nSystem proxy: "+(proxy==1?"Configured":proxy==0?"Not reported":"Unknown")
                +"\nPrivate DNS: "+(privateDns==1?"Active":privateDns==0?"Not active":"Unknown");
    }
    static String networkSnapshot(android.content.Context context) {
        int state=-1,proxy=-1,privateDns=-1;
        boolean internet=false,validated=false,captive=false,vpn=false;
        try {
            android.net.ConnectivityManager cm=context.getSystemService(android.net.ConnectivityManager.class);
            if(cm!=null) {
                // Each query can fail or race a route change. Preserve the
                // unknown state for that observation instead of assuming Off.
                try {proxy=cm.getDefaultProxy()!=null?1:0;}catch(RuntimeException ignored){}
                android.net.Network network=cm.getActiveNetwork();
                if(network==null)state=0;
                else {
                    android.net.NetworkCapabilities caps=cm.getNetworkCapabilities(network);
                    if(caps!=null) {
                        state=1;
                        internet=caps.hasCapability(android.net.NetworkCapabilities.NET_CAPABILITY_INTERNET);
                        validated=caps.hasCapability(android.net.NetworkCapabilities.NET_CAPABILITY_VALIDATED);
                        captive=caps.hasCapability(android.net.NetworkCapabilities.NET_CAPABILITY_CAPTIVE_PORTAL);
                        vpn=caps.hasTransport(android.net.NetworkCapabilities.TRANSPORT_VPN);
                    }
                    if(android.os.Build.VERSION.SDK_INT>=28) {
                        try {
                            android.net.LinkProperties link=cm.getLinkProperties(network);
                            if(link!=null)privateDns=link.isPrivateDnsActive()?1:0;
                        }catch(RuntimeException ignored){}
                    }
                }
            }
        } catch(RuntimeException ignored) {state=-1;}
        return networkLabel(state,internet,validated,captive,vpn,proxy,privateDns);
    }
    static void loadError(GeckoBrowser b,String uri,WebRequestError error) {
        NavGuard39a g=get(b);
        if(!g.validSession())return;
        cancelStorage(b,true);
        ++g.documentGeneration;
        g.errorCategory=error==null?0:error.category;
        g.errorCode=error==null?0:error.code;
        g.pageState=errorLabel(g.errorCode,g.errorCategory);
        g.certificateDetail="";
        g.failedSecureUrl=null;
        if(SecureRetry410.isBadCertificate(g.errorCode,g.errorCategory)) {
            long now=System.currentTimeMillis();
            g.pageState=SecureRetry410.failureHint(uri,error.certificate,now);
            g.certificateDetail=certificateInfo(error.certificate,now)
                +(g.errorCode==0xb3?"\nThis site requires a valid secure connection.":"");
            // Do not convert HTTP to HTTPS, normalize to another hostname, or offer an override.
            if(SecureRetry410.candidate(uri)!=null && uri.equals(MainActivity.safeUrl(uri)))
                g.failedSecureUrl=uri;
        } else if(g.errorCategory==2 && error!=null && error.certificate!=null) {
            g.certificateDetail=certificateInfo(error.certificate,System.currentTimeMillis());
        }
        g.clearFailedPage();
        g.notice(g.pageState+". See Main Control > Diagnostics.");
        // Engine retains authority; no TLS exception, custom CA, HTTP downgrade or automatic retry.
    }
    private void retrySecure(final ControlCenter c, final String uri, final int token) {
        final MainActivity a=b.a;
        if(!validSession() || a.activeControls!=c || token!=documentGeneration
                || uri==null || !uri.equals(failedSecureUrl) || !focusedRetryPanel(c))return;
        // The actual Android proxy configuration is authoritative in addition
        // to the standard Java ProxySelector; never try to go around a proxy.
        try {
            android.net.ConnectivityManager cm=a.getSystemService(android.net.ConnectivityManager.class);
            if(cm==null || cm.getDefaultProxy()!=null) {
                a.toast(SecureRetry410.resultMessage(SecureRetry410.PROXY_OR_UNKNOWN));return;
            }
        } catch(RuntimeException ex){a.toast(SecureRetry410.resultMessage(SecureRetry410.PROXY_OR_UNKNOWN));return;}
        if(!secureRetryActive.compareAndSet(false,true)) {a.toast("A secure connection check is running.");return;}
        a.toast("Checking Android TLS. No web content or credentials are sent.");
        // Only one worker; never auto-retry or keep a trust setting enabled.
        Thread worker=new Thread(new Runnable(){ public void run() {
            int result=SecureRetry410.UNAVAILABLE;
            try {result=SecureRetryAndroid410.probe(a.getApplicationContext(),uri);}
            finally {secureRetryActive.set(false);}
            final int checked=result;
            b.handler.post(new Runnable(){public void run() {
                if(!validSession() || a.activeControls!=c || !focusedRetryPanel(c)
                    || token!=documentGeneration || !uri.equals(failedSecureUrl))return;
                a.toast(SecureRetry410.resultMessage(checked));
                if(checked==SecureRetry410.ACCEPTED) {
                    // The preflight does not alter Gecko's trust; retry that same URL normally.
                    c.closeAll();a.open(uri);
                }
            }});
        }},"Kannova TLS check");
        worker.setDaemon(true);
        try{worker.start();}catch(RuntimeException ex){secureRetryActive.set(false);a.toast("Secure connection check unavailable.");}
    }
    static String errorLabel(int code,int category) {
        switch(code) {
            case 0x25:return "DNS: hostname not resolved";
            case 0x36:return "Proxy hostname not resolved";
            case 0x33:return "Connection timed out";
            case 0x43:return "Connection refused";
            case 0x23:case 0x93:return "Network connection interrupted";
            case 0x73:return "Device appears offline";
            case 0x26:return "Proxy connection refused";
            case 0x83:return "Network port blocked";
            case 0x63:return "Server redirect loop";
            case 0x32:return "Certificate validation failed";
            case 0xb3:return "Certificate validation failed (site forbids security overrides)";
            case 0x22:return "Secure TLS connection failed";
            case 0xa3:return "HTTPS-only policy refused navigation";
            case 0xc3:return "Local network access denied";
            case 0x34:case 0x54:return "Server returned corrupted or unsupported encoded content";
            case 0x44:return "Page renderer crashed";
            case 0x24:return "Unsafe content type blocked";
            case 0x55:return "Resource not found";
            case 0x65:return "Resource access denied";
            case 0x35:return "Malformed website address";
            case 0x45:return "Website protocol unsupported";
            case 0x53:return "Network socket type unsupported";
            case 0x75:return "Data URI exceeds supported size";
            case 0x27:return "Gecko Safe Browsing malware warning";
            case 0x37:return "Gecko Safe Browsing unwanted software warning";
            case 0x47:return "Gecko Safe Browsing harmful URI warning";
            case 0x57:return "Gecko Safe Browsing phishing warning";
            case 0x67:return "Gecko Safe Browsing harmful add-on warning";
            default: break;
        }
        switch(category) {
            case 7:return "Gecko Safe Browsing blocked this page";
            case 2:return "Secure connection rejected";
            case 3:return "Network request failed";
            case 4:return "Website content failed";
            case 5:return "Website address or protocol unsupported";
            case 6:return "Proxy request failed";
            default:return "Page load failed (unknown cause)";
        }
    }
    static boolean media(GeckoBrowser b,JSONObject msg) {
        if(!msg.has("mediaError") && !msg.has("mediaStatus"))return false;
        if(!b.url.equals(msg.optString("url")) || b.protectedPage(b.url))return true;
        NavGuard39a g=get(b);
        if(msg.has("mediaError")) {
            int code=msg.optInt("mediaError",-1);
            if(code>=0 && code<=4) {g.mediaCode=code;g.mediaStatus="";}
        } else {
            String s=msg.optString("mediaStatus");
            if("waiting".equals(s) || "playing".equals(s) || "rebuffered".equals(s)) {
                g.mediaStatus=s;
                if(!"waiting".equals(s))g.mediaCode=-1;
            }
        }
        return true;
    }
    String mediaText() {
        switch(mediaCode) {
            case 0:return "Player reported an unspecified error.";
            case 1:return "Playback was aborted.";
            case 2:return "Player reported a network error.";
            case 3:return "Player reported a decode error (corrupt media/unsupported decoder possible).";
            case 4:return "Player reported an unsupported or unavailable source (codec/DRM/site restrictions possible).";
            default:break;
        }
        if("waiting".equals(mediaStatus))return "Player reported continuous buffering (12+ seconds).";
        if("rebuffered".equals(mediaStatus))return "Playback resumed after repeated buffering. Try Auto or a lower quality in the player.";
        if("playing".equals(mediaStatus))return "Player reported resumed playback.";
        return "No top-frame playback error reported. Embedded players may not expose diagnostics.";
    }
    static String appendMedia(GeckoBrowser b,String text) {return text+"\n"+get(b).mediaText();}
    private static void addText(ControlCenter c,String s) {
        TextView t=c.text(s,14,c.fg,false);
        t.setTextIsSelectable(false);
        t.setPadding(0,c.dp(8),0,c.dp(12));
        c.content.addView(t,new LinearLayout.LayoutParams(-1,-2));
    }
    static void showDiagnostics(MainActivity a) {
        if(a.web==null)return;
        NavGuard39a g=get(a.web);
        final ControlCenter c=new ControlCenter(a);
        if(!c.start("Connection diagnostics","Current session only — no URL history"))return;
        c.section("Page");
        addText(c,g.pageState+(g.errorCode==0?"":" (Gecko code 0x"+Integer.toHexString(g.errorCode)+")"));
        if(!g.certificateDetail.isEmpty()) {
            addText(c,g.certificateDetail);
            if(g.failedSecureUrl!=null) {
                final String failed=g.failedSecureUrl;
                final int token=g.documentGeneration;
                c.grid(new String[]{"Check & retry secure connection"},null,null,new MainActivity.Choice(){public void pick(int p){
                    g.retrySecure(c,failed,token);
                }});
            }
            int auto=-1;
            try {auto=android.provider.Settings.Global.getInt(a.getContentResolver(),android.provider.Settings.Global.AUTO_TIME,-1);}catch(RuntimeException ignored){}
            addText(c,"Automatic date/time: "+(auto==1?"On":auto==0?"Off":"Unavailable")+" (Android system setting)");
            c.grid(new String[]{"Open date & time settings"},null,null,new MainActivity.Choice(){public void pick(int p){
                if(a.isFinishing())return;
                try {a.startActivity(new android.content.Intent(android.provider.Settings.ACTION_DATE_SETTINGS));}
                catch(RuntimeException e){a.toast("Open date & time in your device settings.");}
            }});
        }
        c.section("Network");
        addText(c,networkSnapshot(a));
        c.grid(new String[]{"Open network settings"},null,null,new MainActivity.Choice(){public void pick(int p){
            if(a.isFinishing())return;
            try {a.startActivity(new android.content.Intent(android.provider.Settings.ACTION_WIRELESS_SETTINGS));}
            catch(RuntimeException e){a.toast("Open network settings on your device.");}
        }});
        addText(c,"DNS, VPN, proxy or network routing can differ across your devices. An HTTP site denial, login challenge or video codec failure is not fixed by bypassing TLS or Safe Browsing.");
        c.section("Navigation");
        addText(c,"Unwanted windows / redirects stopped: "+g.blockedPopup+"\nRedirect loops stopped: "+g.blockedLoop+"\nThese counts cover native top-level navigation only.");
        c.section("Playback");
        addText(c,g.mediaText());
        String host=NavigationPolicy39a.host(a.web.url);
        if(NavigationPolicy39a.suffix(host,"youtube.com") || NavigationPolicy39a.suffix(host,"youtu.be"))
            addText(c,"If YouTube explicitly asks you to sign in, complete its own sign-in flow. That requirement comes from the service; it is distinct from a decoder failure. A normal page load does not guarantee video playback.");
        c.grid(new String[]{"Back"},null,null,new MainActivity.Choice(){public void pick(int p){c.goBack();}});
    }
    static boolean focusedRetryPanel(ControlCenter c) {
        // ControlCenter is a focusable Dialog; its underlying Activity does
        // not own the window focus while the troubleshooting panel is open.
        if(c==null || c.dialog==null || !c.dialog.isShowing())return false;
        android.view.Window window=c.dialog.getWindow();
        android.view.View decor=window==null?null:window.getDecorView();
        return decor!=null && decor.isAttachedToWindow() && decor.hasWindowFocus();
    }
}
