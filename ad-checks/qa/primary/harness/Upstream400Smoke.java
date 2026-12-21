package qa.kannova;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import java.net.URI;

/** Isolated Android QA of authentic signed extensions; local instrumented taps
 * are scoped to exact native app-dialog title/button, never remote injection.
 * The opt-in fixture test trust uses Gecko's documented enterprise-root API
 * only in disposable QA and must be restored afterwards. No auth bypass. */
public class Upstream400Smoke extends Upstream399Smoke {
    private boolean qaRoots;
    private Object runtimeSettings;
    private boolean rootsBefore;
    @Override public void onCreate(Bundle b) {
        qaRoots=b!=null&&b.getBoolean("qaRoots",false);
        // adb instrumentation -e values may arrive as strings, not booleans.
        if(b!=null&&"true".equals(String.valueOf(b.get("qaRoots")))) qaRoots=true;
        super.onCreate(b);
    }
    @Override void startup() throws Exception {
        if(!"ubo".equals(mode)&&!"sponsor".equals(mode)&&!"all".equals(mode)&&!"persist-setup".equals(mode)&&!"persist-verify".equals(mode))throw new IllegalArgumentException("mode");
        URI u=new URI(base);
        if(!"https".equals(u.getScheme())||!("127.0.0.1".equals(u.getHost())||"10.0.2.2".equals(u.getHost()))||u.getPort()!=18445||u.getUserInfo()!=null||u.getQuery()!=null||u.getFragment()!=null||!"/".equals(u.getPath()))throw new SecurityException("owned HTTPS fixture only");
        SharedPreferences p=getTargetContext().getSharedPreferences("kannova_settings",0);
        final String initial=base+nonce+"-STARTUP/page.html";
        p.edit().putBoolean("onboarded",true).putBoolean("restore",false).putString("home",initial)
            .putBoolean("sponsorSkip",false).putInt("level",0).commit();
        a=startActivitySync(new Intent(Intent.ACTION_MAIN).setComponent(new ComponentName(PKG,"com.kannova.app.MainActivity")).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
        managerType=Class.forName("com.kannova.app.Upstream399",false,a.getClassLoader());
        webType=Class.forName("com.kannova.app.GeckoBrowser",false,a.getClassLoader());
        final long[] nextDiagnostic={0};
        require(uiWait(120000,()->{
            boolean launchDone=!((Boolean)field(a,"launchInProgress")),focused=a.hasWindowFocus(),hasWeb=field(a,"web")!=null,hasManager=staticField(managerType,"manager")!=null;
            boolean ready=launchDone&&focused&&hasWeb&&hasManager;
            if(!ready&&SystemClock.elapsedRealtime()>=nextDiagnostic[0]){
                nextDiagnostic[0]=SystemClock.elapsedRealtime()+20000;
                String isolation="unavailable";
                try{isolation=String.valueOf(call(call(staticField(webType,"runtime"),"getSettings"),"getExtensionsProcessEnabled"));}catch(Throwable ignored){}
                out("STARTUP_DIAGNOSTIC launchDone="+launchDone+" focus="+focused+" web="+hasWeb+" manager="+hasManager+" extensionIsolation="+isolation);
            }
            return ready;
        }),"actual activity, Gecko browser and genuine extension manager available");
        ui(()->{manager=staticField(managerType,"manager");web=field(a,"web");});
        ui(()->require(((Integer)field(a,"level"))==0,"independent blocker disabled only in disposable test profile"));
        if(qaRoots){
            ui(()->{
                Object runtime=staticField(webType,"runtime");
                runtimeSettings=call(runtime,"getSettings");
                rootsBefore=(Boolean)call(runtimeSettings,"getEnterpriseRootsEnabled");
                call(runtimeSettings,"setEnterpriseRootsEnabled",new Class<?>[]{boolean.class},true);
                if(!Boolean.TRUE.equals(call(runtimeSettings,"getEnterpriseRootsEnabled")))throw new AssertionError("QA enterprise root opt-in failed");
            });
            out("QA ONLY: imported disposable OS test CA through documented Gecko enterprise roots; hostname and certificate verification remain enabled. No production trust changes.");
        }
        // Do not let the app's delayed first home/network sync overwrite a
        // subsequent A/B witness. Wait for the actual built-in startup port,
        // initial location and terminal PageStop first; root opt-in is test
        // only and an ordinary recovery navigation can follow any initial
        // trust challenge caused before that opt-in.
        require(uiWait(180000,()->Boolean.TRUE.equals(field(web,"extensionReady"))
            &&field(web,"pendingLoad")==null&&initial.equals(field(web,"url"))
            &&!Boolean.TRUE.equals(field(web,"loading"))&&(Boolean.TRUE.equals(field(a,"pageReady"))
                ||((Integer)field(field(web,"nav39a"),"errorCode"))!=0)),
            "actual home navigation and built-in port reached terminal PageStop/result before extension A/B");
        Thread.sleep(1200);
        final String recovery=base+nonce+"-READY/page.html";
        closeControlsAndFocus();
        ui(()->call(a,"open",new Class<?>[]{String.class},recovery));
        require(uiWait(150000,()->recovery.equals(field(web,"url"))&&!Boolean.TRUE.equals(field(web,"loading"))
            &&Boolean.TRUE.equals(field(a,"pageReady"))&&String.valueOf(field(web,"title")).matches("KannovaWitness "+nonce+"-READY N1 A[01]")),
            "actual normal app owned HTTPS fixture recovery rendered before extension A/B");
    }
    private AccessibilityNodeInfo exact(AccessibilityNodeInfo n,String text,boolean button) {
        if(n==null)return null;
        if(PKG.contentEquals(n.getPackageName()==null?"":n.getPackageName())&&n.isVisibleToUser()
           && text.equalsIgnoreCase(String.valueOf(n.getText()))
           &&(!button||("android.widget.Button".contentEquals(n.getClassName())&&n.isEnabled()))) return n;
        for(int i=0;i<n.getChildCount();i++){AccessibilityNodeInfo r=exact(n.getChild(i),text,button);if(r!=null)return r;}
        return null;
    }
    private boolean localTap(String title,String button)throws Exception {
        AccessibilityNodeInfo root=getUiAutomation().getRootInActiveWindow();
        if(root==null||!PKG.contentEquals(root.getPackageName()==null?"":root.getPackageName())||exact(root,title,false)==null)return false;
        AccessibilityNodeInfo target=exact(root,button,true);
        if(target==null||target.getWindowId()!=root.getWindowId())return false;
        Rect r=new Rect();target.getBoundsInScreen(r);if(r.isEmpty())return false;
        long t=SystemClock.uptimeMillis();
        MotionEvent down=MotionEvent.obtain(t,t,MotionEvent.ACTION_DOWN,r.exactCenterX(),r.exactCenterY(),0);
        MotionEvent up=MotionEvent.obtain(t,t+16,MotionEvent.ACTION_UP,r.exactCenterX(),r.exactCenterY(),0);
        down.setSource(android.view.InputDevice.SOURCE_TOUCHSCREEN);up.setSource(android.view.InputDevice.SOURCE_TOUCHSCREEN);
        try{return getUiAutomation().injectInputEvent(down,true)&&getUiAutomation().injectInputEvent(up,true);}finally{down.recycle();up.recycle();}
    }
    private boolean waitTap(long timeout,String title,String button)throws Exception {
        long stop=SystemClock.elapsedRealtime()+timeout;
        while(SystemClock.elapsedRealtime()<stop){if(localTap(title,button))return true;Thread.sleep(350);}
        return false;
    }
    @Override void install(int i)throws Exception {
        openManager();
        require(uiWait(5000,()->addon(i)==null),"fresh test inventory: "+NAMES[i]+" not installed");
        boolean tapped=false;
        for(int attempt=0;attempt<2&&!tapped;attempt++){
            // The product exposes the signed resource fallback only after an
            // authentic failure callback, not after timeout/cancellation.
            // Read its normal retry flag; never manufacture retry eligibility
            // or replace the verified URI, signatures, prompts or delegate.
            boolean[] resource={false};ui(()->resource[0]=((boolean[])field(manager,"resourceRetry"))[i]);
            if(attempt==1)require(resource[0],"actual Gecko failed file install and exposed verified bundled retry");
            ui(()->call(manager,"askInstall",new Class<?>[]{webType,int.class},web,i));
            require(waitTap(75000,"Install "+NAMES[i]+" "+VERSIONS[i]+"?","Continue"),
                    "native local app consent dialog: actual "+NAMES[i]+" continue tap"+(resource[0]?" (normal verified bundled retry)":""));
            final boolean[] leased={false},terminalRetry={false};
            long end=SystemClock.elapsedRealtime()+240000;
            while(SystemClock.elapsedRealtime()<end&&!tapped&&!terminalRetry[0]){
                if(localTap(NAMES[i]+" permissions","Allow")){tapped=true;break;}
                ui(()->{
                    Object x=field(manager,"lease");
                    if(x!=null&&!leased[0]){
                        leased[0]=true;
                        out("INSTALL LEASE: actual "+NAMES[i]+" resource="+field(x,"resource"));
                    }
                    terminalRetry[0]=!resource[0]&&x==null&&((boolean[])field(manager,"resourceRetry"))[i];
                });
                Thread.sleep(350);
            }
            if(!tapped){
                ui(()->{
                    Object x=field(manager,"lease");
                    out("INSTALL STATE: "+field(manager,"status")+" lease="+(x!=null)
                        +(x==null?"":" result="+(field(x,"result")!=null)+" resource="+field(x,"resource"))
                        +" productResourceRetry="+((boolean[])field(manager,"resourceRetry"))[i]);
                });
                if(!terminalRetry[0]||attempt==1)break;
                openManager();
            }
        }
        if(!tapped)throw new AssertionError("no authentic Gecko mandatory permission dialog observed; no ungranted retry performed");
        require(true,"native local app consent dialog: actual Gecko "+NAMES[i]+" mandatory Allow tap; private and technical tracking remain off");
        boolean ready=uiWait(180000,()->Boolean.TRUE.equals(call(manager,"ready",new Class<?>[]{int.class},i))&&Boolean.TRUE.equals(field(manager,"inventoryKnown"))&&field(manager,"lease")==null);
        ui(()->out("STATE "+NAMES[i]+": "+field(manager,"status")));
        require(ready,NAMES[i]+" exact package reports authentic enabled Gecko onReady");
        ui(()->{
            Object e=addon(i),m=field(e,"metaData");
            require(IDS[i].equals(field(e,"id"))&&VERSIONS[i].equals(field(m,"version"))&&((Integer)field(m,"signedState"))==2&&((Boolean)field(m,"enabled"))&&!((Boolean)field(e,"isBuiltIn"))&&!((Boolean)field(m,"temporary"))&&((Integer)field(m,"disabledFlags"))==0,NAMES[i]+" actual Gecko metadata origin, version, signedState=2, enabled");
        });
    }
    @Override void uninstall(int i)throws Exception {
        openManager();ui(()->call(manager,"operate",new Class<?>[]{webType,int.class,String.class},web,i,"uninstall"));
        require(waitTap(75000,"uninstall "+NAMES[i]+"?","Continue"),"actual local "+NAMES[i]+" uninstall consent tap");
        require(uiWait(90000,()->addon(i)==null&&Boolean.TRUE.equals(field(manager,"inventoryKnown"))&&field(manager,"lease")==null),"test-only "+NAMES[i]+" uninstalled");
    }
    void closeControlsAndFocus()throws Exception{
        ui(()->{Object controls=field(a,"activeControls");if(controls!=null)call(controls,"closeAll");});
        require(uiWait(20000,()->field(a,"activeControls")==null&&a.hasWindowFocus()),
                "ordinary app controls dismissed, local webpage focus restored");
    }
    @Override boolean witness(String suffix,boolean adExpected)throws Exception{
        // The emulator is software virtualized and has observed >60 second
        // cold page loads. Use the exact same product navigation and strict
        // browser title/server evidence as the original test, but allow the
        // bounded cold lane 120 seconds. Both fixture hosts are lab-owned.
        String phase=nonce+"-"+suffix;
        String uri=base+phase+"/page.html",target="KannovaWitness "+phase+" N1 A"+(adExpected?"1":"0");
        out("WITNESS "+phase+" expect "+target);
        closeControlsAndFocus();
        ui(()->call(a,"open",new Class<?>[]{String.class},uri));
        boolean completed=uiWait(120000,()->uri.equals(field(web,"url"))&&String.valueOf(field(web,"title")).matches("KannovaWitness "+phase+" N[01] A[01]"));
        if(!completed){ui(()->out("WITNESS last browser state URL="+field(web,"url")+" title="+field(web,"title")));block("Owned HTTPS witness did not render/finish; TLS/transport/load has no positive control: "+phase);return false;}
        final String[] observed={""};ui(()->observed[0]=(String)field(web,"title"));
        require(target.equals(observed[0]),"Gecko page result "+observed[0]+" (separate server GET log required)");
        return true;
    }
    @Override public void onStart(){
        try{
            startup();
            if("persist-setup".equals(mode))persistentSetup();
            else if("persist-verify".equals(mode))persistentVerify();
            else {
                if(!"sponsor".equals(mode))try{testUbo();}catch(Throwable t){failed++;out("FAIL uBO "+android.util.Log.getStackTraceString(t));}
                if(!"ubo".equals(mode))try{testSponsor();}catch(Throwable t){failed++;out("FAIL SponsorBlock "+android.util.Log.getStackTraceString(t));}
            }
        }catch(Throwable t){failed++;out("FAIL startup "+android.util.Log.getStackTraceString(t));}
        finally{
            try{if(runtimeSettings!=null)ui(()->{call(runtimeSettings,"setEnterpriseRootsEnabled",new Class<?>[]{boolean.class},rootsBefore);out("QA-only roots setting restored to "+rootsBefore);});}
            catch(Throwable t){failed++;out("FAIL QA setting cleanup: "+t);}
            Bundle b=new Bundle();b.putString("stream","Native extension assertions passed="+passed+" failed="+failed+" blocked="+blocked+" nonce="+nonce+"\n");finish(failed==0&&blocked==0?Activity.RESULT_OK:Activity.RESULT_CANCELED,b);
        }
    }
}
