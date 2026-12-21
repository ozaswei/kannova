package com.kannova.app;

import android.app.AlertDialog;
import android.os.Looper;
import android.os.SystemClock;
import java.util.HashSet;
import java.util.Objects;
import org.mozilla.geckoview.GeckoResult;
import org.mozilla.geckoview.GeckoSession;
import org.mozilla.geckoview.GeckoSession.PermissionDelegate.ContentPermission;

/** Consent for actual Gecko permission callbacks only. Bound to the live document.
 * Android/Gecko owns grants and retention; no broad cookie policy is changed. */
final class SiteStorage399 {
    private final GeckoBrowser b;
    private final MainActivity a;
    private Request pending;
    private final HashSet<String> attempted=new HashSet<String>();
    private long last;
    SiteStorage399(GeckoBrowser b){this.b=b;a=b.a;}
    private boolean active(GeckoSession s) {
        return a.web==b&&!b.disposed&&b.session==s&&s!=null&&s.isOpen()&&!a.launchInProgress
            &&!a.isFinishing()&&!a.isDestroyed()&&Objects.equals(a.current,b.url);
    }
    private static GeckoResult<Integer> answer(int n){return GeckoResult.fromValue(n);}
    GeckoResult<Integer> request(GeckoSession s,ContentPermission p) {
        if(Looper.myLooper()!=Looper.getMainLooper()||p==null||p.permission!=8)return answer(2);
        boolean allowed=a.thirdCookies||a.isException(b.url);
        int d=SiteStoragePolicy399.decision(b.url,p.uri,p.thirdPartyOrigin,active(s),p.privateMode||a.privateSession,a.level,allowed);
        if(d!=SiteStoragePolicy399.ASK)return answer(d);
        String third=SiteStoragePolicy399.requestingOrigin(p.uri,p.thirdPartyOrigin);
        long now=SystemClock.elapsedRealtime();
        if(a.inMenu||!a.hasWindowFocus()||LegacyDialogs.blocksRemote(a)
            ||!SiteStoragePolicy399.canPrompt(attempted.size(),last,now,attempted.contains(third),pending!=null))return answer(2);
        attempted.add(third);last=now;
        Request r=new Request(s,b.url,third);pending=r;
        try{r.show();}catch(RuntimeException e){r.finish(false);}
        return r.result;
    }
    void cancel(boolean newDocument){
        if(pending!=null)pending.finish(false);
        if(newDocument){attempted.clear();last=0;}
    }
    private final class Request {
        final GeckoSession session;
        final String url,third;
        final GeckoResult<Integer> result=new GeckoResult<Integer>();
        final Runnable expire=()->finish(false);
        AlertDialog dialog;
        boolean done;
        Request(GeckoSession s,String url,String third){session=s;this.url=url;this.third=third;}
        void show(){
            String top=SiteStoragePolicy399.origin(url);
            dialog=new AlertDialog.Builder(a).setTitle("Website cookie access")
                .setMessage(third+" on "+top+" is requesting access to its cookies and site data. This can be needed for an embedded sign-in or player, and can reduce privacy. Allow only if you expected this request.")
                .setNegativeButton("Deny",(x,w)->finish(false))
                .setPositiveButton("Allow",(x,w)->finish(true))
                .setOnCancelListener(x->finish(false)).create();
            dialog.setOnDismissListener(x->finish(false));
            // Security-sensitive confirmation stays local (physical remote/touch).
            LegacyDialogs.showLocal(dialog);
            b.handler.postDelayed(expire,30000L);
        }
        void finish(boolean userAllowed) {
            if(done)return;
            done=true;
            b.handler.removeCallbacks(expire);
            if(pending==this)pending=null;
            boolean grant=userAllowed&&active(session)&&Objects.equals(url,b.url)
                &&!a.privateSession&&a.level>=0&&a.level<=1&&!a.inMenu
                &&dialog!=null&&dialog.isShowing()&&dialog.getWindow()!=null
                &&dialog.getWindow().getDecorView().hasWindowFocus();
            if(dialog!=null&&dialog.isShowing())dialog.dismiss();
            result.complete(grant?1:2);
        }
    }
}
