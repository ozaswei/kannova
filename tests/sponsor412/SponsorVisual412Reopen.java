package qa.kannova;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.os.Bundle;
import android.os.SystemClock;
import android.view.KeyEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;
import android.widget.TextView;
import java.net.URI;

/**
 * Scoped QA of authentic publisher UI; navigate its documented #import tab on
 * the real registered options origin, via native GeckoSession ordinary load.
 * No extension storage access, injected scripts, page identity impersonation,
 * or permission widening. Clipboard content is inspected only for owned test
 * settings and never printed/persisted.
 */
public final class SponsorVisual412Reopen extends SponsorOwnedSigned400 {
    static final String DATA="{\"invidiousInstances\":[\"localhost\",\"qa1.localhost\",\"qa2.localhost\",\"qa3.localhost\",\"qa4.localhost\"],\"supportInvidious\":true,\"trackViewCount\":false,\"trackViewCountInPrivate\":false,\"serverAddress\":\""+ORIGIN+"\",\"testingServer\":false}";
    final String WARNING="Warning: Changing the options is permanent and can break your install. Are you sure you would like to do this? Make sure to backup your old one just in case.";
    // Reuse actual UI clipboard and editor routines unchanged, not a shadow storage.
    @Override void startup()throws Exception {
        super.startup();
        ui(()->call(call(staticField(webType,"runtime"),"getSettings"),"setConsoleOutputEnabled",new Class<?>[]{boolean.class},true));
        ui(()->require(Boolean.TRUE.equals(call(call(staticField(webType,"runtime"),"getSettings"),"getExtensionsProcessEnabled")),"actual installed runtime extension process isolation preference enabled"));
    }
    AccessibilityNodeInfo editor(){
        AccessibilityNodeInfo found=null;
        for(AccessibilityNodeInfo n:all(root())){
            if(n.isVisibleToUser()&&n.isEditable()&&PKG.contentEquals(n.getPackageName()==null?"":n.getPackageName())
                    && n.getActionList().contains(AccessibilityNodeInfo.AccessibilityAction.ACTION_SET_TEXT)){
                if(found!=null)return null;found=n;
            }
        }return found;
    }
    void ctrl(int key)throws Exception{
        long t=SystemClock.uptimeMillis();
        int meta=KeyEvent.META_CTRL_ON|KeyEvent.META_CTRL_LEFT_ON;
        boolean d=getUiAutomation().injectInputEvent(new KeyEvent(t,t,KeyEvent.ACTION_DOWN,key,0,meta,-1,0,0,android.view.InputDevice.SOURCE_KEYBOARD),true);
        boolean u=getUiAutomation().injectInputEvent(new KeyEvent(t,t+15,KeyEvent.ACTION_UP,key,0,meta,-1,0,0,android.view.InputDevice.SOURCE_KEYBOARD),true);
        if(!d||!u)throw new AssertionError("Actual keyboard injection was rejected");
    }
    void clipboard(String v)throws Exception{
        ui(()->((android.content.ClipboardManager)a.getSystemService(android.content.Context.CLIPBOARD_SERVICE))
            .setPrimaryClip(android.content.ClipData.newPlainText("owned local QA",v)));
    }
    String clipboard()throws Exception{
        final String[] v={""};
        ui(()->{android.content.ClipboardManager m=(android.content.ClipboardManager)a.getSystemService(android.content.Context.CLIPBOARD_SERVICE);
            android.content.ClipData clip=m.getPrimaryClip();
            if(clip!=null&&clip.getItemCount()==1){CharSequence s=clip.getItemAt(0).getText();v[0]=s==null?"":s.toString();}
        });return v[0];
    }
    boolean configMatches(String text){
        try{
            org.json.JSONObject obj=new org.json.JSONObject(text);
            org.json.JSONArray domains=obj.getJSONArray("invidiousInstances");
            java.util.Set<String> actual=new java.util.TreeSet<>();
            for(int i=0;i<domains.length();i++)actual.add(domains.getString(i));
            return actual.equals(new java.util.TreeSet<>(java.util.Arrays.asList(DOMAINS)))&&obj.getBoolean("supportInvidious")
                &&!obj.getBoolean("trackViewCount")&&!obj.getBoolean("trackViewCountInPrivate")&&ORIGIN.equals(obj.getString("serverAddress"))&&!obj.getBoolean("testingServer");
        }catch(Exception e){return false;}
    }
    int attempts;
    boolean copyVerify()throws Exception{
        clipboard("owned QA empty sentinel");ctrl(KeyEvent.KEYCODE_A);Thread.sleep(850);ctrl(KeyEvent.KEYCODE_C);Thread.sleep(1400);
        String sample=clipboard();
        if(configMatches(sample))return true;
        // Report only booleans for local fixture markers. Never log the export.
        if(++attempts%3==1){
            try{
                org.json.JSONObject o=new org.json.JSONObject(sample);
                org.json.JSONArray d=o.optJSONArray("invidiousInstances");
                out("USER INPUT CHECK json=true domainCountOk="+(d!=null&&d.length()==DOMAINS.length)
                    +" ownedService="+ORIGIN.equals(o.optString("serverAddress"))
                    +" frontend="+o.optBoolean("supportInvidious")
                    +" telemetryOff="+(!o.optBoolean("trackViewCount",true)&&!o.optBoolean("trackViewCountInPrivate",true))
                    +" testsOff="+(!o.optBoolean("testingServer",true)));
            }catch(Exception ex){out("USER INPUT CHECK json=false waitingForClipboard="+"owned QA empty sentinel".equals(sample));}
        }
        return false;
    }
    void openBackup(String stage)throws Exception{
        openManager();ui(()->call(manager,"openOptions",new Class<?>[]{webType,int.class},web,1));
        require(uiWait(30000,()->field(manager,"options")!=null),"authentic signed SponsorBlock options session");
        require(uiWait(90000,()->{Object o=field(manager,"options");return o!=null&&String.valueOf(field(o,"currentUri")).startsWith(String.valueOf(field(o,"base")));}),"registered publisher options document");
        // Scope a real PageStop observer to this actual signed options
        // session only, where the product has no progress delegate. This
        // prevents a location-only commit racing the publisher's real DOM.
        final java.util.concurrent.atomic.AtomicReference<Boolean> pageStop=new java.util.concurrent.atomic.AtomicReference<>();
        ui(()->{
            Object ss=field(field(manager,"options"),"session");
            Class<?> c=Class.forName("org.mozilla.geckoview.GeckoSession$ProgressDelegate",false,a.getClassLoader());
            if(call(ss,"getProgressDelegate")!=null)throw new AssertionError("not overwriting product delegate");
            Object d=java.lang.reflect.Proxy.newProxyInstance(a.getClassLoader(),new Class<?>[]{c},(obj,m,args)->{
                if("onPageStop".equals(m.getName())&&args!=null&&args.length==2)pageStop.set((Boolean)args[1]);return null;
            });
            call(ss,"setProgressDelegate",new Class<?>[]{c},d);
        });
        // Publisher options.html documents direct tab hash IDs. A harmless
        // query marker forces a fresh same-origin document, rather than a
        // fragment-only navigation before the asynchronous tab handler exists.
        final String[] address={""};
        ui(()->{
            Object o=field(manager,"options"), md=field(addon(1),"metaData");
            URI registered=new URI(String.valueOf(field(md,"optionsPageUrl")));
            URI baseUri=new URI(String.valueOf(field(o,"base")));
            if(!"moz-extension".equals(registered.getScheme())||!registered.getHost().equals(baseUri.getHost())
                ||!"/options/options.html".equals(registered.getPath())||registered.getUserInfo()!=null||registered.getPort()!=-1||registered.getQuery()!=null)
                throw new SecurityException("unexpected registered signed options URL");
            address[0]=registered.toString().split("#",2)[0]+"?kannova-owned-qa="+stage+"#import";
            call(field(o,"session"),"loadUri",new Class<?>[]{String.class},address[0]);
        });
        require(uiWait(90000,()->{Object o=field(manager,"options");return o!=null&&address[0].equals(field(o,"currentUri"))&&Boolean.TRUE.equals(pageStop.get());}),
                "actual registered publisher options deep link #import committed with successful Gecko PageStop");
        // Let actual publisher startup (local storage setup and many async
        // options handlers) finish without racing a physical tap.
        Thread.sleep(12000);
        out("VISUAL_STEP "+stage+"_OPEN");
    }
    // Wait through a complete independent visual driver's scrolling/tap.
    // After its real editor tap, regular keyboard/clipboard is only attempted
    // until readback demonstrates the actual content. No hidden DOM access.
    boolean edit(boolean write)throws Exception{
        final long end=SystemClock.elapsedRealtime()+330000;
        int polls=0;
        while(SystemClock.elapsedRealtime()<end){
            AccessibilityNodeInfo box=editor();
            if(box!=null){
                if(write){
                    Bundle b=new Bundle();b.putCharSequence(AccessibilityNodeInfo.ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE,DATA);
                    if(box.performAction(AccessibilityNodeInfo.ACTION_SET_TEXT,b))Thread.sleep(650);
                }
                AccessibilityNodeInfo now=editor();
                if(now!=null&&configMatches(label(now)))return true;
            }
            if(polls==0)out("VISUAL_STEP "+(write?"WRITE":"READ")+"_CLIPBOARD");
            // Let the OCR driver find the actual visible editor first.
            if(polls++>1 && (write?"WRITE":"READ").equals(android.provider.Settings.Global.getString(a.getContentResolver(),"kannova_qa_editor"))){
                if(write){clipboard(DATA);ctrl(KeyEvent.KEYCODE_A);Thread.sleep(500);ctrl(KeyEvent.KEYCODE_V);Thread.sleep(1400);}
                if(copyVerify())return true;
                if(attempts>=7)return false;
            }
            Thread.sleep(1200);
        }
        return false;
    }
    boolean acceptActualWarning()throws Exception{
        final long end=SystemClock.elapsedRealtime()+140000;
        while(SystemClock.elapsedRealtime()<end){
            // The dialog is a separate window. A global visible rectangle
            // is relative to its root, whereas touch injection uses the display.
            // Confirm title, text and ownership before computing screen bounds.
            final android.graphics.Rect[] bounds={null};
            ui(()->{
                Object o=field(manager,"options");
                if(o==null)return;
                Object p=field(o,"pendingPrompt");if(!(p instanceof AlertDialog))return;
                AlertDialog dlg=(AlertDialog)p;
                if(!dlg.isShowing()||dlg.getWindow()==null||!dlg.getWindow().getDecorView().hasWindowFocus())return;
                int titleId=a.getResources().getIdentifier("alertTitle","id","android");
                TextView title=dlg.findViewById(titleId),message=dlg.findViewById(android.R.id.message);
                Button ok=dlg.getButton(DialogInterface.BUTTON_POSITIVE);
                if(title==null||message==null||ok==null||!"SponsorBlock settings".contentEquals(title.getText())
                    ||!WARNING.contentEquals(message.getText())||!"OK".contentEquals(ok.getText()))return;
                android.graphics.Rect r=new android.graphics.Rect();
                if(ok.isShown()&&ok.isEnabled()&&ok.getLocalVisibleRect(r)&&!r.isEmpty()){
                    int[] pos=new int[2];ok.getLocationOnScreen(pos);r.offset(pos[0],pos[1]);bounds[0]=r;
                }
            });
            if(bounds[0]!=null){
                android.graphics.Rect r=bounds[0];
                out("CONFIRM matching publisher confirmation on screen "+r.toShortString());
                long t=SystemClock.uptimeMillis();
                android.view.MotionEvent d=android.view.MotionEvent.obtain(t,t,0,r.exactCenterX(),r.exactCenterY(),0);
                android.view.MotionEvent u=android.view.MotionEvent.obtain(t,t+16,1,r.exactCenterX(),r.exactCenterY(),0);
                d.setSource(android.view.InputDevice.SOURCE_TOUCHSCREEN);u.setSource(android.view.InputDevice.SOURCE_TOUCHSCREEN);
                try{if(getUiAutomation().injectInputEvent(d,true)&&getUiAutomation().injectInputEvent(u,true)){
                    return uiWait(8000,()->{Object o=field(manager,"options");return o!=null&&field(o,"pendingPrompt")==null;});
                }}
                finally{d.recycle();u.recycle();}
            }
            Thread.sleep(450);
        }return false;
    }

