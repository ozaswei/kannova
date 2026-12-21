#!/usr/bin/env python3
"""Host logic test with fake Android/Gecko UI primitives. No runtime/hardware claims.
Compiles the exact production AirUi39a.java; API linkage is checked separately."""
import os
import subprocess
import tempfile
from pathlib import Path
root=Path(__file__).resolve().parents[1]
tools=Path(os.environ.get('TOOLS',root.parent/'.k39a-tools'))
sources={
'android/app/UiModeManager.java': '''package android.app; public class UiModeManager {public int mode; public int getCurrentModeType(){return mode;}}''',
'android/app/Dialog.java': '''package android.app; import android.view.*; public class Dialog {public Window w=new Window(); public Window getWindow(){return w;} public interface OnKeyListener{boolean onKey(Object d,int k,KeyEvent e);} public OnKeyListener listener; public void setOnKeyListener(OnKeyListener l){listener=l;}}''',
'android/content/pm/PackageManager.java': '''package android.content.pm; public class PackageManager {public static final String FEATURE_TELEVISION="tv"; public boolean tv,leanback; public boolean hasSystemFeature(String s){return s.equals("tv")?tv:s.equals("android.software.leanback_only")&&leanback;}}''',
'android/content/res/Configuration.java': '''package android.content.res; public class Configuration {public static final int UI_MODE_TYPE_TELEVISION=4;}''',
'android/view/View.java': '''package android.view; public class View {public boolean focus=true; public boolean hasWindowFocus(){return focus;} public Object getWindowToken(){return this;}}''',
'android/view/ViewGroup.java': '''package android.view; import java.util.*; public class ViewGroup extends View {public final java.util.List<View> children=new ArrayList<>(); public int getChildCount(){return children.size();} public View getChildAt(int i){return children.get(i);}}''',
'android/view/Window.java': '''package android.view; public class Window {public final View decor=new View(); public View getDecorView(){return decor;}}''',
'android/view/KeyEvent.java': '''package android.view; public class KeyEvent {public static final int ACTION_DOWN=0,KEYCODE_DPAD_UP=19,KEYCODE_DPAD_CENTER=23; int id,action,key; public KeyEvent(int d,int a,int k){id=d;action=a;key=k;} public int getDeviceId(){return id;} public int getAction(){return action;} public int getKeyCode(){return key;}}''',
'android/view/inputmethod/InputMethodManager.java': '''package android.view.inputmethod; public class InputMethodManager {public int hides; public boolean hideSoftInputFromWindow(Object t,int f){hides++;return true;}}''',
'android/view/inputmethod/CursorAnchorInfo.java': '''package android.view.inputmethod; public class CursorAnchorInfo {}''',
'android/view/inputmethod/ExtractedText.java': '''package android.view.inputmethod; public class ExtractedText {}''',
'android/view/inputmethod/ExtractedTextRequest.java': '''package android.view.inputmethod; public class ExtractedTextRequest {}''',
'android/widget/EditText.java': '''package android.widget; import android.view.View; public class EditText extends View {public boolean soft=true; public String text=""; public int selection; public void setShowSoftInputOnFocus(boolean b){soft=b;} public void setError(CharSequence s){} public void setText(CharSequence s){text=s.toString();} public void setSelection(int n){selection=n;} public int length(){return text.length();}}''',
'org/mozilla/geckoview/GeckoSession.java': '''package org.mozilla.geckoview; import android.view.inputmethod.*; public class GeckoSession {public final SessionTextInput input=new SessionTextInput(); public SessionTextInput getTextInput(){return input;} public interface TextInputDelegate {void showSoftInput(GeckoSession s); void hideSoftInput(GeckoSession s);void restartInput(GeckoSession s,int reason); void updateSelection(GeckoSession s,int a,int b,int c,int d);void updateExtractedText(GeckoSession s,ExtractedTextRequest req,ExtractedText text);void updateCursorAnchorInfo(GeckoSession s,CursorAnchorInfo info);}}''',
'org/mozilla/geckoview/SessionTextInput.java': '''package org.mozilla.geckoview; public class SessionTextInput {public GeckoSession.TextInputDelegate d; public GeckoSession.TextInputDelegate getDelegate(){return d;} public void setDelegate(GeckoSession.TextInputDelegate v){d=v;}}''',
'com/kannova/app/AirUiPolicyTest.java':r'''package com.kannova.app;
import android.app.*;
import android.content.pm.PackageManager;
import android.view.*;
import android.view.inputmethod.*;
import android.widget.*;
import org.mozilla.geckoview.*;

class AirControl {boolean connected,receiver;}
class AirInput {static final int DEVICE=-36; boolean visible,pending;void cancel(){visible=pending=false;}}
class GeckoBrowser {int clears; boolean navigate(String op,int x){if(op.equals("clear"))clears++;return true;}}
class ControlCenter {
    MainActivity a; Dialog dialog=new Dialog(); ViewGroup outer=new ViewGroup();
    EditText address=new EditText(); String kind="main";
    ControlCenter(MainActivity t){a=t;outer.children.add(address);}
    void closeAll(){a.activeControls=null;a.inMenu=false;}
}
class MainActivity {
    boolean tv,privateSession,launchInProgress,remoteInput,airTyping,centerLong,smartCenter,inMenu,finishing;
    int smartDirection,mode,cursorShows,opened;
    View pointer=new View(),nativeVideo,fullscreen;
    AirControl air=new AirControl(); AirInput airInput=new AirInput(); GeckoBrowser web=new GeckoBrowser();
    ControlCenter activeControls;
    Runnable hidePointer=()->{};
    class Handler {long timeout;void removeCallbacks(Runnable r){} void postDelayed(Runnable r,long millis){timeout=millis;}}
    Handler handler=new Handler();
    PackageManager pm=new PackageManager(); UiModeManager ui=new UiModeManager();
    InputMethodManager ime=new InputMethodManager(); Window w=new Window();
    @SuppressWarnings("unchecked") <T> T getSystemService(Class<T> k){ return (T)(k==UiModeManager.class?ui:ime);}
    PackageManager getPackageManager(){return pm;}
    Window getWindow(){return w;} boolean hasWindowFocus(){return true;}
    boolean isFinishing(){return finishing;} void showPointer(){cursorShows++;}
    void master(){activeControls=new ControlCenter(this);inMenu=true;}
    void toast(String text){}
    static String safeUrl(String url){ return url.startsWith("https://")?url:null; }
}
public final class AirUiPolicyTest {
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static final class Delegate implements GeckoSession.TextInputDelegate {
        int shown,hidden,restarted,selection,extracted,anchor;
        public void showSoftInput(GeckoSession s){shown++;}
        public void hideSoftInput(GeckoSession s){hidden++;}
        public void restartInput(GeckoSession s,int reason){restarted++;}
        public void updateSelection(GeckoSession s,int a,int b,int c,int d){selection++;}
        public void updateExtractedText(GeckoSession s,ExtractedTextRequest req,ExtractedText text){extracted++;}
        public void updateCursorAnchorInfo(GeckoSession s,CursorAnchorInfo info){anchor++;}
    }
    public static void main(String[] args){
        MainActivity a=new MainActivity();
        check(!AirUi39a.detectTv(a,false),"mobile unchanged");
        check(AirUi39a.detectTv(a,true),"existing leanback detection preserved");
        a.ui.mode=4; check(AirUi39a.detectTv(a,false),"TV by current UI mode");
        a.ui.mode=0;a.pm.tv=true;check(AirUi39a.detectTv(a,false),"TV hardware feature");
        a.pm.tv=false;a.pm.leanback=true;check(AirUi39a.detectTv(a,false),"leanback-only TV");
        a.tv=true;
        AirUi39a.restoreCursor(a);check(a.remoteInput && a.cursorShows==1 && a.handler.timeout==6000,"automatic startup cursor");
        a.mode=2;AirUi39a.restoreCursor(a);check(a.cursorShows==1,"explicit focus respected");
        a.mode=0;a.air.connected=true;a.air.receiver=true;a.master();
        AirUi39a.configureDialog(a.activeControls);AirUi39a.connected(a);
        check(a.airTyping && !a.activeControls.address.soft,"paired native IME suppressed");
        GeckoSession s=new GeckoSession();Delegate d=new Delegate();s.input.d=d;
        AirUi39a.configureGecko(a,s);GeckoSession.TextInputDelegate wrap=s.input.d;
        wrap.showSoftInput(s);check(d.shown==0,"phone Gecko IME suppressed");
        wrap.restartInput(s,1);wrap.hideSoftInput(s);
        wrap.updateSelection(s,1,2,3,4);wrap.updateCursorAnchorInfo(s,null);wrap.updateExtractedText(s,null,null);
        check(d.restarted==1&&d.hidden==1&&d.selection==1&&d.extracted==1&&d.anchor==1,"all other Gecko delegate operations forwarded");
        a.airInput.pending=true;
        AirUi39a.physicalInput(a,new KeyEvent(AirInput.DEVICE,0,19));check(a.airTyping&&a.airInput.pending,"synthetic phone key does not restore local IME or cancel pending remote move");
        a.activeControls.dialog.listener.onKey(null,19,new KeyEvent(7,0,19));
        check(!a.airTyping && a.activeControls.address.soft,"physical native dialog key restores IME");
        check(!a.airInput.pending,"physical takeover cancels an unpainted pending Air movement");
        wrap.showSoftInput(s);check(d.shown==1,"physical Gecko IME allowed");
        AirUi39a.remoteTyping(a);check(a.airTyping&&!a.activeControls.address.soft,"phone reacquisition");
        check(AirUi39a.stageUrl(a,"https://example.com/test"),"stage valid URL");
        check(a.activeControls.address.text.equals("https://example.com/test")&&a.activeControls.address.selection==24,"URL and caret staged");
        check(a.inMenu&&a.opened==0,"staging doesn't navigate");
        a.activeControls.closeAll();a.master();AirUi39a.configureDialog(a.activeControls);
        check(!a.activeControls.address.soft,"new native control dialog immediately suppresses the TV IME during phone typing");
        a.activeControls.address.soft=true;
        AirUi39a.configureEditor(a,a.activeControls.address);
        check(!a.activeControls.address.soft,"late-created Main Control address also suppresses TV IME");
        check(!AirUi39a.stageUrl(a,"javascript:alert(1)")&&!AirUi39a.stageUrl(a,null),"invalid URL rejected");
        a.activeControls.closeAll();check(AirUi39a.stageUrl(a,"https://example.com/"),"stage opens Main Control");
        a.activeControls.closeAll();a.air.connected=false;a.airInput.visible=true;a.smartCenter=true;a.centerLong=true;a.smartDirection=21;
        AirUi39a.disconnected(a);
        check(!a.airTyping&&!a.airInput.visible&&!a.smartCenter&&!a.centerLong&&a.smartDirection==0,"disconnect resets transient input state");
        check(a.mode==0&&a.remoteInput&&a.cursorShows==2,"disconnect restores physical cursor without changing mode");
        wrap.showSoftInput(s);check(d.shown==2,"keyboard normal when disconnected");
        a.tv=false; a.air.connected=true;a.airTyping=true;
        wrap.showSoftInput(s);check(d.shown==3,"non-TV keyboard unaffected");
        System.out.println("PASS AirUi39a host logic: device detection, cursor preference, paired Gecko/native keyboard arbitration, URL staging, disconnect");
    }
}'''
}
with tempfile.TemporaryDirectory() as d:
    base=Path(d)
    paths=[]
    for rel,content in sources.items():
        p=base/rel
        p.parent.mkdir(parents=True,exist_ok=True)
        p.write_text(content)
        paths.append(str(p))
    out=base/'out';out.mkdir()
    subprocess.run(['java','-jar',str(tools/'ecj.jar'),'-8','-proc:none','-nowarn','-d',str(out),*paths,str(root/'helpers/nav/AirUi39a.java')],check=True)
    subprocess.run(['java','-cp',str(out),'com.kannova.app.AirUiPolicyTest'],check=True)
