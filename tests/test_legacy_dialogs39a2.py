#!/usr/bin/env python3
"""Host policy tests against exact LegacyDialogs.java and static release linkage.
These mocks do not demonstrate real Android rendering, device focus, or cursor timing.
"""
from pathlib import Path
import os, re, subprocess, tempfile
root=Path(__file__).resolve().parents[1]
sources={
'android/R.java':'package android; public class R {public static class style {public static final int Theme_Material_Dialog_Alert=42;}}',
'android/content/Context.java':'package android.content; public class Context {public android.content.res.Resources getResources(){return new android.content.res.Resources();}}',
'android/content/ContextWrapper.java':'package android.content; public class ContextWrapper extends Context {private final Context base;public ContextWrapper(Context c){base=c;}public Context getBaseContext(){return base;}}',
'android/content/res/Resources.java':'package android.content.res; public class Resources {public android.util.DisplayMetrics getDisplayMetrics(){return new android.util.DisplayMetrics();}}',
'android/util/DisplayMetrics.java':'package android.util; public class DisplayMetrics {public float density=2f;}',
'android/graphics/Color.java':'package android.graphics; public class Color {public static int rgb(int r,int g,int b){return (r<<16)|(g<<8)|b;}}',
'android/graphics/drawable/GradientDrawable.java':'package android.graphics.drawable; public class GradientDrawable {public int color;public float radius;public void setColor(int i){color=i;}public void setCornerRadius(float f){radius=f;}}',
'android/view/ContextThemeWrapper.java':'package android.view; public class ContextThemeWrapper extends android.content.ContextWrapper {public final int style;public ContextThemeWrapper(android.content.Context c,int s){super(c);style=s;}}',
'android/view/View.java':'package android.view; public class View {public boolean focus=true,attached=true,shown=true;public boolean hasWindowFocus(){return focus;}public boolean isAttachedToWindow(){return attached;}public boolean isShown(){return shown;}}',
'android/view/Window.java':'package android.view; public class Window {public final View decor=new View();public android.graphics.drawable.GradientDrawable bg;public View getDecorView(){return decor;}public void setBackgroundDrawable(android.graphics.drawable.GradientDrawable d){bg=d;}}',
'android/view/KeyEvent.java':'package android.view; public class KeyEvent {public static final int ACTION_DOWN=0,ACTION_UP=1;public final int action,code,device;public KeyEvent(long down,long now,int a,int c,int r,int m,int d,int s,int flags,int source){action=a;code=c;device=d;}}',
'android/os/SystemClock.java':'package android.os; public class SystemClock {public static long uptimeMillis(){return System.currentTimeMillis();}}',
'android/widget/Button.java':'package android.widget; public class Button {public int color;public void setTextColor(int c){color=c;}}',
'android/app/Dialog.java':'''package android.app; public class Dialog {
    public final android.content.Context context;public final android.view.Window window=new android.view.Window();
    public boolean showing,dismissOnDown;public int keyCount;public android.view.KeyEvent last;
    public Dialog(android.content.Context c){context=c;}public android.content.Context getContext(){return context;}
    public android.view.Window getWindow(){return window;}public boolean isShowing(){return showing;}
    public void show(){showing=true;}public boolean dispatchKeyEvent(android.view.KeyEvent e){
        keyCount++;last=e;if(dismissOnDown&&e.action==0)showing=false;return true;
    }}
''',
'android/app/AlertDialog.java':'''package android.app; public class AlertDialog extends Dialog {
    private final android.widget.Button b=new android.widget.Button();
    public AlertDialog(android.content.Context c){super(c);}public android.widget.Button getButton(int i){return b;}
    public static class Builder {
        final android.content.Context context;public final int style;
        public Builder(android.content.Context c,int s){context=new android.view.ContextThemeWrapper(c,s);style=s;}
        public AlertDialog create(){return new AlertDialog(context);}
        public AlertDialog show(){AlertDialog d=create();d.show();return d;}
    }}
''',
'com/kannova/app/LegacyDialogsTest.java':'''package com.kannova.app;
import android.app.*;import android.content.*;
class AirInput {int cancelCount;void cancel(){cancelCount++;}}
class AirControl {}
class AirEditor39a {static int clears;static void clear(AirControl c){clears++;}}
class GeckoBrowser {int clears;boolean navigate(String n,int i){clears++;return true;}}
class MainActivity extends Context {AirInput airInput=new AirInput();AirControl air=new AirControl();GeckoBrowser web=new GeckoBrowser(); boolean finishing,destroyed;boolean isFinishing(){return finishing;}boolean isDestroyed(){return destroyed;}}
public final class LegacyDialogsTest {
    static void check(boolean condition,String why){if(!condition)throw new AssertionError(why);}
    public static void main(String[] args){
        MainActivity a=new MainActivity(),other=new MainActivity();
        Dialog notRegistered=new Dialog(a);notRegistered.show();
        check(LegacyDialogs.target(a)==null,"unregistered/permission window never targeted");
        AlertDialog download=LegacyDialogs.showDownload(LegacyDialogs.downloadBuilder(a));
        check(LegacyDialogs.focused(a)==download,"dark download window registered");
        check(download.getWindow().bg.color==0x20192f && download.getButton(-1).color==0xdfceff,"download dark surface and accent");
        check(LegacyDialogs.target(a)==download.getWindow().decor,"dialog view targeted");
        check(LegacyDialogs.focused(other)==null,"other activity rejected");
        download.window.decor.focus=false;
        check(LegacyDialogs.focused(a)==null,"background dialog rejected");
        Dialog nested=new Dialog(new ContextWrapper(a));LegacyDialogs.show(nested);
        check(LegacyDialogs.focused(a)==nested,"nested context wrapper resolves owner");
        check(LegacyDialogs.key(a,23)&&nested.keyCount==2&&nested.last.device==-36,"both key events identify synthetic remote");
        nested.dismissOnDown=true;
        check(LegacyDialogs.key(a,4)&&nested.keyCount==3,"no up click-through after dismissal");
        download.window.decor.focus=true;download.window.decor.attached=false;
        check(LegacyDialogs.focused(a)==null,"detached rejected");
        download.window.decor.attached=true;download.window.decor.shown=false;
        check(LegacyDialogs.focused(a)==null,"hidden rejected");
        download.window.decor.shown=true;
        a.finishing=true;check(LegacyDialogs.focused(a)==null,"finishing activity rejected");
        a.finishing=false;a.destroyed=true;check(LegacyDialogs.focused(a)==null,"destroyed activity rejected");
        a.destroyed=false;
        for(String op:new String[]{"move","click","rightclick","down","up","center","scroll","key","hide"})check(LegacyDialogs.allowRemoteOp(op),"allowed "+op);
        for(String op:new String[]{"text","home","menu","url","urlField","media","volume","unknown"})check(!LegacyDialogs.allowRemoteOp(op),"not allowed "+op);
        Dialog consent=new Dialog(new ContextWrapper(a));
        LegacyDialogs.registerLocal(consent);
        check(LegacyDialogs.blocksRemote(a)&&!LegacyDialogs.blocksRemote(other),"registered before show");
        check(a.airInput.cancelCount==1&&AirEditor39a.clears==1&&a.web.clears==1,"existing remote actions cancelled");
        check(LegacyDialogs.key(a,23)&&download.keyCount==0,"no click through while local consent pending");
        consent.show();
        consent.window.decor.focus=false;
        check(LegacyDialogs.blocksRemote(a)&&LegacyDialogs.target(a)==null,"local dialog blocks during focus transition");
        check(LegacyDialogs.key(a,23)&&consent.keyCount==0,"remote cannot approve");
        consent.showing=false;
        check(!LegacyDialogs.blocksRemote(a)&&LegacyDialogs.focused(a)==download,"resume ordinary dialog after dismissal");
        AlertDialog local=LegacyDialogs.showLocal(LegacyDialogs.downloadBuilder(a));
        check(local.showing&&LegacyDialogs.blocksRemote(a),"show local builder");
        local.showing=false;
        check(!LegacyDialogs.blocksRemote(a),"local builder dismissed");
        for(int i=0;i<40;i++){Dialog transientModal=new Dialog(other);LegacyDialogs.show(transientModal);}
        check(LegacyDialogs.focused(a)==null,"registry bounded");
        System.out.println("PASS host LegacyDialogs focus/ownership, modal key dispatch, geometry theme, operation allowlist");
    }}
'''
}
with tempfile.TemporaryDirectory() as d:
    directory=Path(d)
    paths=[]
    for rel,content in sources.items():
        p=directory/rel;p.parent.mkdir(parents=True,exist_ok=True);p.write_text(content)
        paths.append(str(p))
    output=directory/'classes';output.mkdir()
    subprocess.run(['java','-jar',str(Path(os.environ['TOOLS'])/'ecj.jar'),'-8','-proc:none','-nowarn','-d',str(output),*paths,str(root/'helpers/LegacyDialogs.java')],check=True)
    subprocess.run(['java','-cp',str(output),'com.kannova.app.LegacyDialogsTest'],check=True)

