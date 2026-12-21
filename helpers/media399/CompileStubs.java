package com.kannova.app;
import android.app.Activity;
import android.app.DownloadManager;
import android.net.Uri;
import android.view.View;
import android.widget.*;
import android.media.MediaPlayer;
import org.mozilla.geckoview.MediaSession;
// Compile-time declarations only: never include these classes in DEX.
class MainActivity extends Activity {
  volatile boolean privateSession;
  android.os.Handler handler;
  boolean activityResumed399, resumingNative, mediaPlaying, launchInProgress;
  int pipPointer399=-1,pipEdge399=-1;
  boolean pipControls399;
  View fullscreen;
  class Pointer extends View { Pointer(){super(MainActivity.this);} }
  Pointer pointer;
  TextView edge;
  VideoView nativeVideo;
  MediaPlayer nativeMedia;
  MediaController mediaControls;
  GeckoBrowser web;
  ControlCenter activeControls;
  void toast(String msg){}
  void message(String title,String text){}
  void closeVideo(){}
  void immersive(){}
  void applyAwake(){}
}
class GeckoBrowser extends View {
  static org.mozilla.geckoview.GeckoRuntime runtime;
  GeckoBrowser(android.content.Context c){super(c);}
  MediaSession.ElementMetadata mediaElement;
}
class ControlCenter {void closeAll(){}}
class Downloads {
  MainActivity a;
  DownloadManager dm;
  void direct(){}
  void actions(Item item){}
  static class Item {
    long id,bytes,total;
    int status,reason;
    String mime,title;
    String label(){return "";}
  }
}
class MediaPolicy {
  static boolean https(String url){return true;}
  static boolean restricted(String url){return false;}
  static boolean directMedia(String url,String mime){return true;}
  static String filename(String input){return input;}
}

class Upstream399 { static boolean busy(MainActivity a){return false;} static void cancelPending(MainActivity a){} }

class LegacyDialogs {
  static android.content.Context downloadContext(android.content.Context c){return c;}
  static android.app.AlertDialog.Builder downloadBuilder(android.content.Context c){return new android.app.AlertDialog.Builder(c);}
  static void showDownload(android.app.AlertDialog d){}
}
