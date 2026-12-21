package com.kannova.app;

import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.widget.LinearLayout;
import android.widget.Button;
import java.io.*;
import java.lang.ref.WeakReference;
import java.net.URI;
import java.security.MessageDigest;
import java.util.*;
import org.json.*;
import org.mozilla.geckoview.*;

/** Optional genuine extension installation and scoped settings sessions.
 * Gecko owns signature, compatibility, blocklist and permission decisions.
 * Per-operation generation and terminal callbacks prevent overlapping installs.
 */
final class Upstream399 implements WebExtensionController.PromptDelegate, WebExtensionController.AddonManagerDelegate, WebExtensionController.ExtensionProcessDelegate {
    static final String UBO="uBlock0@raymondhill.net", SPONSOR="sponsorBlocker@ajay.app";
    private static final String[] IDS={UBO,SPONSOR};
    private static final String[] NAMES={"uBlock Origin","SponsorBlock"};
    private static final String[] VERSIONS={"1.77.4","6.1.7"};
    private static final String[] FILES={"ublock-origin-1.77.4.xpi","sponsorblock-6.1.7.xpi"};
    private static final String[] SHA={"5ffd52b863d5a02a639423e90252f7a7f8866c5599e360970f4d1f69dfc4b74a","0d50e1632c6f15ee15a543e670e1c572974605a5c02622916e08e026803df83f"};
    private static final long MAX_BYTES=16L*1024*1024;
    private static Upstream399 manager;
    private final WebExtensionController controller;
    private final Handler main=new Handler(Looper.getMainLooper());
    private WeakReference<GeckoBrowser> current=new WeakReference<>(null);
    private final WebExtension[] installed=new WebExtension[2];
    private final boolean[] started=new boolean[2];
    private final ArrayList<Runnable> refreshCompletions=new ArrayList<>();
    private boolean inventoryKnown, refreshInFlight, processBlocked;
    private long revision, refreshId;
    private String status="Checking Gecko extension inventory";
    private Lease lease;
    private Options options;
    private static final class Lease {
        final int index;
        final GeckoBrowser browser;
        final String action;
        final boolean resource;
        File file;
        GeckoResult<?> result;
        AlertDialog prompt;
        boolean cancelled;
        Lease(int index, GeckoBrowser browser, String action, boolean resource) {
            this.index=index;this.browser=browser;this.action=action;this.resource=resource;
        }
    }
    private boolean[] resourceRetry=new boolean[2];
    private Upstream399(WebExtensionController controller) {
        this.controller=controller;
        controller.setPromptDelegate(this);
        controller.setAddonManagerDelegate(this);
        controller.setExtensionProcessDelegate(this);
    }
    // Register the actual Gecko startup observer before opening the first
    // session, so persisted add-ons can report OnReady during runtime startup.
    static void prepare(GeckoRuntime runtime) {
        try {
            WebExtensionController controller=runtime.getWebExtensionController();
            if(manager==null||manager.controller!=controller) manager=new Upstream399(controller);
        }catch(RuntimeException ignored){}
    }
    static void attach(GeckoBrowser b) {
        try {
            if(manager==null) prepare(GeckoBrowser.runtime);
            if(manager==null)return;
            final Upstream399 m=manager;
            m.main.post(()->{if(m.valid(b)&&b.a.activityResumed399)active(b,true);});
        } catch(RuntimeException ignored) {}
    }
    private boolean valid(GeckoBrowser b) {
        return b!=null&&b.a.web==b&&!b.disposed&&!b.a.isFinishing()&&!b.a.isDestroyed()&&b.session.isOpen();
    }
    static void active(GeckoBrowser b,boolean activate) {
        Upstream399 m=manager;
        if(m==null)return;
        if(!activate) {
            if(m.current.get()==b){m.current.clear();m.closeOptions();m.cancelFor(b);}
            try{if(b.session.isOpen())m.controller.setTabActive(b.session,false);}catch(RuntimeException ignored){}
            return;
        }
        if(!m.valid(b)||b.nativeOwnsForeground399||!b.a.activityResumed399)return;
        GeckoBrowser previous=m.current.get();
        if(previous!=null&&previous!=b) active(previous,false);
        m.current=new WeakReference<>(b);
        try{m.controller.setTabActive(b.session,true);}catch(RuntimeException ignored){}
        if(!m.inventoryKnown&&!m.refreshInFlight&&m.lease==null)m.refresh(()->m.redraw(b));
    }
    private static int index(String id) {
        for(int i=0;i<IDS.length;i++)if(IDS[i].equals(id))return i;
        return -1;
    }
    private static boolean expected(WebExtension e,int i) {
        return e!=null&&IDS[i].equals(e.id)&&!e.isBuiltIn&&e.metaData!=null
            &&VERSIONS[i].equals(e.metaData.version)&&!e.metaData.temporary;
    }
    private static boolean authentic(WebExtension e,int i) {
        return expected(e,i)&&e.metaData.signedState==2;
    }
    private boolean ready(int i) {
        WebExtension e=installed[i];
        return !processBlocked&&started[i]&&activeMetadata(e,i);
    }
    private static boolean activeMetadata(WebExtension e,int i) {
        return authentic(e,i)&&e.metaData.enabled&&e.metaData.disabledFlags==0;
    }
    // A settled lifecycle callback/list snapshot can follow an asynchronously
    // exported OnReady event. It may retain but never create readiness, and
    // only while both authentic metadata snapshots refer to the same policy
    // origin and remain enabled. Transitions explicitly clear readiness.
    private boolean retainReady(int i,WebExtension next) {
        return ready(i)&&activeMetadata(next,i)
            &&sameExtensionOrigin(installed[i].metaData.baseUrl,next.metaData.baseUrl);
    }
    static boolean readyFor(GeckoBrowser b,int i) {
        Upstream399 m=manager;
        return m!=null&&m.valid(b)&&!b.a.privateSession&&m.ready(i);
    }
    static void config(GeckoBrowser b, JSONObject object, int level) {
        try{
            // A Gecko lifecycle event does not prove that lists have loaded.
            // Use a single list engine only if the user explicitly selected it.
            boolean running=readyFor(b,0);
            boolean primary=running && b.a.prefs.getBoolean("uboPrimary413",false);
            if(primary)object.put("level",0);
            object.put("cosmeticLevel",running?0:level);
            object.put("sponsorEnabled",sponsorAllowed(b.a,b.url));
        }catch(JSONException ignored){}
    }
    static boolean sponsorAllowed(MainActivity a,String uri) {
        GeckoBrowser b=a.web;
        return b!=null&&!b.disposed&&!a.privateSession&&uri!=null&&uri.equals(a.current)
            &&uri.equals(b.url)&&!readyFor(b,1)&&!a.challenge(uri)&&!b.protectedPage(uri)
            &&!a.isException(uri)&&!a.testActive(uri,3)&&!a.testActive(uri,4)
            &&a.prefs.getBoolean("sponsorSkip",false)&&MediaPolicy.youtubePlayback(uri);
    }
    static void sponsors(MainActivity a,String id,JSONArray segments) {
        GeckoBrowser b=a.web;
        if(b==null||!sponsorAllowed(a,a.current)||!id.equals(a.youtubeId(a.current))||
            segments==null||segments.length()>500)return;
        try{
            a.sponsorId=id;
            JSONObject msg=new JSONObject().put("url",b.url).put("sponsorSegments",segments).put("videoId",id);
            // Always announce current configuration ahead of data.
            b.config();b.send(msg);
        }catch(JSONException ignored){}
    }
    static void clearSponsors(MainActivity a) {
        a.sponsorId="";
        GeckoBrowser b=a.web;
        if(b==null||b.disposed)return;
        try{b.send(new JSONObject().put("url",b.url).put("sponsorClear",true));}
        catch(JSONException ignored){}
    }
    private void changed() {
        GeckoBrowser b=current.get();
        if(valid(b)) {
            b.config();
            if(ready(1))clearSponsors(b.a);
            else b.a.maybeSponsors(b.a.current);
        }
    }
    private void refresh(Runnable complete) {
        if(complete!=null)refreshCompletions.add(complete);
        if(!refreshInFlight)startRefresh(2);
    }
    private void startRefresh(final int retries) {
        refreshInFlight=true;
        final long token=++refreshId;
        final long observed=revision;
        try {
            controller.list().accept(list->{
                if(token!=refreshId||!refreshInFlight)return;
                if(observed!=revision) {
                    // The async inventory predates an add-on event. Never apply
                    // it, but reconcile automatically with a bounded fresh list.
                    inventoryKnown=false;
                    if(retries>0){startRefresh(retries-1);return;}
                    status="Inventory changed repeatedly; retry";
                    finishRefresh(token);return;
                }
                WebExtension[] next=new WebExtension[2];
                for(WebExtension e:list){int i=index(e.id);if(i>=0)next[i]=e;}
                for(int i=0;i<2;i++) {
                    started[i]=retainReady(i,next[i]);
                    installed[i]=next[i];
                }
                // Inventory proves package/enablement, never initial readiness.
                inventoryKnown=true;status="Inventory checked; installation readiness is separate";
                try{changed();}finally{finishRefresh(token);}
            }, failure->{
                if(token!=refreshId||!refreshInFlight)return;
                inventoryKnown=false;status="Extension inventory failed; retry";
                finishRefresh(token);
            });
        }catch(RuntimeException e){
            if(token==refreshId&&refreshInFlight){
                inventoryKnown=false;status="Extension inventory unavailable";finishRefresh(token);
            }
        }
        main.postDelayed(()->{
            if(token!=refreshId||!refreshInFlight)return;
            inventoryKnown=false;status="Inventory timed out; no install started";
            finishRefresh(token);
        },120000L);
    }
    private void finishRefresh(long token) {
        if(token!=refreshId||!refreshInFlight)return;
        refreshInFlight=false;refreshId++;
        ArrayList<Runnable> done=new ArrayList<>(refreshCompletions);
        refreshCompletions.clear();
        for(Runnable complete:done)try{complete.run();}catch(RuntimeException ignored){}
    }
    static void appendPrivacy(ControlCenter c) {
        c.section("Original extensions");
        c.grid(new String[]{"Manage uBlock Origin & SponsorBlock"},null,null,
            choice->show(c.a));
    }
    static boolean busy(MainActivity a) {
        return manager!=null&&manager.lease!=null&&manager.lease.browser.a==a;
    }
    static void cancelPending(MainActivity a) {
        if(busy(a))manager.cancelFor(manager.lease.browser);
    }
    static void show(MainActivity a) {
        GeckoBrowser b=a.web;
        if(manager==null||b==null){a.message("Extensions","Browser not ready. Open a website and retry.");return;}
        Upstream399 m=manager;
        m.panel(b);
        if(!m.inventoryKnown&&!m.refreshInFlight)m.refresh(()->m.redraw(b));
    }
    private void redraw(GeckoBrowser b) {
        if(valid(b)&&b.a.activeControls!=null&&"upstream399".equals(b.a.activeControls.kind))panel(b);
    }
    private void panel(GeckoBrowser b) {
        if(!valid(b))return;
        ControlCenter c=new ControlCenter(b.a); c.kind="upstream399";
        c.replace=b.a.activeControls!=null&&"upstream399".equals(b.a.activeControls.kind);
        if(!c.start("Original extensions","Genuine signed packages • optional"))return;
        String subtitle=status;
        if(lease!=null)subtitle+="\nOperation in progress: "+NAMES[lease.index]+" ("+lease.action+")";
        c.content.addView(c.text(subtitle,14,c.fg,false));
        if(processBlocked)c.content.addView(c.text("Gecko stopped extension process spawning after repeated failures. Restart Kannova before starting extensions again; safety limits remain enabled.",14,c.fg,false));
        if(b.a.privateSession) {
            c.content.addView(c.text("Manage extensions in a normal browsing session.",14,c.fg,false));return;
        }
        for(int i=0;i<2;i++){
            final int j=i;
            c.section(NAMES[i]+" "+VERSIONS[i]);
            WebExtension e=installed[i];
            String s=e==null?"Not installed":!authentic(e,i)?"Unexpected version/signature or package type":
                !e.metaData.enabled?"Disabled":ready(i)?"Enabled; engine reported ready (not a functional test)":"Enabled; startup event not observed";
            c.content.addView(c.text(inventoryKnown?s:"Checking inventory; changes locked",14,c.fg,false));
            if(!inventoryKnown||lease!=null)continue;
            if(processBlocked) {
                if(authentic(e,i))c.grid(e.metaData.enabled?new String[]{"Disable","Uninstall"}:new String[]{"Uninstall"},null,null,p->{
                    operate(b,j,e.metaData.enabled&&p==0?"disable":"uninstall");
                });
            } else if(e==null) c.grid(new String[]{resourceRetry[i]?"Retry verified bundled install":"Install"},null,null,p->askInstall(b,j));
            else if(authentic(e,i)){
                c.grid(new String[]{e.metaData.enabled?"Disable":"Enable","Settings","Uninstall"},null,null,p->{
                    if(p==1)openOptions(b,j);else operate(b,j,p==2?"uninstall":e.metaData.enabled?"disable":"enable");
                });
                if(j==0 && readyFor(b,0)) {
                    final boolean primary=b.a.prefs.getBoolean("uboPrimary413",false);
                    c.content.addView(c.text(primary?
                        "uBlock Origin handles network lists. Kannova still guards new windows. Manage site exceptions in uBlock Origin.":
                        "Both network filters are active. After checking the uBlock Origin lists, you can avoid duplicate filtering.",14,c.fg,false));
                    c.grid(new String[]{primary?"Restore Kannova network filtering":"Use uBlock Origin for network lists"},null,null,p->{
                        if(!valid(b)||lease!=null||!readyFor(b,0))return;
                        b.a.prefs.edit().putBoolean("uboPrimary413",!primary).apply();
                        b.config();
                        panel(b);
                    });
                }
            }
        }
        c.content.addView(c.text("Kannova network filtering resumes at your chosen level when uBlock Origin is inactive. Reload open pages after switching. SponsorBlock may send video identifiers/optional view telemetry to its service.",14,c.fg,false));
        c.grid(lease==null?new String[]{"Refresh inventory","Back"}:new String[]{"Cancel pending operation","Back"},null,null,p->{
            if(p==1)c.goBack();
            else if(lease!=null)cancelFor(b);
            else refresh(()->redraw(b));
        });
    }
    private boolean managerVisible(GeckoBrowser b) {
        ControlCenter c=b.a.activeControls;
        return c!=null&&"upstream399".equals(c.kind)&&c.dialog!=null&&c.dialog.isShowing();
    }
    private boolean localFocus(GeckoBrowser b) {
        ControlCenter c=b.a.activeControls;
        return b.a.hasWindowFocus()||(managerVisible(b)&&c.dialog.getWindow()!=null&&
            c.dialog.getWindow().getDecorView().hasWindowFocus());
    }
    private boolean canStart(GeckoBrowser b) {
        return valid(b)&&current.get()==b&&b.a.activityResumed399&&!b.a.privateSession&&
            managerVisible(b)&&localFocus(b)&&inventoryKnown&&!refreshInFlight&&lease==null;
    }
    private void afterLocalConsent(GeckoBrowser b,Runnable action,int attempts) {
        if(!valid(b)||current.get()!=b||!b.a.activityResumed399||!managerVisible(b)||
            b.a.privateSession||!inventoryKnown||refreshInFlight||lease!=null)return;
        if(canStart(b)){action.run();return;}
        if(attempts>0)main.postDelayed(()->afterLocalConsent(b,action,attempts-1),50L);
        else {status="Window focus was not restored; no operation started";redraw(b);}
    }
    private void askInstall(GeckoBrowser b,int i) {
        if(processBlocked||!canStart(b)||installed[i]!=null)return;
        LegacyDialogs.showLocal(new AlertDialog.Builder(b.a)
            .setTitle("Install "+NAMES[i]+" "+VERSIONS[i]+"?")
            .setMessage("Install the original Mozilla-signed release. Review the following real Gecko permission dialog. No private browsing or optional telemetry permission is granted by this app.")
            .setNegativeButton("Cancel",null).setPositiveButton("Continue",(d,w)->{
                main.post(()->afterLocalConsent(b,()->beginInstall(b,i),20));
            }));
    }
    private void beginInstall(GeckoBrowser b,int i) {
        if(processBlocked||!canStart(b)||installed[i]!=null)return;
        final Lease x=new Lease(i,b,"install",resourceRetry[i]);
        lease=x;status="Verifying pinned package SHA-256";redraw(b);
        Context ctx=b.a.getApplicationContext();
        new Thread(()->{
            File dest=null;
            try{
                dest=File.createTempFile("signed-extension-",".xpi",ctx.getCacheDir());
                MessageDigest digest=MessageDigest.getInstance("SHA-256");long total=0;
                try(InputStream in=ctx.getAssets().open("upstream-extensions/"+FILES[i]);FileOutputStream out=new FileOutputStream(dest)){
                    byte[] buf=new byte[32768];int count;
                    while((count=in.read(buf))!=-1){
                        total+=count;if(total>MAX_BYTES)throw new IOException("Package bound");
                        digest.update(buf,0,count);out.write(buf,0,count);
                    }
                }
                if(!SHA[i].equals(hex(digest.digest())))throw new IOException("Package hash mismatch");
                final File checked=dest;
                main.post(()->{
                    if(lease!=x){checked.delete();return;}
                    x.file=checked;
                    if(x.cancelled||!valid(b)||installed[i]!=null){terminal(x,"Installation cancelled",false);return;}
                    if(!inventoryKnown){
                        // Retain a current verified file while the inventory is
                        // authoritatively checked. No concurrent install.
                        refresh(()->continueInstall(x));
                    }else continueInstall(x);
                });
            }catch(Exception e){
                if(dest!=null)dest.delete();
                main.post(()->terminal(x,"Package verification failed; no install",false));
            }
        },"Kannova signed extension verification").start();
    }
    private void continueInstall(Lease x) {
        if(lease!=x||x.result!=null)return;
        if(processBlocked||x.cancelled||!valid(x.browser)||!x.browser.a.activityResumed399||!inventoryKnown||installed[x.index]!=null) {
            terminal(x,"Inventory changed, unavailable or install cancelled",false);return;
        }
        status="Waiting for Gecko signature and permission decision";
        try{
            String uri=x.resource?"resource://android/assets/upstream-extensions/"+FILES[x.index]:Uri.fromFile(x.file).toString();
            GeckoResult<WebExtension> result=controller.install(uri,"manager");
            x.result=result;
            result.accept(e->{
                if(lease!=x)return;
                if(authentic(e,x.index)){
                    // onReady can race the install result. Its full policy
                    // metadata must not be replaced by an earlier snapshot.
                    if(!ready(x.index))installed[x.index]=e;
                    revision++;
                    terminal(x,"Authentic package installed; startup event is separate",false);
                }else terminal(x,"Installed result did not match pinned identity",false);
            },failure->terminal(x,"Gecko did not complete installation",!x.resource&&!x.cancelled));
            main.postDelayed(()->{
                if(lease==x){status="Gecko still checking installation. Wait or cancel; new installs stay locked.";redraw(x.browser);}
            },120000L);
        }catch(RuntimeException e){terminal(x,"Install request failed",!x.resource);}
    }
    private static String hex(byte[] bytes) {
        StringBuilder h=new StringBuilder(bytes.length*2);
        for(byte b:bytes)h.append(Character.forDigit((b>>>4)&15,16)).append(Character.forDigit(b&15,16));
        return h.toString();
    }
    private void terminal(Lease x,String message,boolean retry) {
        if(lease!=x)return;
        lease=null;if(x.prompt!=null){x.prompt.dismiss();x.prompt=null;}if(x.file!=null)x.file.delete();
        if("install".equals(x.action)) resourceRetry[x.index]=retry;
        status=message;inventoryKnown=false;changed();refresh(()->redraw(x.browser));redraw(x.browser);
    }
    private void cancelFor(GeckoBrowser b) {
        Lease x=lease;
        if(x==null||x.browser!=b||x.cancelled)return;
        x.cancelled=true;
        if(x.prompt!=null){x.prompt.dismiss();x.prompt=null;}
        if(x.result==null){terminal(x,"Cancelled before Gecko installation",false);return;}
        status="Cancellation requested; waiting for Gecko acknowledgement";
        try{x.result.cancel().accept(ok->{if(Boolean.TRUE.equals(ok))terminal(x,"Cancelled",false);else redraw(b);},err->redraw(b));}
        catch(RuntimeException ignored){}
    }
    private void operate(GeckoBrowser b,int i,String action) {
        if((processBlocked&&"enable".equals(action))||!canStart(b)||!authentic(installed[i],i))return;
        LegacyDialogs.showLocal(new AlertDialog.Builder(b.a).setTitle(action+" "+NAMES[i]+"?")
            .setNegativeButton("Cancel",null).setPositiveButton("Continue",(d,w)->main.post(()->afterLocalConsent(b,()->{
                if((processBlocked&&"enable".equals(action))||!canStart(b)||!authentic(installed[i],i))return;
                Lease x=new Lease(i,b,action,false);lease=x;
                if(!"enable".equals(action))started[i]=false;
                changed();
                try{
                    GeckoResult<?> result="disable".equals(action)?controller.disable(installed[i],1):
                        "enable".equals(action)?controller.enable(installed[i],1):controller.uninstall(installed[i]);
                    x.result=result;
                    result.accept(v->terminal(x,"Extension "+action+" completed",false),e->terminal(x,"Extension "+action+" failed",false));
                }catch(RuntimeException e){terminal(x,"Extension operation failed",false);}
                redraw(b);
            },20))));
    }
    @Override public GeckoResult<WebExtension.PermissionPromptResponse> onInstallPromptRequest(WebExtension e,String[] permissions,String[] origins,String[] data) {
        Lease x=lease;
        if(processBlocked||x==null||x.cancelled||!"install".equals(x.action)||!expected(e,x.index)||!valid(x.browser)||!localFocus(x.browser))
            return GeckoResult.fromValue(new WebExtension.PermissionPromptResponse(false,false,false));
        GeckoResult<WebExtension.PermissionPromptResponse> r=new GeckoResult<>();
        final boolean[] done={false};
        Runnable deny=()->{if(!done[0]){done[0]=true;r.complete(new WebExtension.PermissionPromptResponse(false,false,false));}};
        String detail="Permissions: "+Arrays.toString(permissions)+"\nOrigins: "+Arrays.toString(origins)+"\nData categories: "+Arrays.toString(data)+"\nPrivate mode and optional technical tracking remain off.";
        AlertDialog dialog=new AlertDialog.Builder(x.browser.a).setTitle(NAMES[x.index]+" permissions").setMessage(detail)
            .setNegativeButton("Deny",(d,w)->deny.run()).setPositiveButton("Allow",(d,w)->{
                if(done[0])return;
                if(processBlocked||lease!=x||x.cancelled||!valid(x.browser)||!x.browser.a.activityResumed399){deny.run();return;}
                done[0]=true;r.complete(new WebExtension.PermissionPromptResponse(true,false,false));
            }).create();
        x.prompt=dialog;
        dialog.setOnDismissListener(d->{deny.run();if(x.prompt==dialog)x.prompt=null;});try{LegacyDialogs.showLocal(dialog);}catch(RuntimeException ignored){deny.run();x.prompt=null;return r;}
        main.postDelayed(()->{deny.run();if(dialog.isShowing())dialog.dismiss();},120000L);
        return r;
    }
    @Override public GeckoResult<AllowOrDeny> onOptionalPrompt(WebExtension e,String[] p,String[] o,String[] data){return GeckoResult.deny();}
    @Override public GeckoResult<AllowOrDeny> onUpdatePrompt(WebExtension e,String[] p,String[] o,String[] data){return GeckoResult.deny();}
    private void state(WebExtension e,boolean active,boolean removed,boolean settled) {
        int i=e==null?-1:index(e.id);if(i<0)return;
        revision++;
        // Compute before changing installed metadata.
        boolean nextReady=!removed&&!processBlocked&&(active
            ?activeMetadata(e,i)
            :settled&&retainReady(i,e));
        installed[i]=removed?null:e;
        started[i]=nextReady;
        if(options!=null&&options.index==i&&!ready(i))closeOptions();
        changed();
        GeckoBrowser b=current.get();if(valid(b))redraw(b);
    }
    @Override public void onInstalling(WebExtension e){state(e,false,false,false);}
    @Override public void onInstalled(WebExtension e){state(e,false,false,true);}
    @Override public void onReady(WebExtension e){state(e,true,false,false);}
    @Override public void onDisabling(WebExtension e){state(e,false,false,false);}
    @Override public void onDisabled(WebExtension e){state(e,false,false,false);}
    @Override public void onEnabling(WebExtension e){state(e,false,false,false);}
    @Override public void onEnabled(WebExtension e){state(e,false,false,true);}
    @Override public void onUninstalling(WebExtension e){state(e,false,false,false);}
    @Override public void onUninstalled(WebExtension e){state(e,false,true,false);}
    @Override public void onDisabledProcessSpawning(){
        if(processBlocked)return;
        processBlocked=true;revision++;
        Arrays.fill(started,false);
        closeOptions();
        Lease x=lease;
        if(x!=null&&("install".equals(x.action)||"enable".equals(x.action)))cancelFor(x.browser);
        changed();
        GeckoBrowser b=current.get();if(valid(b))redraw(b);
        // Do not automatically reset the Gecko crash threshold. A normal
        // restart is required. Existing metadata remains distinct from readiness.
    }
    private void openOptions(GeckoBrowser b,int i) {
        if(processBlocked||!canStart(b)||!authentic(installed[i],i)||!installed[i].metaData.enabled||installed[i].metaData.disabledFlags!=0){b.a.message("Settings","Enable the authentic extension before opening its settings.");return;}
        closeOptions();
        WebExtension e=installed[i];
        String url=e.metaData.optionsPageUrl,base=e.metaData.baseUrl;
        if(!sameExtensionOrigin(base,url)){b.a.message("Settings","Extension settings address not recognized.");return;}
        Options o=new Options(b,i,base); options=o;o.show(url);
    }
    private static boolean sameExtensionOrigin(String base,String other) {
        try{URI a=new URI(base),b=new URI(other);return "moz-extension".equals(a.getScheme())&&"moz-extension".equals(b.getScheme())
            &&a.getHost()!=null&&a.getHost().equals(b.getHost())&&b.getUserInfo()==null&&b.getPort()==-1;}
        catch(Exception e){return false;}
    }
    private void closeOptions(){Options old=options;options=null;if(old!=null)old.close();}
    interface Answer {GeckoSession.PromptDelegate.PromptResponse get();}
    private final class Options {
        final GeckoBrowser b;final int index;final String base;
        GeckoSession session;Dialog dialog; String currentUri="";
        AlertDialog pendingPrompt; boolean closed;
        Options(GeckoBrowser b,int index,String base){this.b=b;this.index=index;this.base=base;}
        boolean validOption(GeckoSession s){return !processBlocked&&options==this&&!closed&&session==s&&valid(b)&&authentic(installed[index],index)&&installed[index].metaData.enabled&&installed[index].metaData.disabledFlags==0&&!b.a.privateSession;}
        void show(String url){
            try {
                session=new GeckoSession(new GeckoSessionSettings.Builder().usePrivateMode(false).build());
                session.setNavigationDelegate(new GeckoSession.NavigationDelegate(){
                    @Override public GeckoResult<AllowOrDeny> onLoadRequest(GeckoSession s,LoadRequest r){return validOption(s)&&sameExtensionOrigin(base,r.uri)?GeckoResult.allow():GeckoResult.deny();}
                    @Override public void onLocationChange(GeckoSession s,String uri,List<GeckoSession.PermissionDelegate.ContentPermission> p,Boolean g){if(validOption(s))currentUri=uri;}
                    @Override public GeckoResult<GeckoSession> onNewSession(GeckoSession s,String uri){return GeckoResult.fromValue(null);}
                });
                session.setPromptDelegate(new GeckoSession.PromptDelegate(){
                    @Override public GeckoResult<PromptResponse> onAlertPrompt(GeckoSession s,AlertPrompt p){return confirmOption(s,p.message,()->p.dismiss(),()->p.dismiss());}
                    @Override public GeckoResult<PromptResponse> onButtonPrompt(GeckoSession s,ButtonPrompt p){return confirmOption(s,p.message,()->p.confirm(0),()->p.dismiss());}
                });
                session.open(GeckoBrowser.runtime);
                GeckoView view=new GeckoView(b.a);view.setSession(session);
                view.setFocusableInTouchMode(true);
                dialog=new Dialog(b.a);dialog.setTitle(NAMES[index]+" settings");
                LinearLayout layout=new LinearLayout(b.a);layout.setOrientation(LinearLayout.VERTICAL);
                Button back=new Button(b.a);back.setText("Close extension settings");back.setOnClickListener(v->closeOptions());layout.addView(back);
                layout.addView(view,new LinearLayout.LayoutParams(-1,0,1));
                dialog.setContentView(layout);dialog.setOnDismissListener(d->{if(options==this)closeOptions();});
                LegacyDialogs.showLocal(dialog);dialog.getWindow().setLayout(-1,-1);controller.setTabActive(b.session,false);controller.setTabActive(session,true);
                session.loadUri(url);view.requestFocus();
            }catch(RuntimeException e){closeOptions();b.a.message("Extension settings","Unable to open safely.");}
        }
        GeckoResult<GeckoSession.PromptDelegate.PromptResponse> confirmOption(GeckoSession s,String detail,Answer yes,Answer no){
            if(!validOption(s)||!sameExtensionOrigin(base,currentUri)||pendingPrompt!=null||detail==null||detail.length()>4096)
                return GeckoResult.fromValue(no.get());
            GeckoResult<GeckoSession.PromptDelegate.PromptResponse> result=new GeckoResult<>();
            boolean[] done={false};
            Runnable deny=()->{if(!done[0]){done[0]=true;result.complete(no.get());}};
            AlertDialog popup=new AlertDialog.Builder(b.a).setTitle(NAMES[index]+" settings").setMessage(detail)
                .setNegativeButton("Cancel",(d,w)->deny.run()).setPositiveButton("OK",(d,w)->{
                    if(done[0])return;
                    if(!validOption(s)||!sameExtensionOrigin(base,currentUri)){deny.run();return;}
                    done[0]=true;result.complete(yes.get());
                }).create();
            pendingPrompt=popup;popup.setOnDismissListener(d->{deny.run();if(pendingPrompt==popup)pendingPrompt=null;});
            try{LegacyDialogs.showLocal(popup);}catch(RuntimeException ignored){deny.run();pendingPrompt=null;return result;}main.postDelayed(()->{if(pendingPrompt==popup)popup.dismiss();},120000L);return result;
        }
        void close(){
            if(closed)return;closed=true;
            if(pendingPrompt!=null){pendingPrompt.dismiss();pendingPrompt=null;}
            if(dialog!=null&&dialog.isShowing())dialog.dismiss();
            if(session!=null&&session.isOpen()){try{controller.setTabActive(session,false);session.close();}catch(RuntimeException ignored){}}
            if(valid(b)&&b.a.activityResumed399&&current.get()==b&&!b.nativeOwnsForeground399)
                try{controller.setTabActive(b.session,true);}catch(RuntimeException ignored){}
        }
    }
}
