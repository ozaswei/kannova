package com.kannova.app;

import java.util.Random;

/** Standalone synthetic sensor traces. No wall-clock, network or hardware assumptions. */
public final class AirMotionMathTest {
    static int checks;
    static void check(boolean ok,String msg) {
        ++checks;
        if (!ok) throw new AssertionError(msg);
    }
    static long ns(int index,int hz) {
        return 1+index*1_000_000_000L/hz;
    }
    static void still(int hz) {
        AirMotionMath m=new AirMotionMath();
        Random noise=new Random(2);
        // Two oscillating axes at 8 and 9 Hz with additional Gaussian noise and
        // a constant bias of 0.0007 rad/s. Idle must be reachable in this trace.
        int commands=0;
        for (int i=0;i<=hz*60;i++) {
            double t=(double)i/hz;
            float x=.004f*(float)(Math.sin(2*Math.PI*8*t)+.12*noise.nextGaussian())+.0007f*(float)t;
            float y=.004f*(float)(Math.sin(2*Math.PI*9*t+.3)+.12*noise.nextGaussian());
            if(m.sample(ns(i,hz),x,y)) commands++;
        }
        check(commands==0,"stationary tremor at "+hz+" Hz generated "+commands+" moves");
        m.reset();
        for(int i=0;i<=hz*60;i++) {
            check(!m.sample(ns(i,hz),.001f*i/hz,-.001f*i/hz),"steady drift must decay");
        }
    }
    static void sweep(int hz,float speed) {
        AirMotionMath m=new AirMotionMath();
        float total=0;int start=-1,count=0;
        for(int i=0;i<=hz*2;i++) {
            if (m.sample(ns(i,hz),Math.min(i,hz)*speed/hz,0f)) {
                if(start<0) start=i;
                if(i<=hz) count++;
                check(m.dx>0 && m.dy==0,"monotonic sweep");
                total+=m.dx;
            }
        }
        check(Math.abs(total/m.gainX-speed)<.0016f,"preserve total movement at "+hz+" Hz");
        if(speed>=.5f) {
            check(start>0 && ns(start,hz)<40_000_000L,"first fast output before 40ms");
            check(count>=hz*.90f,"sustained delivery on a clean sweep");
        }
    }
    static void shakySweep(int hz) {
        AirMotionMath m=new AirMotionMath();
        Random noise=new Random(2);
        float traveled=0,yPeak=0,yPos=0;
        int sweepTicks=0;
        for(int i=0;i<=hz*4;i++) {
            double t=(double)i/hz;
            float x=.003f*(float)(Math.sin(2*Math.PI*8*t)+.12*noise.nextGaussian())
                +.5f*(float)Math.max(0,Math.min(1,t-1));
            float y=.003f*(float)(Math.sin(2*Math.PI*9*t+.3)+.12*noise.nextGaussian());
            if(m.sample(ns(i,hz),x,y)){
                if(t>=1.1 && t<2) {
                    check(m.dx>=0,"no reverse steps during a shaky sweep");
                    ++sweepTicks;
                }
                check(t<3,"rest after movement");
                traveled+=m.dx;
                yPos+=m.dy;
                yPeak=Math.max(yPeak,Math.abs(yPos));
            }
        }
        check(Math.abs(traveled/m.gainX-.5f)<.009f,"shaky sweep endpoint");
        check(yPeak<.007f,"lateral tremor bounded");
        check(sweepTicks>=hz*.75f,"steady cadence under tremor");
    }
    static void capture(int hz) {
        AirMotionMath.Capture capture=new AirMotionMath.Capture();
        float[] p=new float[2];
        long now=ns(hz,hz);
        check(!capture.read(now,p),"empty sample");
        for(int i=0;i<=hz;i++) {
            float x=AirMotionMath.wrap((float)Math.PI + .001f*(i%2==0?1:-1));
            float y=(i>hz*.95f) ? .4f : .1f;
            capture.add(ns(i,hz),x,y);
        }
        check(capture.read(now,p),"capture stable aiming");
        check(Math.abs(Math.abs(p[0])-Math.PI)<.0004f && Math.abs(p[1]-.1f)<.0001f,"wrap and reject final tap jolt");
        check(!capture.read(now+500_000_000L,p),"reject stale capture");
        capture.clear();
        for(int i=0;i<=hz;i++) capture.add(ns(i,hz),.4f*i/hz,0);
        check(!capture.read(now,p),"reject moving target");
    }
    public static void main(String[] args) {
        for (int hz:new int[]{30,60,90,120,200}) {
            still(hz);
            for(float speed:new float[]{.03f,.1f,.5f,1f}) sweep(hz,speed);
            shakySweep(hz);
            capture(hz);
        }
        AirMotionMath m=new AirMotionMath();
        check(!m.sample(1,3.12f,0),"anchor");
        check(m.sample(16_666_667L,-3.12f,0) && m.dx>0,"wrapped heading");
        check(!m.sample(16_666_667L,-3f,0),"duplicate");
        check(!m.sample(216_666_667L,-3f,0),"stale sample");
        check(!m.sample(224_666_667L,1,0),"abrupt angle jump");
        check(!m.sample(240_666_667L,Float.NaN,0),"invalid sample");
        check(!m.sample(260_666_667L,1,0),"re-anchor");
        m.reset();
        check(!m.sample(1,0,0),"recenter suppresses old movement");
        float[][] targets={{3,0},{2.6f,-.25f},{-2.8831853f,-.25f},{-2.8831853f,.25f},{2.6f,.25f}};
        float[] gains=AirMotionMath.calibration(targets);
        check(gains!=null && Math.abs(gains[0]-1.25f)<.001f && Math.abs(gains[1]-2)<.001f,"calibrate");
        targets[4][1]=Float.NaN;
        check(AirMotionMath.calibration(targets)==null,"bad corner");
        System.out.println("PASS "+checks+" synthetic motion assertions");
    }
}
