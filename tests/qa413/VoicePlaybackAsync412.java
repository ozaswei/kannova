package qa.kannova;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Instrumentation;
import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.media.AudioDeviceInfo;
import android.media.AudioFormat;
import android.media.AudioManager;
import android.media.AudioRecord;
import android.media.MediaRecorder;
import android.os.Build;
import android.os.ParcelFileDescriptor;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.MotionEvent;
import android.view.InputDevice;
import android.view.View;
import java.io.*;
import android.os.Bundle;
import android.os.SystemClock;
import android.webkit.ValueCallback;
import java.lang.reflect.*;
import java.net.URI;
import java.util.concurrent.*;
import java.util.concurrent.atomic.*;
import org.json.JSONObject;

/** QA-only exact edition native speaker generated tone and local page RTC checks. No mic capture, network calls, or route switches. Disposable emulator only. */
public final class VoicePlaybackAsync412 extends Instrumentation {
    static final String PKG="com.kannova.app.edition";
    Activity a; String fixture,ownedCaSha; Object qaSettings; Boolean rootsBefore; int pass,fail,blocked;
    static Object get(Object o,String n)throws Exception{
        Field f=o.getClass().getDeclaredField(n); f.setAccessible(true);return f.get(o);
    }
    static Object call(Object o,String n,Class<?>[] t,Object... args)throws Exception{
        Method m=o.getClass().getDeclaredMethod(n,t);m.setAccessible(true);return m.invoke(o,args);
    }
    static Object call(Object o,String n)throws Exception{return call(o,n,new Class<?>[0]);}
    interface Step{void run()throws Exception;}
    interface Value<T>{T run()throws Exception;}
    void ui(Step f)throws Exception{
        AtomicReference<Throwable> error=new AtomicReference<>();
        CountDownLatch done=new CountDownLatch(1);AtomicBoolean canceled=new AtomicBoolean();
        android.os.Handler h=new android.os.Handler(android.os.Looper.getMainLooper());
        Runnable work=()->{if(!canceled.get())try{f.run();}catch(Throwable x){error.set(x);}finally{done.countDown();}else done.countDown();};
        if(!h.post(work))throw new IllegalStateException("Main dispatch refused");
        if(!done.await(25,TimeUnit.SECONDS)){canceled.set(true);h.removeCallbacks(work);throw new IllegalStateException("Bounded actual main dispatch timed out");}
        if(error.get()!=null)throw new AssertionError(error.get());
    }
    <T>T uiValue(Value<T> value)throws Exception{
        AtomicReference<T> out=new AtomicReference<>();
        ui(()->out.set(value.run()));return out.get();
    }

