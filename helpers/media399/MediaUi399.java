package com.kannova.app;

import android.app.PictureInPictureParams;
import android.content.pm.PackageManager;
import android.media.MediaPlayer;
import android.util.Rational;
import android.view.View;
import android.widget.MediaController;
import android.widget.VideoView;
import org.mozilla.geckoview.MediaSession;

final class MediaUi399 {
    static void attach(MainActivity a,VideoView v) {
        v.setOnPreparedListener(mp->{
            if(!owned(a,v))return;
            a.nativeMedia=mp;
            // Activity may have stopped while the surface/decoder was preparing.
            if(a.activityResumed399||a.isInPictureInPictureMode()){
                v.start();v.requestFocus();
            }else a.resumingNative=true;
            int w=mp.getVideoWidth(),h=mp.getVideoHeight();
            MediaController controls=a.mediaControls;
            if(w<=0&&controls!=null&&!a.isInPictureInPictureMode())controls.show(0);
            a.toast(w<=0?"Offline audio playback":"Native playback · "+w+" × "+h);
        });
        v.setOnErrorListener((mp,what,extra)->{
            if(owned(a,v)){
                a.closeVideo();
                a.message("Native playback failed","Media error "+what+" / "+extra+
                    ". The stream may need a website session, a different codec or a supported player. No protected stream is bypassed.");
            }
            return true;
        });
        v.setOnCompletionListener(mp->{if(owned(a,v))a.closeVideo();});
    }
    static boolean owned(MainActivity a,VideoView v){
        return a.nativeVideo==v&&!a.isDestroyed()&&!a.isFinishing();
    }
    static void start(MainActivity a,VideoView v){
        if(!owned(a,v))return;
        // Start before preparation, setting VideoView's native target-playing state
        // even if its surface has not yet been created.
        if(a.activityResumed399||a.isInPictureInPictureMode())v.start();
        else a.resumingNative=true;
    }
    static void pip(MainActivity a){
        if(a.isInPictureInPictureMode()||a.pipPointer399>=0||a.pipEdge399>=0)return;
        if(a.activeControls!=null)a.activeControls.closeAll();
        if(!a.getPackageManager().hasSystemFeature(PackageManager.FEATURE_PICTURE_IN_PICTURE)){
            a.toast("Picture-in-picture unsupported by this device.");return;
        }
        long w=0,h=0;
        if(a.nativeVideo!=null&&a.nativeMedia!=null){
            try{w=a.nativeMedia.getVideoWidth();h=a.nativeMedia.getVideoHeight();}catch(IllegalStateException ignored){}
        }else if(a.fullscreen!=null&&a.web!=null){
            MediaSession.ElementMetadata md=a.web.mediaElement;
            if(md!=null&&md.videoTrackCount>0){w=md.width;h=md.height;}
        }
        // Android PiP supports a bounded aspect interval. Reject invalid aspect
        // instead of claiming success from a fabricated ratio, audio, or stale page.
        if(w<=0||h<=0||w>Integer.MAX_VALUE||h>Integer.MAX_VALUE){
            a.toast("Enter full-screen playback of a ready video first.");return;
        }
        double ratio=w/(double)h;
        if(ratio>2.39||ratio<1.0/2.39){a.toast("Picture-in-picture unavailable for this video aspect ratio.");return;}
        // Overlay hide before invoking system API, because mode callback may be delayed.
        a.pipPointer399=a.pointer==null?-1:a.pointer.getVisibility();
        a.pipEdge399=a.edge==null?-1:a.edge.getVisibility();
        a.pipControls399=a.mediaControls!=null&&a.mediaControls.isShowing();
        hide(a);
        boolean entered=false;
        try {
            entered=a.enterPictureInPictureMode(new PictureInPictureParams.Builder()
                .setAspectRatio(new Rational((int)w,(int)h)).build());
        } catch(RuntimeException ignored) {}
        if(!entered){restore(a);a.toast("Picture-in-picture unavailable.");}
    }
    static void hide(MainActivity a){
        if(a.pointer!=null)a.pointer.setVisibility(View.INVISIBLE);
        if(a.edge!=null)a.edge.setVisibility(View.GONE);
        if(a.mediaControls!=null)a.mediaControls.hide();
    }
    static void mode(MainActivity a, boolean pip){
        if(pip){hide(a);return;}
        restore(a);
        if(a.activityResumed399){a.immersive();a.applyAwake();}
    }
    static void resumed(MainActivity a){
        if(a.isInPictureInPictureMode())return;
        restore(a);
        a.applyAwake();
    }
    static void restore(MainActivity a){
        if(a.pointer!=null&&a.pipPointer399>=0)a.pointer.setVisibility(a.pipPointer399);
        if(a.edge!=null&&a.pipEdge399>=0){
            // Playback may end or the renderer may be recovered while PiP was active.
            // The ordinary menu must be reachable when returning without a player.
            int vis=a.pipEdge399;
            if(!a.launchInProgress&&a.nativeVideo==null&&a.fullscreen==null)vis=View.VISIBLE;
            a.edge.setVisibility(vis);
        }
        if(a.pipControls399){
            if(a.mediaControls==null||a.nativeVideo==null)a.pipControls399=false;
            else if(a.activityResumed399){a.mediaControls.show();a.pipControls399=false;}
            // Android may deliver PiP-exit before onResume; retain restoration
            // until visible again, not indefinitely while still in PiP.
        }
        a.pipPointer399=-1;a.pipEdge399=-1;
    }
}
