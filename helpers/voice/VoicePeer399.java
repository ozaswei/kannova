package com.kannova.app;

import android.Manifest;
import android.app.AlertDialog;
import android.content.pm.PackageManager;
import android.media.AudioFormat;
import android.media.AudioRecord;
import android.media.MediaRecorder;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import java.util.Arrays;
import java.util.Objects;
import org.json.JSONObject;
import org.mozilla.geckoview.WebExtension;

/** A real paired input source, offered to a consenting current HTTPS document.
 * Audio never leaves an authenticated AirLink unless that document's own script
 * accepts the provided MediaStream. It is not an Android HAL input device. */
final class VoicePeer399 {
    static final int PERMISSION_CODE=0x3f91;
    private static final Handler MAIN=new Handler(Looper.getMainLooper());
    private static volatile VoicePeer399 active;
    private static MainActivity requesting;
    private final AirControl control;
    private final MainActivity a;
    private final GeckoBrowser b;
    private final WebExtension.Port port;
    private final boolean tv;
    private final String sid, origin, url;
    private final long offered=SystemClock.elapsedRealtime();
    private final VoicePeerWire399.Frames frames=new VoicePeerWire399.Frames();
    private final Runnable timer=this::check;
    private volatile boolean stopped;
    private long started, heard, pulse;
    private boolean streaming,browserAccepted;
    private VoicePeer399(AirControl c,boolean tv,String lease,String origin,GeckoBrowser browser){
        control=c;a=c.voiceActivity();this.tv=tv;sid=lease;this.origin=origin;b=browser;url=b==null?null:b.url;port=b==null?null:b.port;
    }

