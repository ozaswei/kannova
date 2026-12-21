package com.kannova.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Display;
import android.view.Surface;
import android.widget.Toast;

/** Foreground-only motion control. Pausing input leaves the connection intact. */
final class AirMotion implements SensorEventListener {
    interface Listener {
        void onMotion(boolean enabled);
        void onMove(float dx,float dy);
    }
    private final Activity activity;
    private final Listener listener;
    private final SensorManager manager;
    private final Sensor sensor;
    private final Display display;
    private final SharedPreferences prefs;
    private final Handler ui=new Handler(Looper.getMainLooper());
    private final AirMotionMath math=new AirMotionMath();
    private final float[] input=new float[9], screen=new float[9], pose=new float[2];
    private static final int[] X={SensorManager.AXIS_X,SensorManager.AXIS_Y,
            SensorManager.AXIS_MINUS_X,SensorManager.AXIS_MINUS_Y};
    private static final int[] Y={SensorManager.AXIS_Y,SensorManager.AXIS_MINUS_X,
            SensorManager.AXIS_MINUS_Y,SensorManager.AXIS_X};
    private boolean active;
    private int rotation=-1;
    private long lastIntent, previousFrame, ignoreUntilNanos, timeout=30000;
    private float pendingX,pendingY,intentX,intentY;
    private boolean framePending;
    private AlertDialog dialog;
    private int target;
    private AirMotionMath.Capture samples;
    private final float[][] measurements=new float[5][2];
    private static final String[] MARKS={"center","top left","top right","bottom right","bottom left"};

    AirMotion(Activity activity, Listener listener) {
        this.activity=activity;
        this.listener=listener;
        manager=(SensorManager)activity.getSystemService(Context.SENSOR_SERVICE);
        Sensor preferred=manager==null ? null : manager.getDefaultSensor(Sensor.TYPE_GAME_ROTATION_VECTOR);
        if (preferred==null && manager!=null) preferred=manager.getDefaultSensor(Sensor.TYPE_ROTATION_VECTOR);
        sensor=preferred;
        display=activity.getWindowManager().getDefaultDisplay();
        prefs=activity.getSharedPreferences("air_motion",Context.MODE_PRIVATE);
        float gx=prefs.getFloat("gainX",AirMotionMath.DEFAULT_X);
        float gy=prefs.getFloat("gainY",AirMotionMath.DEFAULT_Y);
        if (gx>=.55f && gx<=5f && gy>=.75f && gy<=8f) {
            math.gainX=gx;
            math.gainY=gy;
        }
    }

    boolean available() {return sensor!=null;}
    boolean enabled() {return active && dialog==null;}

    void configure(float sensitivity,int seconds,boolean stabilize) {
        math.sensitivity=Float.isFinite(sensitivity) ? AirMotionMath.clamp(sensitivity,.4f,2.5f) : 1f;
        math.stabilize=stabilize;
        timeout=Math.max(5,Math.min(300,seconds))*1000L;
        if (active) {
            ui.removeCallbacks(idle);
            ui.postDelayed(idle,timeout);
            recenter();
        }
    }

    private final Runnable idle=new Runnable() {
        @Override public void run() {
            if (!active) return;
            long wait=lastIntent + (dialog!=null ? 60_000 : timeout) - SystemClock.elapsedRealtime();
            if (wait<=0) disable();
            else ui.postDelayed(this,wait);
        }
    };

    private boolean start() {
        if (!available() || activity.isFinishing() || activity.isDestroyed()) return false;
        recenter();
        try {
            active=manager.registerListener(this,sensor,16_666,0,ui);
        } catch (RuntimeException unavailable) {active=false;}
        if (active) ui.postDelayed(idle,timeout);
        return active;
    }

    boolean enable() {
        if (active) return enabled();
        if (!start()) return false;
        listener.onMotion(true);
        return true;
    }

    void disable() {
        if (!active) return;
        boolean wasAiming=enabled();
        active=false;
        manager.unregisterListener(this);
        ui.removeCallbacks(idle);
        recenter();
        samples=null;
        if (dialog!=null) {
            AlertDialog current=dialog;
            dialog=null;
            current.dismiss();
        }
        if (wasAiming) listener.onMotion(false);
    }

    private void clearMotion() {
        if (framePending) ui.removeCallbacks(frame);
        framePending=false;
        previousFrame=0;
        pendingX=pendingY=intentX=intentY=0;
        math.reset();
        if (samples!=null) samples.clear();
    }

