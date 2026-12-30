package com.kannova.app;

import android.Manifest;
import android.app.AlertDialog;
import android.content.pm.PackageManager;
import android.os.SystemClock;
import java.net.URI;
import java.util.List;
import java.util.Locale;
import org.mozilla.geckoview.GeckoResult;
import org.mozilla.geckoview.GeckoSession;
import org.mozilla.geckoview.GeckoSession.PermissionDelegate;
import org.mozilla.geckoview.GeckoSession.PermissionDelegate.ContentPermission;

/** Two separate decisions. The device grant alone never authorizes a website. */
final class Location418 {
    static final String ENABLED="askLocation418";
    static final int REQUEST=0x6418;
    private static final String APPROX=Manifest.permission.ACCESS_COARSE_LOCATION;
    private GeckoBrowser owner;
    private String origin;
    private AlertDialog dialog;
    private GeckoResult<Integer> pending;
    private boolean prompted, waitingForOS;
    private long allowedUntil;

    static String origin(String url) {
        if(url==null)return "";
        try {
            URI u=URI.create(url);
            String h=u.getHost();
            int port=u.getPort();
            if(h==null||!"https".equalsIgnoreCase(u.getScheme())||u.getRawUserInfo()!=null
                    ||port==0||port>65535)return "";
            return "https://"+h.toLowerCase(Locale.ROOT)+(port<0||port==443?"":":"+port);
        } catch(IllegalArgumentException bad) {return "";}
    }
    static void settings(ControlCenter c) {
        MainActivity a=c.a;
        if(a.privateSession)return;
        c.checkbox("Ask before sharing approximate location",a.prefs.getBoolean(ENABLED,false),value->{
            a.put(ENABLED,value==1);
            Startup418.state(a).location.cancel(true);
            a.toast(value==1?"Reload the site to request location.":"New location requests blocked. Reload to end active sharing.");
        });
    }
    // Gecko persists prompt answers. Reset only location on the next document,
    // using the permission list Gecko already supplied (no disk or network scan).
    static void document(List<ContentPermission> permissions) {
        if(permissions==null || GeckoBrowser.runtime==null)return;
        for(ContentPermission p:permissions)
            if(p.permission==PermissionDelegate.PERMISSION_GEOLOCATION && p.value!=ContentPermission.VALUE_PROMPT)
                GeckoBrowser.runtime.getStorageController().setPermission(p,ContentPermission.VALUE_PROMPT);
    }
    static void reset(GeckoBrowser b) {
        if(b.a.startup418!=null && b==b.a.web)Startup418.state(b.a).location.cancel(true);
    }
    static void pause(MainActivity a) {
        if(a.startup418==null)return;
        Location418 l=Startup418.state(a).location;
        if(!l.waitingForOS)l.cancel(false);
    }
    void cancel(boolean newDocument) {
        owner=null;origin=null;allowedUntil=0;
        if(newDocument)prompted=false;
        complete(false);
    }
    private boolean current() {
        if(owner==null||owner.disposed)return false;
        MainActivity a=owner.a;
        return a.web==owner && !a.isFinishing()&&!a.isDestroyed()&&!a.privateSession&&!a.inMenu
            && a.prefs.getBoolean(ENABLED,false) && origin.equals(origin(owner.url))
            && origin.equals(origin(a.current));
    }
    private void complete(boolean allow) {
        GeckoResult<Integer> result=pending;
        pending=null;
        AlertDialog d=dialog;
        dialog=null;
        if(d!=null&&d.isShowing())d.dismiss();
        if(result==null)return;
        boolean ok=allow && current() && owner.a.checkSelfPermission(APPROX)==PackageManager.PERMISSION_GRANTED;
        allowedUntil=ok?SystemClock.elapsedRealtime()+10000:0;
        result.complete(ok?ContentPermission.VALUE_ALLOW:ContentPermission.VALUE_DENY);
    }
    static GeckoResult<Integer> ask(GeckoBrowser b,GeckoSession session,ContentPermission p) {
        MainActivity a=b.a;
        Location418 l=Startup418.state(a).location;
        String site=origin(p.uri);
        if(b.session!=session || b.disposed || b!=a.web || p.privateMode || a.privateSession
           || !a.prefs.getBoolean(ENABLED,false) || site.isEmpty() || !site.equals(origin(b.url))
           || !site.equals(origin(a.current)) || (p.thirdPartyOrigin!=null&&!site.equals(origin(p.thirdPartyOrigin)))
           || l.prompted || l.waitingForOS || a.inMenu || !a.activityResumed399 || !a.hasWindowFocus()
           || a.isFinishing() || a.isDestroyed() || Startup418.paused(a,b.url))
            return GeckoResult.fromValue(ContentPermission.VALUE_DENY);
        l.owner=b;l.origin=site;l.prompted=true;
        GeckoResult<Integer> result=new GeckoResult<>();
        l.pending=result;
        try {
            l.dialog=new AlertDialog.Builder(a).setTitle("Share approximate location?")
                .setMessage(site+" wants to use this device’s approximate location on this page.")
                .setPositiveButton("Allow once",(d,i)->{
                    if(l.pending!=result)return;
                    if(!l.current()||!a.activityResumed399){l.complete(false);return;}
                    if(a.checkSelfPermission(APPROX)==PackageManager.PERMISSION_GRANTED){l.complete(true);return;}
                    l.waitingForOS=true;
                    try{a.requestPermissions(new String[]{APPROX},REQUEST);}
                    catch(RuntimeException e){l.waitingForOS=false;l.complete(false);}
                })
                .setNegativeButton("Deny",(d,i)->{if(l.pending==result)l.complete(false);})
                .setOnCancelListener(d->{if(l.pending==result)l.complete(false);}).create();
            LegacyDialogs.showLocal(l.dialog);
            if(l.dialog!=null && l.dialog.isShowing())p.notifyShown();
            else l.complete(false);
        }catch(RuntimeException e){l.complete(false);}
        return result;
    }
    static boolean result(MainActivity a,int code,String[] names,int[] grants) {
        if(code!=REQUEST)return false;
        Location418 l=Startup418.state(a).location;
        if(l.waitingForOS) {
            l.waitingForOS=false;
            l.complete(names!=null && grants!=null && names.length==1 && grants.length==1
                && APPROX.equals(names[0]) && grants[0]==PackageManager.PERMISSION_GRANTED);
        }
        return true;
    }
    // Gecko asks for its app permission after content consent, including FINE on
    // older engines. Android itself limits this package to approximate fixes.
    static boolean android(GeckoBrowser b,GeckoSession session,String[] names,PermissionDelegate.Callback callback) {
        if(names==null || names.length==0)return false;
        boolean geo=false,other=false;
        for(String s:names) {
            if(APPROX.equals(s)||Manifest.permission.ACCESS_FINE_LOCATION.equals(s))geo=true;
            else other=true;
        }
        if(!geo)return false;
        Location418 l=Startup418.state(b.a).location;
        boolean allowed=!other && l.owner==b && b.session==session && l.current()
            && l.allowedUntil>SystemClock.elapsedRealtime()
            && b.a.checkSelfPermission(APPROX)==PackageManager.PERMISSION_GRANTED;
        l.allowedUntil=0;
        if(allowed)callback.grant();else callback.reject();
        return true;
    }
}
