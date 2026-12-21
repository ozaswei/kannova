package com.kannova.app;

import android.app.Dialog;
import android.os.Handler;
import android.os.SystemClock;
import android.view.View;
import android.webkit.ValueCallback;
import android.widget.EditText;
import android.widget.Toast;
import org.json.JSONObject;
import java.lang.ref.WeakReference;
import java.nio.charset.StandardCharsets;
import java.net.URLDecoder;
import java.util.Map;
import java.util.UUID;
import java.util.WeakHashMap;
import java.util.regex.Pattern;

/** Explicit, short-lived, two-way non-sensitive editor synchronization over the paired TLS link. */
final class AirEditor39a {
    private static final long TTL=60000;
    private static final int LIMIT=1000;
    private static final Pattern SECRET=Pattern.compile("(?i)(?:[?&#;])[^=&?#;]*(?:token|password|passwd|secret|auth|session|credential|signature|otp|code|key)[^=&?#;]*=|https?://[^/\\s]*@");
    private static final Pattern NUMERIC_SECRET=Pattern.compile("(?:[0-9]{4,8}|(?:[0-9][ -]?){13,19})");
    private static final Map<AirControl,Phone> phones=new WeakHashMap<>();
    private static final Map<AirControl,Target> targets=new WeakHashMap<>();
    static final class Phone {
        final WeakReference<EditText> field;
        final long generation, expires;
        final String request=id();
        String token, pending;
        Phone(EditText f,long g){field=new WeakReference<>(f);generation=g;expires=SystemClock.elapsedRealtime()+TTL;}
    }
    static final class Target {
        final long generation,expires;
        final String token=id();
        String original,url,webToken;
        int start,end;
        WeakReference<EditText> address;
        final String request;
        Target(long g,String r){generation=g;expires=SystemClock.elapsedRealtime()+TTL;request=r;}
    }
    private static String id(){return UUID.randomUUID().toString();}
    private static MainActivity activity(AirControl c){return AirControl.access$100(c);}
    private static long generation(AirControl c){return AirControl.access$000(c);}
    private static Handler handler(AirControl c){return activity(c).handler;}
    private static boolean current(AirControl c,long g,long expires){
        return c.connected && !c.hid() && !AirControl.access$200(c) && generation(c)==g && SystemClock.elapsedRealtime()<=expires;
    }
    private static boolean safe(String s){
        if(s==null||s.length()>LIMIT||NUMERIC_SECRET.matcher(s.trim()).matches())return false;
        String decoded=s;
        for(int i=0;i<3;i++){
            if(SECRET.matcher(decoded).find())return false;
            try{String next=URLDecoder.decode(decoded,"UTF-8");if(next.equals(decoded))break;decoded=next;}
            catch(Exception x){break;}
        }
        return !SECRET.matcher(decoded).find();
    }
    private static boolean send(AirControl c,JSONObject o){
        String s=o.toString();return s.getBytes(StandardCharsets.UTF_8).length<=8192 && c.sendEditorFrame(s);
    }
    private static JSONObject frame(String op,String request){
        JSONObject o=new JSONObject();
        try{o.put("op",op);o.put("request",request);}catch(Exception ignored){}
        return o;
    }
    private static void error(EditText e,String s){if(e!=null&&e.isAttachedToWindow())e.setError(s);}
    static void clear(AirControl c){phones.remove(c);targets.remove(c);}
    static void begin(AirControl c,EditText e){
        clear(c);
        Phone p=new Phone(e,generation(c));phones.put(c,p);
        if(!current(c,p.generation,p.expires)||c.receiver||!send(c,frame("editorRead",p.request))){
            error(e,"Select a field on the TV and connect using Wi-Fi. You can still send a URL."); phones.remove(c);return;
        }
        handler(c).postDelayed(()->{
            if(phones.get(c)==p&&p.token==null){phones.remove(c);error(p.field.get(),"No editable field received. Select a field on the TV and reopen Type.");}
        },6000);
        handler(c).postDelayed(()->{if(phones.get(c)==p)phones.remove(c);},TTL+100);
    }
    static void apply(AirControl c,EditText e){
        Phone p=phones.get(c);
        if(p==null||p.field.get()!=e||!current(c,p.generation,p.expires)||p.token==null){
            error(e,"Select an editable field on the TV and reopen Type first.");return;
        }
        if(p.pending!=null){error(e,"Waiting for the TV.");return;}
        String s=e.getText().toString();
        if(!safe(s)){error(e,"Sensitive or long text cannot be transferred.");return;}
        p.pending=id();
        try{
            JSONObject m=frame("editorApply",p.pending);
            m.put("token",p.token).put("value",s).put("start",Math.max(0,Math.min(e.getSelectionStart(),e.getSelectionEnd()))).put("end",Math.max(0,Math.max(e.getSelectionStart(),e.getSelectionEnd())));
            if(!send(c,m))throw new IllegalStateException();
            handler(c).postDelayed(()->{if(phones.get(c)==p&&p.pending!=null){phones.remove(c);error(e,"TV did not acknowledge the edit. Reopen Type to check.");}},6000);
        }catch(Exception x){phones.remove(c);error(e,"Could not send the edit. Reopen Type.");}
    }
    private static EditText address(MainActivity a){
        if(LegacyDialogs.blocksRemote(a))return null;
        ControlCenter cc=a.activeControls;
        if(!a.inMenu||cc==null||cc.dialog==null||!cc.dialog.isShowing()||cc.address==null)return null;
        View focused=cc.dialog.getCurrentFocus();
        return focused==cc.address&&cc.address.isAttachedToWindow()&&cc.address.hasWindowFocus()?cc.address:null;
    }
    private static boolean webAllowed(MainActivity a){
        return !LegacyDialogs.blocksRemote(a) && !a.inMenu && !a.privateSession && !a.launchInProgress && a.web!=null && a.web.navReady()
            && a.getWindow().getDecorView().hasWindowFocus();
    }
    private static void webRequest(GeckoBrowser b,JSONObject m,ValueCallback<String> cb){
        if(!b.navReady()){cb.onReceiveValue("null");return;}
        final int n=++b.serial;final String url=b.url;
        try{
            m.put("id",n).put("url",url);
            b.callbacks.put(n,v->cb.onReceiveValue(b.navReady()&&url.equals(b.url)?v:"null"));
            b.handler.postDelayed(()->{ValueCallback<String> waiting=b.callbacks.remove(n);if(waiting!=null)waiting.onReceiveValue("null");},4500);
            b.send(m);
        }catch(Exception x){b.callbacks.remove(n);cb.onReceiveValue("null");}
    }
    private static void result(AirControl c,String request,boolean ok){
        JSONObject o=frame("editorAck",request);
        try{o.put("ok",ok);send(c,o);}catch(Exception ignored){}
    }
    private static void readResult(AirControl c,Target t,String value,int start,int end){
        if(targets.get(c)!=t||!current(c,t.generation,t.expires)||LegacyDialogs.blocksRemote(activity(c)))return;
        JSONObject o=frame("editorResult",t.request);
        try{
            boolean ok=safe(value);
            o.put("ok",ok);
            if(ok)o.put("token",t.token).put("value",value).put("start",Math.max(0,Math.min(start,value.length()))).put("end",Math.max(0,Math.min(end,value.length())));
            else targets.remove(c);
            if(!send(c,o))targets.remove(c);
        }catch(Exception x){targets.remove(c);}
    }
    private static void read(AirControl c,String request){
        MainActivity a=activity(c);
        Target t=new Target(generation(c),request);targets.put(c,t);
        handler(c).postDelayed(()->{if(targets.get(c)==t)targets.remove(c);},TTL+100);
        if(a.privateSession||a.launchInProgress){readResult(c,t,null,0,0);return;}
        EditText e=address(a);
        if(e!=null){
            t.address=new WeakReference<>(e);t.original=e.getText().toString();
            t.start=e.getSelectionStart();t.end=e.getSelectionEnd();
            readResult(c,t,t.original,t.start,t.end);return;
        }
        if(!webAllowed(a)){readResult(c,t,null,0,0);return;}
        t.url=a.web.url;
        try{
            webRequest(a.web,new JSONObject().put("nav","readEditor"),v->{
                if(!webAllowed(a)||!t.url.equals(a.web.url)){readResult(c,t,null,0,0);return;}
                try{
                    JSONObject j=new JSONObject(v);t.webToken=j.getString("token");
                    if(t.webToken.isEmpty()||t.webToken.length()>128)throw new IllegalArgumentException();
                    readResult(c,t,j.getString("value"),j.optInt("start"),j.optInt("end"));
                }catch(Exception x){readResult(c,t,null,0,0);}
            });
        }catch(Exception x){readResult(c,t,null,0,0);}
    }
    private static void replace(AirControl c,JSONObject m,String request){
        Target t=targets.remove(c);MainActivity a=activity(c);
        String value=m.optString("value",null);
        if(t==null||!current(c,t.generation,t.expires)||!t.token.equals(m.optString("token"))||!safe(value)||a.privateSession||a.launchInProgress){result(c,request,false);return;}
        int start=Math.max(0,Math.min(m.optInt("start",value.length()),value.length()));
        int end=Math.max(0,Math.min(m.optInt("end",value.length()),value.length()));
        if(t.address!=null){
            EditText e=t.address.get();
            if(e==null||address(a)!=e||!t.original.equals(e.getText().toString())||e.getSelectionStart()!=t.start||e.getSelectionEnd()!=t.end){result(c,request,false);return;}
            e.setText(value);e.setSelection(Math.min(start,e.length()),Math.min(end,e.length()));result(c,request,true);return;
        }
        if(t.webToken==null||!webAllowed(a)||!t.url.equals(a.web.url)){result(c,request,false);return;}
        try{
            JSONObject j=new JSONObject().put("nav","applyEditor").put("token",t.webToken).put("value",value).put("start",Math.min(start,end)).put("end",Math.max(start,end));
            webRequest(a.web,j,v->{if(current(c,t.generation,t.expires))result(c,request,"true".equals(v));});
        }catch(Exception x){result(c,request,false);}
    }
    static boolean receive(AirControl c,String raw){
        // Fast path: ordinary coalesced pointer frames don't allocate an additional JSON object.
        if(raw==null||!raw.startsWith("{\"op\":\"editor"))return false;
        try{
            JSONObject m=new JSONObject(raw);String op=m.optString("op"),request=m.optString("request");
            if(request.length()!=36||!current(c,generation(c),Long.MAX_VALUE))return true;
            if(c.receiver){
                if(LegacyDialogs.blocksRemote(activity(c))){targets.remove(c);return true;}
                if("editorRead".equals(op))read(c,request);
                else if("editorApply".equals(op))replace(c,m,request);
                return true;
            }
            Phone p=phones.get(c);
            if(p==null||!current(c,p.generation,p.expires))return true;
            EditText e=p.field.get();
            if(e==null||!e.isAttachedToWindow()){phones.remove(c);return true;}
            if("editorResult".equals(op)&&request.equals(p.request)){
                String value=m.optString("value",null),token=m.optString("token");
                if(p.token!=null)return true;
                if(!m.optBoolean("ok")||!safe(value)||token.length()!=36||e.length()!=0){phones.remove(c);error(e,"No safe selected field, or typing has already started. Reopen Type.");return true;}
                p.token=token;e.setText(value);
                e.setSelection(Math.max(0,Math.min(m.optInt("start"),e.length())),Math.max(0,Math.min(m.optInt("end"),e.length())));
                e.setError(null);
            }else if("editorAck".equals(op)&&request.equals(p.pending)){
                phones.remove(c);
                if(m.optBoolean("ok")){e.setError(null);Toast.makeText(e.getContext(),"Text updated on TV",Toast.LENGTH_SHORT).show();}
                else error(e,"The selected TV field changed. Reopen Type before editing.");
            }
        }catch(Exception ignored){}
        return true;
    }
}
