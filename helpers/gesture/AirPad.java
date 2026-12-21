package com.kannova.app;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.GradientDrawable;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;

/** Compact responsive phone touchpad; no allocations inside the touch hot path.
 * Coalesces motion to animation frames; sends discrete commands in order. */
final class AirPad extends View implements AirGesture.Sink {
    interface Listener {
        void onClick();
        void onContextClick();
        void onDrag(boolean down);
        void onMove(float dx,float dy);
        void onScroll(float amount);
    }
    private final Listener listener;
    private final AirGesture gesture;
    private final float scale;
    private final Paint pen=new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Runnable frame=this::flush;
    private final Runnable hold=this::hold;
    private float pendingX,pendingY,pendingH,pendingV;
    private boolean scheduled;
    AirPad(Context context,Listener listener){
        super(context);
        this.listener=listener;
        scale=getResources().getDisplayMetrics().density;
        gesture=new AirGesture(this,ViewConfiguration.get(context).getScaledTouchSlop());
        GradientDrawable bg=new GradientDrawable();
        bg.setColor(0xff211836); bg.setStroke(Math.max(1,Math.round(scale)),0xff51406c);
        bg.setCornerRadius(18*scale);setBackground(bg);
        setClickable(true);setFocusable(true);setLongClickable(true);
        setContentDescription(bluetooth()?"Touchpad. Tap to click, hold to drag, two-finger scroll or right click.":
            "Touchpad. Tap to click; hold to drag; two fingers to scroll, tap for right click, pinch to zoom. Three fingers swipe sideways for history, up for Main Control, down to dismiss; tap to play or pause. Four fingers tap for fullscreen, swipe up for tabs and history.");
        pen.setTextAlign(Paint.Align.CENTER);
    }
    private boolean bluetooth(){return listener instanceof AirControl&&((AirControl)listener).hid();}
    private void hold(){gesture.hold();invalidate();}
    private void queue(){if(!scheduled){scheduled=true;postOnAnimation(frame);}postInvalidateOnAnimation();}
    public void move(float x,float y){
        pendingX+=x/Math.max(200*scale,getWidth()*.9f);
        pendingY+=y/Math.max(160*scale,getHeight()*.9f);queue();
    }
    public void scroll(float x,float y){
        pendingH+=x/Math.max(320*scale,getWidth());
        pendingV+=y/Math.max(320*scale,getHeight());queue();
    }
    public void flush(){
        if(scheduled)removeCallbacks(frame);
        scheduled=false;
        float x=pendingX,y=pendingY,h=pendingH,v=pendingV;
        pendingX=pendingY=pendingH=pendingV=0;
        if(x!=0||y!=0)listener.onMove(x,y);
        if(h!=0||v!=0) {
            if(listener instanceof AirControl&&!bluetooth())((AirControl)listener).onScrollXY(h,v);
            else if(v!=0)listener.onScroll(v);
        }
    }
    public void drag(boolean down){listener.onDrag(down);}
    public void action(String action){
        if("click".equals(action)){performClick();return;}
        if("rightclick".equals(action)){performLongClick();return;}
        if(listener instanceof AirControl&&!bluetooth())((AirControl)listener).op(action);
    }
    @Override public boolean performClick(){super.performClick();listener.onClick();return true;}
    @Override public boolean performLongClick(){listener.onContextClick();return true;}
    void cancel(){
        removeCallbacks(frame); removeCallbacks(hold);
        scheduled=false;pendingX=pendingY=pendingH=pendingV=0;
        gesture.cancel();
        if(getParent()!=null)getParent().requestDisallowInterceptTouchEvent(false);invalidate();
    }
    @Override protected void onDetachedFromWindow(){cancel();super.onDetachedFromWindow();}
    @Override public boolean onTouchEvent(MotionEvent e){
        int action=e.getActionMasked(),count=e.getPointerCount();
        if(action==MotionEvent.ACTION_CANCEL){cancel();return true;}
        if(action==MotionEvent.ACTION_DOWN){
            cancel();gesture.begin(e.getX(),e.getY(),e.getEventTime(),Math.min(getWidth(),getHeight()));
            if(getParent()!=null)getParent().requestDisallowInterceptTouchEvent(true);
            postDelayed(hold,ViewConfiguration.getLongPressTimeout());invalidate();return true;
        }
        if(!gesture.active()){if(action==MotionEvent.ACTION_UP&&getParent()!=null)getParent().requestDisallowInterceptTouchEvent(false);return true;}
        float x=0,y=0;
        for(int i=0;i<count;i++){x+=e.getX(i);y+=e.getY(i);}x/=count;y/=count;
        float span=0;
        if(count==2)span=(float)Math.hypot(e.getX(0)-e.getX(1),e.getY(0)-e.getY(1));
        switch(action){
            case MotionEvent.ACTION_POINTER_DOWN:
                removeCallbacks(hold);gesture.add(count,x,y,span,e.getEventTime());break;
            case MotionEvent.ACTION_MOVE:
                gesture.update(count,x,y,span);if(!gesture.holdPending())removeCallbacks(hold);
                break;
            case MotionEvent.ACTION_POINTER_UP:
            case MotionEvent.ACTION_UP:
                removeCallbacks(hold);gesture.end(count,x,y,span,e.getEventTime());
                if(action==MotionEvent.ACTION_UP&&getParent()!=null)getParent().requestDisallowInterceptTouchEvent(false);
                break;
            default: return super.onTouchEvent(e);
        }
        postInvalidateOnAnimation();return true;
    }
    @Override protected void onDraw(Canvas c){
        super.onDraw(c);
        float w=getWidth(),h=getHeight();
        if(isFocused()){pen.setStyle(Paint.Style.STROKE);pen.setStrokeWidth(2*scale);pen.setColor(0xffcbb6ff);
            c.drawRoundRect(scale,scale,w-scale,h-scale,17*scale,17*scale,pen);}
        pen.setStyle(Paint.Style.FILL);
        if(gesture.active()){
            pen.setColor(0x30cbb6ff);c.drawCircle(gesture.x(),gesture.y(),20*scale,pen);
            pen.setColor(0xffcbb6ff);c.drawCircle(gesture.x(),gesture.y(),(gesture.dragging()?7:4)*scale,pen);
        }
        pen.setColor(0xfff1e8ff);pen.setTextSize(Math.min(16*scale,w/17));
        c.drawText("Touchpad",w/2,Math.min(h*.28f,26*scale),pen);
        if(!gesture.active()&&h>62*scale){
            pen.setColor(0xffcab8e5);pen.setTextSize(Math.min(11*scale,w/33));
            c.drawText("Tap • Hold + drag • 2-finger scroll",w/2,h*.52f,pen);
            if(!bluetooth()&&h>92*scale)c.drawText("Pinch zoom • 3-finger swipe • 4-finger tap",w/2,h*.74f,pen);
        }
    }
}
