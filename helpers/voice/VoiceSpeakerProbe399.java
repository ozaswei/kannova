package com.kannova.app;
import android.media.*;
import android.os.*;
import java.util.Arrays;
import java.util.concurrent.atomic.AtomicBoolean;

/** Explicit foreground, single-shot speaker diagnostic. Does not alter output route or volume. */
final class VoiceSpeakerProbe399 {
    interface Result {void complete(String report);}
    private static VoiceSpeakerProbe399 active;
    private final MainActivity a;private final VoiceControl399 owner;private final Result result;
    private final AtomicBoolean cancelled=new AtomicBoolean();private final Handler ui=new Handler(Looper.getMainLooper());
    private VoiceSpeakerProbe399(MainActivity activity,VoiceControl399 o,Result cb){a=activity;owner=o;result=cb;}
    static boolean busy(){return active!=null;}
    static boolean idleOutput(MainActivity a){try{AudioManager m=a.getSystemService(AudioManager.class);return m!=null&&!m.isMusicActive();}catch(RuntimeException unavailable){return false;}}
    static boolean start(MainActivity a,VoiceControl399 owner,Result result){
        if(active!=null||!idleOutput(a))return false;
        VoiceSpeakerProbe399 probe=new VoiceSpeakerProbe399(a,owner,result);active=probe;
        try{Thread worker=new Thread(probe::run,"Kannova-speaker-check");worker.setDaemon(true);worker.start();return true;}
        catch(RuntimeException|OutOfMemoryError unavailable){active=null;return false;}
    }
    static void cancel(VoiceControl399 owner){if(active!=null&&active.owner==owner)active.cancelled.set(true);}
    private void run(){
        short[] tone=VoiceSpeakerPolicy399.tone();AudioTrack track=null;
        String report="Android output unavailable. Check the selected audio device.";
        try{
            if(!cancelled.get()&&idleOutput(a)){
                int min=AudioTrack.getMinBufferSize(VoiceSpeakerPolicy399.RATE,AudioFormat.CHANNEL_OUT_MONO,AudioFormat.ENCODING_PCM_16BIT);
                if(min>0&&min<=262144){
                    track=new AudioTrack.Builder().setAudioAttributes(new AudioAttributes.Builder()
                        .setUsage(AudioAttributes.USAGE_VOICE_COMMUNICATION).setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build())
                        .setAudioFormat(new AudioFormat.Builder().setSampleRate(VoiceSpeakerPolicy399.RATE).setEncoding(AudioFormat.ENCODING_PCM_16BIT)
                            .setChannelMask(AudioFormat.CHANNEL_OUT_MONO).build()).setTransferMode(AudioTrack.MODE_STREAM)
                        .setBufferSizeInBytes(Math.max(tone.length*2,min)).build();
                    if(!cancelled.get()&&track.getState()==AudioTrack.STATE_INITIALIZED&&track.setVolume(.2f)==AudioTrack.SUCCESS){
                        int written=track.write(tone,0,tone.length,AudioTrack.WRITE_NON_BLOCKING);
                        if(!cancelled.get()&&written>=VoiceSpeakerPolicy399.MIN_FRAMES){
                            track.play();
                            long deadline=SystemClock.elapsedRealtime()+1300;int played=0;String route=null;
                            while(!cancelled.get()&&SystemClock.elapsedRealtime()<deadline){
                                played=track.getPlaybackHeadPosition();AudioDeviceInfo out=track.getRoutedDevice();
                                if(out!=null&&out.isSink())route=VoiceControl399.typeName(out.getType());
                                if(played>=written&&route!=null)break;
                                Thread.sleep(25L);
                            }
                            report=VoiceSpeakerPolicy399.report(written,played,route);
                        }
                    }
                }
            }
        }catch(InterruptedException stop){cancelled.set(true);Thread.currentThread().interrupt();}
        catch(RuntimeException unavailable){report="Android output check failed. Check volume and the connected output device.";}
        finally{
            Arrays.fill(tone,(short)0);
            if(track!=null){try{if(track.getPlayState()==AudioTrack.PLAYSTATE_PLAYING)track.stop();}catch(RuntimeException ignored){}
                try{track.release();}catch(RuntimeException ignored){}}
            final String text=report;ui.post(()->{if(active==this)active=null;if(!cancelled.get()&&!a.isDestroyed()&&!a.isFinishing())result.complete(text);});
        }
    }
}