    @Override boolean phase(String p,boolean skip)throws Exception{
        final String id=nonce+"-"+p,page=ORIGIN+"/watch?v="+VID+"&phase="+id;
        final String prefix="KannovaSignedNative "+id+" ",expected=prefix+(skip?"skipped":"control");
        closeControlsAndFocus();
        ui(()->call(a,"open",new Class<?>[]{String.class},page));
        require(uiWait(120000,()->page.equals(field(web,"url"))&&!Boolean.TRUE.equals(field(web,"loading"))),"actual owned "+p+" page navigation completed before media control");
        // Give genuine extension content/background initialization a bounded
        // lead time in B; no synthetic clock, player manipulation or API call.
        if(skip)Thread.sleep(9000);
        // A physical UI action remains required. Some emulator layouts
        // report stale accessibility bounds; let the ordinary user-visible
        // button receive another local tap ONLY if playback has not begun.
        boolean tapped=waitVisibleTap("Play owned video",8000);
        if(!tapped)out("VISUAL_STEP MEDIA_"+p+"_TAP");
        if(uiWait(25000,()->page.equals(field(web,"url"))&&expected.equals(field(web,"title")))){
            require(true,"native actual owned fixture page result "+expected+"; independent server witness required");return true;
        }
        boolean playing=uiWait(1500,()->page.equals(field(web,"url"))&&String.valueOf(field(web,"title")).startsWith(prefix));
        if(!playing){
            out("VISUAL_STEP MEDIA_"+p+"_TAP");
            // Let actual host OCR locate and touch visible page control;
            // real server witness (trusted click, progression) remains decisive.
        }
        if(!uiWait(150000,()->page.equals(field(web,"url"))&&expected.equals(field(web,"title")))){
            block(p+" genuine actual HTML5 "+(skip?"skipping":"baseline")+" not observed");return false;
        }
        require(true,"native actual owned fixture page result "+expected+"; independent server witness required");return true;
    }
    void preWarmOptions()throws Exception{
        // Prior real signed extension onInstalled code logged config null
        // during slow cold startup. First open authentic options in the
        // ordinary app's local UI. Give the true initialized extension
        // storage service time, close and reopen; never mutate the config.
        openManager();ui(()->call(manager,"openOptions",new Class<?>[]{webType,int.class},web,1));
        require(uiWait(30000,()->field(manager,"options")!=null),"ordinary signed options session opened for initialization warm-up");
        require(uiWait(90000,()->{Object o=field(manager,"options");return o!=null&&String.valueOf(field(o,"currentUri")).startsWith(String.valueOf(field(o,"base")));}),"actual registered options location for non-mutating warm-up");
        out("WARMUP: ordinary genuine options view active; no config/storage access");
        Thread.sleep(17000);
        ui(()->call(manager,"closeOptions"));
        Thread.sleep(6000);
        out("WARMUP: ordinary options session closed; next genuine visit after initialization lead time");
    }
    @Override boolean importOptions()throws Exception{
        try{
            preWarmOptions();
            openBackup("WRITE");
            if(!edit(true)){optionsDiagnostics("actual visual editor/input unavailable");return false;}
            require(true,"actual signed publisher textarea UI contains exact owned JSON fixture");
            out("VISUAL_STEP WRITE_READY");
            require(acceptActualWarning(),"actual publisher import warning explicitly confirmed locally");
            // Allow real settings save+permission callback, then a new app
            // settings session. The second UI read is an independent witness.
            Thread.sleep(22000);
            ui(()->{Object o=field(manager,"options");
                if(o==null)throw new AssertionError("Settings closed during confirmation");
                Object popup=field(o,"pendingPrompt");
                if(popup instanceof AlertDialog){
                    TextView msg=((AlertDialog)popup).findViewById(android.R.id.message);
                    String m=msg==null?"":msg.getText().toString().toLowerCase(java.util.Locale.ROOT);
                    out("Additional prompt on options page; formatting error="+m.contains("formatted")+" permission="+m.contains("permission"));
                    throw new AssertionError("Publisher did not complete import");
                }
            });
            ui(()->{if(field(manager,"options")!=null)call(manager,"closeOptions");});
            openBackup("READ");
            if(!edit(false)){optionsDiagnostics("actual visual settings readback failed");return false;}
            require(true,"actual signed options shows exclusively owned domains, owned service, custom frontend ON and tracking OFF");
            out("VISUAL_STEP READ_VERIFIED");
            return true;
        }finally{try{clipboard("");}finally{ui(()->{if(field(manager,"options")!=null)call(manager,"closeOptions");});}}
    }
}