    void recenter() {
        clearMotion();
        ignoreUntilNanos=SystemClock.elapsedRealtimeNanos();
        lastIntent=SystemClock.elapsedRealtime();
    }

    /** Hold only the motion sensor during a tap, then re-anchor at the new
     * pose. Never replay the click's movement, even on a busy main thread. */
    void steadyClick() {
        if (!enabled() || !math.stabilize) return;
        recenter();
        ignoreUntilNanos+=135_000_000L;
    }

    private final Runnable frame=this::flush;
    private void flush() {
        framePending=false;
        if (!enabled()) return;
        previousFrame=SystemClock.uptimeMillis();
        float x=AirMotionMath.clamp(pendingX,-.28f,.28f);
        float y=AirMotionMath.clamp(pendingY,-.28f,.28f);
        pendingX=pendingY=0;
        if (x!=0 || y!=0) listener.onMove(x,y);
    }

    @Override public void onSensorChanged(SensorEvent event) {
        if (!active || event.sensor!=sensor || event.values.length<3) return;
        long now=SystemClock.elapsedRealtime();
        if (dialog==null && now-lastIntent>=timeout) {disable();return;}
        if (event.timestamp<ignoreUntilNanos || SystemClock.elapsedRealtimeNanos()-event.timestamp>150_000_000L) return;
        int r=display.getRotation();
        if (r!=rotation) {
            rotation=r;
            clearMotion();
            if (dialog!=null) {target=0;showTarget();}
        }
        SensorManager.getRotationMatrixFromVector(input,event.values);
        if (r!=Surface.ROTATION_0 && !SensorManager.remapCoordinateSystem(input,X[r],Y[r],screen)) return;
        if (!AirMotionMath.pose(r==Surface.ROTATION_0 ? input:screen,pose)) {
            clearMotion();
            return;
        }
        if (dialog!=null) {
            samples.add(event.timestamp,pose[0],pose[1]);
            return;
        }
        if (!math.sample(event.timestamp,pose[0],pose[1])) return;
        // Count net cursor travel, not individual shakes or raw yaw drift.
        intentX+=math.dx;
        intentY+=math.dy;
        if (Math.abs(intentX)+Math.abs(intentY)>.006f) {
            lastIntent=now;
            intentX=intentY=0;
        }
        pendingX+=math.dx;
        pendingY+=math.dy;
        if (!framePending) {
            long wait=previousFrame+16-SystemClock.uptimeMillis();
            if (wait<=0) frame.run();
            else {framePending=true;ui.postDelayed(frame,wait);}
        }
    }

    @Override public void onAccuracyChanged(Sensor ignored,int accuracy) {}

    void resetCalibration() {
        math.gainX=AirMotionMath.DEFAULT_X;
        math.gainY=AirMotionMath.DEFAULT_Y;
        prefs.edit().remove("gainX").remove("gainY").apply();
        recenter();
    }

    void calibrate() {
        disable();
        if (!start()) {message("Motion sensor unavailable. Use the touchpad.");return;}
        target=0;
        samples=new AirMotionMath.Capture();
        dialog=new AlertDialog.Builder(activity,android.R.style.Theme_Material_Dialog_Alert)
                .setTitle("Calibrate Air Remote")
                .setMessage("")
                .setNegativeButton("Cancel",null)
                .setPositiveButton("Capture",null)
                .create();
        AlertDialog current=dialog;
        dialog.setOnDismissListener(d->{if(dialog==current) disable();});
        showTarget();
        dialog.show();
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(view->capture());
    }

    private void showTarget() {
        dialog.setMessage("Aim at the "+MARKS[target]+" of your screen ("+(target+1)+" of 5).\n\n"
                +"Hold steady for a moment, then tap Capture.");
    }

    private void capture() {
        if (dialog==null) return;
        lastIntent=SystemClock.elapsedRealtime();
        if (!samples.read(SystemClock.elapsedRealtimeNanos(),measurements[target])) {
            message("Hold the phone steady for half a second and try again.");
            return;
        }
        samples.clear();
        if (++target<5) {showTarget();return;}
        float[] gains=AirMotionMath.calibration(measurements);
        if (gains==null) {
            target=0;
            showTarget();
            message("Corners did not line up. Start again at the center.");
            return;
        }
        math.gainX=gains[0];math.gainY=gains[1];
        prefs.edit().putFloat("gainX",gains[0]).putFloat("gainY",gains[1]).apply();
        disable();
        message("Calibration saved. Turn motion on when ready.");
    }

    private void message(String s) {Toast.makeText(activity,s,Toast.LENGTH_SHORT).show();}
}
