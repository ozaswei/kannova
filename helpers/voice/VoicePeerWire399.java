package com.kannova.app;

import java.security.SecureRandom;
import java.util.Base64;
import java.util.Arrays;

/** Wire constants for live, bounded phone speech; no persistence. */
final class VoicePeerWire399 {
    static final int RATE=16000, SAMPLES=640, BYTES=SAMPLES*2, TEXT=1708, MAX_FRAME=2048;
    static final long OFFER_MS=60_000L, LIVE_MS=600_000L, STALE_MS=2500L;
    static final String OP="voice399";
    static String lease(){byte[] b=new byte[16];new SecureRandom().nextBytes(b);return Base64.getUrlEncoder().withoutPadding().encodeToString(b);}
    static boolean leaseOk(String s){if(s==null||s.length()!=22)return false;try{byte[] b=Base64.getUrlDecoder().decode(s);return b.length==16&&Base64.getUrlEncoder().withoutPadding().encodeToString(b).equals(s);}catch(IllegalArgumentException e){return false;}}
    static void encode(short[] pcm,byte[] bytes){for(int i=0;i<SAMPLES;i++){bytes[2*i]=(byte)pcm[i];bytes[2*i+1]=(byte)(pcm[i]>>>8);}}
    static String frame(byte[] bytes){return bytes.length==BYTES?Base64.getEncoder().encodeToString(bytes):null;}
    static boolean validFrame(String value){
        if(value==null||value.length()!=TEXT)return false;
        try{byte[] b=Base64.getDecoder().decode(value);boolean ok=b.length==BYTES&&Base64.getEncoder().encodeToString(b).equals(value);Arrays.fill(b,(byte)0);return ok;}
        catch(IllegalArgumentException ignored){return false;}
    }
    /** Accept increasing sequences, a burst of at most six and <= 25 sustained frames/s. */
    static final class Frames {
        int previous=-1;long sampled=-1;double tokens=6;
        boolean accept(int sequence,long now,String pcm){
            if(sequence<0||sequence>=15001||sequence<=previous||!validFrame(pcm))return false;
            if(sampled<0)sampled=now;
            if(now<sampled)return false;
            tokens=Math.min(6,tokens+(now-sampled)/40.0);sampled=now;
            if(tokens<1)return false;
            tokens--;previous=sequence;return true;
        }
    }
}
