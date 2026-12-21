package com.kannova.app;
import android.app.*;
import android.os.*;
import android.webkit.*;
import android.widget.*;
import org.json.JSONObject;
import java.util.Map;
class MainActivity extends Activity {
    Handler handler;
    ControlCenter activeControls;
    boolean inMenu,privateSession,launchInProgress;
    GeckoBrowser web;
}
class ControlCenter { Dialog dialog; EditText address; }
class GeckoBrowser {
    int serial; String url; Handler handler; Map<Integer,ValueCallback<String>> callbacks;
    boolean navReady(){return false;} void send(JSONObject o){}
}
class AirControl {
    boolean receiver,connected;
    boolean hid(){return false;}
    boolean sendEditorFrame(String s){return false;}
    static long access$000(AirControl c){return 0;}
    static MainActivity access$100(AirControl c){return null;}
    static boolean access$200(AirControl c){return false;}
}

class LegacyDialogs { static boolean blocksRemote(MainActivity a){return false;} }
