package com.kannova.app;

import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.ContextThemeWrapper;
import android.view.KeyEvent;
import android.os.SystemClock;
import android.view.View;
import android.view.Window;
import android.widget.Button;
import java.lang.ref.WeakReference;
import java.util.ArrayList;

/**
 * UI-thread registry for the legacy alert windows which are not ControlCenter.
 * Only windows owned by the current activity and with active window focus
 * are eligible for remote input. No system permission, keyboard or foreign
 * window is ever targeted. Weak bounded entries preserve existing listeners.
 */
final class LegacyDialogs {
    private static final ArrayList<WeakReference<Dialog>> dialogs = new ArrayList<>();
    // Separate local-only registry, never used as a remote input target.
    // Pending entries exist before Dialog.show() transfers window focus.
    private static final class Local {
        final WeakReference<Dialog> dialog;
        final long until=SystemClock.uptimeMillis()+2000;
        boolean showing;
        Local(Dialog d){dialog=new WeakReference<>(d);showing=d.isShowing();}
    }
    private static final ArrayList<Local> locals=new ArrayList<>();
    private static boolean live(Local entry) {
        Dialog d=entry.dialog.get();
        if(d==null)return false;
        if(d.isShowing()){entry.showing=true;return true;}
        return !entry.showing&&SystemClock.uptimeMillis()<=entry.until;
    }
    static void registerLocal(Dialog d) {
        if(d==null)return;
        for(int i=locals.size()-1;i>=0;i--){
            Local old=locals.get(i);
            if(old.dialog.get()==d)return;
            if(!live(old))locals.remove(i);
        }
        locals.add(new Local(d));
        MainActivity owner=activity(d.getContext());
        if(owner!=null){
            if(owner.airInput!=null)owner.airInput.cancel();
            if(owner.air!=null)AirEditor39a.clear(owner.air);
            if(owner.web!=null)owner.web.navigate("clear",0);
        }
    }
    static AlertDialog showLocal(AlertDialog.Builder builder) {
        AlertDialog d=builder.create();showLocal(d);return d;
    }
    static void showLocal(Dialog d) {
        registerLocal(d);
        try { d.show(); }
        catch(RuntimeException x) { locals.removeIf(e->e.dialog.get()==d); throw x; }
        for(Local e:locals)if(e.dialog.get()==d)e.showing=d.isShowing();
    }
    static boolean blocksRemote(MainActivity owner) {
        if(owner==null)return true;
        boolean blocked=false;
        for(int i=locals.size()-1;i>=0;i--){
            Local entry=locals.get(i);Dialog d=entry.dialog.get();
            if(!live(entry)||d==null){locals.remove(i);continue;}
            if(ownedBy(d.getContext(),owner))blocked=true;
        }
        return blocked;
    }
    private static MainActivity activity(Context context) {
        for(int depth=0;context!=null&&depth<12;depth++){
            if(context instanceof MainActivity)return (MainActivity)context;
            if(!(context instanceof ContextWrapper))return null;
            Context next=((ContextWrapper)context).getBaseContext();
            if(next==context)return null;context=next;
        }
        return null;
    }
    private static void register(Dialog dialog) {
        for (int i=dialogs.size()-1; i>=0; i--) {
            Dialog existing=dialogs.get(i).get();
            if (existing==null || existing==dialog || !existing.isShowing()) dialogs.remove(i);
        }
        if(dialogs.size()>=32) dialogs.remove(0);
        dialogs.add(new WeakReference<>(dialog));
    }
    static AlertDialog show(AlertDialog.Builder builder) {
        AlertDialog d=builder.show();
        register(d);
        return d;
    }
    static void show(Dialog dialog) {
        dialog.show();
        register(dialog);
    }
    static Context downloadContext(Context context) {
        // The framework's explicit dark Material alert styling is independent
        // of page theme and device theme, avoiding white-on-white dialog text.
        return new ContextThemeWrapper(context, android.R.style.Theme_Material_Dialog_Alert);
    }
    static AlertDialog.Builder downloadBuilder(Context context) {
        return new AlertDialog.Builder(context, android.R.style.Theme_Material_Dialog_Alert);
    }
    private static void decorateDownload(AlertDialog d) {
        Window w=d.getWindow();
        if(w==null) return;
        GradientDrawable bg=new GradientDrawable();
        bg.setColor(Color.rgb(32,25,47));
        bg.setCornerRadius(12f*d.getContext().getResources().getDisplayMetrics().density);
        w.setBackgroundDrawable(bg);
        for(int index=-1; index>=-3; index--) {
            Button button=d.getButton(index);
            if(button!=null) button.setTextColor(Color.rgb(223,206,255));
        }
    }
    static AlertDialog showDownload(AlertDialog.Builder builder) {
        AlertDialog d=show(builder);
        decorateDownload(d);
        return d;
    }
    static void showDownload(AlertDialog dialog) {
        show(dialog);
        decorateDownload(dialog);
    }

    private static boolean ownedBy(Context context,MainActivity owner) {
        for(int depth=0; context!=null && depth<12; depth++) {
            if(context==owner) return true;
            if(!(context instanceof ContextWrapper)) return false;
            Context next=((ContextWrapper)context).getBaseContext();
            if(next==context) return false;
            context=next;
        }
        return false;
    }
    static Dialog focused(MainActivity owner) {
        if(owner==null || owner.isFinishing() || owner.isDestroyed() || blocksRemote(owner)) return null;
        for(int i=dialogs.size()-1; i>=0; i--) {
            Dialog d=dialogs.get(i).get();
            if(d==null || !d.isShowing()) { dialogs.remove(i); continue; }
            Window w=d.getWindow();
            if(w==null || !ownedBy(d.getContext(),owner)) continue;
            View v=w.getDecorView();
            if(v!=null && v.hasWindowFocus() && v.isAttachedToWindow() && v.isShown()) return d;
        }
        return null;
    }
    static View target(MainActivity owner) {
        Dialog d=focused(owner);
        return d==null ? null : d.getWindow().getDecorView();
    }
    static boolean key(MainActivity owner,int code) {
        if(blocksRemote(owner))return true;
        Dialog d=focused(owner);
        if(d==null) return false;
        long down=SystemClock.uptimeMillis();
        d.dispatchKeyEvent(new KeyEvent(down,down,KeyEvent.ACTION_DOWN,code,0,0,-36,0,0,0x201));
        // Don't let an up event click through to another window if down closed it.
        if(focused(owner)==d) d.dispatchKeyEvent(new KeyEvent(down,SystemClock.uptimeMillis(),KeyEvent.ACTION_UP,code,0,0,-36,0,0,0x201));
        return true;
    }
    static boolean allowRemoteOp(String op) {
        if(op==null) return false;
        switch(op) {
            case "move": case "click": case "rightclick":
            case "down": case "up": case "center":
            case "scroll": case "key": case "hide":
                return true;
            default: return false;
        }
    }
}
