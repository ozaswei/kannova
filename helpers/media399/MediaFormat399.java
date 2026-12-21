package com.kannova.app;

import java.net.URI;
import java.util.Locale;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

/** Small pure policy used both at request time and when validating recovered bytes. */
final class MediaFormat399 {
    private static final Map<String,String> EXT;
    static {
        Map<String,String> m=new HashMap<>();
        for(String p:new String[]{"mp4:mp4","m4v:mp4","m4a:mp4","mov:mp4","3gp:mp4","webm:webm","mkv:webm","ogv:ogg","ogg:ogg","oga:ogg","mp3:mp3","aac:aac","wav:wav","flac:flac"}) {
            String[] x=p.split(":"); m.put(x[0],x[1]);
        }
        EXT=Collections.unmodifiableMap(m);
    }
    static String mime(String raw) {
        if(raw==null || raw.trim().isEmpty())return "";
        int semi=raw.indexOf(';');
        String base=(semi<0?raw:raw.substring(0,semi)).trim().toLowerCase(Locale.ROOT);
        // A nonempty invalid value is distinct from no declared MIME type.
        return base.matches("[a-z0-9!#$&^_.+-]+/[a-z0-9!#$&^_.+-]+")?base:"!";
    }
    static String groupForMime(String raw) {
        switch(mime(raw)) {
            case "video/mp4":case "video/x-m4v":case "video/quicktime":case "video/3gpp":case "audio/mp4":case "audio/x-m4a":return "mp4";
            case "video/webm":case "audio/webm":case "video/x-matroska":return "webm";
            case "video/ogg":case "audio/ogg":case "application/ogg":return "ogg";
            case "audio/mpeg":return "mp3";
            case "audio/aac":return "aac";
            case "audio/wav":case "audio/x-wav":return "wav";
            case "audio/flac":case "audio/x-flac":return "flac";
            default:return "";
        }
    }
    static String extension(String url) {
        try {
            String p=URI.create(url).getPath(); if(p==null)return "";
            int i=p.lastIndexOf('.'); if(i<0||i<p.lastIndexOf('/'))return "";
            return p.substring(i+1).toLowerCase(Locale.ROOT);
        } catch(IllegalArgumentException|NullPointerException e) {return "";}
    }
    static boolean directCompatible(String url,String rawMime) {
        String mt=mime(rawMime);
        if("!".equals(mt)) return false;
        String ext=extension(url), byExt=EXT.get(ext), byMime=groupForMime(rawMime);
        if(ext.matches("m3u8|mpd|ts|m4s|ism|isml"))return false;
        if(!mt.isEmpty() && !mt.equals("application/octet-stream") && byMime.isEmpty())return false;
        if(byExt!=null && !byMime.isEmpty()&&!byExt.equals(byMime))return false;
        return byExt!=null||!byMime.isEmpty();
    }
    static boolean responseCompatible(String url,String requested,String response) {
        String mime=mime(response), rg=groupForMime(response);
        String requestedGroup=groupForMime(requested), byExt=EXT.get(extension(url));
        if(!directCompatible(url,requested)||rg.isEmpty())return false;
        // No unknown or generic response: a recovery worker cannot safely identify it.
        return (requestedGroup.isEmpty()||rg.equals(requestedGroup))&&(byExt==null||rg.equals(byExt));
    }
    static boolean signature(String response,byte[] head,int count) {
        if(head==null||count<0||count>head.length)return false;
        switch(groupForMime(response)){
            case "mp4": return count>=12 && matches(head,4,"ftyp");
            case "webm": return count>=4&&(head[0]&255)==26&&(head[1]&255)==69&&(head[2]&255)==223&&(head[3]&255)==163;
            case "ogg": return count>=4&&matches(head,0,"OggS");
            case "wav": return count>=12&&matches(head,0,"RIFF")&&matches(head,8,"WAVE");
            case "flac": return count>=4&&matches(head,0,"fLaC");
            case "mp3": return count>=3&&(matches(head,0,"ID3")||((head[0]&255)==255&&(head[1]&224)==224&&(head[1]&6)!=0));
            case "aac": return count>=7&&(head[0]&255)==255&&(head[1]&246)==240;
            default:return false;
        }
    }
    static boolean matches(byte[] b,int pos,String pattern){
        if(pos+pattern.length()>b.length)return false;
        for(int i=0;i<pattern.length();i++)if((b[pos+i]&255)!=pattern.charAt(i))return false;
        return true;
    }
    static String stripTrailingDot(String host){
        if(host==null)return "";
        while(host.endsWith("."))host=host.substring(0,host.length()-1);
        return host.toLowerCase(Locale.ROOT);
    }
    static long completeDisplay(int status,long bytes,long total){
        return status==8&&bytes==0&&total>0?total:bytes;
    }
}
