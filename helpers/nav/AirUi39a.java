package com.kannova.app;

import android.app.Dialog;
import android.app.UiModeManager;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.view.*;
import android.view.inputmethod.*;
import android.widget.EditText;
import org.mozilla.geckoview.GeckoSession;
import org.mozilla.geckoview.SessionTextInput;

/** TV classification, cursor hand-off, and keyboard arbitration. The Air overlay
 * is temporary; its session never changes the user's saved cursor preference. */
final class AirUi39a {
    private AirUi39a() {}

    static boolean detectTv(MainActivity a, boolean classified) {
        if (classified) return true;
        UiModeManager u = a.getSystemService(UiModeManager.class);
        if (u != null && u.getCurrentModeType() == Configuration.UI_MODE_TYPE_TELEVISION) return true;
        PackageManager p = a.getPackageManager();
        return p.hasSystemFeature(PackageManager.FEATURE_TELEVISION)
            || p.hasSystemFeature("android.software.leanback_only");
    }

    static void restoreCursor(MainActivity a) {
        if (!a.tv || a.isFinishing() || a.launchInProgress) return;
        a.remoteInput = true;
        if (a.mode > 1 || a.inMenu || a.pointer == null || a.nativeVideo != null || a.fullscreen != null) return;
        a.showPointer();
        a.handler.removeCallbacks(a.hidePointer);
        a.handler.postDelayed(a.hidePointer,6000L);
    }

    private static boolean receiving(MainActivity a) {
        return a.tv && !a.privateSession && a.air != null && a.air.connected && a.air.receiver;
    }

    static void connected(MainActivity a) {
        if (!a.tv) return;
        a.airTyping = true;
        updateDialog(a, false);
        dismissOwnIme(a);
    }

    static void disconnected(MainActivity a) {
        a.airTyping = false;
        updateDialog(a, true);
        if (!a.tv || a.isFinishing()) return;
        if (a.airInput != null) a.airInput.cancel();
        a.smartCenter = false;
        a.smartDirection = 0;
        a.centerLong = false;
        if (a.web != null) a.web.navigate("clear",0);
        restoreCursor(a);
    }

    static void physicalInput(MainActivity a, KeyEvent event) {
        if (event.getDeviceId() == AirInput.DEVICE || event.getAction() != KeyEvent.ACTION_DOWN || !a.tv) return;
        if (a.airTyping) {
            a.airTyping = false;
            updateDialog(a,true);
        }
        // A not-yet-painted animation frame is still remote input. Cancel it
        // along with any overlay or drag when the physical remote takes over.
        if (a.airInput != null) a.airInput.cancel();
        final int k = event.getKeyCode();
        if (k >= KeyEvent.KEYCODE_DPAD_UP && k <= KeyEvent.KEYCODE_DPAD_CENTER) {
            a.remoteInput = true;
        }
    }

    static void remoteTyping(MainActivity a) {
        if (!receiving(a)) return;
        boolean changed=!a.airTyping;
        a.airTyping = true;
        updateDialog(a, false);
        if (changed) dismissOwnIme(a);
    }

    private static void dismissOwnIme(MainActivity a) {
        ControlCenter cc=a.activeControls;
        View v=null;
        if (cc!=null && cc.dialog!=null && cc.dialog.getWindow()!=null) {
            View decor=cc.dialog.getWindow().getDecorView();
            if (decor.hasWindowFocus()) v=decor;
        } else if (a.hasWindowFocus()) v=a.getWindow().getDecorView();
        InputMethodManager ime=a.getSystemService(InputMethodManager.class);
        if (ime!=null && v!=null && v.getWindowToken()!=null)
            ime.hideSoftInputFromWindow(v.getWindowToken(),0);
    }

    static boolean suppressIme(MainActivity a) { return receiving(a) && a.airTyping; }

    private static void updateDialog(MainActivity a, boolean allow) {
        ControlCenter cc = a.activeControls;
        if (cc != null && cc.outer != null) setNativeIme(cc.outer, allow);
    }

    private static void setNativeIme(View v, boolean allow) {
        if (v instanceof EditText) ((EditText)v).setShowSoftInputOnFocus(allow);
        else if (v instanceof ViewGroup) {
            ViewGroup g=(ViewGroup)v;
            for (int i=0;i<g.getChildCount();i++) setNativeIme(g.getChildAt(i),allow);
        }
    }

    /** Native dialogs have a separate input dispatch path, so local remote keys
     * must restore the TV keyboard there as well as in the activity. */
    static void configureDialog(ControlCenter cc) {
        if (cc.dialog == null) return;
        final MainActivity a=cc.a;
        // New/rebuilt dialogs must inherit the ongoing paired-phone keyboard
        // policy before any input; do not change normal local IME defaults.
        if (suppressIme(a) && cc.outer!=null) setNativeIme(cc.outer,false);
        cc.dialog.setOnKeyListener((dialog,key,event)->{
            physicalInput(a,event);
            return false;
        });
    }

    /** Main Control constructs its address field after the dialog is created. */
    static void configureEditor(MainActivity a,EditText editor) {
        if (suppressIme(a)) editor.setShowSoftInputOnFocus(false);
    }

    /** Use GeckoView's original delegate for EVERYTHING except automatic showing
     * of the keyboard in an active paired TV session. No changes to site APIs,
     * DOM events, or Android permission checks. */
    static void configureGecko(MainActivity a, GeckoSession session) {
        SessionTextInput input = session.getTextInput();
        GeckoSession.TextInputDelegate original = input.getDelegate();
        input.setDelegate(new GeckoSession.TextInputDelegate() {
            @Override public void showSoftInput(GeckoSession s) {
                if (!suppressIme(a)) original.showSoftInput(s);
            }
            @Override public void hideSoftInput(GeckoSession s) { original.hideSoftInput(s); }
            @Override public void restartInput(GeckoSession s,int why) { original.restartInput(s,why); }
            @Override public void updateSelection(GeckoSession s,int start,int end,int candStart,int candEnd) {
                original.updateSelection(s,start,end,candStart,candEnd);
            }
            @Override public void updateExtractedText(GeckoSession s,ExtractedTextRequest req,ExtractedText text) {
                original.updateExtractedText(s,req,text);
            }
            @Override public void updateCursorAnchorInfo(GeckoSession s,CursorAnchorInfo info) {
                original.updateCursorAnchorInfo(s,info);
            }
        });
    }

    /** Only stage the address. The user explicitly chooses Go (or Set start page)
     * on the TV. Existing origin validation remains in MainActivity. */
    static boolean stageUrl(MainActivity a, String proposed) {
        if (proposed == null || proposed.length() > 4096) return false;
        String url=MainActivity.safeUrl(proposed);
        if (url==null) {a.toast("Enter a valid website on your phone."); return false;}
        ControlCenter cc=a.activeControls;
        boolean replacing=cc!=null && !"main".equals(cc.kind);
        if (replacing) cc.closeAll();
        if (cc==null || replacing) a.master();
        cc=a.activeControls;
        if (cc==null || !"main".equals(cc.kind) || cc.address==null) return false;
        EditText e=cc.address;
        e.setShowSoftInputOnFocus(false);
        e.setError(null);
        e.setText(url);
        e.setSelection(e.length());
        // Don't focus() or open the platform IME: leave the Go action to the user.
        a.toast("Address received. Select Go.");
        return true;
    }
}