    Activity launchActualActivity()throws Exception{
        android.content.Context target=getTargetContext();
        android.app.Application app=(android.app.Application)target.getApplicationContext();
        CountDownLatch resumed=new CountDownLatch(1);
        AtomicReference<Activity> observed=new AtomicReference<>();
        android.app.Application.ActivityLifecycleCallbacks life=new android.app.Application.ActivityLifecycleCallbacks(){
            public void onActivityCreated(Activity x,Bundle state){if(("com.kannova.app.MainActivity").equals(x.getClass().getName()))send("QA lifecycle: actual MainActivity created");}
            public void onActivityStarted(Activity x){}
            public void onActivityResumed(Activity x){if(("com.kannova.app.MainActivity").equals(x.getClass().getName())){observed.set(x);resumed.countDown();}}
            public void onActivityPaused(Activity x){}
            public void onActivityStopped(Activity x){}
            public void onActivitySaveInstanceState(Activity x,Bundle state){}
            public void onActivityDestroyed(Activity x){}
        };
        if(app==null)throw new IllegalStateException("Actual target application unavailable");
        app.registerActivityLifecycleCallbacks(life);
        try{
            send("QA lifecycle: real explicit target launch requested; idle barrier not required");
            target.startActivity(new Intent(Intent.ACTION_MAIN).setComponent(new ComponentName(PKG,"com.kannova.app.MainActivity")).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
            if(!resumed.await(120,TimeUnit.SECONDS)||observed.get()==null)throw new IllegalStateException("Actual target activity did not resume");
            send("QA lifecycle: actual MainActivity resumed");
            return observed.get();
        }finally{app.unregisterActivityLifecycleCallbacks(life);}
    }
    Object currentVoice()throws Exception{return uiValue(()->{Object w=get(a,"web");return w==null?null:get(w,"voice399");});}
    void send(String s){Bundle b=new Bundle();b.putString("stream",s+"\n");sendStatus(0,b);}
    void check(boolean ok,String s){if(ok){pass++;send("PASS: "+s);}else{fail++;send("FAIL: "+s);}}
    void block(String s){blocked++;send("BLOCKED: "+s);}
    static boolean isOwned(String value)throws Exception{
        if(value==null)return false;
        URI u=new URI(value);
        return "https".equals(u.getScheme())&&("127.0.0.1".equals(u.getHost())||"10.0.2.2".equals(u.getHost()))&&
            u.getPort()>1024&&u.getUserInfo()==null&&u.getQuery()==null&&u.getFragment()==null&&"/".equals(u.getPath());
    }
    String js(String code)throws Exception{
        CountDownLatch done=new CountDownLatch(1);AtomicReference<String> out=new AtomicReference<>();
        ui(()->call(a,"js",new Class<?>[]{String.class,ValueCallback.class},code,(ValueCallback<String>)s->{out.set(s);done.countDown();}));
        return done.await(15,TimeUnit.SECONDS)?out.get():null;
    }
    boolean ownedLoaded()throws Exception{
        if(!uiValue(()->{Object web=get(a,"web");return web!=null&&fixture.equals(call(web,"getUrl"))&&"Kannova Owned TLS Fixture".equals(call(web,"getTitle"));}))return false;
        try{
            JSONObject v=new JSONObject(js("({uri:location.href,title:document.title,marker:document.getElementById('marker')?.textContent,secure:isSecureContext})"));
            return fixture.equals(v.optString("uri"))&&"Kannova Owned TLS Fixture".equals(v.optString("title"))&&"QA-owned fixture only".equals(v.optString("marker"))&&v.optBoolean("secure");
        }catch(Exception ignored){return false;}
    }
    /** Real local foreground activation on positively identified QA page. */
    boolean tapOwned(String id)throws Exception {
        if(!ownedLoaded()||!waitFocus(12000))return false;
        String data=js("(()=>{const e=document.getElementById("+JSONObject.quote(id)+");if(!e||e!==document.elementFromPoint(innerWidth/2,innerHeight/2))return false;return true;})()");
        if(!"true".equals(data))return false;
        int[] xy=uiValue(()->{View v=(View)get(get(a,"web"),"view");int[] p=new int[2];v.getLocationOnScreen(p);return new int[]{p[0]+v.getWidth()/2,p[1]+v.getHeight()/2};});
        long t=SystemClock.uptimeMillis();
        MotionEvent down=MotionEvent.obtain(t,t,MotionEvent.ACTION_DOWN,xy[0],xy[1],0),up=MotionEvent.obtain(t,t+20,MotionEvent.ACTION_UP,xy[0],xy[1],0);
        down.setSource(InputDevice.SOURCE_TOUCHSCREEN);up.setSource(InputDevice.SOURCE_TOUCHSCREEN);
        try{return getUiAutomation().injectInputEvent(down,true)&&getUiAutomation().injectInputEvent(up,true);}finally{down.recycle();up.recycle();}
    }
    void focusWeb()throws Exception{
        ui(()->{Object controls=get(a,"activeControls");if(controls!=null)call(controls,"closeAll");});
        if(!waitFocus(20000))throw new AssertionError("owned page local foreground absent");
    }
    JSONObject pageResult(String id)throws Exception{
        try{
            String raw=js("document.getElementById("+JSONObject.quote(id)+")?.textContent");
            Object value=new org.json.JSONTokener(raw).nextValue();
            if(!(value instanceof String)||"pending".equals(value))return null;
            return new JSONObject((String)value);
        }catch(Exception ignored){return null;}
    }
    boolean pageTap(String id)throws Exception{
        long end=SystemClock.elapsedRealtime()+15000;
        while(SystemClock.elapsedRealtime()<end){
            if("true".equals(js("document.documentElement.getAttribute('data-qa-page-script') === 'external-owned' && !!document.getElementById("+JSONObject.quote(id)+")"))&&tapOwned(id))return true;
            Thread.sleep(200);
        }
        return false;
    }
    void ownedPageRtc(String mode)throws Exception{
        if(!ownedLoaded()||!pageTap("qa-voice410-button-"+mode)){block("page-authored "+mode+" trusted button absent");return;}
        JSONObject info=null;
        long end=SystemClock.elapsedRealtime()+70000;
        while(SystemClock.elapsedRealtime()<end){
            info=pageResult("qa-gecko-rtc-"+mode);
            if(info!=null&&!"pending".equals(info.optString("status")))break;
            Thread.sleep(250);
        }
        if(info==null||"pending".equals(info.optString("status"))){block("actual page-authored "+mode+" RTC did not finish");return;}
        send("Page-world "+mode+" RTC: "+info);
        check(info.optBoolean("pageRealm")&&info.optBoolean("activation"),"external owned script "+mode+" received real user activation");
        check("running".equals(info.optString("audioState")),"external owned script "+mode+" resumed AudioContext");
        if(!"complete".equals(info.optString("status"))){block("page-world "+mode+" RTC stopped at "+info.optString("stage")+": "+info.optString("error"));return;}
        JSONObject tone=info.optJSONObject("peak");
        check(info.optBoolean("connected")&&info.optBoolean("opus")&&info.optBoolean("live")&&info.optInt("packets")>=50&&tone!=null&&Math.abs(tone.optDouble("hz")-440)<=20&&tone.optDouble("db")>-60,
            "actual native page-world "+mode+" Opus connection delivered inbound RTP with measured 440Hz tone");
        if("encoded".equals(mode))check(info.optInt("transformedA")>0&&info.optInt("transformedB")>0,"actual page-authored sender/receiver encoded transforms delivered frames (not DAVE qualification)");
        check(info.optBoolean("cleanup"),"actual native page-world "+mode+" peers, generated tracks and context closed");
    }
    /** Installed production native speaker worker; generated tone only, no route switching. */
    void nativeProductionSpeaker()throws Exception{
        if(!waitFocus(6000)){block("actual production speaker check needs foreground");return;}
        Object voice=currentVoice();
        if(voice==null){block("current production speaker delegate unavailable");return;}
        ClassLoader cl=a.getClassLoader();
        Class<?> probe=cl.loadClass("com.kannova.app.VoiceSpeakerProbe399");
        Class<?> callback=cl.loadClass("com.kannova.app.VoiceSpeakerProbe399$Result");
        Method start=probe.getDeclaredMethod("start",a.getClass(),voice.getClass(),callback),
                busy=probe.getDeclaredMethod("busy"),cancel=probe.getDeclaredMethod("cancel",voice.getClass());
        start.setAccessible(true);busy.setAccessible(true);cancel.setAccessible(true);
        CountDownLatch done=new CountDownLatch(1);AtomicReference<String> result=new AtomicReference<>();
        AtomicBoolean accepted=new AtomicBoolean(),duplicate=new AtomicBoolean(true);
        Object proxy=Proxy.newProxyInstance(callback.getClassLoader(),new Class<?>[]{callback},(p,m,v)->{
            if("complete".equals(m.getName())){result.set((String)v[0]);done.countDown();}return null;
        });
        try{
            ui(()->{accepted.set((Boolean)start.invoke(null,a,voice,proxy));
                if(accepted.get())duplicate.set((Boolean)start.invoke(null,a,voice,proxy));});
            if(!accepted.get()){block("installed speaker check did not accept idle output");return;}
            check(!duplicate.get(),"installed speaker worker rejects concurrent checks");
            if(!done.await(15,TimeUnit.SECONDS)){check(false,"installed speaker check did not complete");return;}
            String report=result.get();send("Installed speaker probe report: "+report.replace('\n',';'));
            if(report.contains("Android played ")&&report.contains("via ")&&report.contains("not physical audibility or Discord compatibility"))
                check(true,"actual installed speaker worker reported confirmed generated audio frames and endpoint");
            else block("installed speaker worker did not independently confirm route and frame playback");
            AtomicBoolean active=new AtomicBoolean(true);ui(()->active.set((Boolean)busy.invoke(null)));
            check(!active.get(),"installed speaker check released state after completion");
            AtomicBoolean restarted=new AtomicBoolean();AtomicInteger late=new AtomicInteger();
            Object cancelledProxy=Proxy.newProxyInstance(callback.getClassLoader(),new Class<?>[]{callback},(p,m,v)->{if("complete".equals(m.getName()))late.incrementAndGet();return null;});
            ui(()->{restarted.set((Boolean)start.invoke(null,a,voice,cancelledProxy));if(restarted.get())cancel.invoke(null,voice);});
            if(!restarted.get()){block("cannot exercise installed speaker cancellation while output is not idle");return;}
            long until=SystemClock.elapsedRealtime()+4000;do{ui(()->active.set((Boolean)busy.invoke(null)));if(!active.get())break;Thread.sleep(100);}while(SystemClock.elapsedRealtime()<until);
            check(!active.get()&&late.get()==0,"installed speaker cancellation releases state without stale report");
        }finally{ui(()->cancel.invoke(null,voice));}
    }
    boolean emulator()throws Exception{
        try(ParcelFileDescriptor p=getUiAutomation().executeShellCommand("getprop ro.kernel.qemu");InputStream in=new FileInputStream(p.getFileDescriptor())){
            byte[] b=new byte[32];int n=in.read(b);return n>0&&"1".equals(new String(b,0,n).trim());
        }
    }
    boolean waitFocus(long timeout)throws Exception{
        long end=SystemClock.elapsedRealtime()+timeout;
        while(SystemClock.elapsedRealtime()<end){AtomicBoolean focused=new AtomicBoolean();ui(()->focused.set(a.hasWindowFocus()));if(focused.get())return true;Thread.sleep(150);}
        return false;
    }
    void configureOwnedTrust()throws Exception{
        if(ownedCaSha==null)return;
        if(!emulator()||!isOwned(fixture))throw new SecurityException("disposable owned TLS fixture only");
        java.security.KeyStore store=java.security.KeyStore.getInstance("AndroidCAStore");store.load(null);
        int user=0,match=0;java.util.Enumeration<String> names=store.aliases();
        while(names.hasMoreElements()){String n=names.nextElement();if(!n.startsWith("user:"))continue;user++;
            StringBuilder h=new StringBuilder();for(byte b:java.security.MessageDigest.getInstance("SHA-256").digest(store.getCertificate(n).getEncoded()))h.append(String.format(java.util.Locale.ROOT,"%02x",b&255));
            if(h.toString().equals(ownedCaSha))match++;}
        if(user!=1||match!=1)throw new SecurityException("exactly one independently provisioned owned root required");
        ui(()->{Object w=get(a,"web");Field r=w.getClass().getDeclaredField("runtime");r.setAccessible(true);Object runtime=r.get(null);
            qaSettings=runtime.getClass().getMethod("getSettings").invoke(runtime);
            rootsBefore=(Boolean)qaSettings.getClass().getMethod("getEnterpriseRootsEnabled").invoke(qaSettings);
            qaSettings.getClass().getMethod("setEnterpriseRootsEnabled",boolean.class).invoke(qaSettings,true);
            call(a,"open",new Class<?>[]{String.class},fixture);
        });
        send("QA-only standard Gecko enterprise root import for exact owned fixture; production unchanged.");
    }
    @Override public void onCreate(Bundle args){super.onCreate(args);fixture=args==null?null:args.getString("fixture");ownedCaSha=args==null?null:args.getString("ownedCaSha");start();}
    @Override public void onStart(){
        Bundle done=new Bundle();
        try{
            if(!isOwned(fixture)||new URI(fixture).getPort()!=18447||!emulator()||ownedCaSha==null)throw new SecurityException("Dedicated actual owned page HTTPS disposable fixture only");
            getTargetContext().getSharedPreferences("kannova_settings",0).edit().putBoolean("onboarded",true).putBoolean("restore",false).putString("home",fixture).commit();
            a=launchActualActivity();
            long deadline=SystemClock.elapsedRealtime()+120000;boolean initialized=false;
            while(SystemClock.elapsedRealtime()<deadline){if(currentVoice()!=null&&uiValue(()->!Boolean.TRUE.equals(get(a,"launchInProgress"))&&a.hasWindowFocus())){initialized=true;break;}Thread.sleep(250);}
            if(!initialized){block("installed playback delegate did not initialize within startup allowance");return;}
            focusWeb();configureOwnedTrust();
            deadline=SystemClock.elapsedRealtime()+120000;boolean loaded=false;
            while(SystemClock.elapsedRealtime()<deadline){if(ownedLoaded()){loaded=true;break;}Thread.sleep(300);}
            if(!loaded){block("actual browser playback test requires normally trusted fixture and loaded bridge");return;}
            check(true,"trusted owned secure Gecko document positively identified");
            nativeProductionSpeaker();
            ownedPageRtc("plain");ownedPageRtc("encoded");
            send("LIMITATION: generated Android speaker frames and native local RTP/encoded transformations only; no authenticated Discord call, DAVE negotiation, physical audio quality or hardware route changes certified");
        }catch(Throwable x){fail++;send("FAIL: "+android.util.Log.getStackTraceString(x));}
        finally{
            if(qaSettings!=null&&rootsBefore!=null)try{ui(()->qaSettings.getClass().getMethod("setEnterpriseRootsEnabled",boolean.class).invoke(qaSettings,rootsBefore));send("QA Gecko enterprise root setting restored");}catch(Throwable z){fail++;send("FAIL trust cleanup "+z.getClass().getSimpleName());}
            if(a!=null)try{ui(()->a.finish());}catch(Throwable x){fail++;send("FAIL cleanup "+x.getClass().getSimpleName());}
            done.putString("stream","VOICE_PLAYBACK_ASYNC_412 PASS="+pass+" FAIL="+fail+" BLOCKED="+blocked+"\n");finish(fail==0&&blocked==0?Activity.RESULT_OK:Activity.RESULT_CANCELED,done);
        }
    }
}
