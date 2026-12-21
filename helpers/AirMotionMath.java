package com.kannova.app;

/** Allocates nothing per sample. Pose and filter thresholds are in radians.
 * Normalized output uses positive coordinates for right and down. */
final class AirMotionMath {
    static final float DEFAULT_X=1.3974581f, DEFAULT_Y=2.2036839f;
    float gainX=DEFAULT_X, gainY=DEFAULT_Y, sensitivity=1f;
    boolean stabilize=true;
    float dx,dy;

    private float yaw,pitch,vx,vy,pathSpeed,confidence,tailX,tailY,travelX,travelY;
    private long last,lastMove;
    private boolean moving;

    static float clamp(float x,float lo,float hi) {
        return Math.max(lo,Math.min(hi,x));
    }

    static float wrap(float radians) {
        if (radians>Math.PI) return (float)(radians-2*Math.PI);
        if (radians<-Math.PI) return (float)(radians+2*Math.PI);
        return radians;
    }

    static boolean pose(float[] r,float[] out) {
        if (!(Math.abs(r[6])<.93f)) return false;
        float x=(float)Math.atan2(-r[3],r[0]), y=(float)-Math.atan2(r[7],r[8]);
        if (!Float.isFinite(x)||!Float.isFinite(y)) return false;
        out[0]=x;
        out[1]=y;
        return true;
    }

    void reset() {
        dx=dy=vx=vy=pathSpeed=confidence=tailX=tailY=travelX=travelY=0;
        last=lastMove=0;
        moving=false;
    }

    boolean sample(long nanos,float newYaw,float newPitch) {
        dx=dy=0;
        if (nanos<=0 || !Float.isFinite(newYaw) || !Float.isFinite(newPitch)) {
            reset();
            return false;
        }
        if (nanos<=last) return false;
        float x=wrap(newYaw-yaw), y=wrap(newPitch-pitch);
        long elapsed=nanos-last;
        yaw=newYaw;
        pitch=newPitch;
        if (last==0 || elapsed>150_000_000L || Math.abs(x)>.4f || Math.abs(y)>.4f) {
            reset();
            last=nanos;
            return false;
        }
        last=nanos;
        float dt=elapsed*1e-9f;

        // Average signed angular velocity so alternating tremor cancels and
        // intentional movement opens the bandwidth within the first sweep.
        float vAlpha=dt/(.064f+dt);
        vx+=(x/dt-vx)*vAlpha;
        vy+=(y/dt-vy)*vAlpha;
        float speed2=vx*vx+vy*vy;
        pathSpeed+=((float)Math.sqrt(x*x+y*y)/dt-pathSpeed)*vAlpha;
        float coherence=clamp(speed2/(pathSpeed*pathSpeed+.00002f),0f,1f);
        float raw=clamp((coherence-.2f)*1.5f + speed2*2f,0f,1f);
        confidence+=(raw-confidence)*dt/(.06f+dt);
        float control=clamp(confidence+speed2*8f,0f,1f);
        float quiet=1f/(1f+speed2*(5f+control*155f));
        float tau=stabilize ? .004f+(.070f-.042f*control)*quiet : .002f;
        float ax=dt/(dt+tau+(stabilize ? .038f/(1+vx*vx*150f) : 0));
        float ay=dt/(dt+tau+(stabilize ? .038f/(1+vy*vy*150f) : 0));
        tailX+=x;
        tailY+=y;
        float fx=tailX*ax,fy=tailY*ay;
        tailX-=fx;
        tailY-=fy;

        // Let the stationary reference follow slow sensor drift. Use a larger
        // breakaway threshold from rest than while making small corrections.
        if (nanos-lastMove>115_000_000L) moving=false;
        if (!moving) {
            float keep=.42f/(.42f+dt);
            travelX*=keep;
            travelY*=keep;
        }
        travelX+=fx;
        travelY+=fy;
        float r2=travelX*travelX+travelY*travelY;
        float band=stabilize ? (moving?.00375f-.00345f*control:.0049f-.00345f*control)*quiet : (moving?.00012f:.00046f);
        float gate=band+.00010f;
        if (r2<=gate*gate) return false;
        // Only pass the part outside the dead zone. Crossing its boundary
        // cannot replay all the accumulated tremor as a single jump.
        float pass=1f-band/(float)Math.sqrt(r2);
        float stepX=travelX*pass, stepY=travelY*pass;
        travelX-=stepX;
        travelY-=stepY;
        moving=true;
        lastMove=nanos;
        dx=clamp(stepX*gainX*sensitivity,-.28f,.28f);
        dy=clamp(stepY*gainY*sensitivity,-.28f,.28f);
        return true;
    }

    /** Center, top left, top right, bottom right and bottom left. */
    static float[] calibration(float[][] p) {
        float width=0,height=0;
        for(int i=1;i<5;i++){
            float x=wrap(p[i][0]-p[0][0])*((i==1||i==4)?-1:1);
            float y=wrap(p[i][1]-p[0][1])*(i<=2?-1:1);
            if (!(x>=.05f && x<=1.1f && y>=.035f && y<=.9f)) return null;
            width+=x; height+=y;
        }
        return new float[]{clamp(2/width,.55f,5f),clamp(2/height,.75f,8f)};
    }

    /** Smooth sensor noise across a short stationary interval during setup.
     * A tap jolt in the final 65 ms is excluded. Never retain sensor history
     * outside calibration. */
    static final class Capture {
        private final float[] xs=new float[64],ys=new float[64];
        private final long[] times=new long[64];
        private int size,index;
        void clear() {size=index=0;}
        void add(long nanos,float x,float y) {
            xs[index]=x;ys[index]=y;times[index]=nanos;
            index=(index+1)%times.length;
            size=Math.min(size+1,times.length);
        }
        boolean read(long now,float[] out) {
            int count=0;
            float ax=0,ay=0,x=0,y=0;
            long first=0,last=0;
            for (int i=0;i<size;i++) {
                int j=(index+times.length-1-i)%times.length;
                long age=now-times[j];
                if (age<65_000_000L) continue;
                if (age>285_000_000L) break;
                if (count==0) {
                    ax=xs[j];ay=ys[j];last=times[j];
                }
                float ux=wrap(xs[j]-ax), uy=wrap(ys[j]-ay);
                if (ux*ux+uy*uy>.000225f) return false;
                x+=ux;y+=uy;count++;first=times[j];
            }
            if (count<3 || last-first<75_000_000L || now-last>170_000_000L) return false;
            out[0]=wrap(ax+x/count);
            out[1]=wrap(ay+y/count);
            return Float.isFinite(out[0]) && Float.isFinite(out[1]);
        }
    }
}
