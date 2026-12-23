package com.kannova.app;

import android.app.Dialog;
import android.graphics.*;
import android.graphics.drawable.Drawable;
import android.media.AudioManager;
import android.os.SystemClock;
import android.view.*;
import android.widget.*;
import org.json.*;

/** UI thread receiver. The paired phone controls this activity, its ControlCenter,
 * and explicitly registered legacy app dialogs. Permission and pairing approval,
 * privacy exception confirmations and external system windows remain local. */
final class AirInput implements View.OnAttachStateChangeListener, ViewTreeObserver.OnWindowFocusChangeListener {
    static final int DEVICE = -36;
    private final MainActivity a;
    private final Runnable timeout = this::expire;
    private final Runnable frame = () -> flush(true);
    private final Runnable endHover = this::finishHover;
    private long hideAt, lastHover;
    private View hoverTarget;
    private void expire() {
        long left=hideAt-SystemClock.uptimeMillis();
        if (left>0) a.handler.postDelayed(timeout,left);
        else cancel();
    }
    private void finishHover() {
        View v=hoverTarget;
        hoverTarget=null;
        if(v!=null && v==host && drag==null && v==target()) hover(v,SystemClock.uptimeMillis());
    }
    private void hover(View v,long t) {
        lastHover=t;
        MotionEvent e=MotionEvent.obtain(t,t,MotionEvent.ACTION_HOVER_MOVE,localX(v),localY(v),0);
        e.setSource(InputDevice.SOURCE_MOUSE);
        try {v.dispatchGenericMotionEvent(e);} finally {e.recycle();}
    }
    private void stopHover() {
        if (hoverTarget!=null) { a.handler.removeCallbacks(endHover); hoverTarget=null; }
    }
    private final Cursor cursor = new Cursor();
    private View drag, pending, host, overlayHost;
    private boolean edgeHighlighted;
    private float pendingX, pendingY;
    private long start;
    boolean visible;

    AirInput(MainActivity activity) { a = activity; }

