package com.kannova.app;

import android.app.AlertDialog;
import android.R;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.media.AudioDeviceInfo;
import android.media.AudioManager;
import android.media.AudioRecordingConfiguration;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;
import android.widget.ArrayAdapter;
import android.widget.LinearLayout;
import android.widget.Spinner;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import org.mozilla.geckoview.GeckoSession;
import org.mozilla.geckoview.GeckoSession.PermissionDelegate.Callback;
import org.mozilla.geckoview.GeckoSession.PermissionDelegate.MediaCallback;
import org.mozilla.geckoview.GeckoSession.PermissionDelegate.MediaSource;
import org.mozilla.geckoview.GeckoSession.MediaDelegate.RecordingDevice;

/** Separates Android hardware permission, website device consent, and OS route selection.
 * No virtual devices, capture injection, third-party identity changes, or background recording. */
final class VoiceControl399 {
    private static final VoicePolicy399.RequestIds IDS=new VoicePolicy399.RequestIds();
    // An accepted communication route is process-scoped. Do not overwrite uncertain ownership.
    private static VoiceControl399 routeOwner;
    private final GeckoBrowser b;
    private final MainActivity a;
    private final Handler timer=new Handler(Looper.getMainLooper());
    private final VoicePolicy399.Generation generation=new VoicePolicy399.Generation();
    private AndroidRequest android;
    private LocalMicRequest localMic;
    private MediaRequest media;
    private boolean micAuthorized,micActive;
    private VoicePolicy399.RouteLease route;
    private AudioManager routeManager;
    private int clearAttempts;
    private final Runnable routeTick=this::tick;

    private VoiceControl399(GeckoBrowser b){this.b=b;a=b.a;}
    static void attach(GeckoBrowser b){
        if(b.voice399!=null)return;
        VoiceControl399 v=new VoiceControl399(b);b.voice399=v;
        b.session.setMediaDelegate(new GeckoSession.MediaDelegate(){
            @Override public void onRecordingStatusChanged(GeckoSession s,RecordingDevice[] devices){v.captureStatus(s,devices);}
        });
    }
    static void pageStart(GeckoBrowser b){if(b.voice399!=null)b.voice399.invalidate(true);}
    static void location(GeckoBrowser b,String url){if(!Objects.equals(b.url,url))pageStart(b);}
    static void pause(GeckoBrowser b){if(b.voice399!=null)b.voice399.invalidate(false);}
    static void dispose(GeckoBrowser b){pageStart(b);}
    private void invalidate(boolean documentChanged){
        VoicePeer399.stopBrowser(b);
        VoiceMicProbe399.cancel(this);
        VoiceSpeakerProbe399.cancel(this);
        if(documentChanged){generation.advance(); if(android!=null)android.finish(false);if(localMic!=null)localMic.finish(false);}
        if(media!=null)media.finish(false);
        micAuthorized=false;micActive=false;
        releaseRoute();
    }
    private boolean available(){
        return a.web==b&&!b.disposed&&b.session.isOpen()&&!a.privateSession&&!a.launchInProgress
                &&!a.isFinishing()&&!a.isDestroyed()&&!b.protectedPage(b.url)
                &&VoicePolicy399.secureOrigin(b.url)!=null&&Objects.equals(a.current,b.url);
    }
    private VoicePolicy399.Document doc(){return new VoicePolicy399.Document(b.session,generation.current(),b.url);}
    private boolean current(VoicePolicy399.Document d){return d.matches(b.session,generation.current(),b.url,available());}
    private boolean osGrant(String p){return a.checkSelfPermission(p)==PackageManager.PERMISSION_GRANTED;}
    private boolean focused(AlertDialog dialog){return dialog!=null&&dialog.isShowing()&&dialog.getWindow()!=null&&dialog.getWindow().getDecorView().hasWindowFocus();}

