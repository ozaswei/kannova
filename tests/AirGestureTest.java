package com.kannova.app;
import java.util.*;
public final class AirGestureTest {
    static final class Sink implements AirGesture.Sink {
        final List<String> ops=new ArrayList<>();
        float mx,my,sx,sy;
        public void move(float x,float y){mx+=x;my+=y;}
        public void scroll(float x,float y){sx+=x;sy+=y;}
        public void drag(boolean b){ops.add(b?"down":"up");}
        public void action(String a){ops.add(a);}
        public void flush(){}
    }
    static Sink s;
    static AirGesture g;
    static int passes;
    static void start(){s=new Sink();g=new AirGesture(s,8);g.begin(100,100,0,300);}
    static void check(boolean b,String name){if(!b)throw new AssertionError(name+" "+s.ops);passes++;System.out.println("PASS "+name);}
    static void action(String expected){check(s.ops.equals(Arrays.asList(expected)),expected);}
    public static void main(String[] args) {
        start();g.end(1,100,100,60,100); action("click");
        start();g.end(1,100,100,0,100);g.begin(100,100,180,300);g.end(1,100,100,0,230);
        check(s.ops.equals(Arrays.asList("click","click")),"double tap retains both clicks");
        start();g.update(1,106,100,0);check(s.mx==0&&g.holdPending(),"tiny jitter keeps hold pending");
        g.update(1,110,100,0);g.update(1,120,90,0);g.end(1,120,90,0,200);
        check(s.mx==20&&s.my==-10&&s.ops.isEmpty(),"pointer moves all accumulated displacement no click");
        start();g.hold();g.update(1,125,110,0);g.end(1,125,110,0,700);
        check(s.ops.equals(Arrays.asList("down","up"))&&s.mx==25,"long press drag ordered");
        start();g.hold();g.cancel();g.cancel();check(s.ops.equals(Arrays.asList("down","up")),"cancel releases drag exactly once");
        start();g.add(2,120,120,80,30);g.end(2,120,120,80,120);action("rightclick");
        start();g.add(2,120,120,80,30);g.update(2,145,160,83);g.update(2,155,170,85);g.end(2,155,170,85,180);
        check(s.sx==-35&&s.sy==-50&&s.ops.isEmpty(),"two-axis scroll locks, natural direction, no tap");
        start();g.add(2,120,120,80,30);g.update(2,121,119,98);g.update(2,121,119,104);g.update(2,122,119,118);g.end(2,122,119,117,220);
        check(s.ops.equals(Arrays.asList("zoomIn","zoomIn"))&&s.sx==0&&s.sy==0,"pinch zoom discrete hysteresis");
        start();g.add(2,120,120,100,30);g.update(2,120,120,75);g.end(2,120,120,75,100); action("zoomOut");
        start();g.add(2,120,120,80,35);g.add(3,130,120,0,50);g.end(3,185,120,0,250);action("historyBack");
        start();g.add(3,100,100,0,50);g.end(3,30,100,0,250);action("historyForward");
        start();g.add(3,100,100,0,50);g.end(3,100,25,0,250);action("menuOpen");
        start();g.add(3,100,100,0,50);g.end(3,100,175,0,250);action("panelDismiss");
        start();g.add(3,100,100,0,50);g.end(3,100,100,0,250);action("playpause");
        start();g.add(4,100,100,0,50);g.end(4,100,100,0,250);action("fullscreen");
        start();g.add(4,100,100,0,50);g.end(4,100,15,0,250);action("tabs");
        start();g.add(3,100,100,0,50);g.end(3,150,150,0,250);
        check(s.ops.isEmpty(),"diagonal swipe ignored");
        start();g.add(2,100,100,80,50);g.update(2,100,150,80);g.add(3,100,150,0,140);g.end(3,100,20,0,250);
        check(s.ops.isEmpty()&&s.sy==-50,"adding a finger during scroll never changes gesture");
        start();g.add(5,100,100,0,50);g.end(5,100,100,0,80);check(s.ops.isEmpty(),"unsupported contact count ignored");
        start();g.add(3,100,100,0,50);g.end(3,100,100,0,80);g.end(1,100,100,0,120);check(s.ops.equals(Arrays.asList("playpause")),"remaining touch releases never duplicate action");
        start();g.update(1,Float.NaN,100,0);g.cancel();check(s.ops.isEmpty()&&s.mx==0,"nonfinite input suppressed");
        System.out.println(passes+" gesture tests passed");
    }
}
