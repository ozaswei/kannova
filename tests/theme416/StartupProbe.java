package dev.kannova.themeprobe;

import android.app.*;
import android.content.*;
import android.os.Bundle;
import android.view.*;
import android.widget.TextView;
import java.lang.reflect.*;
import org.json.*;

/** Exclusive to the disposable, test-signed emulator. No contact with a real blocked site. */
public class StartupProbe extends Instrumentation {
    private final Bundle report=new Bundle();
    private int n;
    private Activity a;
    private boolean hold,permission,fresh;
    private Class<?> landing,main,gecko,geo;
    private SharedPreferences prefs;
    private static final String SITE="https://cars.example/list", TEST="https://other.example/";
    private static final Class<?>[] NONE={};
    private static Field f(Object o,String k)throws Exception{
        Field field=o.getClass().getDeclaredField(k);field.setAccessible(true);return field;
    }
    private static Object get(Object o,String k)throws Exception{return f(o,k).get(o);}
    private static Object call(Object target,String key,Class<?>[] args,Object... values)throws Exception{
        Class<?> cls=target instanceof Class?(Class<?>)target:target.getClass();
        Method m=cls.getDeclaredMethod(key,args);m.setAccessible(true);
        return m.invoke(target instanceof Class?null:target,values);
    }
    private void test(boolean ok,String why){
        if(!ok)throw new AssertionError(why);
        n++;
    }
    private static View find(View v,String title) {
        if(v instanceof TextView && title.equals(((TextView)v).getText().toString()))return v;
        if(v instanceof ViewGroup)for(int i=0;i<((ViewGroup)v).getChildCount();i++){
            View found=find(((ViewGroup)v).getChildAt(i),title);if(found!=null)return found;
        }
        return null;
    }
    private void click(View r,String label) {
        View v=find(r,label);
        while(v!=null && !v.isClickable()) v=v.getParent() instanceof View?(View)v.getParent():null;
        test(v!=null && v.isEnabled() && v.performClick(),label);
    }
    private Object panel(String kind)throws Exception{
        Object panel=get(a,"activeControls");
        test(panel!=null && kind.equals(get(panel,"kind")),"expected "+kind);
        test(((Dialog)get(panel,"dialog")).isShowing(),kind+" visible");
        return panel;
    }
    private interface Step {void run() throws Exception;}
    private void ui(Step step) throws Exception {
        Exception[] error={null};
        runOnMainSync(()->{
            try{step.run();}catch(Throwable t){error[0]=new Exception(t);}
        });
        if(error[0]!=null)throw error[0];
    }
    private void focus() throws Exception {
        for(int i=0;i<250 && !a.hasWindowFocus();i++)Thread.sleep(100);
        test(a.hasWindowFocus(),"activity regained focus");
    }
    private Object delegate,session,browser,location,answer;
    private Class<?> content,callback;
    private void ask(String uri,String frame) throws Exception {
        ui(()->{
            Constructor<?> ctor=content.getDeclaredConstructor();
            ctor.setAccessible(true);
            Object p=ctor.newInstance();
            f(p,"uri").set(p,uri);f(p,"thirdPartyOrigin").set(p,frame);
            answer=call(delegate,"onContentPermissionRequest",new Class<?>[]{session.getClass(),content},session,p);
        });
    }
    private void expect(int value,String label) throws Exception {
        test(((Integer)call(answer,"poll",new Class<?>[]{long.class},15000L))==value,label);
    }
    private void android(boolean expected,String... permissions)throws Exception {
        ui(()->{
            String[] action={null};
            Object proxy=Proxy.newProxyInstance(a.getClassLoader(),new Class<?>[]{callback},(o,m,vals)->{action[0]=m.getName();return null;});
            call(delegate,"onAndroidPermissionsRequest",new Class<?>[]{session.getClass(),String[].class,callback},session,permissions,proxy);
            test((expected?"grant":"reject").equals(action[0]),"permission result "+action[0]);
        });
    }
    private void respond(int which)throws Exception{
        ui(()->{
            AlertDialog alert=(AlertDialog)get(location,"dialog");
            test(alert!=null && alert.isShowing(),"real consent prompt");
            test(alert.getButton(which).performClick(),"click consent button");
        });
    }
    private void geolocation() throws Exception {
        final String fine="android.permission.ACCESS_FINE_LOCATION",approx="android.permission.ACCESS_COARSE_LOCATION";
        test(a.checkSelfPermission(approx)==0 && a.checkSelfPermission(fine)!=0,"only approximate granted on disposable device");
        String d="org.mozilla.geckoview.GeckoSession$PermissionDelegate$";
        content=a.getClassLoader().loadClass(d+"ContentPermission");
        callback=a.getClassLoader().loadClass(d+"Callback");
        ui(()->{
            call(panel("bookmarkHome"),"closeAll",NONE);
            browser=get(a,"web");session=get(browser,"session");
            delegate=call(session,"getPermissionDelegate",NONE);
            location=get(get(a,"startup418"),"location");
            f(browser,"url").set(browser,SITE);
            f(a,"current").set(a,SITE);
        });
        focus();
        ask(SITE,null);expect(2,"off by default, including when OS grants");
        prefs.edit().putBoolean("askLocation418",true).commit();
        ask("http://cars.example",null);expect(2,"HTTP");
        ask(SITE,TEST);expect(2,"third-party frame");
        ask("https://cars.example:444",null);expect(2,"port mismatch");
        ui(()->f(a,"privateSession").setBoolean(a,true));
        ask(SITE,null);expect(2,"private");
        ui(()->f(a,"privateSession").setBoolean(a,false));
        android(false,fine);
        ask(SITE,null);respond(-2);expect(2,"deny");focus();
        ask(SITE,null);expect(2,"no repeating prompt");
        ui(()->call(geo,"reset",new Class<?>[]{gecko},browser));
        ask(SITE,"https://cars.example");respond(-1);expect(1,"explicit consent");
        android(true,fine,approx);android(false,fine);
        focus();
        ui(()->call(geo,"reset",new Class<?>[]{gecko},browser));
        ask(SITE,null);
        ui(()->call(geo,"reset",new Class<?>[]{gecko},browser));
        expect(2,"navigation cancels pending prompt");
        android(false,approx);
        focus();
        ask(SITE,null);respond(-1);expect(1,"new document");
        android(false,approx,"android.permission.CAMERA");
        focus();
        ui(()->call(geo,"reset",new Class<?>[]{gecko},browser));
        ask(SITE,null);respond(-1);expect(1,"grant for expiry check");
        ui(()->f(location,"allowedUntil").setLong(location,1L));
        android(false,approx);
        prefs.edit().remove("askLocation418").remove("bookmarkHome418").commit();
    }
    private void runTests()throws Exception{
        Object b=get(a,"web"),c=panel("bookmarkHome");
        test(get(b,"pendingLoad")==null,"no queued load");
        test(!SITE.equals(get(b,"url"))&&!TEST.equals(get(b,"url")),"no remote site");
        test(SITE.equals(get(a,"home")),"saved site retained");
        View r=(View)get(c,"content");
        test(find(r,"Pin8")!=null,"beyond first six");
        test(find(r,"Rejected")==null,"invalid bookmark rejected");
        if(hold)test(find(r,"Automatic visits to a blocked site are paused.")!=null,"held at launch");
        click(r,"Startup settings");
        Object settings=panel("settings");
        test(find((View)get(settings,"content"),"On startup")!=null,"startup picker");
        call(settings,"goBack",NONE);
        c=panel("bookmarkHome");
        click((View)get(c,"content"),"Main Control");
        Object mainPanel=panel("main");
        call(mainPanel,"closeAll",NONE);
        call(a,"home418",NONE);
        c=panel("bookmarkHome");
        call(c,"closeAll",NONE);
        test(get(a,"activeControls")==null,"close");
        Class<?>[] owner={main};
        test((Integer)call(landing,"mode",owner,a)==(hold?1:0),"mode held");
        call(landing,"choose",new Class<?>[]{main,int.class},a,2);
        test(prefs.getBoolean("restore",false)&&!prefs.contains("pausedStartupHost418"),"restore selected");
        call(a,"setStartupPage",new Class<?>[]{String.class},SITE);
        test((Integer)call(landing,"mode",owner,a)==1,"website selected");
        call(landing,"choose",new Class<?>[]{main,int.class},a,0);
        test(!(Boolean)call(a,"isStartupPage",new Class<?>[]{String.class},SITE),"old home is no longer selected");
        test((Boolean)call(landing,"local",owner,a),"local active");
        test(!prefs.getBoolean("askLocation418",false),"geolocation opt-in");
        for(String bad:new String[]{"http://cars.example","https://user@cars.example/","javascript:0","data:,x","https:///bad"})
            test("".equals(call(geo,"origin",new Class<?>[]{String.class},bad)),"denied "+bad);
        test("https://cars.example".equals(call(geo,"origin",new Class<?>[]{String.class},"https://CARS.EXAMPLE:443/path?q=a")),"canonical origin");
        // Hold navigation in the pre-extension queue for deterministic duplicate testing.
        f(b,"extensionReady").setBoolean(b,false);
        call(a,"home418",NONE);
        c=panel("bookmarkHome");
        click((View)get(c,"content"),"Pin1");
        test(SITE.equals(get(b,"pendingLoad")),"selected bookmark only");
        Object state=get(a,"startup418");
        long before=f(state,"requestedAt").getLong(state);
        call(a,"open",new Class<?>[]{String.class},SITE);
        test(f(state,"requestedAt").getLong(state)==before,"double activation suppressed");
        Class<?>[] gate={gecko,JSONObject.class};
        JSONObject deny=new JSONObject().put("url",TEST).put("accessDenied418",true);
        call(landing,"refused",gate,b,deny);
        test(!prefs.contains("pausedStartupHost418"),"stale event ignored");
        call(landing,"refused",gate,b,deny.put("url",SITE));
        test("cars.example".equals(prefs.getString("pausedStartupHost418","")),"host only");
        test((Boolean)call(landing,"stopRecovery",new Class<?>[]{main,String.class},a,SITE),"no crash retry");
        test(!(Boolean)call(landing,"paused",new Class<?>[]{main,String.class},a,TEST),"other host unaffected");
        test((Boolean)call(landing,"paused",new Class<?>[]{main,String.class},a,"https://www.cars.example/"),"www matches");
        test(!(Boolean)call(landing,"paused",new Class<?>[]{main,String.class},a,"https://cars.example.evil/"),"label boundary");
        f(b,"pendingLoad").set(b,null);
        Bundle saved=new Bundle();saved.putString("geckoUrl",SITE);
        call(b,"restoreState",new Class<?>[]{Bundle.class},saved);
        test(get(b,"pendingLoad")==null,"no automatic restore of denied page");
        call(panel("bookmarkHome"),"closeAll",NONE);
        call(a,"open",new Class<?>[]{String.class},TEST);
        test(TEST.equals(get(b,"pendingLoad")),"second URL works");
        f(b,"pendingLoad").set(b,null);
        prefs.edit().remove("bookmarkHome418").remove("pausedStartupHost418").commit();
    }
    private void firstLaunch()throws Exception{
        ui(()->{
            Object setup=panel("setup415");
            test(get(get(a,"web"),"pendingLoad")==null,"no website before consent");
            click((View)get(setup,"content"),"Not now");
        });
        for(int i=0;i<250 && get(a,"activeControls")==null;i++)Thread.sleep(100);
        ui(()->{
            Object empty=panel("bookmarkHome");
            test((Boolean)call(landing,"local",new Class<?>[]{main},a),"new install local");
            test(get(get(a,"web"),"pendingLoad")==null,"no website after welcome");
            View content=(View)get(empty,"content");
            test(find(content,"Open Main Control, visit a website and choose Add bookmark to save it here.")!=null,
                 "empty homepage help");
            call(empty,"closeAll",NONE);
            click((View)get(a,"root"),"Open bookmark home");
            Object home=panel("bookmarkHome");
            click((View)get(home,"content"),"Main Control");
            call(panel("main"),"closeAll",NONE);
            test(prefs.getBoolean("onboarded",false),"setup acknowledged");
        });
    }
    @Override public void onCreate(Bundle args){fresh=args!=null && "yes".equals(args.getString("fresh"));permission=args!=null && "yes".equals(args.getString("location"));hold=args!=null && "yes".equals(args.getString("hold"));start();}
    @Override public void onStart(){
        try{
            prefs=getTargetContext().getSharedPreferences("kannova_settings",0);
            JSONArray items=new JSONArray();
            for(int i=1;i<=8;i++)items.put(new JSONObject().put("name","Pin"+i).put("url",i==1?SITE:"https://test"+i+".example/"));
            items.put(new JSONObject().put("name","Rejected").put("url","javascript:alert(1)"));
            prefs.edit().putBoolean("onboarded",true).putBoolean("bookmarkHome418",!hold)
                 .putBoolean("restore",false).putString("home",SITE).putString("last",TEST)
                 .putString("pausedStartupHost418",hold?"cars.example":null).putString("favorites",items.toString())
                 .remove("askLocation418").commit();
            if(fresh)prefs.edit().remove("onboarded").remove("home").remove("last").remove("restore")
                .remove("favorites").remove("pausedStartupHost418").remove("bookmarkHome418").commit();
            a=startActivitySync(new Intent(Intent.ACTION_MAIN).setClassName(getTargetContext(),"com.kannova.app.MainActivity")
                 .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
            main=a.getClass();
            landing=a.getClassLoader().loadClass("com.kannova.app.Startup418");
            geo=a.getClassLoader().loadClass("com.kannova.app.Location418");
            gecko=a.getClassLoader().loadClass("com.kannova.app.GeckoBrowser");
            for(int i=0;i<200 && get(a,"activeControls")==null;i++)Thread.sleep(100);
            if(fresh)firstLaunch();
            else if(permission)geolocation();
            else runOnMainSync(()->{try{runTests();}catch(Throwable e){report.putString("error",android.util.Log.getStackTraceString(e));}});
        }catch(Throwable e){report.putString("error",android.util.Log.getStackTraceString(e));}
        report.putInt("passed",n);
        finish(report.containsKey("error")?1:Activity.RESULT_OK,report);
    }
}
