// Signatures only. Do not package these test/compilation stubs.
package com.kannova.app;
import android.app.*;
import android.webkit.ValueCallback;
import org.mozilla.geckoview.GeckoSession;
import org.mozilla.geckoview.WebExtension;
class MainActivity extends Activity {
    GeckoBrowser web;AirControl air;boolean privateSession,launchInProgress,tv,activityResumed399;String current;
    native void toast(String s);native void message(String title,String message);
}
class GeckoBrowser {
    final MainActivity a=null;final GeckoSession session=null; boolean disposed;String url; VoiceControl399 voice399; WebExtension.Port port;
    native boolean protectedPage(String s);native boolean navReady();
}
class LegacyDialogs {static native void showLocal(Dialog d);static native void show(Dialog d);}
class AirPanel { final MainActivity a=null;final AirControl c=null;native boolean visible();native void status();native void trustNote(String s);native void trustAction(String label,boolean accent,Runnable callback); }
class Remote415 {static native void update(VoicePeer399 s);}
class AirLink {String micIdentity417,micName417,temporaryVoice417;}
class AirControl {AirLink link;AirPanel panel;boolean connected,receiver;native boolean hid();native void lock(); native MainActivity voiceActivity(); native boolean voiceReady(); native boolean sendVoiceFrame(String message,boolean discardable);}
