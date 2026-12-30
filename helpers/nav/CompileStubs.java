// Compilation signatures only. Excluded from DEX. Actual methods live in the application.
package com.kannova.app;
import android.app.*;
import android.view.*;
import android.os.*;
import android.widget.*;
class MainActivity extends Activity {
    ControlCenter activeControls;
    FrameLayout root;
    TextView edge;
    boolean inMenu, tv, privateSession, launchInProgress, remoteInput, airTyping, centerLong, smartCenter;
    int smartDirection;
    Pointer pointer;
    VideoView nativeVideo;
    View fullscreen;
    AirControl air;
    AirInput airInput;
    static class Pointer extends View { Pointer(Activity a){super(a);} }
    Handler handler;
    Runnable hidePointer;
    GeckoBrowser web;
    float x,y;
    int cursorColor,cursorSize,mode;
    String home;
    native void home418();
    native boolean overEdge();
    native View activeView();
    native void showPointer();
    native void hidePointer();
    native int dp(float x);
    native void master();
    native void scrollPanel(float f);
    native void videoAction(String action);
    native void exitWebFullscreen();
    native void tabsMenu();
    native void toast(String s);
    native void open(String str);
    static native String safeUrl(String s);
}
class AirControl { boolean connected, receiver; }
class ControlCenter {
    MainActivity a;
    EditText address;
    String kind;
    Dialog dialog;
    LinearLayout outer;
    CappedScroll scroll;
    native void closeAll();
    static class CappedScroll extends ScrollView {
        CappedScroll(Activity a){super(a);}
    }
}
class GeckoBrowser {
    native boolean insertText(String s);
    native boolean navigate(String nav,int n);
    native boolean panelScroll(float dx,float dy,float x,float y);
    native boolean panelBoundary(String nav,float x,float y,String message);
    native void reload();
    native void scrollByPage(int x,int y);
    native void zoomIn();
    native void zoomOut();
    native boolean canGoBack();
    native boolean canGoForward();
    native void goBack();
    native void goForward();
}
class InputPolicy {
    static native boolean key(int code);
    static native float position(float at,float offset,int dimension);
    static native float fraction(double value,float max);
}

class LegacyDialogs {
    static native boolean blocksRemote(MainActivity a);
    static native Dialog focused(MainActivity a);
    static native View target(MainActivity a);
    static native boolean key(MainActivity a,int code);
    static native boolean allowRemoteOp(String op);
}