    static void androidRequest(GeckoBrowser b,GeckoSession s,String[] permissions,Callback callback){
        if(b.voice399==null){callback.reject();return;}
        b.voice399.requestAndroid(s,permissions,callback);
    }
    private void requestAndroid(GeckoSession s,String[] permissions,Callback callback){
        if(callback==null)return;
        if(!available()||s!=b.session||android!=null||localMic!=null||permissions==null||permissions.length==0||permissions.length>2){callback.reject();return;}
        ArrayList<String> missing=new ArrayList<>();
        for(String p:permissions){
            if(!VoicePolicy399.permitted(p)){callback.reject();return;}
            if(!osGrant(p)&&!missing.contains(p))missing.add(p);
        }
        VoiceMicProbe399.cancel(this);
        VoiceSpeakerProbe399.cancel(this);
        if(missing.isEmpty()){callback.grant();return;}
        // The Android system dialog is distinct from the subsequent site consent.
        int code=IDS.take();if(code<0){callback.reject();return;}
        AndroidRequest request=new AndroidRequest(code,doc(),missing.toArray(new String[0]),callback);
        android=request;
        request.startWhenFocused();
    }
    static boolean androidResult(MainActivity a,int code,String[] names,int[] result){
        if(VoicePeer399.permissionResult(a,code,names,result))return true;
        if(!IDS.reserved(code))return false;
        GeckoBrowser b=a.web;
        if(b!=null&&b.voice399!=null){AndroidRequest r=b.voice399.android;
            LocalMicRequest local=b.voice399.localMic;
            if(local!=null&&local.code==code){local.result(names,result);return true;}
            if(r!=null&&r.code==code){
                boolean ok=r.requested&&VoicePolicy399.grantedResult(r.permissions,names,result)&&b.voice399.current(r.document);
                if(ok)for(String p:r.permissions)ok&=b.voice399.osGrant(p);
                r.finish(ok);
            }
        }
        return true; // Consume stale IDs as well; never forward into another permission handler.
    }
    private final class AndroidRequest{
        final int code; final VoicePolicy399.Document document; final String[] permissions;final Callback callback;
        final VoicePolicy399.Once once=new VoicePolicy399.Once();
        final long focusDeadline=SystemClock.elapsedRealtime()+3000L;
        final Runnable focusRetry=this::startWhenFocused; final Runnable expiry=()->finish(false);
        boolean requested;
        AndroidRequest(int code,VoicePolicy399.Document d,String[] p,Callback cb){this.code=code;document=d;permissions=p;callback=cb;}
        void startWhenFocused(){
            if(!once.pending()||requested)return;
            if(!current(document)||SystemClock.elapsedRealtime()>=focusDeadline){finish(false);return;}
            if(!a.hasWindowFocus()){timer.postDelayed(focusRetry,100L);return;}
            requested=true; timer.postDelayed(expiry,VoicePolicy399.PRECALL_MS);
            try{a.requestPermissions(permissions,code);}catch(RuntimeException e){finish(false);}
        }
        void finish(boolean grant){if(!once.take())return;timer.removeCallbacks(focusRetry);timer.removeCallbacks(expiry);if(android==this)android=null;if(grant&&requested)callback.grant();else callback.reject();}
    }