app=root/'smali-39/com/kannova/app'
cc=(app/'ControlCenter.smali').read_text()
quick=cc.split('.method private quickControls()V')[1].split('.end method')[0]
callback=cc.split('.method synthetic lambda$main$14$com-kannova-app-ControlCenter(I)V')[1].split('.end method')[0]
# The native grid moved into Menu415. Assert labels and the adapter's actual
# action indices, so the same media, privacy and input shortcuts are covered.
menu=(root/'android/java/com/kannova/app/Menu415.java').read_text()
assert 'Menu415;->main(Lcom/kannova/app/ControlCenter;)V' in quick
assert '->lambda$main$14' in cc.split('.method route415(I)V')[1].split('.end method')[0]
grids=re.findall(r'c.grid\(new String\[\]\{([^}]+)\}', menu)
assert re.findall('"([^"]+)"',grids[0])==[
    'Advanced Display','Air Remote','Cursor & input','Tabs & history',
    'Picture-in-picture','Download video','Download library','Playback',
    'Extensions','Ad blocking','Privacy','Page tools']
assert 'new int[]{4,3,5,7,0,1,2,-1,-1,-1,6,8}' in menu
assert 'case 7: a.videoMenu()' in menu and 'case 8: Upstream399.show(a)' in menu
assert 'case 9: a.privacyAdvanced()' in menu
assert '"Settings","Guide & setup","Diagnostics",Updates.title()' in grids[1]
assert 'case 0: c.route415(9)' in menu and 'case 3: c.route415(11)' in menu
assert 'case 1: setup(a,false)' in menu and 'case 2: a.diagnostic()' in menu
assert 'Menu415;->first(' in (app/'MainActivity.smali').read_text()
assert all(name in menu for name in ['"Extensions","Take the tour"', 'if (first) a.put("onboarded",true)', 'Not now'])
assert 'beginInstall(' not in menu
for name in ['uBlock Origin','SponsorBlock']:
    assert '"Install '+name+'"' in (app/'Upstream399.smali').read_text()
assert '->pip()V' in callback and '->downloadCurrentMedia()V' in callback and '->show()V' in callback
assert '->videoMenu()V' not in callback
assert 'Playback settings' in cc
main=(app/'MainActivity.smali').read_text()
assert 'Media controls' not in main.split('.method videoMenu()V')[1].split('.end method')[0]
assert 'Downloads / offline library' not in main.split('.method toolsMenu()V')[1].split('.end method')[0]
downloads=(app/'Downloads.smali').read_text()
assert 'AlertDialog$Builder;->show()' not in downloads
assert 'LegacyDialogs;->showDownload' in downloads
for security_class in ['AirTrustUi','AirScanner','AirHid','GeckoBrowser$6']:
    assert 'LegacyDialogs;->show(' not in (app/(security_class+'.smali')).read_text(),security_class
# Voice diagnostics are independently audited by the voice helper tests.
print("PASS static shortcut order/actions and local-only trust/permission prompts")
