package com.kannova.app;

import android.content.SharedPreferences;
import android.net.Uri;
import android.os.SystemClock;
import android.view.Gravity;
import android.widget.FrameLayout;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/** Main-thread state owned by one Activity. No timers, previews or background page fetches. */
final class Startup418 {
    static final String LOCAL="bookmarkHome418", PAUSED="pausedStartupHost418";
    static final String KIND="bookmarkHome";
    static final String[] MODES={"Bookmark home", "Startup website", "Last page"};
    private String lastRequest, denied="";
    private long requestedAt;
    private boolean waiting;
    private TextView idle;
    final Location418 location=new Location418();

    static Startup418 state(MainActivity a) {
        if(a.startup418==null)a.startup418=new Startup418();
        return (Startup418)a.startup418;
    }

    static boolean local(MainActivity a) {
        return !a.privateSession && a.prefs.getBoolean(LOCAL,a.home==null||a.home.isEmpty());
    }
    static int mode(MainActivity a) {
        return local(a)?0:a.prefs.getBoolean("restore",true)?2:1;
    }
    static void choose(MainActivity a,int index) {
        if(a.privateSession || index<0 || index>=MODES.length)return;
        SharedPreferences.Editor e=a.prefs.edit().putBoolean(LOCAL,index==0)
            .putBoolean("restore",index==2);
        // Only an explicit choice of a network startup mode resumes automatic visits.
        if(index!=0) {e.remove(PAUSED);state(a).denied="";}
        e.apply();
    }
    static void settings(ControlCenter c) {
        MainActivity a=c.a;
        if(a.privateSession)return;
        c.selector("On startup",MODES,mode(a),i->{
            if(i==2 && MainActivity.safeUrl(a.prefs.getString("last",""))==null && MainActivity.safeUrl(a.home)==null) {
                a.toast("Visit a website before choosing Last page.");
                c.refresh();
                return;
            }
            if(i==1 && MainActivity.safeUrl(a.home)==null) {
                a.toast("Open a website and choose Set start page first.");
                c.refresh();
                return;
            }
            choose(a,i);
            c.refresh();
        });
        c.addSetting(c.actionLabel("Open bookmark home","Browse saved websites locally",()->{
            c.closeAll();
            show(a);
        }),c.dp(52));
        if(!a.prefs.getString(PAUSED,"").isEmpty())
            c.content.addView(c.text("A site refused access. Automatic visits there are paused. To resume, select Startup website or Last page again.",14,c.fg,false));
    }

