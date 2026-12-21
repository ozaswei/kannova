// Compilation signatures only, not packaged.
package com.kannova.app;
import android.app.*;
import android.os.*;
import android.widget.*;
import org.mozilla.geckoview.GeckoSession;
import java.util.concurrent.atomic.AtomicInteger;
class MainActivity extends Activity {
    GeckoBrowser web;
    ControlCenter activeControls;
    boolean inMenu, loadingTab, pageReady, mediaPlaying,launchInProgress,privateSession,thirdCookies;
    String current;
    native void applyAwake();
    volatile boolean stats;
    volatile int level;
    final AtomicInteger popups=null;
    native void toast(String s);
    native void open(String s);
    native void applyDesktopFor(String s);
    native boolean isException(String s);
    native boolean challenge(String s);
    static native String safeUrl(String s);
    interface Choice {void pick(int i);}
}
class GeckoBrowser {
    final MainActivity a=null;
    final Handler handler=null;
    String url;
    GeckoSession session;
    boolean disposed, loading;
    NavGuard39a nav39a;
    native boolean protectedPage(String s);
}
class ControlCenter {
    Dialog dialog;
    int fg;
    LinearLayout content;
    ControlCenter(MainActivity a){}
    native boolean start(String s,String t);
    native void grid(String[] s,String[] t,String[] icons,MainActivity.Choice choice);
    native void closeAll();
    native void goBack();
    native void section(String s);
    native TextView text(String s,int textSize,int color,boolean bold);
    native int dp(float n);
}
class MediaPolicy {static native boolean googleLogin(String s);}

class LegacyDialogs {static native void showLocal(Dialog d);static native boolean blocksRemote(MainActivity a);}