    private static boolean eligible(AirControl c) {
        if(c==null||!c.voiceReady()||c.hid())return false;
        MainActivity a=c.voiceActivity();
        return a!=null&&a.air==c&&a.activityResumed399&&!a.privateSession&&!a.launchInProgress&&!a.isDestroyed()&&!a.isFinishing();
    }
    private static boolean local(AlertDialog d){return d.isShowing()&&d.getWindow()!=null&&d.getWindow().getDecorView().hasWindowFocus();}
    private static boolean permitted(MainActivity a){return a.checkSelfPermission(Manifest.permission.RECORD_AUDIO)==PackageManager.PERMISSION_GRANTED;}
    private boolean current(){
        return active==this&&!stopped&&eligible(control)&&a.tv==tv&&control.receiver==tv
            &&(!tv||a.web==b&&b.session.isOpen()&&!b.disposed&&!b.protectedPage(b.url)
                &&b.navReady()&&port!=null&&b.port==port&&Objects.equals(url,b.url)&&Objects.equals(url,a.current));
    }
    static boolean busy(MainActivity a){VoicePeer399 s=active;return s!=null&&s.a==a&&!s.stopped;}
    static boolean availableTV(MainActivity a){
        AirControl c=a.air;return eligible(c)&&a.tv&&c.receiver&&a.web!=null&&!a.web.disposed
                &&a.web.session.isOpen()&&a.web.navReady()&&!a.web.protectedPage(a.web.url)&&Objects.equals(a.current,a.web.url)
                &&VoicePolicy399.secureOrigin(a.web.url)!=null&&!VoiceMicProbe399.busy()&&!VoiceSpeakerProbe399.busy();
    }
    static void chooseTV(MainActivity a){
        VoicePeer399 old=active;
        if(old!=null&&old.a==a){old.stop(true);return;}
        if(!availableTV(a)){a.toast("Connect your phone using Air Remote and open a secure page.");return;}
        GeckoBrowser b=a.web;String expected=b.url,origin=VoicePolicy399.secureOrigin(expected);AirControl c=a.air;
        boolean discord=VoicePolicy399.discordCallDocument(expected);
        AlertDialog d=new AlertDialog.Builder(a).setTitle("Allow paired phone microphone?")
            .setMessage("Offer your paired phone as a live audio source to this document at "+origin+
            (discord?". In this Discord channel, choose Default input and use the normal voice control. This offers the paired stream to the next user-activated default-audio request. Your phone must separately approve. Other device requests continue to use standard browser permissions.":" . Your phone must separately approve. Compatible pages must explicitly request the paired stream.")+
            " It cannot unlock an unsupported service or create an Android microphone device. Stops on leaving the page or app, disconnect, or after 10 minutes. No recording is saved.")
            .setNegativeButton("Cancel",null).setPositiveButton("Offer microphone",(dialog,w)->{
                if(!(dialog instanceof AlertDialog)||!local((AlertDialog)dialog)||active!=null||!availableTV(a)||a.web!=b
                    ||a.air!=c||!Objects.equals(expected,b.url))return;
                VoicePeer399 s=new VoicePeer399(c,true,VoicePeerWire399.lease(),origin,b);active=s;
                if(!s.browser("offer",null,-1)){s.stop(false);a.toast("Current page unavailable; retry.");return;}
                s.arm();a.toast(discord?"Return to Discord and use its voice control with Default input.":"Choose paired microphone in the current compatible page first.");
            }).create();
        LegacyDialogs.showLocal(d);
    }
    static void phoneSettings(AirPanel p){
        if(!VoiceCompanion399.eligible(p))return;
        VoicePeer399 s=active;
        String label=s!=null&&s.control==p.c&&s.streaming?"Stop phone microphone":
            !permitted(p.a)?"Allow phone microphone permission":s!=null&&s.control==p.c?"Start phone microphone":"Phone microphone";
        p.trustAction(label,false,()->choosePhone(p));
    }
    private static void choosePhone(AirPanel p){
        if(!VoiceCompanion399.eligible(p)||!eligible(p.c))return;
        VoicePeer399 s=active;
        if(s!=null&&s.control==p.c&&s.streaming){s.stop(true);return;}
        if(!permitted(p.a)){requestPermission(p);return;}
        if(s==null||s.control!=p.c||s.tv||!s.current()){p.a.toast("On TV, open Voice > Audio tests > Paired phone microphone first.");return;}
        AlertDialog d=new AlertDialog.Builder(p.a).setTitle("Send live phone microphone?")
            .setMessage("Send live microphone audio over the encrypted Air Remote connection to the approved TV page at "+s.origin+
                ". That page may transmit the stream to other call participants. Stops if Kannova leaves the foreground, the connection ends, or you stop the microphone. No audio is stored.")
            .setNegativeButton("Cancel",null).setPositiveButton("Start microphone",(di,w)->{
                if(!(di instanceof AlertDialog)||!local((AlertDialog)di)||!s.current()||s.streaming||!permitted(s.a))return;
                if(!VoiceMicProbe399.idleHardware(s.a)||VoiceMicProbe399.busy()||VoiceSpeakerProbe399.busy()){s.a.toast("Phone audio hardware is busy. End other audio tests or calls.");return;}
                if(SystemClock.elapsedRealtime()-s.offered>=VoicePeerWire399.OFFER_MS){s.stop(true);return;}
                s.streaming=true;s.started=s.heard=SystemClock.elapsedRealtime();
                Thread worker=new Thread(s::capture,"Kannova-PairedMicrophone");worker.setDaemon(true);worker.start();
            }).create();LegacyDialogs.showLocal(d);
    }
    private static void requestPermission(AirPanel p){
        AlertDialog d=new AlertDialog.Builder(p.a).setTitle("Allow paired microphone permission?")
            .setMessage("Android will ask for microphone permission. Granting it does not begin capture. Return to Air Remote settings and accept a TV offer separately.")
            .setNegativeButton("Cancel",null).setPositiveButton("Request permission",(di,w)->{
                if(!(di instanceof AlertDialog)||!local((AlertDialog)di)||!eligible(p.c)||permitted(p.a)||requesting!=null)return;
                requesting=p.a;
                MAIN.postDelayed(()->{if(requesting==p.a)requesting=null;},60000L);
                try{p.a.requestPermissions(new String[]{Manifest.permission.RECORD_AUDIO},PERMISSION_CODE);}
                catch(RuntimeException ignored){requesting=null;}
            }).create();LegacyDialogs.showLocal(d);
    }
    static boolean permissionResult(MainActivity a,int code,String[] names,int[] grants){
        if(code!=PERMISSION_CODE)return false;
        boolean mine=requesting==a;requesting=null;
        if(mine&&!a.isDestroyed()&&!a.isFinishing()){
            boolean yes=VoicePolicy399.grantedResult(new String[]{Manifest.permission.RECORD_AUDIO},names,grants)&&permitted(a);
            a.toast(yes?"Microphone permission granted. Reopen settings and accept a new TV offer.":"Microphone permission was not granted.");
        }
        return true;
    }
    private JSONObject packet(String kind)throws Exception{
        return new JSONObject().put("op",VoicePeerWire399.OP).put("kind",kind).put("sid",sid);
    }
    private boolean send(String kind,boolean discardable){
        try{JSONObject p=packet(kind);if("offer".equals(kind))p.put("origin",origin);return control.sendVoiceFrame(p.toString(),discardable);}
        catch(Exception ignored){return false;}
    }
    private void arm(){MAIN.removeCallbacks(timer);MAIN.postDelayed(timer,250);}
    private void check(){
        if(!current()){stop(true);return;}
        long now=SystemClock.elapsedRealtime();
        if(!streaming&&now-offered>=VoicePeerWire399.OFFER_MS||
           streaming&&(now-started>=VoicePeerWire399.LIVE_MS||(!tv&&!permitted(a))||now-heard>=VoicePeerWire399.STALE_MS)){
            stop(true);return;
        }
        if(tv&&streaming&&now-pulse>=500L){pulse=now;send("pulse",true);}
        arm();
    }
    static void stopControl(AirControl c){VoicePeer399 s=active;if(s!=null&&s.control==c)s.stop(true);}
    static void stopBrowser(GeckoBrowser b){VoicePeer399 s=active;if(s!=null&&s.b==b)s.stop(true);}
    private void stop(boolean inform){
        if(stopped)return;stopped=true;
        if(inform)send("stop",true);
        if(tv&&b!=null)browser("stop",null,-1);
        MAIN.removeCallbacks(timer);if(active==this)active=null;
        if(!a.isDestroyed()&&!a.isFinishing())a.toast("Paired microphone stopped.");
    }
    /** Called by the live AirControl listener on the Android main thread. */
    static boolean receive(AirControl c,String raw){
        if(raw==null||!raw.startsWith("{\"op\":\"voice399\""))return false;
        if(raw.length()>VoicePeerWire399.MAX_FRAME||!eligible(c))return true;
        try{
            JSONObject p=new JSONObject(raw);
            if(!VoicePeerWire399.OP.equals(p.optString("op")))return true;
            String kind=p.optString("kind"),sid=p.optString("sid");
            if(!VoicePeerWire399.leaseOk(sid))return true;
            MainActivity a=c.voiceActivity();
            VoicePeer399 s=active;
            if("offer".equals(kind)&&!a.tv&&!c.receiver&&s==null){
                String origin=p.optString("origin");
                if(!Objects.equals(origin,VoicePolicy399.secureOrigin(origin)))return true;
                s=new VoicePeer399(c,false,sid,origin,null);active=s;s.arm();
                a.toast("TV requests a microphone. Open Air Remote settings to accept or ignore.");
                return true;
            }
            if(s==null||s.control!=c||!s.current()||!s.sid.equals(sid))return true;
            if("stop".equals(kind)){s.stop(false);return true;}
            if("pulse".equals(kind)&&!s.tv&&s.streaming){s.heard=SystemClock.elapsedRealtime();return true;}
            long t=SystemClock.elapsedRealtime();
            if("start".equals(kind)&&s.tv&&s.browserAccepted&&!s.streaming&&t-s.offered<VoicePeerWire399.OFFER_MS){
                // Only a prior local TV consent created this single-use offer.
                s.streaming=true;s.started=t;s.heard=t;
                if(!s.browser("start",null,-1))s.stop(true);
            }else if("pcm".equals(kind)&&s.tv&&s.streaming&&t-s.started<VoicePeerWire399.LIVE_MS){
                Object sequence=p.opt("seq");String data=p.optString("pcm");
                if(sequence instanceof Integer&&s.frames.accept((Integer)sequence,t,data)){
                    s.heard=t;if(!s.browser("pcm",data,(Integer)sequence))s.stop(true);
                }
            }
        }catch(Exception rejected){/* malformed paired voice message discarded */}
        return true;
    }
    /** The native port guard has already checked the exact live port.  Only
     * the isolated app extension, never site JS, can emit this acknowledgement. */
    static boolean browserReply(GeckoBrowser b,JSONObject p){
        if(!p.has("voice399"))return false;
        VoicePeer399 s=active;if(s==null||!s.tv||s.b!=b||!s.current()
                ||!s.sid.equals(p.optString("sid"))||!Objects.equals(s.url,p.optString("url")))return true;
        String kind=p.optString("voice399");
        if("stop".equals(kind)){s.stop(true);return true;}
        if("accepted".equals(kind)&&!s.browserAccepted&&!s.streaming
                &&SystemClock.elapsedRealtime()-s.offered<VoicePeerWire399.OFFER_MS){
            s.browserAccepted=true;
            if(!s.send("offer",true)){s.stop(false);s.a.toast("Phone connection busy; retry.");}
            else s.a.toast("Page accepted audio. Confirm Phone microphone in Air Remote settings.");
        }
        return true;
    }
    /** No generic Gecko send() queue: exact current port and document, or drop. */
    private boolean browser(String kind,String payload,int seq){
        if(b==null||!Objects.equals(url,b.url)||!b.navReady()||port==null||b.port!=port)return false;
        try{
            JSONObject msg=new JSONObject().put("voice399",kind).put("sid",sid).put("url",url);
            if("offer".equals(kind)&&VoicePolicy399.discordCallDocument(url))msg.put("adapter","discord-default");
            if(payload!=null)msg.put("pcm",payload).put("seq",seq);
            port.postMessage(msg);
            return true;
        }catch(Exception rejected){return false;}
    }
    private void capture(){
        AudioRecord record=null;short[] pcm=new short[VoicePeerWire399.SAMPLES];byte[] bytes=new byte[VoicePeerWire399.BYTES];
        try{
            if(stopped||!permitted(a))return;
            int min=AudioRecord.getMinBufferSize(VoicePeerWire399.RATE,AudioFormat.CHANNEL_IN_MONO,AudioFormat.ENCODING_PCM_16BIT);
            if(min<=0)return;
            record=new AudioRecord(MediaRecorder.AudioSource.VOICE_COMMUNICATION,VoicePeerWire399.RATE,
                AudioFormat.CHANNEL_IN_MONO,AudioFormat.ENCODING_PCM_16BIT,Math.max(min,4*VoicePeerWire399.BYTES));
            if(record.getState()!=AudioRecord.STATE_INITIALIZED||stopped||!permitted(a))return;
            record.startRecording();if(record.getRecordingState()!=AudioRecord.RECORDSTATE_RECORDING||stopped||!permitted(a))return;
            if(!send("start",true))return;
            MAIN.post(()->{if(!stopped&&active==this)a.toast("Phone microphone active. Reopen Air Remote settings to stop.");});
            int seq=0;
            while(!stopped&&seq<15000&&permitted(a)&&SystemClock.elapsedRealtime()-started<VoicePeerWire399.LIVE_MS){
                int read=0;
                while(read<pcm.length&&!stopped){
                    int n=record.read(pcm,read,pcm.length-read,AudioRecord.READ_NON_BLOCKING);
                    if(n<0)return;
                    if(n==0){if(!permitted(a))return;SystemClock.sleep(5);continue;}
                    read+=n;
                }
                if(stopped||read!=pcm.length||!permitted(a))break;
                VoicePeerWire399.encode(pcm,bytes);
                JSONObject msg=packet("pcm").put("seq",seq++).put("pcm",VoicePeerWire399.frame(bytes));
                // bounded, discardable; never displace retained clicks/releases.
                control.sendVoiceFrame(msg.toString(),true);
            }
        }catch(Exception failure){/* stop without revealing or storing audio */}
        finally{
            Arrays.fill(pcm,(short)0);Arrays.fill(bytes,(byte)0);
            if(record!=null){try{record.stop();}catch(RuntimeException ignored){}try{record.release();}catch(RuntimeException ignored){}}
            MAIN.post(()->stop(true));
        }
    }
}
