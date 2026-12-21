package qa.kannova;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Instrumentation;
import android.content.ComponentName;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.SystemClock;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;
import java.lang.reflect.*;
import java.net.URI;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicReference;

/** Disposable Android qualification, actual app/Gecko classes.
 * No signature or certificate overrides, no remote service account, no spoofed ready event.
 * Only stock app dialogs authorize installs; the localhost fixture is owned. */
public class Upstream399Smoke extends Instrumentation {
    static final String PKG="com.kannova.app.edition";
    static final String[] NAMES={"uBlock Origin","SponsorBlock"}, VERSIONS={"1.77.4","6.1.7"},
        IDS={"uBlock0@raymondhill.net","sponsorBlocker@ajay.app"};
    Activity a;
    Object manager,web;
    Class<?> managerType,webType;
    String base,nonce,mode;
    int passed,failed,blocked;
    interface Step {void run()throws Exception;}
    interface Predicate {boolean test()throws Exception;}
    static Object field(Object o,String n)throws Exception{
        Field f=o.getClass().getDeclaredField(n);f.setAccessible(true);return f.get(o);
    }
    static Object staticField(Class<?> c,String n)throws Exception{Field f=c.getDeclaredField(n);f.setAccessible(true);return f.get(null);}
    static Object call(Object o,String n,Class<?>[] ts,Object...args)throws Exception{
        Method m=o.getClass().getDeclaredMethod(n,ts);m.setAccessible(true);return m.invoke(o,args);
    }
    static Object call(Object o,String n)throws Exception{return call(o,n,new Class<?>[0]);}
    static Object staticCall(Class<?> c,String n,Class<?>[] ts,Object...args)throws Exception{
        Method m=c.getDeclaredMethod(n,ts);m.setAccessible(true);return m.invoke(null,args);
    }
    void ui(Step s)throws Exception{
        AtomicReference<Throwable> e=new AtomicReference<>();
        runOnMainSync(()->{try{s.run();}catch(Throwable t){e.set(t);}});
        if(e.get()!=null)throw new AssertionError(e.get());
    }
    boolean uiWait(long ms,Predicate p)throws Exception{
        long end=SystemClock.elapsedRealtime()+ms;
        do{boolean[] ok={false};ui(()->ok[0]=p.test());if(ok[0])return true;Thread.sleep(350);}
        while(SystemClock.elapsedRealtime()<end);
        return false;
    }
    void out(String s){Bundle b=new Bundle();b.putString("stream",s+"\n");sendStatus(0,b);}
    void require(boolean yes,String s){if(!yes)throw new AssertionError(s);passed++;out("PASS: "+s);}
    void block(String s){blocked++;out("BLOCKED: "+s);}
    @Override public void onCreate(Bundle b){
        super.onCreate(b);
        base=b==null?null:b.getString("fixture");
        mode=b==null?"all":b.getString("mode","all");
        nonce="ext-"+UUID.randomUUID().toString().substring(0,10);
        start();
    }
    void startup()throws Exception{
        if(!"ubo".equals(mode)&&!"sponsor".equals(mode)&&!"all".equals(mode)&&!"persist-setup".equals(mode)&&!"persist-verify".equals(mode))throw new IllegalArgumentException("mode");
        URI u=new URI(base);
        if(!"https".equals(u.getScheme())||!"127.0.0.1".equals(u.getHost())||u.getPort()!=18445||u.getUserInfo()!=null||u.getQuery()!=null||u.getFragment()!=null||!"/".equals(u.getPath()))throw new SecurityException("owned HTTPS fixture only");
        SharedPreferences p=getTargetContext().getSharedPreferences("kannova_settings",0);
        p.edit().putBoolean("onboarded",true).putBoolean("restore",false).putString("home","about:blank")
            .putBoolean("sponsorSkip",false).putInt("level",0).commit();
        a=startActivitySync(new Intent(Intent.ACTION_MAIN).setComponent(new ComponentName(PKG,"com.kannova.app.MainActivity")).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
        managerType=Class.forName("com.kannova.app.Upstream399",false,a.getClassLoader());
        webType=Class.forName("com.kannova.app.GeckoBrowser",false,a.getClassLoader());
        require(uiWait(120000,()->!((Boolean)field(a,"launchInProgress"))&&a.hasWindowFocus()&&field(a,"web")!=null&&staticField(managerType,"manager")!=null),
            "actual activity, Gecko browser and genuine extension manager available");
        ui(()->{manager=staticField(managerType,"manager");web=field(a,"web");});
        ui(()->require(((Integer)field(a,"level"))==0,"independent blocker disabled only in disposable test profile"));
    }
    Object addon(int index)throws Exception{return ((Object[])field(manager,"installed"))[index];}
    void openManager()throws Exception{
        ui(()->staticCall(managerType,"show",new Class<?>[]{a.getClass()},a));
        require(uiWait(135000,()->(Boolean)call(manager,"canStart",new Class<?>[]{webType},web)),"actual manager inventory known and local focus");
    }
    AlertDialog focused()throws Exception{
        Object d=staticCall(Class.forName("com.kannova.app.LegacyDialogs",false,a.getClassLoader()),"focused",new Class<?>[]{a.getClass()},a);
        return d instanceof AlertDialog&&((AlertDialog)d).isShowing()?(AlertDialog)d:null;
    }
    boolean clickExpected(String expectedButton,String expectedTitle)throws Exception{
        AlertDialog d=focused();
        if(d==null||!d.getWindow().getDecorView().hasWindowFocus())return false;
        int id=a.getResources().getIdentifier("alertTitle","id","android");
        View title=d.findViewById(id);
        if(!(title instanceof TextView)||!expectedTitle.contentEquals(((TextView)title).getText()))return false;
        Button b=d.getButton(AlertDialog.BUTTON_POSITIVE);
        if(b==null||!expectedButton.contentEquals(b.getText()))return false;
        b.performClick();return true;
    }
    void install(int i)throws Exception{
        openManager();
        require(uiWait(5000,()->addon(i)==null),"fresh test inventory: "+NAMES[i]+" not installed");
        ui(()->call(manager,"askInstall",new Class<?>[]{webType,int.class},web,i));
        require(uiWait(30000,()->clickExpected("Continue","Install "+NAMES[i]+" "+VERSIONS[i]+"?")),"real "+NAMES[i]+" install confirmation");
        require(uiWait(150000,()->clickExpected("Allow",NAMES[i]+" permissions")),"real Gecko "+NAMES[i]+" mandatory permission prompt; private and telemetry off");
        boolean ready=uiWait(300000,()->Boolean.TRUE.equals(call(manager,"ready",new Class<?>[]{int.class},i))
                &&Boolean.TRUE.equals(field(manager,"inventoryKnown"))&&field(manager,"lease")==null);
        ui(()->out("STATE "+NAMES[i]+": "+field(manager,"status")));
        require(ready,NAMES[i]+" exact package reports authentic enabled Gecko onReady");
        ui(()->{
            Object e=addon(i),m=field(e,"metaData");
            require(IDS[i].equals(field(e,"id"))&&VERSIONS[i].equals(field(m,"version"))
                &&((Integer)field(m,"signedState"))==2&&((Boolean)field(m,"enabled"))&&!((Boolean)field(e,"isBuiltIn"))
                &&!((Boolean)field(m,"temporary"))&&((Integer)field(m,"disabledFlags"))==0,
                NAMES[i]+" actual Gecko metadata origin, version, signedState=2, enabled");
        });
    }
    void options(int i)throws Exception{
        // The actual app opens a separate, origin-scoped Gecko session.
        if(!uiWait(15000,()->Boolean.TRUE.equals(call(manager,"canStart",new Class<?>[]{webType},web))))openManager();
        ui(()->call(manager,"openOptions",new Class<?>[]{webType,int.class},web,i));
        require(uiWait(30000,()->field(manager,"options")!=null),"actual "+NAMES[i]+" settings dialog opens");
        AtomicReference<Object> o=new AtomicReference<>(), sess=new AtomicReference<>();
        AtomicReference<String> expected=new AtomicReference<>();
        ui(()->{
            o.set(field(manager,"options"));sess.set(field(o.get(),"session"));
            expected.set((String)field(field(addon(i),"metaData"),"optionsPageUrl"));
        });
        require(uiWait(60000,()->expected.get().equals(field(o.get(),"currentUri"))),"real "+NAMES[i]+" settings location is registered signed extension options URI");
        // Observe the authentic Gecko page-stop after a normal reload where
        // this scoped session has no product progress delegate.
        AtomicReference<Boolean> pageStop=new AtomicReference<>();
        ui(()->{
            Object s=sess.get();
            Class<?> p=Class.forName("org.mozilla.geckoview.GeckoSession$ProgressDelegate",false,a.getClassLoader());
            if(call(s,"getProgressDelegate")!=null)throw new AssertionError("not overwriting product delegate");
            Object d=Proxy.newProxyInstance(a.getClassLoader(),new Class<?>[]{p},(obj,m,args)->{
                if(m.getName().equals("onPageStop")&&args!=null&&args.length==2)pageStop.set((Boolean)args[1]);return null;
            });
            call(s,"setProgressDelegate",new Class<?>[]{p},d);
            call(s,"reload");
        });
        require(uiWait(90000,()->Boolean.TRUE.equals(pageStop.get())&&expected.get().equals(field(o.get(),"currentUri"))),"real "+NAMES[i]+" settings Gecko successful page-stop at registered URI");
        ui(()->call(manager,"closeOptions"));
    }
    boolean witness(String suffix, boolean adExpected)throws Exception{
        String phase=nonce+"-"+suffix;
        String uri=base+phase+"/page.html", target="KannovaWitness "+phase+" N1 A"+(adExpected?"1":"0");
        out("WITNESS "+phase+" expect "+target);
        ui(()->call(a,"open",new Class<?>[]{String.class},uri));
        boolean completed=uiWait(60000,()->uri.equals(field(web,"url"))&&String.valueOf(field(web,"title")).matches("KannovaWitness "+phase+" N[01] A[01]"));
        if(!completed){block("Owned HTTPS witness did not render/finish; TLS/transport/load has no positive control: "+phase);return false;}
        final String[] observed={""};ui(()->observed[0]=(String)field(web,"title"));
        require(target.equals(observed[0]),"Gecko page result "+observed[0]+" (separate server GET log required)");
        return true;
    }
    void uninstall(int i)throws Exception{
        openManager();
        ui(()->call(manager,"operate",new Class<?>[]{webType,int.class,String.class},web,i,"uninstall"));
        require(uiWait(30000,()->clickExpected("Continue","uninstall "+NAMES[i]+"?")),"real "+NAMES[i]+" test cleanup consent");
        require(uiWait(90000,()->addon(i)==null&&Boolean.TRUE.equals(field(manager,"inventoryKnown"))&&field(manager,"lease")==null),"test-only "+NAMES[i]+" uninstalled");
    }
    void testUbo()throws Exception{
        openManager();
        require(uiWait(3000,()->addon(0)==null&&addon(1)==null),"A/B fresh profile with neither extension installed");
        boolean a0=witness("A0",true);
        install(0);
        if(a0)witness("B",false);else block("uBO network comparison unavailable without A0 positive control");
        options(0);
        uninstall(0);
        if(a0)witness("A1",true);
    }
    void testSponsor()throws Exception{
        install(1);
        options(1);
        block("Actual SponsorBlock segment skip requires legitimate YouTube page and SponsorBlock data service; this loopback page cannot execute signed YouTube-only content scripts.");
        uninstall(1);
    }
    void persistentSetup()throws Exception {
        openManager();
        require(uiWait(5000,()->addon(0)==null&&addon(1)==null),"disposable persistence setup starts with neither add-on");
        install(0);options(0);
        install(1);options(1);
        require(uiWait(5000,()->Boolean.TRUE.equals(call(manager,"ready",new Class<?>[]{int.class},0))&&Boolean.TRUE.equals(call(manager,"ready",new Class<?>[]{int.class},1))&&field(manager,"lease")==null),
                "both authentic add-ons ready before deliberate ordinary process restart");
        out("PERSISTENCE SETUP ONLY: keep this disposable profile, stop app process normally, run persist-verify; no user profile");
    }
    void persistentVerify()throws Exception {
        openManager();
        require(uiWait(300000,()->Boolean.TRUE.equals(field(manager,"inventoryKnown"))&&addon(0)!=null&&addon(1)!=null
                &&Boolean.TRUE.equals(call(manager,"ready",new Class<?>[]{int.class},0))&&Boolean.TRUE.equals(call(manager,"ready",new Class<?>[]{int.class},1))),
                "fresh process observed real startup readiness for both persisted add-ons (no disable/enable or reinstall)");
        for(int i=0;i<2;i++){
            final int j=i;
            ui(()->{
                Object e=addon(j),m=field(e,"metaData");
                require(IDS[j].equals(field(e,"id"))&&VERSIONS[j].equals(field(m,"version"))&&((Integer)field(m,"signedState"))==2
                    &&((Boolean)field(m,"enabled"))&&!((Boolean)field(e,"isBuiltIn"))&&!((Boolean)field(m,"temporary"))&&((Integer)field(m,"disabledFlags"))==0,
                    NAMES[j]+" authentic signed persisted metadata after fresh startup");
            });
            options(i);uninstall(i);
        }
        require(uiWait(10000,()->addon(0)==null&&addon(1)==null&&Boolean.TRUE.equals(field(manager,"inventoryKnown"))),"persisted qualification cleanup removed both test-only packages");
    }
    @Override public void onStart(){
        try{
            startup();
            if("persist-setup".equals(mode)){persistentSetup();}
            else if("persist-verify".equals(mode)){persistentVerify();}
            else {
            if(!"sponsor".equals(mode)){
                try{testUbo();}catch(Throwable t){failed++;out("FAIL uBO "+android.util.Log.getStackTraceString(t));}
            }
            if(!"ubo".equals(mode)){
                try{testSponsor();}catch(Throwable t){failed++;out("FAIL SponsorBlock "+android.util.Log.getStackTraceString(t));}
            }
            }
        }catch(Throwable t){failed++;out("FAIL startup "+android.util.Log.getStackTraceString(t));}
        finally{Bundle b=new Bundle();b.putString("stream","Native extension assertions passed="+passed+" failed="+failed+" blocked="+blocked+" nonce="+nonce+"\n");finish(failed==0&&blocked==0?Activity.RESULT_OK:Activity.RESULT_CANCELED,b);}
    }
}
