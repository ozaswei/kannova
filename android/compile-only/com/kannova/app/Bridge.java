// Compile-time declarations of the classes owned by classes3.dex. Never packaged.
package com.kannova.app;
import android.app.*;
import android.widget.*;
abstract class MainActivity extends Activity {
    interface Choice { void pick(int index); }
    interface IntAction { void accept(int i); }
    String current, home;
    Object startup418;
    boolean privateSession, inMenu, launchInProgress, activityResumed399;
    FrameLayout root;
    android.content.SharedPreferences prefs;
    GeckoBrowser web;
    static native String safeUrl(String url);
    native org.json.JSONArray list(String key);
    native void open(String url);
    native void master();
    native void endAirInput();
    native void closeVideo();
    abstract String[] themeOptions(boolean site);
    abstract int localTheme();
    abstract void setLocalTheme(int idx);
    abstract void previewTheme();
    boolean tv;
    AirHid hid;
    AirControl air;
    ControlCenter activeControls;
    abstract void routeDisplay415(int action);
    abstract void privacyAdvanced();
    abstract void diagnostic();
    abstract void videoMenu();
    abstract void guide(int page);
    abstract void finishGuide();
    abstract void put(String key,boolean value);
    abstract void toast(String text);
}
class GeckoBrowser {
    MainActivity a;
    String url, pendingLoad;
    boolean disposed, loading;
    static org.mozilla.geckoview.GeckoRuntime runtime;
    org.mozilla.geckoview.GeckoSession session;
}
class ControlCenter {
    native void main();
    native void bookmarks();
    native void settings();
    native void selector(String title,String[] labels,int selected,MainActivity.IntAction change);
    native void checkbox(String title,boolean state,MainActivity.IntAction change);
    MainActivity a;
    int fg, panelDp;
    native int dp(float n);
    native TextView actionLabel(String title, String description, Runnable action);
    String kind;
    LinearLayout content;
    ControlCenter(MainActivity owner) {}
    native void route415(int index);
    native void refresh();
    native void addSetting(android.view.View row,int height);
    native void section(String title);
    native void brightnessControls();
    native void closeAll();
    native void goBack();
    native boolean start(String title,String subtitle);
    native TextView text(String label,int size,int color,boolean bold);
    native void grid(String[] labels,String[] hints,String[] icons,MainActivity.Choice action);
}
class Upstream399 { static native void show(MainActivity owner); }
class VoicePeer399 {
    static VoicePeer399 active;
    AirControl control;
    boolean streaming, muted415, tv;
    static native boolean availableTV(MainActivity owner);
    static native void receiver(AirPanel p);
    static native void chooseTV(MainActivity owner);
    static native void choosePhone(AirPanel panel);
}
class VoiceCompanion399 { static native boolean eligible(AirPanel p); }
class AirMotion {
    native boolean enabled();
    native boolean available();
    native boolean enable();
    native void disable();
    native void recenter();
    native void calibrate();
}
class AirControl {
    AirPanel panel;
    AirMotion motion;
    boolean connected;
    native void host();
    native boolean hid();
    native void toggleMotion();
    native void sendBoundary415(String op);
    native void op(String op);
}
class AirPanel {
    MainActivity a;
    AirControl c;
    TextView mic415, motion;
    boolean aiming415;
    native TextView button415(String title,boolean style,Runnable action);
    native void cell415(LinearLayout row,android.view.View view,float weight);
    native boolean visible();
    native void motionChanged();
    native void controller419();
    native void trustNote(String text);
    native TextView action419(String label,boolean primary,Runnable action);
    native void trustAction(String name,boolean selected,Runnable action);
}
class LegacyDialogs { static native void show(Dialog d); static native void showLocal(Dialog dialog); }
class AirHid { android.bluetooth.BluetoothDevice host; }
