package qa.kannova;

import android.app.AlertDialog;
import android.os.Bundle;
import android.os.SystemClock;
import android.graphics.Rect;
import android.view.MotionEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import java.util.*;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicReference;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

/** Native controlled *genuine signed* SponsorBlock fixture, separate from public
 * YouTube service qualification. Uses only the disposable owned localhost API
 * and fixture video, documented engine permission manager after local consent,
 * normal publisher options UI, real HTML5 video playback, and independent server
 * evidence. No direct extension storage writes or fabricated media clock. */
public class SponsorOwnedSigned400 extends Upstream400Smoke {
    static final String ORIGIN="https://localhost:18448", VID="K400Owned01";
    static final String[] DOMAINS={"localhost","qa1.localhost","qa2.localhost","qa3.localhost","qa4.localhost"};
    static final String[] EMPTY={};
    static final String[] ORIGINS=new String[10];
    static {
        int i=0;for(String d:DOMAINS)for(String scheme:new String[]{"https://","http://"})ORIGINS[i++]=scheme+"*."+d+"/*";
    }
    AccessibilityNodeInfo root(){return getUiAutomation().getRootInActiveWindow();}
    String label(AccessibilityNodeInfo n){CharSequence t=n.getText();return t==null?"":t.toString();}
    List<AccessibilityNodeInfo> all(AccessibilityNodeInfo n){
        ArrayList<AccessibilityNodeInfo> l=new ArrayList<>();if(n!=null){l.add(n);for(int i=0;i<n.getChildCount();i++)l.addAll(all(n.getChild(i)));}return l;
    }
    List<AccessibilityNodeInfo> visibleText(String exact){
        ArrayList<AccessibilityNodeInfo> matches=new ArrayList<>();
        for(AccessibilityNodeInfo n:all(root()))if(n.isVisibleToUser()&&PKG.contentEquals(n.getPackageName()==null?"":n.getPackageName())
            &&(exact.equalsIgnoreCase(label(n))||exact.equalsIgnoreCase(String.valueOf(n.getContentDescription()))))matches.add(n);
        return matches;
    }
    boolean tap(AccessibilityNodeInfo n)throws Exception{
        if(n==null||!n.isVisibleToUser()||!PKG.contentEquals(n.getPackageName()==null?"":n.getPackageName()))return false;
        Rect r=new Rect();n.getBoundsInScreen(r);if(r.isEmpty())return false;
        long t=SystemClock.uptimeMillis();
        MotionEvent d=MotionEvent.obtain(t,t,MotionEvent.ACTION_DOWN,r.exactCenterX(),r.exactCenterY(),0);
        MotionEvent u=MotionEvent.obtain(t,t+16,MotionEvent.ACTION_UP,r.exactCenterX(),r.exactCenterY(),0);
        d.setSource(android.view.InputDevice.SOURCE_TOUCHSCREEN);u.setSource(android.view.InputDevice.SOURCE_TOUCHSCREEN);
        try{return getUiAutomation().injectInputEvent(d,true)&&getUiAutomation().injectInputEvent(u,true);}
        finally{d.recycle();u.recycle();}
    }
    boolean waitVisibleTap(String label,long timeout)throws Exception{
        long end=SystemClock.elapsedRealtime()+timeout;
        while(SystemClock.elapsedRealtime()<end){
            List<AccessibilityNodeInfo> hits=visibleText(label);if(hits.size()==1&&tap(hits.get(0)))return true;
            Thread.sleep(350);
        }
        return false;
    }
    Boolean checkedNear(String text){
        for(AccessibilityNodeInfo n:visibleText(text))for(int i=0;n!=null&&i<4;i++,n=n.getParent()){
            ArrayList<AccessibilityNodeInfo> boxes=new ArrayList<>();
            for(AccessibilityNodeInfo c:all(n))if(c.isVisibleToUser()&&c.isCheckable())boxes.add(c);
            if(boxes.size()==1)return boxes.get(0).isChecked();
            if(boxes.size()>1)return null;
        }
        return null;
    }
    boolean scrollOptions(){
        for(AccessibilityNodeInfo n:all(root()))if(n.isVisibleToUser()&&n.isScrollable()&&
             n.getActionList().contains(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD)&&
             n.performAction(AccessibilityNodeInfo.ACTION_SCROLL_FORWARD))return true;
        return false;
    }
    Object result(Object gecko)throws Exception{
        AtomicReference<Object> value=new AtomicReference<>();AtomicReference<Throwable> error=new AtomicReference<>();AtomicBoolean done=new AtomicBoolean();
        ui(()->{
            Method accept=null;
            for(Method m:gecko.getClass().getMethods())if("accept".equals(m.getName())&&m.getParameterTypes().length==2){accept=m;break;}
            if(accept==null)throw new AssertionError("GeckoResult accept API unavailable");
            Class<?>[] types=accept.getParameterTypes();
            Object success=Proxy.newProxyInstance(a.getClassLoader(),new Class<?>[]{types[0]},(o,m,args)->{if(args!=null&&args.length==1){value.set(args[0]);done.set(true);}return null;});
            Object failure=Proxy.newProxyInstance(a.getClassLoader(),new Class<?>[]{types[1]},(o,m,args)->{if(args!=null&&args.length==1){if(args[0] instanceof Throwable)error.set((Throwable)args[0]);done.set(true);}return null;});
            accept.invoke(gecko,success,failure);
        });
        long end=SystemClock.elapsedRealtime()+30000;
        while(!done.get()&&SystemClock.elapsedRealtime()<end)Thread.sleep(250);
        if(error.get()!=null)throw new AssertionError(error.get());
        if(!done.get())throw new AssertionError("GeckoResult asynchronous decision timed out");
        return value.get();
    }
    void ownPermission(boolean grant)throws Exception{
        if(grant){
            AtomicBoolean consent=new AtomicBoolean();
            ui(()->new AlertDialog.Builder(a).setTitle("Owned QA fixture scope")
                .setMessage("Allow authentic SponsorBlock on reserved localhost fixture domains only? No private browsing, telemetry or public domains. Test-only consent.")
                .setNegativeButton("Cancel",null).setPositiveButton("Allow fixture only",(d,w)->consent.set(true)).show());
            long end=SystemClock.elapsedRealtime()+15000;
            while(SystemClock.elapsedRealtime()<end&&!consent.get()){
                if(visibleText("Owned QA fixture scope").size()==1){List<AccessibilityNodeInfo> n=visibleText("Allow fixture only");if(n.size()==1)tap(n.get(0));}
                Thread.sleep(250);
            }
            require(consent.get(),"actual local fixture-only permission consent");
        }
        AtomicReference<Object> pending=new AtomicReference<>();
        ui(()->{
            Object controller=field(manager,"controller");Object e=addon(1);
            if(e==null||!IDS[1].equals(field(e,"id"))||((Integer)field(field(e,"metaData"),"signedState"))!=2)throw new SecurityException("authentic signed package required");
            pending.set(call(controller,grant?"addOptionalPermissions":"removeOptionalPermissions",new Class<?>[]{String.class,String[].class,String[].class,String[].class},IDS[1],EMPTY,ORIGINS,EMPTY));
        });
        Object e=result(pending.get());Object md=field(e,"metaData");
        Set<String> observed=new TreeSet<>(Arrays.asList((String[])field(md,"grantedOptionalOrigins")));
        Set<String> expected=new TreeSet<>(Arrays.asList(ORIGINS));
        require((grant?observed.equals(expected):observed.isEmpty())&&((String[])field(md,"grantedOptionalDataCollectionPermissions")).length==0
            &&((String[])field(md,"grantedOptionalPermissions")).length==0&&((Integer)field(md,"signedState"))==2,
            "actual Gecko official permission manager witness: "+(grant?"only owned loopback origins":"owned test permissions removed")+" "+observed);
    }
    boolean importOptions()throws Exception{
        openManager();ui(()->call(manager,"openOptions",new Class<?>[]{webType,int.class},web,1));
        require(uiWait(30000,()->field(manager,"options")!=null),"authentic signed SponsorBlock options session");
        try {
            // Cold initialization of the authentic extension's own storage and
            // options occurs asynchronously. Use its visible Backup/Restore
            // control after the ordinary initial options load, not a second
            // loadUri that might race initial navigation.
            final String heading="Import/Export All Options";
            long end=SystemClock.elapsedRealtime()+120000;boolean opened=false,tabClicked=false;
            int polls=0;
            while(SystemClock.elapsedRealtime()<end&&!opened){
                List<AccessibilityNodeInfo> h=visibleText(heading), edits=visibleText("Edit/copy");
                if(h.size()==1){
                    Rect hr=new Rect();h.get(0).getBoundsInScreen(hr);
                    AccessibilityNodeInfo nearest=null;int gap=Integer.MAX_VALUE;
                    for(AccessibilityNodeInfo n:edits){Rect r=new Rect();n.getBoundsInScreen(r);int dy=r.top-hr.bottom;if(dy>=-5&&dy<gap){nearest=n;gap=dy;}}
                    if(nearest!=null&&gap<350)opened=tap(nearest);
                    else if(polls%8==0)scrollOptions();
                }else if(!tabClicked&&visibleText("Backup/Restore").size()==1){
                    tabClicked=tap(visibleText("Backup/Restore").get(0));
                    if(tabClicked)out("OPTIONS actual publisher Backup/Restore tab touched");
                }else if(tabClicked&&polls%12==0)scrollOptions();
                if(++polls%30==1)optionsDiagnostics("backup readiness");
                Thread.sleep(400);
            }
            if(!opened){optionsDiagnostics("backup timeout");return false;}
            out("OPTIONS actual publisher All Options Edit/copy touched");
            String data="{\"invidiousInstances\":[\"localhost\",\"qa1.localhost\",\"qa2.localhost\",\"qa3.localhost\",\"qa4.localhost\"],\"supportInvidious\":true,\"trackViewCount\":false,\"trackViewCountInPrivate\":false,\"serverAddress\":\""+ORIGIN+"\",\"testingServer\":false}";
            end=SystemClock.elapsedRealtime()+60000;boolean entered=false;polls=0;
            while(SystemClock.elapsedRealtime()<end&&!entered){
                List<AccessibilityNodeInfo> boxes=new ArrayList<>();
                for(AccessibilityNodeInfo n:all(root()))if(n.isVisibleToUser()&&n.isEditable()&&n.getActionList().contains(AccessibilityNodeInfo.AccessibilityAction.ACTION_SET_TEXT))boxes.add(n);
                if(boxes.size()==1){Bundle args=new Bundle();args.putCharSequence(AccessibilityNodeInfo.ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE,data);entered=boxes.get(0).performAction(AccessibilityNodeInfo.ACTION_SET_TEXT,args);}
                else if(++polls%8==0)scrollOptions();
                Thread.sleep(350);
            }
            require(entered,"real signed configuration textarea contains owned fixture-only backup");
            end=SystemClock.elapsedRealtime()+60000;boolean set=false;polls=0;
            while(SystemClock.elapsedRealtime()<end&&!set){
                List<AccessibilityNodeInfo> hits=visibleText("Set Options");if(hits.size()==1)set=tap(hits.get(0));
                else if(++polls%8==0)scrollOptions();
                Thread.sleep(350);
            }
            require(set,"actual signed settings Set Options UI activated");
            end=SystemClock.elapsedRealtime()+60000;boolean approved=false;
            while(SystemClock.elapsedRealtime()<end&&!approved){
                String warning="Warning: Changing the options is permanent and can break your install. Are you sure you would like to do this? Make sure to backup your old one just in case.";
                if(visibleText("SponsorBlock settings").size()==1&&visibleText(warning).size()==1&&visibleText("OK").size()==1)approved=tap(visibleText("OK").get(0));
                Thread.sleep(350);
            }
            require(approved,"actual publisher import warning explicitly confirmed locally");
            // Reopen through the ordinary product options UI to start from a
            // settled top-level document. Use real Miscellaneous tab.
            ui(()->{if(field(manager,"options")!=null)call(manager,"closeOptions");});
            openManager();ui(()->call(manager,"openOptions",new Class<?>[]{webType,int.class},web,1));
            require(uiWait(30000,()->field(manager,"options")!=null),"authentic signed options reopened for independent visual witness");
            end=SystemClock.elapsedRealtime()+120000;
            boolean support=false,telemetryOff=false,localService=false,ownedDomains=false,advancedClicked=false;
            polls=0;
            while(SystemClock.elapsedRealtime()<end){
                Boolean supportState=checkedNear("Support 3rd Party YouTube-Sites");
                Boolean trackingState=checkedNear("Enable skip count tracking");
                if(supportState!=null)support=Boolean.TRUE.equals(supportState);
                if(trackingState!=null)telemetryOff=Boolean.FALSE.equals(trackingState);
                for(AccessibilityNodeInfo n:all(root()))if(n.isVisibleToUser()){
                    String t=label(n).trim();
                    if(t.equals(ORIGIN)||t.equals("SponsorBlock server address: "+ORIGIN))localService=true;
                    if(t.startsWith("Current Instances:"))t=t.substring("Current Instances:".length()).trim();
                    if(new TreeSet<String>(Arrays.asList(t.split("[,\\s]+"))).equals(new TreeSet<String>(Arrays.asList(DOMAINS))))ownedDomains=true;
                }
                if(support&&telemetryOff&&localService&&ownedDomains){
                    require(true,"actual signed options shows exclusively owned domains, owned service, custom frontend ON and tracking OFF");
                    return true;
                }
                if(!advancedClicked&&visibleText("Miscellaneous").size()==1){
                    advancedClicked=tap(visibleText("Miscellaneous").get(0));
                    if(advancedClicked)out("OPTIONS actual publisher Miscellaneous tab touched");
                }
                if(advancedClicked&&++polls%8==0)scrollOptions();
                Thread.sleep(400);
            }
            optionsDiagnostics("advanced timeout");
            out("OPTIONS independent visual witness custom="+support+" trackingOff="+telemetryOff+" localService="+localService+" domains="+ownedDomains);
            return false;
        }finally{ui(()->{if(field(manager,"options")!=null)call(manager,"closeOptions");});}
    }
    void optionsDiagnostics(String stage)throws Exception{
        // Read-only coarse UI diagnostics; no configuration values or user IDs.
        String[] known={"Close extension settings","Backup/Restore","Behavior","Miscellaneous",
            "Import/Export All Options","Import/Export All Other Data","Edit/copy","Set Options",
            "Support 3rd Party YouTube-Sites","Enable skip count tracking","Current Instances:"};
        StringBuilder count=new StringBuilder();
        for(String t:known)count.append(t).append('=').append(visibleText(t).size()).append(';');
        int visible=0,edits=0,scrollable=0;Set<String> packages=new TreeSet<>();
        for(AccessibilityNodeInfo n:all(root()))if(n.isVisibleToUser()){
            visible++;if(n.isEditable())edits++;if(n.isScrollable())scrollable++;
            if(n.getPackageName()!=null)packages.add(n.getPackageName().toString());
        }
        out("OPTIONS UI "+stage+" "+count+" visible="+visible+" editable="+edits+" scrollable="+scrollable+" packages="+packages);
        ui(()->{
            Object option=field(manager,"options");
            out("OPTIONS native registered state "+stage+" active="+(option!=null)+
                (option==null?"":" same document="+String.valueOf(field(option,"currentUri")).startsWith(String.valueOf(field(option,"base")))));
        });
    }
    boolean phase(String p,boolean skip)throws Exception{
        final String id=nonce+"-"+p, page=ORIGIN+"/watch?v="+VID+"&phase="+id;
        final String prefix="KannovaSignedNative "+id+" ";
        closeControlsAndFocus();
        ui(()->call(a,"open",new Class<?>[]{String.class},page));
        if(!waitVisibleTap("Play owned video",120000)){block(p+" owned video play button not available");return false;}
        String expected=prefix+(skip?"skipped":"control");
        if(!uiWait(60000,()->page.equals(field(web,"url"))&&expected.equals(field(web,"title")))){
            block(p+" genuine actual HTML5 "+(skip?"skipping":"baseline")+" not observed");return false;
        }
        require(true,"native actual owned fixture page result "+expected+"; independent server witness required");
        return true;
    }
    @Override void testSponsor()throws Exception{
        openManager();
        require(uiWait(5000,()->addon(0)==null&&addon(1)==null),"fresh disposable actual native A/B starts without extensions");
        if(!phase("A0",false))return;
        install(1);boolean granted=false;
        try{
            ownPermission(true);granted=true;
            if(!importOptions()){block("Actual genuine options UI behavior could not be proven; no signed skip claim");return;}
            phase("B",true);
        }finally{
            try{if(granted)ownPermission(false);}finally{uninstall(1);}
        }
        phase("A1",false);
    }
}
