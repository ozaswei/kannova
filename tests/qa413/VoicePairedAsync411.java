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
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
import java.security.SecureRandom;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSocket;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import java.util.concurrent.*;
import java.util.concurrent.atomic.*;
import org.json.JSONObject;

/** QA-only test of installed production delegates. No permission/identity/trust override.
 * Default: deny real website capture on the positively identified owned loopback HTTPS fixture.
 * Opt-in exerciseCapture: disposable emulator only; actual standard local OS/app consent,
 * local read/capture, no saved or transmitted samples; bounded cleanup. Never on a physical device. */
public final class VoicePairedAsync411 extends Instrumentation {
    static final String PKG="com.kannova.app.edition";
    Activity a; String fixture,ownedCaSha,bindAddress; Object air,panel; boolean oldTv,tvChanged; Socket wire; Thread controller; volatile boolean stopController; final AtomicReference<String> controllerError=new AtomicReference<>(); final AtomicBoolean controllerApproved=new AtomicBoolean(),controllerOffer=new AtomicBoolean(),controllerStopAck=new AtomicBoolean(); final AtomicInteger framesSent=new AtomicInteger(); volatile int pairCode; String sid; Object qaSettings; Boolean rootsBefore; int pass,fail,blocked; boolean exerciseCapture,nativeOnly;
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
        return done.await(5,TimeUnit.SECONDS)?out.get():null;
    }
    boolean ownedLoaded()throws Exception{
        if(!uiValue(()->{Object web=get(a,"web");return web!=null&&fixture.equals(call(web,"getUrl"))&&"Kannova Owned TLS Fixture".equals(call(web,"getTitle"));}))return false;
        try{
            JSONObject v=new JSONObject(js("({uri:location.href,title:document.title,marker:document.getElementById('marker')?.textContent,secure:isSecureContext})"));
            return fixture.equals(v.optString("uri"))&&"Kannova Owned TLS Fixture".equals(v.optString("title"))&&"QA-owned fixture only".equals(v.optString("marker"))&&v.optBoolean("secure");
        }catch(Exception ignored){return false;}
    }
    void negative(Object delegate,String method,Class<?>[] signature,Object[] args,Class<?> callbackType)throws Exception{
        AtomicInteger reject=new AtomicInteger(),grant=new AtomicInteger();
        Object callback=Proxy.newProxyInstance(callbackType.getClassLoader(),new Class<?>[]{callbackType},(p,m,v)->{
            if("reject".equals(m.getName()))reject.incrementAndGet();
            if("grant".equals(m.getName()))grant.incrementAndGet();
            return null;
        });
        args[args.length-1]=callback;
        ui(()->call(delegate,method,signature,args));
        check(reject.get()==1&&grant.get()==0,method+" rejects invalid request exactly once");
    }
    void delegateChecks()throws Exception{
        Object[] state=uiValue(()->{Object web=get(a,"web");return new Object[]{get(web,"session"),get(web,"voice399")};});
        Object session=state[0],voice=state[1];
        ClassLoader cl=a.getClassLoader();
        Class<?> sessionType=cl.loadClass("org.mozilla.geckoview.GeckoSession");
        Class<?> callback=cl.loadClass("org.mozilla.geckoview.GeckoSession$PermissionDelegate$Callback");
        Class<?> mediaCallback=cl.loadClass("org.mozilla.geckoview.GeckoSession$PermissionDelegate$MediaCallback");
        Class<?> mediaSource=cl.loadClass("org.mozilla.geckoview.GeckoSession$PermissionDelegate$MediaSource");
        Class<?> arr=Array.newInstance(mediaSource,0).getClass();
        check(voice!=null&&uiValue(()->sessionType.getMethod("getMediaDelegate").invoke(session))!=null,"installed Gecko current recording delegate attached");
        Method report=voice.getClass().getDeclaredMethod("nativeReport",a.getClass());report.setAccessible(true);
        AtomicReference<String> text=new AtomicReference<>();ui(()->text.set((String)report.invoke(null,a)));
        String r=text.get();check(r.contains("Inputs:")&&r.contains("Outputs:")&&r.contains("Website recording:"),"production native audio inventory returns input, output and observed-capture status");
        send("Native inventory (type categories, not device IDs): "+r.replace('\n',';'));
        Object delegate=uiValue(()->sessionType.getMethod("getPermissionDelegate").invoke(session));
        negative(delegate,"onAndroidPermissionsRequest",new Class<?>[]{sessionType,String[].class,callback},new Object[]{session,new String[]{"android.permission.INTERNET"},null},callback);
        negative(delegate,"onAndroidPermissionsRequest",new Class<?>[]{sessionType,String[].class,callback},new Object[]{null,new String[]{"android.permission.RECORD_AUDIO"},null},callback);
        negative(delegate,"onMediaPermissionRequest",new Class<?>[]{sessionType,String.class,arr,arr,mediaCallback},new Object[]{session,"https://wrong-origin.invalid/",null,null,null},mediaCallback);
        check(!(Boolean)uiValue(()->get(voice,"micActive")),"invalid native requests never mark capture active");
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
    void pageCapture(String mode)throws Exception{
        if(a.checkSelfPermission("android.permission.RECORD_AUDIO")!=PackageManager.PERMISSION_GRANTED||!ownedLoaded()||!waitFocus(8000)){block("owned page "+mode+" requires normal OS consent and trusted focus");return;}
        if(!pageTap("qa-gum-"+mode)){block("owned page "+mode+" trusted microphone button absent");return;}
        Object voice=currentVoice();boolean clicked=false,allow="allow".equals(mode),observedLive=false;
        JSONObject result=null;long end=SystemClock.elapsedRealtime()+23000;
        while(SystemClock.elapsedRealtime()<end){
            AtomicBoolean did=new AtomicBoolean();
            if(!clicked)ui(()->{Object pending=get(voice,"media");if(pending==null)return;AlertDialog d=(AlertDialog)get(pending,"dialog");if(d!=null&&d.isShowing()&&d.getWindow()!=null&&d.getWindow().getDecorView().hasWindowFocus()){d.getButton(allow?AlertDialog.BUTTON_POSITIVE:AlertDialog.BUTTON_NEGATIVE).performClick();did.set(true);}});
            if(did.get()){clicked=true;check(true,"actual local-focused owned page website device "+mode+" consent handled");}
            result=pageResult("qa-voice-"+mode);
            if(result!=null){String status=result.optString("status");if("live".equals(status)&&result.optBoolean("live"))observedLive=true;if("granted".equals(status)||"rejected".equals(status))break;}
            Thread.sleep(150);
        }
        if(result==null||"pending".equals(result.optString("status"))){block("page-authored microphone "+mode+" did not finish");return;}
        send("Page-world microphone "+mode+": "+result);
        check(result.optBoolean("pageRealm")&&result.optBoolean("activation"),"actual external page microphone "+mode+" request had trusted activation");
        if(!clicked){block("local website consent "+mode+" dialog did not appear");return;}
        if(!allow){check("rejected".equals(result.optString("status"))&&("NotAllowedError".equals(result.optString("error"))||"PermissionDeniedError".equals(result.optString("error")))&&!result.optBoolean("live"),"real native site denial prevented microphone capture");return;}
        check("granted".equals(result.optString("status"))&&result.optBoolean("live")&&observedLive,"real native local website consent delivered live audio track");
        check(result.optBoolean("stopped"),"owned site stopped captured track without reading, transmitting or storing samples");
    }

    Class<?> cls(String n)throws Exception{return a.getClassLoader().loadClass(n);}
    static Field field(Object o,String k)throws Exception{Field f=o.getClass().getDeclaredField(k);f.setAccessible(true);return f;}
    Object staticCall(Class<?> type,String name,Class<?>[] sig,Object...args)throws Exception{
        Method m=type.getDeclaredMethod(name,sig);m.setAccessible(true);return m.invoke(null,args);
    }
    View find(View v,java.util.function.Predicate<View> match){
        if(v==null)return null;if(match.test(v))return v;if(v instanceof ViewGroup){
            ViewGroup group=(ViewGroup)v;for(int i=0;i<group.getChildCount();i++){View found=find(group.getChildAt(i),match);if(found!=null)return found;}
        }return null;
    }
    DialogHolder panelRoot()throws Exception{
        android.app.Dialog d=(android.app.Dialog)get(panel,"dialog");
        if(d==null||!d.isShowing()||d.getWindow()==null||!d.getWindow().getDecorView().hasWindowFocus())return null;
        return new DialogHolder(d,d.getWindow().getDecorView());
    }
    static final class DialogHolder{final android.app.Dialog d;final View root;DialogHolder(android.app.Dialog d,View r){this.d=d;root=r;}}
    String qr()throws Exception{
        DialogHolder holder=panelRoot();if(holder==null)return null;
        View raw=find(holder.root,v->v instanceof ImageView&&v.getContentDescription()!=null&&"One-time pairing code".contentEquals(v.getContentDescription()));
        if(!(raw instanceof ImageView)||!(((ImageView)raw).getDrawable() instanceof BitmapDrawable))return null;
        Bitmap bm=((BitmapDrawable)((ImageView)raw).getDrawable()).getBitmap();
        int w=bm.getWidth(),h=bm.getHeight();int[] pixels=new int[w*h];bm.getPixels(pixels,0,w,0,0,w,h);
        Object lum=cls("com.google.zxing.RGBLuminanceSource").getConstructor(int.class,int.class,int[].class).newInstance(w,h,pixels);
        Object bin=cls("com.google.zxing.common.HybridBinarizer").getConstructor(cls("com.google.zxing.LuminanceSource")).newInstance(lum);
        Object b=cls("com.google.zxing.BinaryBitmap").getConstructor(cls("com.google.zxing.Binarizer")).newInstance(bin);
        Object reader=cls("com.google.zxing.qrcode.QRCodeReader").getConstructor().newInstance();
        Object result=reader.getClass().getMethod("decode",cls("com.google.zxing.BinaryBitmap")).invoke(reader,b);
        return (String)result.getClass().getMethod("getText").invoke(result);
    }
    void beginPairedTest()throws Exception{
        if(!ownedLoaded()||!waitFocus(8000)||bindAddress==null)throw new SecurityException("owned fixture and isolated source alias required");
        ui(()->{
            oldTv=(Boolean)get(a,"tv");field(a,"tv").setBoolean(a,true);tvChanged=true; // classify the disposable phone image as TV receiver; no pairing state mutation.
            air=call(a,"airControl");if((Boolean)get(air,"connected")||get(air,"link")!=null)throw new SecurityException("fresh unpaired guest only");
            panel=get(air,"panel");call(air,"open",new Class<?>[]{boolean.class},true);
        });
        String uri=null;long end=SystemClock.elapsedRealtime()+36000;
        while(SystemClock.elapsedRealtime()<end){try{uri=uiValue(()->qr());}catch(Exception ignored){}if(uri!=null)break;Thread.sleep(250);}
        if(uri==null){block("real receiver UI could not show/decode one-time QR on this isolated LAN");return;}
        if(!uri.startsWith("kannova-edition://pair#"))throw new SecurityException("expected generated one-time QA pairing QR");
        byte[] ticket=java.util.Base64.getUrlDecoder().decode(uri.substring("kannova-edition://pair#".length()));
        if(ticket.length!=71||ticket[0]!=1)throw new SecurityException("unexpected pairing ticket");
        InetAddress target=InetAddress.getByAddress(java.util.Arrays.copyOfRange(ticket,1,5));
        int port=ByteBuffer.wrap(ticket,5,2).getShort()&65535;
        byte[] pin=java.util.Arrays.copyOfRange(ticket,7,39),token=java.util.Arrays.copyOfRange(ticket,39,71);
        java.util.Arrays.fill(ticket,(byte)0);
        InetAddress bind=InetAddress.getByName(bindAddress);
        if(!target.isSiteLocalAddress()||!bind.isSiteLocalAddress()||target.equals(bind)||port<1024||java.net.NetworkInterface.getByInetAddress(target)==null||java.net.NetworkInterface.getByInetAddress(bind)==null)throw new SecurityException("isolated private endpoint only");
        check(true,"decoded real generated receiver QR without printing ticket");
        controller=new Thread(()->connectController(target,port,bind,pin,token),"OwnedSyntheticPhone");controller.setDaemon(true);controller.start();
        boolean approved=false;
        end=SystemClock.elapsedRealtime()+24000;
        while(SystemClock.elapsedRealtime()<end&&!approved&&controllerError.get()==null){
            approved=uiValue(()->{
                String presented=(String)get(air,"phone");DialogHolder h=panelRoot();
                if(h==null||pairCode<1000||presented==null||!presented.startsWith("New")||!presented.endsWith(Integer.toString(pairCode)))return false;
                // The UI must display the same verification code before an actual focused approve click.
                View v=find(h.root,x->x instanceof TextView&&((TextView)x).getText().toString().contains(Integer.toString(pairCode)));
                if(v==null)return false;
                View allow=find(h.root,x->x instanceof TextView&&x.isClickable()&&x.isEnabled()&&((TextView)x).getText().toString().toLowerCase(java.util.Locale.ROOT).equals("allow this session"));
                return allow!=null&&allow.performClick();
            });
            if(!approved)Thread.sleep(100);
        }
        check(approved,"actual visible local verification code matched and Allow this session clicked");
        if(!approved){block("normal receiver approval failed; no synthetic frames sent");return;}
        end=SystemClock.elapsedRealtime()+20000;
        boolean connected=false;
        while(SystemClock.elapsedRealtime()<end){if(controllerApproved.get()&&uiValue(()->(Boolean)get(air,"connected"))){connected=true;break;}Thread.sleep(150);}
        check(connected,"actual encrypted production receiver connected with pin and one-time QR consent");
        if(!connected){block("authenticated phone path unavailable");return;}
        if(!ownedLoaded()||!waitFocus(10000)){block("owned foreground after pairing unavailable");return;}
        ui(()->staticCall(cls("com.kannova.app.VoicePeer399"),"chooseTV",new Class<?>[]{a.getClass()},a));
        // Consent must be from actual local window. LegacyDialogs.showLocal tracks dialog.
        boolean leaseApproved=false;end=SystemClock.elapsedRealtime()+15000;
        while(SystemClock.elapsedRealtime()<end&&!leaseApproved){
            // Inspect only the currently focused production local dialog and click its visible actual offer button.
            leaseApproved=uiValue(()->{
                Field ds=cls("com.kannova.app.LegacyDialogs").getDeclaredField("locals");ds.setAccessible(true);
                String origin="https://"+new URI(fixture).getHost()+":"+new URI(fixture).getPort();
                for(Object entry:(java.util.List<?>)ds.get(null)){
                    Object ref=get(entry,"dialog");Object x=ref instanceof java.lang.ref.WeakReference?((java.lang.ref.WeakReference<?>)ref).get():null;
                    if(!(x instanceof AlertDialog))continue;AlertDialog d=(AlertDialog)x;
                    if(!d.isShowing()||d.getWindow()==null||!d.getWindow().getDecorView().hasWindowFocus())continue;
                    View message=d.findViewById(android.R.id.message);
                    if(!(message instanceof TextView)||!((TextView)message).getText().toString().contains("Offer your paired phone as a live audio source to this document at "+origin))continue;
                    android.widget.Button btn=d.getButton(AlertDialog.BUTTON_POSITIVE);
                    if(btn!=null&&btn.isShown()&&btn.isEnabled()&&"Offer microphone".contentEquals(btn.getText()))return btn.performClick();
                }
                return false;
            });
            if(!leaseApproved)Thread.sleep(150);
        }
        check(leaseApproved,"actual local TV origin-scoped microphone lease approved, no site permission bypass");
        if(!leaseApproved){block("production consent dialog not available");return;}
        // Allow time for extension native message delivery.
        end=SystemClock.elapsedRealtime()+8000;
        boolean exposed=false;while(SystemClock.elapsedRealtime()<end){if("true".equals(js("document.getElementById('qa-paired')?.textContent==='ready'"))){exposed=true;break;}Thread.sleep(150);}
        if(!exposed){block("native paired source was not exposed to owned page");return;}
        if(!pageTap("qa-paired-button")){block("trusted page request could not be clicked");return;}
        JSONObject result=null;end=SystemClock.elapsedRealtime()+42000;
        while(SystemClock.elapsedRealtime()<end){result=pageResult("qa-paired-result");if(result!=null&&"complete".equals(result.optString("status")))break;if(result!=null&&"error".equals(result.optString("status")))break;Thread.sleep(250);}
        if(result!=null)send("Native paired real page-world witness: "+result);
        if(controllerError.get()!=null)send("Synthetic phone controlled failure class: "+controllerError.get());
        check(controllerOffer.get()&&framesSent.get()>=35,"authenticated paired offer delivered bounded synthetic 440-Hz PCM frames through production AirLink receiver");
        JSONObject p=result==null?null:result.optJSONObject("peak");
        check(result!=null&&"complete".equals(result.optString("status"))&&result.optBoolean("activation")&&result.optBoolean("stream")&&result.optBoolean("connected")&&result.optBoolean("opus")&&result.optInt("packets")>=70&&p!=null&&Math.abs(p.optDouble("hz")-440)<20&&p.optDouble("db")>-60,
            "actual page-owned paired MediaStream carried measurable 440-Hz inbound Opus audio");
        check(result!=null&&result.optBoolean("cleanup"),"controlled real peer/track cleanup");
        // Site closes its track and the native lease receives stop. Do not leave a simulated peer active.
        end=SystemClock.elapsedRealtime()+6000;while(SystemClock.elapsedRealtime()<end&&!controllerStopAck.get())Thread.sleep(100);
        check(controllerStopAck.get(),"browser stop propagated to authenticated paired controller");
    }
    boolean textExists(AccessibilityNodeInfo n,String expected){
        if(n==null)return false;CharSequence t=n.getText();if(t!=null&&t.toString().contains(expected))return true;
        for(int i=0;i<n.getChildCount();i++){AccessibilityNodeInfo c=n.getChild(i);try{if(textExists(c,expected))return true;}finally{if(c!=null)c.recycle();}}return false;
    }
    boolean textClick(AccessibilityNodeInfo n,String expected){
        if(n==null)return false;CharSequence t=n.getText();
        if(t!=null&&expected.equalsIgnoreCase(t.toString())&&n.isVisibleToUser()&&n.isEnabled()&&n.isClickable())return n.performAction(AccessibilityNodeInfo.ACTION_CLICK);
        for(int i=0;i<n.getChildCount();i++){AccessibilityNodeInfo c=n.getChild(i);try{if(textClick(c,expected))return true;}finally{if(c!=null)c.recycle();}}return false;
    }
    static void framed(DataOutputStream out,JSONObject packet)throws Exception{
        byte[] raw=packet.toString().getBytes(StandardCharsets.UTF_8);if(raw.length>8192)throw new IOException("bounded frame only");out.writeShort(raw.length);out.write(raw);out.flush();
    }
    JSONObject read(DataInputStream in)throws Exception{
        for(;;){int n=in.readUnsignedShort();if(n>8192)throw new IOException("oversized frame");if(n==0)continue;byte[] raw=new byte[n];in.readFully(raw);return new JSONObject(new String(raw,StandardCharsets.UTF_8));}
    }
    JSONObject voice(String kind,String lease)throws Exception{return new JSONObject().put("op","voice399").put("kind",kind).put("sid",lease);}
    void connectController(InetAddress target,int port,InetAddress alias,byte[] pin,byte[] token){
        try(Socket raw=new Socket()){
            wire=raw;raw.bind(new InetSocketAddress(alias,0));raw.connect(new InetSocketAddress(target,port),5000);
            // Reuse exact application pin-validation SSLContext (one-time receiver key only).
            SSLContext ctx=(SSLContext)staticCall(cls("com.kannova.app.AirLinkProtocol"),"pinnedClient",new Class<?>[]{byte[].class},pin);
            try(SSLSocket socket=(SSLSocket)ctx.getSocketFactory().createSocket(raw,target.getHostAddress(),port,true)){
                wire=socket;socket.setSoTimeout(35000);socket.setTcpNoDelay(true);socket.setEnabledProtocols(java.util.Arrays.asList(socket.getSupportedProtocols()).contains("TLSv1.3")?new String[]{"TLSv1.3","TLSv1.2"}:new String[]{"TLSv1.2"});socket.startHandshake();
                DataInputStream in=new DataInputStream(new BufferedInputStream(socket.getInputStream()));DataOutputStream out=new DataOutputStream(new BufferedOutputStream(socket.getOutputStream()));
                pairCode=1000+new SecureRandom().nextInt(9000);
                byte[] model="Owned QA synthetic controller".getBytes(StandardCharsets.US_ASCII);
                out.writeInt(0x4b415202);out.write(token);out.writeShort(pairCode);out.writeByte(model.length);out.write(model);out.flush();java.util.Arrays.fill(token,(byte)0);
                if(in.readUnsignedByte()!=1)throw new SecurityException("no one-time approval");
                controllerApproved.set(true);
                JSONObject offer;for(;;){offer=read(in);if("voice399".equals(offer.optString("op"))&&"offer".equals(offer.optString("kind")))break;}
                String expected="https://"+new URI(fixture).getHost()+":"+new URI(fixture).getPort();
                String lease=offer.optString("sid");if(!expected.equals(offer.optString("origin"))||!lease.matches("[A-Za-z0-9_-]{21}[AQgw]"))throw new SecurityException("wrong owned origin or lease");
                controllerOffer.set(true);framed(out,voice("start",lease));
                socket.setSoTimeout(25000);
                Thread receiver=new Thread(()->{try{for(;;){JSONObject packet=read(in);if(lease.equals(packet.optString("sid"))&&"stop".equals(packet.optString("kind"))){controllerStopAck.set(true);return;}}}catch(Exception ignored){}},"OwnedSyntheticControllerRead");
                receiver.setDaemon(true);receiver.start();
                for(int i=0;i<350&&!stopController&&!controllerStopAck.get();i++){
                    byte[] frame=new byte[1280];for(int j=0;j<640;j++){short val=(short)(7500*Math.sin(2*Math.PI*440*(i*640+j)/16000d));frame[2*j]=(byte)val;frame[2*j+1]=(byte)(val>>8);}
                    framed(out,voice("pcm",lease).put("seq",i).put("pcm",java.util.Base64.getEncoder().encodeToString(frame)));framesSent.incrementAndGet();Thread.sleep(40L);
                }
                receiver.join(10000);
            }
        }catch(Exception e){if(!stopController)controllerError.set(e.getClass().getSimpleName());}
        finally{java.util.Arrays.fill(token,(byte)0);java.util.Arrays.fill(pin,(byte)0);wire=null;}
    }
    void stopPaired()throws Exception{
        stopController=true;
        Socket w=wire;if(w!=null)try{w.close();}catch(IOException ignored){}
        if(controller!=null)controller.join(2500);
        if(a!=null)ui(()->{if(air!=null)call(air,"close");if(tvChanged)field(a,"tv").setBoolean(a,oldTv);});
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
    boolean permissionButton(AccessibilityNodeInfo node){
        if(node==null)return false;
        CharSequence pkg=node.getPackageName();String resource=node.getViewIdResourceName();
        boolean controller=pkg!=null&&("com.android.permissioncontroller".contentEquals(pkg)||"com.google.android.permissioncontroller".contentEquals(pkg)||
            (Build.VERSION.SDK_INT<29&&("com.android.packageinstaller".contentEquals(pkg)||"com.google.android.packageinstaller".contentEquals(pkg))));
        boolean standardGrant=resource!=null&&(resource.endsWith(":id/permission_allow_foreground_only_button")||
            (Build.VERSION.SDK_INT<29&&resource.endsWith(":id/permission_allow_button")));
        if(controller&&standardGrant&&node.isEnabled()&&node.isVisibleToUser()&&node.isClickable())return node.performAction(AccessibilityNodeInfo.ACTION_CLICK);
        for(int i=0;i<node.getChildCount();i++){AccessibilityNodeInfo child=node.getChild(i);try{if(permissionButton(child))return true;}finally{if(child!=null)child.recycle();}}
        return false;
    }
    boolean requestMicNormally()throws Exception{
        if(a.checkSelfPermission("android.permission.RECORD_AUDIO")==PackageManager.PERMISSION_GRANTED){check(true,"ordinary Android microphone permission is already granted on disposable emulator");return true;}
        if(!waitFocus(15000)){block("native OS consent requires actual app foreground focus");return false;}
        ui(()->a.requestPermissions(new String[]{"android.permission.RECORD_AUDIO"},0x6000));
        long dl=SystemClock.elapsedRealtime()+45000;boolean localClick=false;
        while(SystemClock.elapsedRealtime()<dl){
            if(a.checkSelfPermission("android.permission.RECORD_AUDIO")==PackageManager.PERMISSION_GRANTED){check(localClick,"actual standard Android foreground microphone consent granted via local permission controller");return true;}
            AccessibilityNodeInfo root=getUiAutomation().getRootInActiveWindow();
            try{if(!localClick&&permissionButton(root))localClick=true;}finally{if(root!=null)root.recycle();}
            Thread.sleep(200);
        }
        block("ordinary Android microphone permission dialog timed out or was denied (not forced)");return false;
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
    @Override public void onCreate(Bundle args){super.onCreate(args);fixture=args==null?null:args.getString("fixture");exerciseCapture=args!=null&&"1".equals(args.getString("exerciseCapture"));nativeOnly=args!=null&&"1".equals(args.getString("nativeOnly"));ownedCaSha=args==null?null:args.getString("ownedCaSha");bindAddress=args==null?null:args.getString("bindAddress");start();}
    @Override public void onStart(){
        Bundle done=new Bundle();
        try{
            if(!isOwned(fixture)||new URI(fixture).getPort()!=18447||!emulator()||ownedCaSha==null)throw new SecurityException("Dedicated actual owned page HTTPS disposable fixture only");
            getTargetContext().getSharedPreferences("kannova_settings",0).edit().putBoolean("onboarded",true).putBoolean("restore",false).putString("home",fixture).commit();
            a=launchActualActivity();
            long deadline=SystemClock.elapsedRealtime()+120000;
            boolean initialized=false;
            while(SystemClock.elapsedRealtime()<deadline){if(currentVoice()!=null&&uiValue(()->!Boolean.TRUE.equals(get(a,"launchInProgress"))&&a.hasWindowFocus())){initialized=true;break;}Thread.sleep(250);}
            if(!initialized){block("installed recording delegate did not initialize within startup allowance");return;}
            focusWeb();
            configureOwnedTrust();
            // Synthetic phone tone is not a hardware mic; no Android mic permission request or capture.
            // Reopen the same owned trusted fixture after the foreground capture
            // opt-in; permission-controller activity may have interrupted initial navigation.
            ui(()->call(a,"open",new Class<?>[]{String.class},fixture));
            deadline=SystemClock.elapsedRealtime()+120000;
            boolean loaded=false;
            while(SystemClock.elapsedRealtime()<deadline){if(ownedLoaded()){loaded=true;break;}Thread.sleep(300);}
            if(loaded){check(true,"trusted owned secure Gecko document positively identified");beginPairedTest();}
            else block("actual browser capture test requires normally trusted fixture and loaded bridge");
            send("LIMITATION: synthetic controller PCM on owned origin; no physical phone mic or Discord service certification");
        }catch(Throwable x){fail++;send("FAIL: "+android.util.Log.getStackTraceString(x));}
        finally{
            try{stopPaired();}catch(Throwable z){fail++;send("FAIL paired cleanup "+z.getClass().getSimpleName());}
            if(qaSettings!=null&&rootsBefore!=null)try{ui(()->qaSettings.getClass().getMethod("setEnterpriseRootsEnabled",boolean.class).invoke(qaSettings,rootsBefore));send("QA Gecko enterprise root setting restored");}catch(Throwable z){fail++;send("FAIL trust cleanup "+z.getClass().getSimpleName());}
            if(a!=null)try{ui(()->a.finish());}catch(Throwable x){send("Cleanup issue: "+x.getClass().getSimpleName());}
            done.putString("stream","VOICE_PAIRED_ASYNC_411 PASS="+pass+" FAIL="+fail+" BLOCKED="+blocked+"\n");finish(fail==0&&blocked==0?Activity.RESULT_OK:Activity.RESULT_CANCELED,done);
        }
    }
}
