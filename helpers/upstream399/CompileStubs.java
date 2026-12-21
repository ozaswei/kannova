package com.kannova.app;
import android.app.Activity;
import android.content.SharedPreferences;
import android.widget.*;
import org.mozilla.geckoview.*;
import org.json.*;
class MainActivity extends Activity {
    GeckoBrowser web;boolean privateSession,activityResumed399;String current,sponsorId;SharedPreferences prefs;ControlCenter activeControls;
    boolean challenge(String s){return false;}boolean isException(String s){return false;}boolean testActive(String s,int x){return false;}
    void maybeSponsors(String s){}String youtubeId(String s){return "";}void message(String t,String m){}
    interface Choice {void pick(int p);}
}
class GeckoBrowser {
    static GeckoRuntime runtime; MainActivity a; GeckoSession session;boolean disposed,nativeOwnsForeground399;String url;
    void config(){}void send(JSONObject o){}boolean protectedPage(String s){return false;}
}
class MediaPolicy {static boolean youtubePlayback(String s){return false;}}
class ControlCenter {
    MainActivity a; String kind; LinearLayout content;int fg; android.app.Dialog dialog; boolean replace;
    ControlCenter(MainActivity a){}
    boolean start(String t,String s){return false;}
    void section(String s){}void grid(String[] a,String[] b,String[] c,MainActivity.Choice d){}void goBack(){}
    TextView text(String s,int a,int b,boolean c){return null;}
}
class LegacyDialogs {
    static android.app.AlertDialog showLocal(android.app.AlertDialog.Builder builder){return null;}
    static void showLocal(android.app.Dialog d){}
}