    static void mediaRequest(GeckoBrowser b,GeckoSession s,String uri,MediaSource[] videos,MediaSource[] audios,MediaCallback callback){
        if(b.voice399==null){callback.reject();return;}
        b.voice399.requestMedia(s,uri,videos,audios,callback);
    }
    private static boolean validSources(MediaSource[] entries,boolean audio){
        if(entries==null)return true;
        if(entries.length==0||entries.length>VoicePolicy399.MAX_SOURCES)return false;
        for(MediaSource e:entries){
            if(e==null||e.id==null||e.id.isEmpty())return false;
            if(audio?(e.type!=MediaSource.TYPE_AUDIO||e.source!=MediaSource.SOURCE_MICROPHONE)
                    :(e.type!=MediaSource.TYPE_VIDEO||e.source!=MediaSource.SOURCE_CAMERA))return false;
        }
        return true;
    }
    private void requestMedia(GeckoSession s,String uri,MediaSource[] video,MediaSource[] audio,MediaCallback callback){
        if(callback==null)return;
        if(!available()||s!=b.session||media!=null||localMic!=null||!VoicePolicy399.sameOrigin(uri,b.url)
                ||video==null&&audio==null||!validSources(video,false)||!validSources(audio,true)
                ||video!=null&&!osGrant(VoicePolicy399.CAMERA)||audio!=null&&!osGrant(VoicePolicy399.RECORD_AUDIO)){
            callback.reject();return;
        }
        VoiceMicProbe399.cancel(this);
        VoiceSpeakerProbe399.cancel(this);
        MediaRequest r=new MediaRequest(doc(),video,audio,callback);media=r;
        r.showWhenFocused();
    }
    private final class MediaRequest{
        final VoicePolicy399.Document document;final MediaSource[] video,audio;final MediaCallback callback;
        final VoicePolicy399.Once once=new VoicePolicy399.Once();AlertDialog dialog;Spinner vPicker,aPicker;
        final Runnable expiry=()->finish(false);
        final long focusDeadline=SystemClock.elapsedRealtime()+3000L;
        final Runnable focusRetry=this::showWhenFocused;
        void showWhenFocused(){
            if(!once.pending()||dialog!=null)return;
            if(!current(document)||SystemClock.elapsedRealtime()>=focusDeadline){finish(false);return;}
            if(!a.hasWindowFocus()){timer.postDelayed(focusRetry,100L);return;}
            try{show();}catch(RuntimeException e){finish(false);}
        }
        MediaRequest(VoicePolicy399.Document d,MediaSource[] v,MediaSource[] au,MediaCallback cb){document=d;video=v==null?null:v.clone();audio=au==null?null:au.clone();callback=cb;}
        void show(){
            LinearLayout box=new LinearLayout(a);box.setOrientation(LinearLayout.VERTICAL);
            int pad=Math.round(20*a.getResources().getDisplayMetrics().density);box.setPadding(pad,pad,pad,pad);
            TextView heading=new TextView(a);heading.setText(VoicePolicy399.secureOrigin(document.url)+" wants to use the following device(s). Choose Allow only if you expected this request.");box.addView(heading);
            if(audio!=null)aPicker=picker(box,audio,"Microphone");if(video!=null)vPicker=picker(box,video,"Camera");
            dialog=new AlertDialog.Builder(a).setTitle("Website device access").setView(box)
                    .setNegativeButton("Deny",(d,w)->finish(false)).setPositiveButton("Allow",(d,w)->finish(true))
                    .setOnCancelListener(d->finish(false)).create();
            dialog.setOnDismissListener(d->finish(false));LegacyDialogs.showLocal(dialog);
            timer.postDelayed(expiry,VoicePolicy399.PRECALL_MS);
        }
        Spinner picker(LinearLayout parent,MediaSource[] sources,String kind){
            String[] labels=new String[sources.length];for(int i=0;i<labels.length;i++)labels[i]=VoicePolicy399.safeLabel(sources[i].name,kind,i+1);
            Spinner selector=new Spinner(a);ArrayAdapter<String> adapter=new ArrayAdapter<>(a,R.layout.simple_spinner_item,labels);
            adapter.setDropDownViewResource(R.layout.simple_spinner_dropdown_item);selector.setAdapter(adapter);parent.addView(selector);return selector;
        }
        MediaSource selected(MediaSource[] arr,Spinner pick){if(arr==null)return null;int i=pick==null?-1:pick.getSelectedItemPosition();return i>=0&&i<arr.length?arr[i]:null;}
        void finish(boolean requestedGrant){
            if(!once.take())return;timer.removeCallbacks(expiry);timer.removeCallbacks(focusRetry);if(media==this)media=null;
            MediaSource v=selected(video,vPicker),au=selected(audio,aPicker);
            boolean grant=requestedGrant&&focused(dialog)&&current(document)
                    &&(video==null||v!=null&&osGrant(VoicePolicy399.CAMERA))&&(audio==null||au!=null&&osGrant(VoicePolicy399.RECORD_AUDIO));
            // Set ownership before grant because Gecko can report recording immediately.
            if(grant&&au!=null)micAuthorized=true;
            if(dialog!=null&&dialog.isShowing())dialog.dismiss();
            if(grant)callback.grant(v,au);else callback.reject();
        }
    }
    private void captureStatus(GeckoSession session,RecordingDevice[] devices){
        if(session!=b.session||!available())return;
        boolean newActive=false;
        if(micAuthorized&&devices!=null)for(RecordingDevice d:devices){
            if(d!=null&&d.type==RecordingDevice.Type.MICROPHONE&&d.status==RecordingDevice.Status.RECORDING){newActive=true;break;}
        }
        boolean ended=micActive&&!newActive;micActive=newActive;
        if(ended){micAuthorized=false;releaseRoute();}
        else if(route!=null)tick();
    }

