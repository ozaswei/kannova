package com.kannova.app;

import java.net.URI;
import java.util.Locale;

/** Normal Gecko storage-access permission; no fabricated cookies or server identity. */
final class SiteStoragePolicy399 {
    static final int DENY=2, ALLOW=1, ASK=3;
    static String origin(String value) {
        if(value==null||value.length()>4096)return null;
        try {
            URI u=new URI(value);
            String h=u.getHost();
            if(!"https".equalsIgnoreCase(u.getScheme())||h==null||u.getRawUserInfo()!=null)return null;
            if(h.length()>253||!h.matches("[A-Za-z0-9.\\-:\\[\\]]+"))return null;
            int port=u.getPort();
            if(port==0||port>65535)return null;
            return "https://"+h.toLowerCase(Locale.ROOT)+(port==-1||port==443?"":":"+port);
        }catch(Exception e){return null;}
    }
    // Exact Gecko engine sends principal.origin, potentially with origin-attribute
    // suffix. Never expose these attributes. Verify the normal URI independently.
    static String requestingOrigin(String uri,String engineOrigin) {
        if(engineOrigin==null||engineOrigin.length()>4096)return null;
        int cut=engineOrigin.indexOf('^');
        if(cut>=0) {
            String attrs=engineOrigin.substring(cut+1);
            if(!attrs.matches("[A-Za-z0-9_=%,.&()\\-]+"))return null;
            engineOrigin=engineOrigin.substring(0,cut);
        }
        try {
            URI raw=new URI(engineOrigin);
            if(raw.getRawQuery()!=null||raw.getRawFragment()!=null||
               raw.getRawPath()!=null&&!raw.getRawPath().isEmpty()&&!"/".equals(raw.getRawPath()))return null;
        }catch(Exception e){return null;}
        String fromUri=origin(uri), fromPrincipal=origin(engineOrigin);
        return fromUri!=null&&fromUri.equals(fromPrincipal)?fromUri:null;
    }
    static int decision(String top,String request,String principal,boolean active,
                        boolean privateMode,int level,boolean userPreviouslyAllowed) {
        String t=origin(top),r=requestingOrigin(request,principal);
        if(!active||privateMode||t==null||r==null)return DENY;
        // Preserve explicitly enabled pre-existing cookie/site compatibility controls.
        if(userPreviouslyAllowed)return ALLOW;
        // No new permission prompt in strict/maximum profiles or same-origin pseudo requests.
        return level>=0&&level<=1&&!t.equals(r)?ASK:DENY;
    }
    static boolean canPrompt(int count,long last,long now,boolean sameOrigin,boolean pending) {
        return count<3&&!sameOrigin&&!pending&&(count==0||(now>=last&&now-last>=8000L));
    }
}
