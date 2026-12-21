package com.kannova.app;

/** Bounded, aggregate-only meter. The caller owns and erases the temporary PCM buffer. */
final class VoiceProbeMeter399 {
    static final int MIN_FRAMES=1600, SIGNAL_PEAK=64;
    private long frames;
    private int peak;
    void add(short[] buffer,int count){
        if(buffer==null||count<0||count>buffer.length)throw new IllegalArgumentException("Invalid PCM sample count");
        frames+=count;
        for(int i=0;i<count;i++)peak=Math.max(peak,Math.abs((int)buffer[i]));
    }
    boolean delivered(){return frames>=MIN_FRAMES;}
    boolean signal(){return peak>=SIGNAL_PEAK;}
    String report(){
        if(!delivered())return "Microphone delivered too few samples ("+frames+" frames). Check the microphone connection, permission and mute.";
        return "Microphone delivered "+frames+" frames. "+(signal()?"Input signal detected.":"No significant signal detected; the microphone may be muted or the room silent.")
                +"\n\nThis is a local hardware check, not proof of Discord or phone-microphone compatibility. No recording was saved or sent.";
    }
}
