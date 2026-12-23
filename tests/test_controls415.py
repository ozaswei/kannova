#!/usr/bin/env python3
"""Exercise production 4.0a controls with small host-side UI and transport doubles."""
from pathlib import Path
import os
import subprocess
import tempfile

root = Path(__file__).resolve().parents[1]
sdk = Path(os.environ.get("KANNOVA_TOOLS", root/".k39a-tools"))
sources = {
    "android/app/Activity.java": """
package android.app;
public class Activity {
    public void runOnUiThread(Runnable r){ r.run(); }
    public Activity getResources(){ return this; }
    public Activity getDisplayMetrics(){ return this; }
    public float density=1;
}""",
    "android/app/AlertDialog.java": """
package android.app;
public class AlertDialog {
    public interface Action { void run(Object dialog, int action); }
    public static Action confirm, calibrate;
    public static class Builder {
        public Builder(Activity a){}
        public Builder setTitle(String title){return this;}
        public Builder setMessage(String text){return this;}
        public Builder setNegativeButton(String text, Action c){return this;}
        public Builder setPositiveButton(String text, Action c){confirm=c;return this;}
        public Builder setNeutralButton(String text, Action c){calibrate=c;return this;}
        public AlertDialog create(){return new AlertDialog();}
    }
}""",
    "android/util/TypedValue.java": """
package android.util;
public class TypedValue { public static final int COMPLEX_UNIT_SP=2; }""",
    "android/widget/Space.java": """
package android.widget;
public class Space { public Space(android.app.Activity a){} }""",
    "android/widget/LinearLayout.java": """
package android.widget;
public class LinearLayout {
    public java.util.List<Object> views=new java.util.ArrayList<>();
    public void addView(Object v){views.add(v);}
}""",
    "android/widget/TextView.java": """
package android.widget;
public class TextView {
    public interface Hold {boolean apply(TextView key);}
    public interface Tap {void apply(TextView key);}
    public String title;
    public Hold hold;
    public Tap tap;
    public void setPadding(int a,int b,int c,int d){}
    public boolean isAttachedToWindow(){return true;}
    public void setText(String name){title=name;}
    public void setTextSize(float size){}
    public void setTooltipText(String text){}
    public void setContentDescription(String text){}
    public void setMaxLines(int count){}
    public void setAutoSizeTextTypeUniformWithConfiguration(int a,int b,int c,int d){}
    public void setOnLongClickListener(Hold h){hold=h;}
    public void setOnClickListener(Tap t){tap=t;}
    public void click(){tap.apply(this);}
}""",
    "com/kannova/app/updates/Updates.java": """
package com.kannova.app.updates;
public class Updates { public static String title(){return "Updates";} }""",
    "com/kannova/app/ControlsTest.java": """
package com.kannova.app;
import android.widget.*;
import android.app.*;
import java.util.*;

class MainActivity extends Activity {
    interface Choice {void pick(int i);}
    boolean tv, onboarded;
    String action;
    AirControl air=new AirControl();
    AirHid hid=new AirHid();
    void routeDisplay415(int i){action="display"+i;}
    void privacyAdvanced(){action="blocking";}
    void diagnostic(){action="diagnostics";}
    void videoMenu(){action="playback";}
    void guide(int i){action="guide"+i;}
    void finishGuide(){action="done";}
    void put(String key, boolean val){if(key.equals("onboarded"))onboarded=val;}
    void toast(String s){}
}
class ControlCenter {
    static ControlCenter current;
    MainActivity a;
    String kind;
    int fg;
    LinearLayout content=new LinearLayout();
    Map<String,Runnable> buttons=new LinkedHashMap<>();
    ControlCenter(MainActivity owner){a=owner;current=this;}
    void section(String text){}
    TextView text(String title, int size, int color, boolean bold){return new TextView();}
    boolean start(String title, String sub){return true;}
    void grid(String[] names, String[] hints, String[] icons, MainActivity.Choice action){
        if(icons.length!=names.length || (hints!=null && hints.length!=names.length))throw new AssertionError();
        for(int i=0;i<names.length;++i){
            int index=i;
            if(buttons.put(names[i],()->action.pick(index))!=null)throw new AssertionError(names[i]);
        }
    }
    void goBack(){a.action="back";}
    void closeAll(){a.action="closed";}
    void brightnessControls(){a.action="brightness";}
    void route415(int i){a.action="route"+i;}
}
class Upstream399 { static void show(MainActivity a){a.action="extensions";} }
class AirHid {
    AirHid host=this;
    String address="host-one";
    String getAddress(){return address;}
}
class AirMotion {
    boolean on,calibrated;
    int resets;
    boolean available(){return true;}
    boolean enable(){return on=true;}
    void disable(){on=false;}
    void recenter(){resets++;}
    void calibrate(){calibrated=true;}
}
class AirControl {
    AirMotion motion=new AirMotion();
    boolean connected=true, bt;
    String command;
    AirPanel panel;
    boolean hid(){return bt;}
    void toggleMotion(){motion.on=!motion.on;}
    void sendBoundary415(String op){command="page "+op;}
    void op(String op){command="panel "+op;}
}
class AirPanel {
    MainActivity a=new MainActivity();
    AirControl c=a.air;
    boolean aiming415;
    TextView motion=new TextView(),mic415;
    String trust;
    TextView button415(String label, boolean type, Runnable r){
        TextView b=new TextView();b.title=label;b.setOnClickListener(v->r.run());return b;
    }
    void cell415(LinearLayout row,Object view,float weight){row.addView(view);}
    void motionChanged(){}
    void trustAction(String name,boolean selected,Runnable r){trust=name;}
}
class VoicePeer399 {
    static VoicePeer399 active;
    AirControl control;
    boolean tv,streaming,muted415;
    static int requests;
    static boolean approved;
    static void choosePhone(AirPanel p){requests++; if(active!=null)active.streaming=false;}
    static boolean availableTV(MainActivity a){return approved;}
    static void receiver(AirPanel p){if(approved)p.trustAction("Pair phone microphone",false,()->{});}
    static void chooseTV(MainActivity a){}
}
class VoiceCompanion399 {
    static boolean eligible;
    static boolean eligible(AirPanel p){return eligible;}
}
class LegacyDialogs {static void showLocal(AlertDialog d){}}
public class ControlsTest {
    static int checks;
    static void eq(Object actual,Object expected){
        if(!Objects.equals(actual,expected))throw new AssertionError(actual+" vs "+expected);
        ++checks;
    }
    public static void main(String[] args){
        MainActivity a=new MainActivity();
        Menu415.first(a);
        ControlCenter setup=ControlCenter.current;
        eq(a.onboarded,true);eq(a.action,null);
        setup.buttons.get("Extensions").run();eq(a.action,"extensions");
        setup.buttons.get("Take the tour").run();eq(a.action,"guide0");
        setup.buttons.get("Not now").run();eq(a.action,"done");
        ControlCenter c=new ControlCenter(a);
        Menu415.main(c);
        String[] actions={"route4","route3","route5","route7","route0","route1","route2",
            "playback","extensions","blocking","route6","route8","route9","guide","diagnostics","route11"};
        eq(c.buttons.size(),actions.length);
        int i=0;
        for(Runnable r:c.buttons.values()){
            a.action=null;r.run();
            if(actions[i].equals("guide")){
                eq(ControlCenter.current.kind,"setup415");
                ControlCenter.current.buttons.get("Back").run();eq(a.action,"back");
            }else eq(a.action,actions[i]);
            i++;
        }
        c=new ControlCenter(a);
        Menu415.display(c);eq(a.action,"brightness");
        int[] display={7,9,4,8};i=0;
        for(Runnable r:c.buttons.values()){r.run();eq(a.action,"display"+display[i++]);}
        AirPanel p=new AirPanel();p.c.panel=p;
        LinearLayout nav=new LinearLayout();
        Remote415.reload(p,nav);eq(nav.views.size(),1);
        ((TextView)nav.views.get(0)).click();eq(p.c.command,"panel reload");
        p.c.bt=true;Remote415.reload(p,nav);eq(nav.views.size(),1);p.c.bt=false;
        LinearLayout rail=new LinearLayout();
        Remote415.boundary(p,rail,true);Remote415.boundary(p,rail,false);
        for(Object o:rail.views){
            TextView b=(TextView)o;
            String dir=b.title.toLowerCase(Locale.ROOT);
            b.click();eq(p.c.command,"page "+dir);
            eq(b.hold.apply(b),true);eq(p.c.command,"panel "+dir);
        }
        eq(rail.views.size(),2);
        Remote415.mic(p,new LinearLayout());
        p.mic415.click();eq(VoicePeer399.requests,0);
        VoiceCompanion399.eligible=true;
        p.mic415.click();eq(VoicePeer399.requests,1);
        VoicePeer399 peer=new VoicePeer399();peer.control=p.c;
        VoicePeer399.active=peer;peer.streaming=true;Remote415.update(peer);
        eq(p.mic415.title,"Mute mic");
        p.mic415.click();eq(peer.muted415,true);eq(p.mic415.title,"Unmute");
        p.mic415.click();eq(peer.muted415,false);
        eq(p.mic415.hold.apply(p.mic415),true);eq(peer.streaming,false);eq(p.mic415.title,"Microphone");
        Menu415.receiver(p);eq(p.trust,null);
        VoicePeer399.approved=true;Menu415.receiver(p);eq(p.trust,"Pair phone microphone");
        eq(Remote415.calibrationStore(p.a),"air_motion");
        p.c.bt=true;
        Remote415.boundary(p,rail,true);eq(rail.views.size(),2);
        String id=Remote415.calibrationStore(p.a);
        eq(id.contains("host-one"),false);
        p.a.hid.address="host-two";eq(Remote415.calibrationStore(p.a).equals(id),false);
        LinearLayout keys=new LinearLayout();
        Remote415.aim(p,keys);
        TextView aim=(TextView)keys.views.get(0);
        p.c.motion.on=true;
        aim.click();eq(p.c.motion.on,true);
        AlertDialog.confirm.run(null,0);eq(p.c.motion.on,false);eq(aim.title,"Set aim");
        aim.click();eq(p.c.motion.resets,1);eq(p.c.motion.on,true);eq(aim.title,"Recenter");
        aim.click();AlertDialog.calibrate.run(null,0);eq(p.c.motion.calibrated,true);
        aim.click();AlertDialog.confirm.run(null,0);p.motion.click();
        eq(p.aiming415,false);eq(aim.title,"Recenter");
        System.out.println("PASS "+checks+" menu, first-run, consent, remote, mute and Bluetooth UI checks (host doubles)");
    }
}"""
}
with tempfile.TemporaryDirectory() as directory:
    temp = Path(directory)
    files = []
    for name, code in sources.items():
        path = temp / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(code)
        files.append(str(path))
    app = root / 'android/java/com/kannova/app'
    subprocess.run(['java','-jar',str(sdk/'ecj.jar'),'-8','-proc:none','-nowarn',
                    '-d',str(temp),*files,str(app/'Menu415.java'),str(app/'Remote415.java')],check=True)
    subprocess.run(['java','-cp',str(temp),'com.kannova.app.ControlsTest'],check=True)
