package com.kannova.app;

import android.media.AudioFormat;
import android.media.AudioManager;
import android.media.AudioRecord;
import android.media.MediaRecorder;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import java.util.Arrays;
import java.util.concurrent.atomic.AtomicBoolean;

/** Single foreground, consented, bounded local diagnostic. Never saves or transmits audio. */
final class VoiceMicProbe399 {
    interface Result { void complete(String text); }
    private static VoiceMicProbe399 active; // Owned by the Android main thread.
    private final VoiceControl399 owner;
    private final MainActivity activity;
    private final Result result;
    private final Handler ui=new Handler(Looper.getMainLooper());
    private final AtomicBoolean cancelled=new AtomicBoolean();
    private VoiceMicProbe399(VoiceControl399 owner,MainActivity activity,Result callback){
        this.owner=owner;this.activity=activity;this.result=callback;
    }
    static boolean busy(){return active!=null;}
    static boolean idleHardware(MainActivity activity){
        try{AudioManager audio=activity.getSystemService(AudioManager.class);return audio!=null&&audio.getActiveRecordingConfigurations().isEmpty();}
        catch(RuntimeException unavailable){return false;}
    }
    static boolean start(VoiceControl399 owner,MainActivity activity,Result callback){
        if(active!=null||!idleHardware(activity))return false;
        VoiceMicProbe399 probe=new VoiceMicProbe399(owner,activity,callback);
        active=probe;
        try{
            Thread worker=new Thread(probe::run,"Kannova-mic-check");worker.setDaemon(true);worker.start();return true;
        }catch(RuntimeException|OutOfMemoryError unavailable){active=null;return false;}
    }
    static void cancel(VoiceControl399 owner){if(active!=null&&active.owner==owner)active.cancelled.set(true);}
    private void run(){
        AudioRecord record=null;short[] frames=new short[320];
        String report="Microphone test unavailable.";
        VoiceProbeMeter399 meter=new VoiceProbeMeter399();
        try{
            if(!cancelled.get()){
                int min=AudioRecord.getMinBufferSize(16000,AudioFormat.CHANNEL_IN_MONO,AudioFormat.ENCODING_PCM_16BIT);
                if(min<=0||min>65536)report="No compatible microphone input format reported by Android.";
                else{
                    record=new AudioRecord(MediaRecorder.AudioSource.MIC,16000,AudioFormat.CHANNEL_IN_MONO,AudioFormat.ENCODING_PCM_16BIT,Math.max(6400,min));
                    if(!cancelled.get()&&record.getState()==AudioRecord.STATE_INITIALIZED){
                        record.startRecording();
                        if(record.getRecordingState()==AudioRecord.RECORDSTATE_RECORDING){
                            long deadline=SystemClock.elapsedRealtime()+1800L;
                            boolean failed=false;
                            while(!cancelled.get()&&SystemClock.elapsedRealtime()<deadline){
                                int n=record.read(frames,0,frames.length,AudioRecord.READ_NON_BLOCKING);
                                if(n<0){failed=true;break;}
                                meter.add(frames,n);
                                Arrays.fill(frames,(short)0);
                                Thread.sleep(20L);
                            }
                            report=failed?"Android microphone read failed.":meter.report();
                        }else report="Android did not start the microphone.";
                    }else report="Android microphone initialization did not complete.";
                }
            }
        }catch(InterruptedException interrupted){cancelled.set(true);Thread.currentThread().interrupt();}
        catch(RuntimeException unavailable){report="Android microphone unavailable. Check permission and whether another app is recording.";}
        finally{
            Arrays.fill(frames,(short)0);
            if(record!=null){
                try{if(record.getRecordingState()==AudioRecord.RECORDSTATE_RECORDING)record.stop();}catch(RuntimeException ignored){}
                try{record.release();}catch(RuntimeException ignored){}
            }
            final String message=report;
            ui.post(()->{
                if(active==this)active=null;
                if(!cancelled.get()&&!activity.isFinishing()&&!activity.isDestroyed())result.complete(message);
            });
        }
    }
}
