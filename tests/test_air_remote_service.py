#!/usr/bin/env python3
"""Host-side test of the real service/consent helpers using tiny Android framework doubles.
Tests lifecycle decisions and wiring only. This does not measure Android power management.
"""
import subprocess, tempfile
from pathlib import Path

base = Path(__file__).resolve().parent.parent
files = {
'android/os/IBinder':'public interface IBinder {}',
'android/os/Build':'public final class Build { public static class VERSION { public static int SDK_INT=34; } }',
'android/content/pm/ServiceInfo':'public class ServiceInfo { public static final int FOREGROUND_SERVICE_TYPE_CONNECTED_DEVICE=16; }',
'android/content/pm/PackageManager':'public class PackageManager { public static int PERMISSION_GRANTED=0; }',
'android/Manifest':'public class Manifest {public static class permission{ public static String POST_NOTIFICATIONS="notify";}}',
'android/R':'public final class R { public static class drawable { public static final int ic_menu_share=1,ic_menu_close_clear_cancel=2; }}',
'android/content/Intent':"""
public class Intent {
  public static int FLAG_ACTIVITY_NEW_TASK=1,FLAG_ACTIVITY_REORDER_TO_FRONT=2,FLAG_ACTIVITY_SINGLE_TOP=4;
  public Intent(Context ctx,Class<?> type){} String action; int number;
  public Intent setAction(String s){action=s;return this;} public String getAction(){return action;}
  public Intent putExtra(String k,int v){number=v;return this;} public int getIntExtra(String k,int d){return number;}
  public Intent setFlags(int f){return this;}
}""",
'android/content/Context':"""
public class Context{
 public int starts,stops; public boolean deny=false; public Intent launch;
 public Object startForegroundService(Intent i){if(deny)throw new SecurityException();starts++;return launch=i;}
 public boolean stopService(Intent i){stops++;return true;}
 public <T> T getSystemService(Class<T> cls){return cls.cast(new android.app.NotificationManager());}
}""",
'android/app/Service':"""
public class Service extends android.content.Context{
 public int fg,typ,stopped; public boolean denyForeground;
 public static int START_NOT_STICKY=2,STOP_FOREGROUND_REMOVE=1;
 public int onStartCommand(android.content.Intent i,int flags,int id){return 0;}
 public android.os.IBinder onBind(android.content.Intent i){return null;}
 public void startForeground(int i, Notification n){if(denyForeground)throw new SecurityException();fg++;}
 public void startForeground(int i,Notification n,int type){startForeground(i,n);typ=type;}
 public void stopForeground(int i){}
 public boolean stopSelfResult(int id){stopped++;return true;}
 public void onDestroy(){}
}""",
'android/app/PendingIntent':"""
public class PendingIntent{
 public static int FLAG_IMMUTABLE=1,FLAG_CANCEL_CURRENT=2,FLAG_UPDATE_CURRENT=4;
 public static android.content.Intent last;
 public static PendingIntent getService(Service s,int id,android.content.Intent i,int flags){
   assert (flags&FLAG_IMMUTABLE)!=0;last=i;return new PendingIntent();}
 public static PendingIntent getActivity(Service s,int id,android.content.Intent i,int flags){
   assert (flags&FLAG_IMMUTABLE)!=0;return new PendingIntent();}
}""",
'android/app/NotificationManager':'public class NotificationManager {public static int IMPORTANCE_LOW=2; public void createNotificationChannel(NotificationChannel c){} }',
'android/app/NotificationChannel':'public class NotificationChannel {public NotificationChannel(String id,String name,int i){} public void setShowBadge(boolean b){} }',
'android/app/Notification':"""
public class Notification{
 public static int FOREGROUND_SERVICE_IMMEDIATE=1,VISIBILITY_PRIVATE=0;public static String CATEGORY_SERVICE="service";
 public static class Action{
   public static class Builder{public Builder(int i,String label,PendingIntent action){}public Action build(){return new Action();}}
 }
 public static class Builder{
   public Builder(Service s,String id){}
   public Builder setContentTitle(String s){return this;}public Builder setContentText(String s){return this;}
   public Builder setSmallIcon(int i){return this;} public Builder setContentIntent(PendingIntent p){return this;}
   public Builder setCategory(String c){return this;} public Builder setOngoing(boolean b){return this;}
   public Builder setOnlyAlertOnce(boolean b){return this;} public Builder setShowWhen(boolean b){return this;}
   public Builder setVisibility(int i){return this;} public Builder addAction(Action a){return this;}
   public Builder setForegroundServiceBehavior(int b){return this;}
   public Notification build(){return new Notification();}
 }
}""",
'android/widget/Toast':"""
public class Toast {
 public static int LENGTH_LONG=1;
 public static Toast makeText(android.content.Context c,String s,int n){return new Toast();}public void show(){}
}""",
'android/app/AlertDialog':"""
public class AlertDialog {
 public interface Click{void run(Object dlg,int i);} public static Click accept;
 public static class Builder{
   public Builder(android.content.Context c){}public Builder setTitle(String s){return this;}
   public Builder setMessage(String s){return this;}
   public Builder setNegativeButton(String s,Click c){return this;}
   public Builder setPositiveButton(String s,Click c){accept=c;return this;}
   public AlertDialog show(){return new AlertDialog();}
 }
}""",
'com/kannova/app/AirServiceChecks':"""
import android.content.Intent;
import android.app.PendingIntent;
class AirControl{
 boolean receiver=false,connected=false,bt=false; String phone="";
 int closes,remembers,reconnects;
 boolean hid(){return bt;}void close(){closes++;connected=false;}
 void remember(){remembers++;}void reconnect(){reconnects++;}
}
class AirPanel{
 MainActivity a=new MainActivity(); AirControl c=new AirControl();
 java.util.HashMap<String,Runnable> buttons=new java.util.HashMap<>();
 void trustNote(String s){}void trustAction(String s,boolean primary,Runnable cb){buttons.put(s,cb);}
}
class MainActivity extends android.content.Context{
 boolean isFinishing(){return false;}boolean isDestroyed(){return false;}
 void toast(String s){}
 int checkSelfPermission(String s){return -1;}void requestPermissions(String[] v,int i){}
}
class AirLink{
 static boolean phone,tv;
 static boolean hasTrusted(android.content.Context c,boolean isTV){return isTV?tv:phone;}
 static void forget(android.content.Context c,boolean isTV){if(isTV)tv=false;else phone=false;}
}
public class AirServiceChecks{
 public static void main(String[] args){
   MainActivity ctx=new MainActivity();
   AirControl c=new AirControl();
   AirRemoteService s=new AirRemoteService();
   AirRemoteService.begin(ctx,c);assert ctx.starts==0;
   c.receiver=true;c.connected=true;
   AirRemoteService.begin(ctx,c);assert ctx.starts==0;
   c.receiver=false;c.bt=true;
   AirRemoteService.begin(ctx,c);assert ctx.starts==0;
   c.bt=false;
   AirRemoteService.begin(ctx,c);AirRemoteService.begin(ctx,c);assert ctx.starts==1;
   assert AirRemoteService.active(c);
   s.onStartCommand(ctx.launch,0,1);assert s.fg==1&&s.typ==16;
   Intent old=PendingIntent.last;
   AirControl next=new AirControl();next.connected=true;
   AirRemoteService.begin(ctx,next);assert c.closes==1&&ctx.starts==2;
   s.onStartCommand(ctx.launch,0,2);assert AirRemoteService.active(next);
   s.onStartCommand(old,0,3);assert next.closes==0;
   AirRemoteService.finish(ctx,c);assert ctx.stops==0;
   s.onStartCommand(PendingIntent.last,0,4);assert next.closes==1&&!AirRemoteService.active(next);
   AirRemoteService.finish(ctx,next);assert ctx.stops==1;
   s.onStartCommand(null,0,5);assert s.fg==2;
   c.connected=true;ctx.deny=true;AirRemoteService.begin(ctx,c);assert !AirRemoteService.active(c)&&c.connected;
   ctx.deny=false;s.denyForeground=true;AirRemoteService.begin(ctx,c);
   s.onStartCommand(ctx.launch,0,6);assert !AirRemoteService.active(c)&&c.connected;
   android.os.Build.VERSION.SDK_INT=26;AirRemoteService older=new AirRemoteService();
   AirRemoteService.begin(ctx,c);older.onStartCommand(ctx.launch,0,7);assert older.fg==1&&older.typ==0;
   older.onDestroy();assert !AirRemoteService.active(c);

   AirPanel p=new AirPanel();
   AirTrustUi.phone(p);assert p.buttons.isEmpty();
   p.c.phone="Legacy • Phone";AirTrustUi.approval(p);assert p.buttons.isEmpty();p.c.phone="New • Phone";
   AirTrustUi.approval(p);p.buttons.get("Pair & remember").run();assert p.c.remembers==1;
   AirLink.tv=true;AirLink.phone=true;AirTrustUi.phone(p);AirTrustUi.tv(p);
   p.buttons.get("Reconnect saved device").run();assert p.c.reconnects==1;
   p.buttons.get("Unpair saved device").run();assert AirLink.phone;
   android.app.AlertDialog.accept.run(null,1);assert !AirLink.phone&&AirLink.tv&&p.c.closes==1;
   p.buttons.get("Unpair saved remote").run();assert AirLink.tv;
   android.app.AlertDialog.accept.run(null,1);assert !AirLink.tv&&p.c.closes==2;
   System.out.println("Air Remote helper checks passed using Android framework doubles.");
 }
}""",
}
with tempfile.TemporaryDirectory() as tmp:
    tmp=Path(tmp)
    for base_name,src in files.items():
        f=tmp/(base_name+'.java')
        f.parent.mkdir(parents=True,exist_ok=True)
        f.write_text("package "+base_name.rsplit('/',1)[0].replace('/','.')+";\n"+src)
    helpers=base/'helpers'
    subprocess.run(['java','-m','jdk.compiler/com.sun.tools.javac.Main','-d',str(tmp),
                    str(helpers/'AirRemoteService.java'),str(helpers/'AirTrustUi.java'),
                    *map(str,tmp.rglob('*.java'))],check=True)
    subprocess.run(['java','-ea','-cp',str(tmp),'com.kannova.app.AirServiceChecks'],check=True)

smali=base/'smali-39/com/kannova/app'
control=(smali/'AirControl.smali').read_text()
pause=control.split('.method onPause()V')[1].split('.end method')[0]
assert '->lock()V' in pause and '->postDelayed' not in pause and 'isInteractive()' not in pause
assert '->standby:' not in control
assert 'AirRemoteService;->finish(' in control
assert control.count('AirMotion;->steadyClick()V')==3
assert 'AirRemoteService;->begin(' in (smali/'AirControl$1.smali').read_text()
assert 'AirLink;->reconnect()V' in control and 'AirLink;->approve(ZZ)V' in control
print("Air Remote lifecycle and callback wiring checks passed.")
