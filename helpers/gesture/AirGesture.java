package com.kannova.app;

/** Pure, allocation-free gesture classifier. One action family per contact sequence.
 * Coordinates are contact centroids in physical pixels; the Android wrapper handles
 * frames, normalization, pointer-count changes and transport. */
final class AirGesture {
    interface Sink {
        void move(float dx,float dy);
        void scroll(float dx,float dy);
        void drag(boolean down);
        void action(String op);
        void flush();
    }
    private static final int PENDING=0, POINTER=1, SCROLL=2, PINCH=3, DRAG=4, IGNORE=5;
    private final Sink sink;
    private final float slop;
    private int count=0, mode=PENDING;
    private boolean tapAllowed, active;
    private float startX,startY,lastX,lastY,span0,zoomAnchor,swipeThreshold;
    private long began;
    AirGesture(Sink sink,float slop) {this.sink=sink; this.slop=Math.max(1,slop);}
    boolean active(){return active;}
    boolean dragging(){return mode==DRAG;}
    boolean holdPending(){return active&&count==1&&mode==PENDING;}
    int fingers(){return count;}
    float x(){return lastX;}
    float y(){return lastY;}
    void begin(float x,float y,long time,float shortSide){
        cancel();
        active=true; count=1; mode=PENDING; tapAllowed=true; began=time;
        startX=lastX=x; startY=lastY=y; span0=zoomAnchor=0;
        swipeThreshold=Math.max(slop*4,shortSide*.12f);
    }
    void add(int n,float x,float y,float span,long time) {
        if(!active || n<=count || mode==IGNORE) return;
        sink.flush();
        if(mode==DRAG){sink.drag(false);mode=IGNORE;tapAllowed=false;return;}
        // A new finger arriving after any other gesture committed cannot turn
        // it into a tap, pinch or accidental navigation command.
        if(mode!=PENDING){mode=IGNORE;tapAllowed=false;return;}
        if(n>4){mode=IGNORE;tapAllowed=false;return;}
        if(time-began>300) tapAllowed=false;
        count=n;
        startX=lastX=x;startY=lastY=y;span0=zoomAnchor=Math.max(slop,span);
    }
    void hold() {
        if(active&&count==1&&mode==PENDING) {
            mode=DRAG;tapAllowed=false;sink.flush();sink.drag(true);
        }
    }
    private static boolean finite(float f){return Float.isFinite(f);}
    void update(int n,float x,float y,float span) {
        if(!active||mode==IGNORE||n!=count||!finite(x)||!finite(y)||!finite(span))return;
        float tx=x-startX,ty=y-startY,translation=(float)Math.hypot(tx,ty);
        float dx=x-lastX,dy=y-lastY;
        if(count==1) {
            if(mode==PENDING&&translation<slop)return;
            if(mode==PENDING){mode=POINTER;tapAllowed=false;}
            sink.move(dx,dy);
        } else if(count==2) {
            float pinchDelta=Math.abs(span-span0);
            if(mode==PENDING) {
                // Strong scale changes beat translation; slight nonparallel
                // finger jitter does not hijack an ordinary scroll.
                if(pinchDelta>=Math.max(slop*2,span0*.14f)&&pinchDelta>translation*1.35f) {
                    mode=PINCH;tapAllowed=false;
                } else if(translation>=slop*1.1f&&translation>pinchDelta*.70f) {
                    mode=SCROLL;tapAllowed=false;
                } else return;
            }
            if(mode==SCROLL) sink.scroll(-dx,-dy);
            else if(mode==PINCH) {
                // A discrete zoom step with multiplicative hysteresis avoids
                // dozens of zoom RPCs for tiny fluctuations.
                if(span>zoomAnchor*1.17f){sink.flush();sink.action("zoomIn");zoomAnchor=span;}
                else if(span>slop&&span<zoomAnchor/1.17f){sink.flush();sink.action("zoomOut");zoomAnchor=span;}
            }
        } else if(translation>=slop) tapAllowed=false;
        lastX=x;lastY=y;
    }
    void end(int n,float x,float y,float span,long time) {
        if(!active)return;
        update(n,x,y,span);
        sink.flush();
        if(mode==DRAG)sink.drag(false);
        else if(mode==PENDING) {
            long elapsed=time-began;
            float dx=x-startX,dy=y-startY,ax=Math.abs(dx),ay=Math.abs(dy);
            if((count==3||count==4)&&elapsed<=1200&&Math.max(ax,ay)>=swipeThreshold) {
                if(count==3) {
                    if(ax>ay*1.3f)sink.action(dx>0?"historyBack":"historyForward");
                    else if(ay>ax*1.3f)sink.action(dy<0?"menuOpen":"panelDismiss");
                } else if(ay>ax*1.3f&&dy<0)sink.action("tabs");
            } else if(tapAllowed&&ax<slop&&ay<slop&&elapsed<=500) {
                if(count==1)sink.action("click");
                else if(count==2)sink.action("rightclick");
                else if(count==3)sink.action("playpause");
                else if(count==4)sink.action("fullscreen");
            }
        }
        active=false;count=0;mode=PENDING;tapAllowed=false;
    }
    void cancel() {
        if(active&&mode==DRAG)sink.drag(false);
        active=false;count=0;mode=PENDING;tapAllowed=false;
    }
}