    private static String host(String url) {
        if(url==null)return "";
        Uri u=Uri.parse(url);
        String h=u.getHost();
        if(!"https".equalsIgnoreCase(u.getScheme())||h==null||h.isEmpty())return "";
        h=h.toLowerCase(Locale.ROOT);
        if(h.endsWith("."))h=h.substring(0,h.length()-1);
        return h.startsWith("www.")?h.substring(4):h;
    }
    static boolean paused(MainActivity a,String url) {
        String h=host(url);
        return !h.isEmpty() && (h.equals(state(a).denied) ||
            (!a.privateSession && h.equals(a.prefs.getString(PAUSED,""))));
    }
    static void refused(GeckoBrowser b,JSONObject message) {
        if(b.disposed || b.a.web!=b || !message.optBoolean("accessDenied418")
            || !message.optString("url").equals(b.url))return;
        String h=host(b.url);
        if(h.isEmpty())return;
        MainActivity a=b.a;
        Startup418 s=state(a);
        if(h.equals(s.denied))return;
        s.denied=h;
        s.location.cancel(false);
        if(!a.privateSession) {
            // Keep only the affected startup host. Never save a denial URL, page text or cookies.
            String last=a.prefs.getString("last","");
            if(h.equals(host(a.home)) || a.prefs.getBoolean("restore",true)
                    && (h.equals(host(last)) || h.equals(host(a.current)))) {
                a.prefs.edit().putString(PAUSED,h).apply();
                a.toast("Site refused access. Automatic visits paused.");
            }
        }
    }
    static boolean defer(MainActivity a,String url) {
        if(a.privateSession || !paused(a,url))return false;
        launch(a);
        return true;
    }
    static void launch(MainActivity a) {
        Startup418 s=state(a);
        s.waiting=true;
        launched(a);
    }
    static void launched(MainActivity a) {
        if(a.startup418==null)return;
        Startup418 s=state(a);
        if(!s.waiting || a.launchInProgress || a.isFinishing() || a.isDestroyed())return;
        s.waiting=false;
        if(a.activeControls==null)show(a);
    }
    static boolean first(MainActivity a) {
        if(a.privateSession || !local(a))return false;
        if(a.activeControls==null && MainActivity.safeUrl(a.current)==null)launch(a);
        return true;
    }
    static void home(MainActivity a) {
        if(a.activeControls!=null)a.activeControls.closeAll();
        a.closeVideo();
        if(local(a)||(!a.privateSession && (a.home.isEmpty() || paused(a,a.home))))show(a);
        else a.open(a.home.isEmpty()?"https://www.amazon.ca/":a.home);
    }
    static void show(MainActivity a) {
        if(a.privateSession||a.isFinishing()||a.isDestroyed())return;
        a.endAirInput();
        render(new ControlCenter(a));
    }
    static void render(ControlCenter c) {
        MainActivity a=c.a;
        c.kind=KIND;
        if(!c.start("Bookmark home","Choose a saved site or enter an address in Main Control."))return;
        Startup418 s=state(a);
        // A dismissed cold-start panel must never leave an empty, unusable browser.
        if(s.idle==null && MainActivity.safeUrl(a.current)==null) {
            TextView hint=c.actionLabel("Open bookmark home","Open bookmark home",()->show(a));
            hint.setGravity(Gravity.CENTER);
            hint.setPadding(c.dp(22),c.dp(14),c.dp(22),c.dp(14));
            FrameLayout.LayoutParams lp=new FrameLayout.LayoutParams(-2,-2,Gravity.CENTER);
            a.root.addView(hint,Math.min(1,a.root.getChildCount()),lp);
            s.idle=hint;
        }
        JSONArray list=a.list("favorites");
        ArrayList<String> names=new ArrayList<>(),urls=new ArrayList<>(),hosts=new ArrayList<>(),icons=new ArrayList<>();
        for(int i=0;i<list.length();i++) {
            JSONObject p=list.optJSONObject(i);
            if(p==null)continue;
            String url=MainActivity.safeUrl(p.optString("url"));
            String h=host(url);
            if(h.isEmpty())continue;
            String label=p.optString("name").trim();
            names.add(label.isEmpty()?h:label);
            urls.add(url);
            hosts.add(h);
            icons.add("site:"+p.optString("icon"));
        }
        c.grid(new String[]{"Main Control","Manage bookmarks","Startup settings"},
            new String[]{"Enter an address","Edit saved sites","Choose what opens"},
            new String[]{"globe","tools","settings"},i->{
                ControlCenter next=new ControlCenter(a);
                if(i==0)next.main();
                else if(i==1)next.bookmarks();
                else next.settings();
            });
        if(!a.prefs.getString(PAUSED,"").isEmpty())
            c.content.addView(c.text("Automatic visits to a blocked site are paused.",14,c.fg,false));
        c.section("Saved websites");
        if(names.isEmpty())c.content.addView(c.text("Open Main Control, visit a website and choose Add bookmark to save it here.",15,c.fg,false));
        else c.grid(names.toArray(new String[0]),hosts.toArray(new String[0]),icons.toArray(new String[0]),
            i->{if(c==a.activeControls)a.open(urls.get(i));});
    }

    static boolean duplicate(MainActivity a,String url) {
        Startup418 s=state(a);
        s.waiting=false;
        if(s.idle!=null) {a.root.removeView(s.idle);s.idle=null;}
        long now=SystemClock.elapsedRealtime();
        GeckoBrowser b=a.web;
        if(b!=null && !b.disposed && url.equals(b.url) && (url.equals(b.pendingLoad)
            || (url.equals(s.lastRequest) && now-s.requestedAt<(b.loading?10000:900))))return true;
        s.lastRequest=url;
        s.requestedAt=now;
        s.location.cancel(false);
        return false;
    }
    static boolean stopRecovery(MainActivity a,String url) {
        return url==null || paused(a,url);
    }
}