    /** A drawable cannot take focus or receive pointer events. Moving its bounds
     * invalidates only the old and new cursor areas, including on a large TV. */
    private static final class Cursor extends Drawable {
        final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        int color, radius, border; boolean halo;
        public void draw(Canvas c) {
            float x=getBounds().exactCenterX(), y=getBounds().exactCenterY();
            if(halo){paint.setColor(0x99c4a5ff);c.drawCircle(x,y,radius+border*4,paint);}
            paint.setColor(0xc0000000); c.drawCircle(x,y,radius+border,paint);
            paint.setColor(Color.WHITE); c.drawCircle(x,y,radius,paint);
            paint.setColor(color); c.drawCircle(x,y,radius*.57f,paint);
        }
        public void setAlpha(int alpha) {paint.setAlpha(alpha);}
        public void setColorFilter(ColorFilter filter) {paint.setColorFilter(filter);}
        @SuppressWarnings("deprecation") public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }
    private View target() {
        if(LegacyDialogs.blocksRemote(a))return null;
        View legacy = LegacyDialogs.target(a);
        if (legacy != null) return legacy;
        ControlCenter cc = a.activeControls;
        if (cc == null) return !a.inMenu && a.hasWindowFocus() ? a.activeView() : null;
        Dialog d = cc.dialog;
        if (d == null || !d.isShowing() || d.getWindow() == null) return null;
        View decor = d.getWindow().getDecorView();
        return decor.hasWindowFocus() ? decor : null;
    }
    public void onViewAttachedToWindow(View v) {}
    public void onViewDetachedFromWindow(View v) { if (host == v) cancel(); }
    public void onWindowFocusChanged(boolean focused) { if (!focused) cancel(); }
    private void removeOverlay() {
        if (host == null) return;
        View old = host;
        host = null;
        old.removeOnAttachStateChangeListener(this);
        if (old.getViewTreeObserver().isAlive())
            old.getViewTreeObserver().removeOnWindowFocusChangeListener(this);
        if(overlayHost!=null)overlayHost.getOverlay().remove(cursor);
        overlayHost=null;
        highlight(false);
    }
    private void highlight(boolean enabled) {
        if(edgeHighlighted==enabled)return;
        edgeHighlighted=enabled;
        if(a.edge!=null){
            a.edge.setHovered(enabled);
            // A high-contrast tint is visible regardless of website theme.
            // Restore the original text color/tint on exit by using state.
            a.edge.setPressed(enabled);
            a.edge.invalidate();
        }
    }
    void cancel() {
        if (pending!=null) pending.removeCallbacks(frame);
        pending = null;
        pendingX = pendingY = 0;
        a.handler.removeCallbacks(timeout);
        hideAt=lastHover=0;
        stopHover();
        View old = drag;
        drag = null;
        if (old != null && old.isAttachedToWindow()) touch(old,MotionEvent.ACTION_CANCEL);
        removeOverlay();
        visible = false;
    }
    // Retain the pointer's normalized position when the dialog or IME changes size.
    private float localX(View v) {return AirCoords.local(a.x,a.root.getWidth(),v.getWidth());}
    private float localY(View v) {return AirCoords.local(a.y,a.root.getHeight(),v.getHeight());}
    private void reveal(View v) {
        if (target()!=v || !v.isAttachedToWindow()) { cancel(); return; }
        if (host!=v) {
            removeOverlay();
            host=v;
            a.hidePointer();
            a.handler.removeCallbacks(a.hidePointer);
            if (a.web!=null) a.web.navigate("clear",0);
            v.addOnAttachStateChangeListener(this);
            v.getViewTreeObserver().addOnWindowFocusChangeListener(this);
            overlayHost=(v==a.activeView()&&!a.inMenu&&a.activeControls==null)?a.root:v;
            overlayHost.getOverlay().add(cursor);
        }
        visible=true;
        cursor.radius=Math.max(3,a.dp(a.cursorSize));
        cursor.border=Math.max(1,a.dp(2));
        cursor.color=a.cursorColor;
        highlight(overlayHost==a.root&&a.edge!=null&&a.overEdge());
        cursor.halo=edgeHighlighted;
        int x=Math.round(localX(overlayHost)), y=Math.round(localY(overlayHost)), r=cursor.radius+cursor.border*(cursor.halo?4:1)+1;
        cursor.setBounds(x-r,y-r,x+r,y+r);
        cursor.invalidateSelf();
        // Sender's configured hide interval is authoritative. This fallback
        // covers a dropped hide packet and never changes the input preference.
        if (hideAt==0) a.handler.postDelayed(timeout,10500L);
        hideAt=SystemClock.uptimeMillis()+10500L;
    }
    private void flush(boolean fromFrame) {
        View v=pending;
        if (v==null) return;
        pending=null;
        if (!fromFrame) v.removeCallbacks(frame);
        if (v!=target() || (drag!=null && drag!=v)) { cancel(); return; }
        a.x=InputPolicy.position(a.x,pendingX,a.root.getWidth());
        a.y=InputPolicy.position(a.y,pendingY,a.root.getHeight());
        pendingX=pendingY=0;
        if (drag!=null) touch(v,MotionEvent.ACTION_MOVE);
        else {
            long t=SystemClock.uptimeMillis();
            // Paint the cursor every frame. Coalesce costly browser hover dispatches,
            // including a final position when the pointer comes to rest.
            if (fromFrame && a.tv && a.activeControls==null && v==a.activeView()
                    && t-lastHover<33) {
                if (hoverTarget==null) {
                    hoverTarget=v;
                    a.handler.postDelayed(endHover,33-(t-lastHover));
                }
            } else { stopHover(); hover(v,t); }
        }
        reveal(v);
    }
    private void touch(View v,int action) {
        long t=SystemClock.uptimeMillis();
        if(action==MotionEvent.ACTION_DOWN) start=t;
        MotionEvent e=MotionEvent.obtain(start,t,action,localX(v),localY(v),0);
        e.setSource(InputDevice.SOURCE_TOUCHSCREEN);
        try {v.dispatchTouchEvent(e);} finally {e.recycle();}
    }
    private void rightClick(View v) {
        long t=SystemClock.uptimeMillis();
        MotionEvent.PointerProperties props=new MotionEvent.PointerProperties();
        props.id=0; props.toolType=MotionEvent.TOOL_TYPE_MOUSE;
        MotionEvent.PointerCoords coords=new MotionEvent.PointerCoords();
        coords.x=localX(v); coords.y=localY(v);
        for(int action=0; action<=1 && v==target(); action++) {
            MotionEvent e=MotionEvent.obtain(t,SystemClock.uptimeMillis(),action,1,
                new MotionEvent.PointerProperties[]{props},new MotionEvent.PointerCoords[]{coords},
                0,action==0?MotionEvent.BUTTON_SECONDARY:0,1f,1f,DEVICE,0,InputDevice.SOURCE_MOUSE,0);
            try {v.dispatchTouchEvent(e);} finally {e.recycle();}
        }
    }
    private void key(int code,ControlCenter cc) {
        if (!InputPolicy.key(code)) return;
        if (LegacyDialogs.key(a,code)) return;
        if (code==KeyEvent.KEYCODE_BACK) {a.onBackPressed();return;}
        long now=SystemClock.uptimeMillis();
        if (cc!=null && cc.dialog.getCurrentFocus()==null) cc.outer.requestFocusFromTouch();
        for (int i=0; i<=1; i++) {
            KeyEvent e=new KeyEvent(now,SystemClock.uptimeMillis(),i,code,0,0,DEVICE,0,0,InputDevice.SOURCE_DPAD);
            if (cc!=null) cc.dialog.dispatchKeyEvent(e); else a.dispatchKeyEvent(e);
        }
        if (cc!=null && cc==a.activeControls && code>=19 && code<=22) {
            View focused=cc.dialog.getCurrentFocus();
            if (focused!=null) focused.requestRectangleOnScreen(new Rect(0,0,focused.getWidth(),focused.getHeight()),false);
        }
    }
    private void text(String text,ControlCenter cc) {
        if (text.length()>4096) return;
        if (cc==null) {
            if (!a.web.insertText(text)) a.toast("Select a website text field first.");
            return;
        }
        View v=cc.dialog.getCurrentFocus();
        if (!(v instanceof EditText) || !v.isEnabled()) return;
        EditText edit=(EditText)v;
        int i=edit.getSelectionStart(),j=edit.getSelectionEnd();
        if(i>=0 && j>=0) edit.getText().replace(Math.min(i,j),Math.max(i,j),text);
        else edit.append(text);
    }
    /** Actual pointer-targeted mouse wheel event for native controls/dialogs.
     * Gecko's bridge separately handles iframe and scroll-container routing. */
    private boolean scrollNative(View v,float dx,float dy) {
        if(dx==0&&dy==0)return true;
        long t=SystemClock.uptimeMillis();
        MotionEvent.PointerProperties prop=new MotionEvent.PointerProperties();
        prop.id=0;prop.toolType=MotionEvent.TOOL_TYPE_MOUSE;
        MotionEvent.PointerCoords coord=new MotionEvent.PointerCoords();
        coord.x=localX(v);coord.y=localY(v);
        ViewConfiguration cfg=ViewConfiguration.get(a);
        coord.setAxisValue(MotionEvent.AXIS_HSCROLL,-dx*v.getWidth()/Math.max(1f,cfg.getScaledHorizontalScrollFactor()));
        coord.setAxisValue(MotionEvent.AXIS_VSCROLL,-dy*v.getHeight()/Math.max(1f,cfg.getScaledVerticalScrollFactor()));
        MotionEvent event=MotionEvent.obtain(t,t,MotionEvent.ACTION_SCROLL,1,
            new MotionEvent.PointerProperties[]{prop},new MotionEvent.PointerCoords[]{coord},
            0,0,1,1,DEVICE,0,InputDevice.SOURCE_MOUSE,0);
        try {return v.dispatchGenericMotionEvent(event);} finally {event.recycle();}
    }
    private void scrollWebsite(float dx,float dy) {
        if(a.web==null||a.nativeVideo!=null||a.fullscreen!=null)return;
        float nx=localX(a.root)/Math.max(1,a.root.getWidth());
        float ny=localY(a.root)/Math.max(1,a.root.getHeight());
        if(!a.web.panelScroll(dx,dy,nx,ny)) {
            a.web.scrollByPage(Math.round(a.root.getWidth()*dx),Math.round(a.root.getHeight()*dy));
        }
    }
    void accept(String json) {
        if (json==null || json.length()>8192) return;
        try {
            JSONObject msg=new JSONObject(json);
            String op=msg.optString("op");
            if (op.equals("hide")) {cancel();return;}
            View v=target();
            if (v==null) {cancel();return;}
            if ((host!=null && host!=v) || (pending!=null && pending!=v) || (drag!=null && drag!=v)) cancel();
            if (!op.equals("move")) {
                flush(false);
                if (hoverTarget!=null) { a.handler.removeCallbacks(endHover); finishHover(); }
                if (v!=target()) return;
            }
            ControlCenter cc=a.activeControls;
            boolean legacy=LegacyDialogs.focused(a)!=null;
            if(legacy&&!LegacyDialogs.allowRemoteOp(op))return;
            boolean webOnly=!legacy&&cc==null&&!a.inMenu&&a.hasWindowFocus();
            switch (op) {
                case "menu":
                    cancel();
                    if (cc==null) a.master();
                    else {
                        boolean main="main".equals(cc.kind);
                        cc.closeAll();
                        if (!main) a.master();
                    }
                    return;
                case "key":
                    AirUi39a.remoteTyping(a);
                    cancel();
                    key(msg.optInt("code",-1),cc);
                    return;
                case "text":
                    AirUi39a.remoteTyping(a); text(msg.getString("text"),cc);return;
                case "url": case "urlField":
                    cancel(); AirUi39a.remoteTyping(a);
                    AirUi39a.stageUrl(a,msg.getString("url")); return;
                case "reload":
                    if (webOnly && a.web!=null && a.nativeVideo==null) { cancel(); a.web.reload(); }
                    return;
                case "home":
                    String url=a.home.isEmpty()?"https://www.amazon.ca/":a.home;
                    if (url!=null) { cancel(); if (cc!=null) cc.closeAll(); a.open(url); }
                    return;
                case "volume":
                    AudioManager am=a.getSystemService(AudioManager.class);
                    if (am!=null) am.adjustStreamVolume(AudioManager.STREAM_MUSIC,msg.getInt("amount")>0?1:-1,AudioManager.FLAG_SHOW_UI);
                    return;
                case "scroll":
                    float dy=InputPolicy.fraction(msg.optDouble("amount",0),.15f);
                    float sx=InputPolicy.fraction(msg.optDouble("horizontal",0),.15f);
                    if(legacy||cc!=null) {
                        if(!scrollNative(v,sx,dy)&&!legacy&&cc!=null&&cc.scroll!=null&&dy!=0)
                            cc.scroll.smoothScrollBy(0,Math.round(cc.scroll.getHeight()*dy));
                    } else if(webOnly)scrollWebsite(sx,dy);
                    return;
                case "top":
                case "bottom":
                    if(legacy)return;
                    if(cc!=null && cc.scroll!=null){
                        cc.scroll.fullScroll(op.equals("top")?View.FOCUS_UP:View.FOCUS_DOWN);
                    }else if(webOnly&&a.web!=null&&a.nativeVideo==null&&a.fullscreen==null){
                        a.web.panelBoundary(op,localX(a.root)/Math.max(1,a.root.getWidth()),
                            localY(a.root)/Math.max(1,a.root.getHeight()),json);
                    }
                    return;
                case "rewind":
                case "forward":
                    if(webOnly){cancel();a.videoAction(op);}
                    return;
                case "fullscreen":
                    if(webOnly) {
                        cancel();
                        if(a.nativeVideo!=null)a.toast("The native player is already fullscreen.");
                        else if(a.fullscreen!=null)a.exitWebFullscreen();
                        else a.videoAction("fullscreen");
                    }
                    return;
                case "playpause":
                    if(webOnly){cancel();key(KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE,null);}
                    return;
                case "zoomIn":
                case "zoomOut":
                    if(webOnly&&a.web!=null&&a.fullscreen==null&&a.nativeVideo==null) {
                        if(op.equals("zoomIn"))a.web.zoomIn();else a.web.zoomOut();
                    }
                    return;
                case "historyBack":
                    if(webOnly&&a.web!=null&&a.fullscreen==null&&a.nativeVideo==null&&a.web.canGoBack()){
                        cancel();a.web.goBack();
                    }
                    return;
                case "historyForward":
                    if(webOnly&&a.web!=null&&a.fullscreen==null&&a.nativeVideo==null&&a.web.canGoForward()){
                        cancel();a.web.goForward();
                    }
                    return;
                case "menuOpen":
                    if(!legacy) {
                        cancel();
                        if(cc==null)a.master();
                        else if(!"main".equals(cc.kind)){cc.closeAll();a.master();}
                    }
                    return;
                case "panelDismiss":
                    if(!legacy&&cc!=null){cancel();cc.closeAll();}
                    return;
                case "tabs":
                    if(webOnly){cancel();a.tabsMenu();}
                    return;
            }
            // An explicitly disabled pointer stays disabled. The phone's D-pad
            // and dedicated menu button remain usable in every input mode.
            if (a.mode>=3) {cancel();return;}
            switch(op) {
                case "move":
                    float dx=InputPolicy.fraction(msg.getDouble("x"),1);
                    float dy=InputPolicy.fraction(msg.getDouble("y"),1);
                    pendingX+=dx; pendingY+=dy;
                    if (pending==null) {pending=v;v.postOnAnimation(frame);}
                    return;
                case "center":
                    cancel();
                    a.x=a.root.getWidth()/2f; a.y=a.root.getHeight()/2f;
                    break;
                case "down":
                    AirUi39a.remoteTyping(a);
                    if (drag==null) {drag=v;touch(v,MotionEvent.ACTION_DOWN);}
                    break;
                case "up":
                    if (drag==null) return;
                    drag=null;
                    touch(v,MotionEvent.ACTION_UP);
                    break;
                case "click":
                    AirUi39a.remoteTyping(a);
                    if (drag!=null) return;
                    if (cc==null && !legacy && a.overEdge()) {cancel();a.master();return;}
                    touch(v,MotionEvent.ACTION_DOWN);
                    if (target()==v) touch(v,MotionEvent.ACTION_UP);
                    else if (v.isAttachedToWindow()) touch(v,MotionEvent.ACTION_CANCEL);
                    break;
                case "rightclick":
                    AirUi39a.remoteTyping(a);
                    if (drag==null) rightClick(v);
                    break;
                default:return;
            }
            reveal(v);
        } catch (JSONException|SecurityException ignored) {cancel();}
    }
}
