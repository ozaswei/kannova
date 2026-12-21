package com.kannova.app;

/** Own generated PCM only; bounded playback evidence cannot assert physical audibility. */
final class VoiceSpeakerPolicy399 {
    static final int RATE=16000,FRAMES=8000,MIN_FRAMES=1600,PEAK=3000;
    static short[] tone(){
        short[] result=new short[FRAMES];
        for(int i=0;i<result.length;i++){
            double edge=Math.min(1.0,Math.min(i,result.length-1-i)/320.0);
            result[i]=(short)(PEAK*edge*Math.sin(2*Math.PI*440*i/RATE));
        }return result;
    }
    static boolean delivered(int written,int played,boolean routed){
        return written>=MIN_FRAMES&&written<=FRAMES&&played>=MIN_FRAMES&&routed;
    }
    static String report(int written,int played,String route){
        if(!delivered(written,played,route!=null))return "Android did not confirm generated audio delivery. Check volume and the connected output device.";
        return "Android played "+played+" generated sample frames via "+route+".\n\nDid you hear a short, quiet tone? The output path is confirmed by Android, not physical audibility or Discord compatibility.";
    }
}
