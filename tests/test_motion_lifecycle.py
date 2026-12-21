#!/usr/bin/env python3
"""Exercise compiled AirMotion with a synthetic clock, sensor and main thread.
No mock classes enter Kannova's build. Android integration needs device testing."""
import os
from pathlib import Path
import subprocess
import tempfile

root = Path(__file__).resolve().parents[1]
tools = Path(os.environ.get('KANNOVA_TOOLS', root.parent / '.k38-tools'))
android = Path(os.environ.get('ANDROID_JAR', tools / 'android-35/android.jar'))
javac = ['java', '-m', 'jdk.compiler/com.sun.tools.javac.Main']

java = {
'android.os.SystemClock': '''
public class SystemClock {
    public static long time=1000;
    public static long elapsedRealtime() { return time; }
    public static long elapsedRealtimeNanos() { return time*1_000_000L; }
    public static long uptimeMillis() { return time; }
}
''',
'android.os.Looper': 'public class Looper {public static Looper getMainLooper(){ return null; }}',
'android.os.Handler': '''
import java.util.*;
public class Handler {
    public Handler(Looper l){}
    public static final Map<Runnable,Long> tasks=new HashMap<>();
    public boolean postDelayed(Runnable cb,long dt) {tasks.put(cb,SystemClock.time+dt);return true;}
    public void removeCallbacks(Runnable cb) {tasks.remove(cb);}
    public static void advance(long ms) {
        long end=SystemClock.time+ms;
        while(!tasks.isEmpty()) {
            Runnable next=Collections.min(tasks.keySet(),Comparator.comparingLong(tasks::get));
            if(tasks.get(next)>end) break;
            SystemClock.time=tasks.remove(next);
            next.run();
        }
        SystemClock.time=end;
    }
}
''',
'android.hardware.Sensor': 'public class Sensor {}',
'android.hardware.SensorEvent': '''
public class SensorEvent {public Sensor sensor; public float[] values; public long timestamp;}
''',
'android.hardware.SensorEventListener': '''
public interface SensorEventListener {
    void onAccuracyChanged(Sensor s,int a);
    void onSensorChanged(SensorEvent e);
}
''',
'android.hardware.SensorManager': '''
public class SensorManager {
    public Sensor sensor=new Sensor();
    public SensorEventListener listener;
    public Sensor getDefaultSensor(int type) {return sensor;}
    public boolean registerListener(SensorEventListener l,Sensor s,int period,int delay,android.os.Handler h) {
        if(period<16_000 || period>33_334 || delay!=0) throw new AssertionError("sampling rate");
        listener=l;
        return true;
    }
    public void unregisterListener(SensorEventListener l) {if(l==listener) listener=null;}
    public static void getRotationMatrixFromVector(float[] m,float[] v) {
        m[0]=(float)Math.cos(v[0]);m[3]=(float)-Math.sin(v[0]);m[8]=1;
    }
}
''',
'android.view.Display': 'public class Display {public int getRotation(){return 0;}}',
'android.view.WindowManager': 'public interface WindowManager {Display getDefaultDisplay();}',
'android.content.Context': 'public class Context {}',
'android.content.SharedPreferences': '''
public interface SharedPreferences {float getFloat(String key,float fallback);}
''',
'android.app.Activity': '''
import android.content.*;
public class Activity extends Context {
    public final android.hardware.SensorManager sensor=new android.hardware.SensorManager();
    public Object getSystemService(String name) {return sensor;}
    public boolean isFinishing(){return false;}
    public boolean isDestroyed(){return false;}
    public android.view.WindowManager getWindowManager(){return android.view.Display::new;}
    public SharedPreferences getSharedPreferences(String file,int mode) {return (s,f)->f;}
}
''',
'com.kannova.app.MotionLifecycle': '''
import android.app.Activity;
import android.os.*;
import android.hardware.*;
public class MotionLifecycle implements AirMotion.Listener {
    final Activity a=new Activity();
    final AirMotion m=new AirMotion(a,this);
    boolean on;
    int moves,toggles;
    public void onMotion(boolean active){toggles++;on=active;}
    public void onMove(float dx,float dy) {check(on,"movement while locked"); moves++;}
    void sample(long step,float yaw) {
        Handler.advance(step);
        SensorEvent e=new SensorEvent();
        e.sensor=a.sensor.sensor;
        e.timestamp=SystemClock.elapsedRealtimeNanos();
        e.values=new float[]{yaw,0,0};
        m.onSensorChanged(e);
    }
    static void check(boolean ok,String msg) {if(!ok) throw new AssertionError(msg);}
    void run() {
        check(!m.enabled() && a.sensor.listener==null,"must start locked");
        m.configure(1f,5,true);
        check(m.enable() && m.enable() && toggles==1 && on,"explicit unlock");
        sample(20,0);sample(20,.03f);
        check(moves==1,"move");
        sample(2,.05f);
        check(Handler.tasks.size()==2,"one coalesced frame and one idle deadline");
        m.steadyClick();
        check(Handler.tasks.size()==1,"drop pending movement on click");
        sample(10,.14f);sample(40,.17f);sample(84,.04f);
        sample(2,.06f);
        check(moves==1,"no click vibration or jump on resume");
        sample(18,.11f);
        check(moves==2,"resume after tap");
        m.recenter();
        sample(20,1f);
        check(moves==2,"recenter without jumping");
        Handler.advance(4981);
        check(!on && !m.enabled() && toggles==2 && a.sensor.listener==null,"idle lock");
        check(Handler.tasks.isEmpty(),"no residual work on idle");
        sample(20,1.1f);
        check(moves==2,"ignore late callback");
        m.enable();
        sample(20,0);sample(20,.03f);sample(3,.05f);
        m.disable();m.disable();
        Handler.advance(5000);
        check(moves==3 && toggles==4 && Handler.tasks.isEmpty(),"explicit lock cancels queued frame");
        m.configure(1,5,false);
        m.enable();sample(20,0);m.steadyClick();sample(20,.04f);
        check(moves==4,"respect stabilization opt out");
        m.disable();
        a.sensor.sensor=null;
        check(!new AirMotion(a,this).enable(),"sensor unavailable");
    }
    public static void main(String[] args) {
        new MotionLifecycle().run();
        System.out.println("PASS synthetic click, idle, pause and resume behavior");
    }
}
'''
}

with tempfile.TemporaryDirectory() as d:
    output = Path(d)
    subprocess.run(javac+['-cp',str(android),'-d',d,
                           str(root/'helpers/AirMotion.java'),str(root/'helpers/AirMotionMath.java')],check=True)
    sources=[]
    for name, body in java.items():
        package, cls=name.rsplit('.',1)
        source=output/(cls+'.java')
        source.write_text('package '+package+';\n'+body)
        sources.append(str(source))
    cp=d+os.pathsep+str(android)
    subprocess.run(javac+['-cp',cp,'-d',d]+sources,check=True)
    subprocess.run(['java','-cp',cp,'com.kannova.app.MotionLifecycle'],check=True)
