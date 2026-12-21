package com.kannova.app;

import java.net.URI;
import java.util.Locale;
import java.util.LinkedHashMap;
import java.util.Map;

/** Top-level navigation only. No URL history, no remote lookup, no auth/TLS bypass. */
final class NavigationPolicy39a {
    static final int ALLOW=0, BLOCK_POPUP=1, ASK_POPUP=2, BLOCK_LOOP=3, BLOCK_UNSAFE=4;
    private long lastReset, lastRedirect, holdUntil;
    private int redirects, siteHops;
    private static final long BURST_MS=8000L, POPUP_HOLD_MS=2000L;
    private static final long DECLINE_MS=15L*60L*1000L, POPUP_COOLDOWN_MS=30L*1000L;
    private static final int MAX_REMEMBERED=128;
    // Host-only, memory-only and bounded. No URL paths, queries or browsing logs.
    private final Map<String,Long> declined=new LinkedHashMap<String,Long>();
    private final Map<String,Long> cooldowns=new LinkedHashMap<String,Long>();
    private static String keyHost(String host){return host.startsWith("www.")?host.substring(4):host;}
    private static void remember(Map<String,Long> map,String key,long until) {
        map.remove(key);
        if(map.size()>=MAX_REMEMBERED)map.remove(map.keySet().iterator().next());
        map.put(key,until);
    }
    private static boolean active(Map<String,Long> map,String key,long now) {
        Long until=map.get(key);
        if(until==null)return false;
        if(now>=until){map.remove(key);return false;}
        return true;
    }
    void decline(String src,String dst,long now) {
        if(src.isEmpty() || dst.isEmpty())return;
        src=keyHost(src);dst=keyHost(dst);
        remember(declined,src+"|"+dst,now+DECLINE_MS);
        if(!same(src,dst))remember(cooldowns,src,now+POPUP_COOLDOWN_MS);
        suppress(now);
    }
    boolean unwantedRecently(String src,long now) {
        return !src.isEmpty() && active(cooldowns,keyHost(src),now);
    }

    static String host(String raw) {
        if (raw==null || raw.length()>65536) return "";
        try {
            URI u=new URI(raw);
            if (!"http".equalsIgnoreCase(u.getScheme()) && !"https".equalsIgnoreCase(u.getScheme())) return "";
            String h=u.getHost();
            if(h==null || h.length()>253) return "";
            while(h.endsWith(".")) h=h.substring(0,h.length()-1);
            return h.toLowerCase(Locale.ROOT);
        } catch(Exception ex) {return "";}
    }
    static boolean suffix(String host,String domain) {
        return !host.isEmpty() && (host.equals(domain) || host.endsWith("."+domain));
    }
    // The top-level site owns its popup policy, even for a player in a
    // foreign frame. This decision happens BEFORE Kannova can show a prompt.
    // Bounded choices per browser session. No history or URLs on disk.
    private final Map<String,Long> quietSites=new LinkedHashMap<String,Long>();
    void quiet(String page) { if(!page.isEmpty())remember(quietSites,keyHost(page),Long.MAX_VALUE); }
    boolean silentNewWindow(int level,String page,String dest) {
        if(level<=0||page.isEmpty()||same(page,dest))return false;
        String h=keyHost(page);
        return level>=3 || quietSites.containsKey(h) ||
                h.equals("watchseries.sc") || h.equals("watchseries.bar") || h.equals("miruro.cx");
    }
    static boolean observedAd(String dest) {
        // This exact unsolicited destination was identified in a TV capture.
        // Never promote the general popup-only list to a document deny list.
        return suffix(dest,"jc.oofierkouroi.qpon");
    }
    static boolean protectedVerification(String raw) {
        String h=host(raw);
        if(h.isEmpty())return false;
        try {
            String path=new URI(raw).getPath();
            if(path==null)path="";
            return suffix(h,"accounts.google.com") || suffix(h,"cloudflare.com")
                    || suffix(h,"hcaptcha.com") || suffix(h,"recaptcha.net")
                    || path.startsWith("/cdn-cgi/challenge")
                    || ((suffix(h,"google.com") || suffix(h,"gstatic.com"))
                        && path.startsWith("/recaptcha/"));
        }catch(Exception ex){return false;}
    }
    static boolean same(String a,String b) {
        if(a.startsWith("www.")) a=a.substring(4);
        if(b.startsWith("www.")) b=b.substring(4);
        return !a.isEmpty() && a.equals(b);
    }
    void reset(long now) {
        lastReset=now; lastRedirect=now; holdUntil=0; redirects=0; siteHops=0;
    }
    void suppress(long now) {holdUntil=Math.max(holdUntil,now+POPUP_HOLD_MS);}
    int decide(long now, boolean valid,boolean aboutBlank, String source, String dest,
               boolean newWindow,boolean direct,boolean gesture,boolean redirect,
               boolean knownPopup,boolean pending,boolean filtering) {
        if(!valid && !aboutBlank) return BLOCK_UNSAFE;
        if(newWindow) {
            // New-window requests are not direct user navigation, even when the page
            // has an inherited activation. A blank/script popup never becomes our tab.
            suppress(now);
            if(knownPopup && filtering && !same(source,dest) && !source.isEmpty())
                remember(cooldowns,keyHost(source),now+POPUP_COOLDOWN_MS);
            if(aboutBlank || !gesture || redirect || knownPopup || pending) return BLOCK_POPUP;
            if(filtering && (active(declined,keyHost(source)+"|"+keyHost(dest),now)
                    || (!same(source,dest) && unwantedRecently(source,now))))return BLOCK_POPUP;
            return ASK_POPUP;
        }
        if(direct && !redirect) {reset(now);return ALLOW;}
        boolean cross=!same(source,dest) && !source.isEmpty() && !dest.isEmpty();
        if(filtering && cross && (now<holdUntil || pending || observedAd(dest))) return BLOCK_POPUP;
        if(gesture && !redirect) {reset(now);return ALLOW;}
        if(now-lastRedirect>BURST_MS || now-lastReset>BURST_MS*2) {
            lastReset=now;redirects=0;siteHops=0;
        }
        lastRedirect=now;
        if(redirect && ++redirects>15) return BLOCK_LOOP;
        if(filtering && cross && ++siteHops>6) return BLOCK_LOOP;
        return ALLOW;
    }
}