    static String nativeReport(MainActivity a){
        AudioManager m=a.getSystemService(AudioManager.class);if(m==null)return "Voice device inventory unavailable";
        try{
            StringBuilder s=new StringBuilder();
            s.append("\nInputs: ").append(categories(m.getDevices(AudioManager.GET_DEVICES_INPUTS),true));
            s.append("\nOutputs: ").append(categories(m.getDevices(AudioManager.GET_DEVICES_OUTPUTS),false));
            s.append("\nOS microphone permission: ").append(a.checkSelfPermission(VoicePolicy399.RECORD_AUDIO)==PackageManager.PERMISSION_GRANTED?"Granted":"Not granted");
            s.append("\nOS camera permission: ").append(a.checkSelfPermission(VoicePolicy399.CAMERA)==PackageManager.PERMISSION_GRANTED?"Granted":"Not granted");
            s.append("\nMicrophone mute: ").append(m.isMicrophoneMute()?"On":"Off");
            if(Build.VERSION.SDK_INT>=29){boolean silenced=false;for(AudioRecordingConfiguration r:m.getActiveRecordingConfigurations())silenced|=r.isClientSilenced();
                if(silenced)s.append("\nAndroid reports a silenced recording configuration.");}
            if(Build.VERSION.SDK_INT>=31){AudioDeviceInfo selected=Api31.current(m);s.append("\nCommunication output: ").append(selected==null?"System selection":typeName(selected.getType()));
                List<AudioDeviceInfo> devices=Api31.available(m);s.append("\nAvailable communication endpoints: ").append(categories(devices.toArray(new AudioDeviceInfo[0]),false));}
            else s.append("\nCommunication endpoint selection requires Android 12 or newer.");
            VoiceControl399 voice=a.web==null?null:a.web.voice399;
            s.append("\nWebsite recording: ").append(voice!=null&&voice.micActive?"Active":"Not observed");
            if(routeOwner!=null&&routeOwner.route!=null)s.append("\nApp route: ").append(routeOwner.route.status());
            return s.toString();
        }catch(RuntimeException e){return "\nAudio inventory unavailable; Android refused or failed the query.";}
    }
    private static String categories(AudioDeviceInfo[] items,boolean input){
        Map<String,Integer> count=new LinkedHashMap<>();
        if(items!=null)for(AudioDeviceInfo d:items){if(d==null||!(input?d.isSource():d.isSink()))continue;String n=typeName(d.getType());count.put(n,count.getOrDefault(n,0)+1);}
        if(count.isEmpty())return "None reported";StringBuilder s=new StringBuilder();for(Map.Entry<String,Integer> e:count.entrySet()){
            if(s.length()>0)s.append(", ");s.append(e.getKey()).append(" × ").append(e.getValue());}return s.toString();
    }
    static String typeName(int t){switch(t){
        case 1:return "Earpiece";case 2:case 24:return "Speaker";case 3:return "Wired headset";case 4:return "Wired headphones";
        case 7:return "Bluetooth SCO";case 8:return "Bluetooth A2DP";case 9:case 10:case 29:return "HDMI";
        case 11:case 12:case 22:return "USB audio";case 15:return "Built-in mic";case 23:return "Hearing aid";
        case 26:case 27:case 30:return "Bluetooth LE Audio";default:return "Other audio";
    }}
    static void showReport(MainActivity a,String title,String message){
        VoiceControl399 v=a.web==null?null:a.web.voice399;
        if(v==null||!v.available()||!a.web.navReady()){a.message(title,message+nativeReport(a));return;}
        AlertDialog.Builder builder=new AlertDialog.Builder(a).setTitle(title).setMessage(message+nativeReport(a))
                .setNegativeButton("Close",null).setNeutralButton("Audio tests",(d,w)->v.audioTests());
        if(Build.VERSION.SDK_INT>=31)builder.setPositiveButton("Communication route",(d,w)->v.chooseRoute());
        // Diagnostic navigation itself authorizes neither audio capture nor routing.
        LegacyDialogs.show(builder.create());
    }
    private void audioTests(){
        if(!available()||!b.navReady())return;
        AlertDialog picker=new AlertDialog.Builder(a).setTitle("Audio tests and input")
                .setItems(a.tv?new String[]{"Microphone input","Speaker output","Paired phone microphone (start/stop)"}:
                   new String[]{"Microphone input","Speaker output"},(d,w)->{if(w==0)chooseMicProbe();else if(w==1)chooseSpeakerProbe();else if(w==2&&a.tv)VoicePeer399.chooseTV(a);})
                .setNegativeButton("Close",null).create();
        LegacyDialogs.show(picker);
    }
    private void askLocalMicPermission(){
        if(!canProbe()){a.toast("Close active voice/media requests before testing your microphone.");return;}
        VoicePolicy399.Document expected=doc();
        AlertDialog confirm=new AlertDialog.Builder(a).setTitle("Allow microphone for local tests?")
                .setMessage("Android will ask whether Kannova may access the microphone. This alone does not start recording, enable a website microphone or place a call.")
                .setNegativeButton("Cancel",null).setPositiveButton("Request permission",(d,w)->{
                    if(!(d instanceof AlertDialog)||!focused((AlertDialog)d)||!current(expected)||!canProbe()||osGrant(VoicePolicy399.RECORD_AUDIO))return;
                    int code=IDS.take();if(code<0){a.toast("Microphone permission request unavailable.");return;}
                    localMic=new LocalMicRequest(code,expected);localMic.startWhenFocused();
                }).create();
        LegacyDialogs.showLocal(confirm);
    }
    /** Separate native-only permission request. Never fulfills a Gecko callback or begins capture. */
    private final class LocalMicRequest{
        final int code;final VoicePolicy399.Document document;boolean requested;
        final VoicePolicy399.Once once=new VoicePolicy399.Once();final long deadline=SystemClock.elapsedRealtime()+3000L;
        final Runnable retry=this::startWhenFocused;final Runnable expire=()->finish(false);
        LocalMicRequest(int id,VoicePolicy399.Document d){code=id;document=d;}
        void startWhenFocused(){
            if(!once.pending()||requested)return;
            if(!current(document)||SystemClock.elapsedRealtime()>=deadline){finish(false);return;}
            if(!a.hasWindowFocus()){timer.postDelayed(retry,100);return;}
            requested=true;timer.postDelayed(expire,60_000L);
            try{a.requestPermissions(new String[]{VoicePolicy399.RECORD_AUDIO},code);}catch(RuntimeException rejected){finish(false);}
        }
        void result(String[] names,int[] results){
            finish(requested&&current(document)&&VoicePolicy399.grantedResult(new String[]{VoicePolicy399.RECORD_AUDIO},names,results)&&osGrant(VoicePolicy399.RECORD_AUDIO));
        }
        void finish(boolean granted){
            if(!once.take())return;timer.removeCallbacks(retry);timer.removeCallbacks(expire);
            if(localMic==this)localMic=null;
            if(current(document))a.toast(granted?"Microphone permission granted. Reopen Audio tests to run the local check.":"Microphone permission was not granted.");
        }
    }
    private void chooseSpeakerProbe(){
        if(!canProbe()||!VoiceSpeakerProbe399.idleOutput(a)){a.toast("Pause playback and close active voice/media requests before testing the speaker.");return;}
        VoicePolicy399.Document expected=doc();
        AlertDialog confirm=new AlertDialog.Builder(a).setTitle("Test speaker output?")
                .setMessage("Kannova will play a short, quiet generated tone through the current Android audio output. This does not change the selected route or system volume.")
                .setNegativeButton("Cancel",null).setPositiveButton("Start test",(d,w)->{
                    if(!(d instanceof AlertDialog)||!focused((AlertDialog)d)||!current(expected)||!canProbe())return;
                    if(!VoiceSpeakerProbe399.start(a,this,text->{if(current(expected))a.message("Speaker test",text);}))a.toast("Speaker test unavailable. Pause audio playback and retry.");
                }).create();
        LegacyDialogs.showLocal(confirm);
    }
    private boolean canProbe(){
        return available()&&b.navReady()&&android==null&&localMic==null&&media==null&&!micAuthorized&&!micActive&&routeOwner==null
                &&!VoicePeer399.busy(a)&&!VoiceMicProbe399.busy()&&!VoiceSpeakerProbe399.busy()&&VoiceMicProbe399.idleHardware(a);
    }
    private void chooseMicProbe(){
        if(!osGrant(VoicePolicy399.RECORD_AUDIO)){askLocalMicPermission();return;}
        if(!canProbe()){a.toast("Close active voice/media requests before testing your microphone.");return;}
        VoicePolicy399.Document expected=doc();
        AlertDialog confirm=new AlertDialog.Builder(a).setTitle("Test local microphone?")
                .setMessage("Speak briefly after starting. Kannova checks sample delivery and input signal for up to 2 seconds. No recording is saved or sent.")
                .setNegativeButton("Cancel",null).setPositiveButton("Start test",(d,w)->{
                    if(!(d instanceof AlertDialog)||!focused((AlertDialog)d)||!current(expected)||!canProbe()||!osGrant(VoicePolicy399.RECORD_AUDIO))return;
                    if(!VoiceMicProbe399.start(this,a,text->{if(current(expected))a.message("Microphone test",text);}))a.toast("Microphone test unavailable.");
                }).create();
        LegacyDialogs.showLocal(confirm);
    }
    private void chooseRoute(){
        if(Build.VERSION.SDK_INT<31||!available()||!b.navReady()){a.toast("Open a secure website first.");return;}
        if(VoiceMicProbe399.busy()||VoiceSpeakerProbe399.busy()){a.toast("Wait for the local audio test to finish.");return;}
        if(routeOwner!=null){
            VoiceControl399 owner=routeOwner;
            AlertDialog clear=new AlertDialog.Builder(a).setTitle("Restore automatic communication routing?")
                    .setMessage("This clears only Kannova's previously requested communication route. Choose another endpoint afterwards.")
                    .setNegativeButton("Cancel",null).setPositiveButton("Restore automatic",(d,w)->{
                        if(d instanceof AlertDialog&&focused((AlertDialog)d)&&routeOwner==owner){owner.releaseRoute();
                            a.toast(routeOwner==null?"Automatic routing restored.":"Route clearance not confirmed.");}
                    }).create();LegacyDialogs.showLocal(clear);return;
        }
        AudioManager manager=a.getSystemService(AudioManager.class);if(manager==null)return;
        final AudioDeviceInfo[] devices;
        try{List<AudioDeviceInfo> endpoints=Api31.available(manager);ArrayList<AudioDeviceInfo> sinks=new ArrayList<>();
            for(AudioDeviceInfo d:endpoints)if(d!=null&&d.isSink()&&sinks.size()<VoicePolicy399.MAX_SOURCES)sinks.add(d);
            devices=sinks.toArray(new AudioDeviceInfo[0]);}catch(RuntimeException bad){a.toast("Audio routes unavailable.");return;}
        if(devices.length==0){a.toast("No communication endpoints reported by Android.");return;}
        String[] labels=new String[devices.length];for(int i=0;i<labels.length;i++)labels[i]=typeName(devices[i].getType())+" · "+(i+1);
        VoicePolicy399.Document expected=doc();final int[] selected={0};
        AlertDialog picker=new AlertDialog.Builder(a).setTitle(micActive?"Choose active call route":"Prepare communication route")
                .setSingleChoiceItems(labels,0,(d,w)->selected[0]=w)
                .setNegativeButton("Cancel",null).setPositiveButton("Use",(d,w)->{
                    if(!(d instanceof AlertDialog)||!focused((AlertDialog)d)||!current(expected)||routeOwner!=null)return;
                    AudioDeviceInfo wanted=devices[selected[0]];
                    try{for(AudioDeviceInfo candidate:Api31.available(manager))if(candidate.isSink()&&candidate.getId()==wanted.getId()&&candidate.getType()==wanted.getType()){
                        if(!Api31.select(manager,candidate)){a.toast("Android refused the requested route.");return;}
                        routeManager=manager;routeOwner=this;route=new VoicePolicy399.RouteLease(candidate.getId(),expected,SystemClock.elapsedRealtime(),micActive);clearAttempts=0;tick();return;
                    }}catch(RuntimeException denied){a.toast("Android audio route selection failed.");return;}
                    a.toast("Audio endpoint disconnected. Choose another route.");
                }).create();
        LegacyDialogs.showLocal(picker);
    }
    private void tick(){
        timer.removeCallbacks(routeTick);
        if(routeOwner!=this||route==null)return;
        if(route.status()==VoicePolicy399.RouteLease.Status.CLEAR_PENDING){releaseRoute();return;}
        try{
            AudioDeviceInfo d=Api31.current(routeManager);int observed=d==null?-1:d.getId();
            VoicePolicy399.RouteLease.Status before=route.status();
            if(!route.check(SystemClock.elapsedRealtime(),current(route.document),micActive,observed)){releaseRoute();return;}
            if(before==VoicePolicy399.RouteLease.Status.WAIT_CONFIRM&&route.status()!=before)a.toast("Android confirmed communication route. Start the call within 60 seconds if not active.");
            timer.postDelayed(routeTick,VoicePolicy399.POLL_MS);
        }catch(RuntimeException failed){releaseRoute();}
    }
    private void releaseRoute(){
        if(routeOwner!=this||route==null)return;timer.removeCallbacks(routeTick);route.clearNeeded();
        try{Api31.clear(routeManager);route.cleared();route=null;routeManager=null;routeOwner=null;clearAttempts=0;}
        catch(RuntimeException failed){if(++clearAttempts<=3)timer.postDelayed(routeTick,1000L);else if(!a.isFinishing()&&!a.isDestroyed())a.toast("Could not confirm route clearance; reopen voice settings to retry.");}
    }
    // SDK-specific invocations isolated to prevent unsupported calls on Android 8–11.
    private static final class Api31 {
        static List<AudioDeviceInfo> available(AudioManager m){return m.getAvailableCommunicationDevices();}
        static AudioDeviceInfo current(AudioManager m){return m.getCommunicationDevice();}
        static boolean select(AudioManager m,AudioDeviceInfo d){return m.setCommunicationDevice(d);}
        static void clear(AudioManager m){m.clearCommunicationDevice();}
    }
}
