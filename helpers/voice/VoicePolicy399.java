package com.kannova.app;

import java.net.URI;
import java.util.Locale;
import java.util.Objects;

/** Pure policy shared by the capture and route controls; no Android runtime or I/O. */
final class VoicePolicy399 {
    static final int FIRST_REQUEST=0x4000, LAST_REQUEST=0x7fff;
    static final long CONFIRM_MS=30_000L, PRECALL_MS=60_000L, POLL_MS=500L;
    static final int MAX_SOURCES=32;
    static final String RECORD_AUDIO="android.permission.RECORD_AUDIO", CAMERA="android.permission.CAMERA";
    static String secureOrigin(String value) {
        if (value==null || value.length()>16384) return null;
        try {
            URI u=new URI(value);
            if (!"https".equalsIgnoreCase(u.getScheme()) || u.isOpaque() || u.getRawUserInfo()!=null) return null;
            String host=u.getHost(); int port=u.getPort();
            if (host==null || host.isEmpty() || port==0 || port>65535) return null;
            return "https://"+host.toLowerCase(Locale.ROOT)+":"+(port<0?443:port);
        } catch (Exception invalid) { return null; }
    }
    static boolean sameOrigin(String a,String b) {
        String origin=secureOrigin(a); return origin!=null && origin.equals(secureOrigin(b));
    }
    /** Only the real HTTPS Discord channel document can request default-input routing. */
    static boolean discordCallDocument(String value) {
        if (!"https://discord.com:443".equals(secureOrigin(value))) return false;
        try {
            String path=new URI(value).getRawPath();
            return path!=null && path.matches("/channels/(?:@me|[0-9]+)(?:/[0-9]+)?/?");
        } catch (Exception invalid) { return false; }
    }
    static boolean permitted(String permission) { return RECORD_AUDIO.equals(permission)||CAMERA.equals(permission); }
    static boolean grantedResult(String[] expected,String[] actual,int[] results) {
        if (expected==null||actual==null||results==null||expected.length==0||expected.length!=actual.length||actual.length!=results.length) return false;
        for(int i=0;i<expected.length;i++) if(!permitted(expected[i])||!expected[i].equals(actual[i])||results[i]!=0) return false;
        return true;
    }
    static String safeLabel(String name,String role,int number) {
        if (name==null) return role+" "+number;
        StringBuilder b=new StringBuilder();
        for(int i=0;i<name.length() && b.length()<80;i++) {
            char c=name.charAt(i);
            if (!Character.isISOControl(c)&& Character.getType(c)!=Character.FORMAT && !Character.isSurrogate(c)) b.append(c);
        }
        String label=b.toString().trim();return label.isEmpty()?role+" "+number:role+" "+number+" — "+label;
    }
    static final class Generation {
        private long value;
        long current(){return value;}
        long advance(){return ++value;}
    }
    static final class RequestIds {
        private int next=FIRST_REQUEST;
        int take(){return next<=LAST_REQUEST?next++:-1;}
        boolean reserved(int code){return code>=FIRST_REQUEST&&code<=LAST_REQUEST;}
    }
    static final class Document {
        final Object session; final long generation; final String url;
        Document(Object session,long generation,String url){this.session=session;this.generation=generation;this.url=url;}
        boolean matches(Object s,long g,String current,boolean available){
            return available && s==session && generation==g && Objects.equals(url,current) && secureOrigin(url)!=null;
        }
    }
    static final class Once {
        private boolean done;
        boolean take(){if(done)return false;done=true;return true;}
        boolean pending(){return !done;}
    }
    /** Route state distinguishes OS request acceptance, observation, capture, and clearing. */
    static final class RouteLease {
        enum Status { WAIT_CONFIRM, PREPARED, ACTIVE, CLEAR_PENDING, CLOSED }
        final int endpoint; final Document document; final long acceptedAt;
        private Status status=Status.WAIT_CONFIRM;
        private boolean sawCapture;
        RouteLease(int endpoint,Document document,long acceptedAt,boolean captureActive){
            this.endpoint=endpoint;this.document=document;this.acceptedAt=acceptedAt;sawCapture=captureActive;
        }
        Status status(){return status;}
        boolean check(long now,boolean valid,boolean capture,int observedEndpoint){
            if (status==Status.CLOSED || status==Status.CLEAR_PENDING)return false;
            if (!valid||now<acceptedAt||(!capture&&sawCapture)||(!capture&&now-acceptedAt>=PRECALL_MS))return clearNeeded();
            if (capture)sawCapture=true;
            if(status==Status.WAIT_CONFIRM) {
                if(now-acceptedAt>=CONFIRM_MS)return clearNeeded();
                if(observedEndpoint==endpoint){status=capture?Status.ACTIVE:Status.PREPARED;}
            } else if(observedEndpoint!=endpoint)return clearNeeded();
            else if(capture)status=Status.ACTIVE;
            return true;
        }
        boolean clearNeeded(){if(status!=Status.CLOSED)status=Status.CLEAR_PENDING;return false;}
        void cleared(){status=Status.CLOSED;}
    }
    private VoicePolicy399(){}
}
