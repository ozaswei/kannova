package qa.kannova;
import android.app.*;
import android.content.*;
import android.content.pm.*;
import android.graphics.Rect;
import android.os.*;
import android.view.*;
import android.widget.*;
import java.lang.reflect.*;
import java.net.*;
import java.util.*;
import java.util.concurrent.atomic.AtomicReference;

/** Exact installed production APK instrumentation in the disposable API-28 guest.
 * Synthetic connected flag is only used to exercise phone UI and suspend/resume.
 * The transport, physical sensors, radio, and TV are not emulated by that flag. */
public final class Runtime39 extends Instrumentation {
  static final String PKG="com.kannova.app";
  static final String BOOKMARKS="[{\"name\":\"QA bookmark\",\"url\":\"https://example.com/\"}]";
  SharedPreferences prefs;
  int passes=0, failures=0, skips=0;
  @Override public void onCreate(Bundle args){super.onCreate(args); start();}
  private Class<?> cls(String s) throws Exception {return getTargetContext().getClassLoader().loadClass(PKG+"."+s);}
  private Field fld(Object o,String n) throws Exception {Field f=o.getClass().getDeclaredField(n);f.setAccessible(true);return f;}
  private Object read(Object o,String n) throws Exception {return fld(o,n).get(o);}
  private void bool(Object o,String n,boolean b)throws Exception{fld(o,n).setBoolean(o,b);}
  private Object call(Object o,String n,Class<?>[] t,Object... a) throws Exception{
    Class<?> c=o.getClass();Method m=null;while(c!=null&&m==null){try{m=c.getDeclaredMethod(n,t);}catch(NoSuchMethodException ignored){c=c.getSuperclass();}}
    if(m==null)throw new NoSuchMethodException(n);m.setAccessible(true);return m.invoke(o,a);
  }
  private Object call(Object o,String n)throws Exception{return call(o,n,new Class<?>[]{});}
  private Object stat(Class<?> c,String n,Class<?>[] t,Object... a)throws Exception{
    Method m=c.getDeclaredMethod(n,t);m.setAccessible(true);return m.invoke(null,a);
  }
  private Object make(Class<?> c,Class<?>[] t,Object... a)throws Exception{
    Constructor<?> ctor=c.getDeclaredConstructor(t);ctor.setAccessible(true);return ctor.newInstance(a);
  }
  private void status(String s){Bundle b=new Bundle();b.putString("stream",s+"\n");sendStatus(0,b);}
  private void check(boolean v,String text){if(!v)throw new AssertionError(text);passes++;status("PASS: "+text);}
  private void skip(String text){skips++;status("NOT TESTED: "+text);}
  private interface Step {void run()throws Exception;}
  private void phase(String name,Step s){try{s.run();}catch(Throwable t){failures++;status("FAIL ["+name+"]: "+android.util.Log.getStackTraceString(t));}}
  private void main(Step s)throws Exception{
    AtomicReference<Throwable> err=new AtomicReference<>();
    runOnMainSync(()->{try{s.run();}catch(Throwable t){err.set(t);}});
    if(err.get()!=null)throw new AssertionError(err.get());
  }
  private Activity launch(){return startActivitySync(new Intent(Intent.ACTION_MAIN).setComponent(new ComponentName(PKG,PKG+".MainActivity")).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));}
  private void ready(Activity a)throws Exception{for(int i=0;i<120&&Boolean.TRUE.equals(read(a,"launchInProgress"));i++)Thread.sleep(250);}
  private View locate(View v,String label){
    if(v==null)return null;
    if(label.contentEquals(v.getContentDescription()==null?"":v.getContentDescription()) ||
       (v instanceof TextView && label.contentEquals(((TextView)v).getText())))return v;
    if(v instanceof ViewGroup){ViewGroup g=(ViewGroup)v;for(int i=0;i<g.getChildCount();i++){View a=locate(g.getChildAt(i),label);if(a!=null)return a;}}
    return null;
  }
  private boolean click(View v){if(v==null)return false;View candidate=v;while(candidate!=null){if(candidate.isClickable())return candidate.performClick();ViewParent p=candidate.getParent();candidate=p instanceof View?(View)p:null;}return false;}
  private Object menu(Activity a)throws Exception{View edge=(View)read(a,"edge");check(edge.performClick(),"edge opens real Main Control");Object cc=read(a,"activeControls");check(cc!=null,"native Main Control created");return cc;}
  private View root(Object c)throws Exception{return(View)read(read(c,"panel"),"root");}
  private void closeApp(Activity a,boolean tv)throws Exception{
    main(()->{
      bool(a,"tv",tv);Object cc=menu(a);
      View footer=locate((View)read(cc,"outer"),"Close app");
      check(footer!=null&&footer.isFocusable()&&footer.isClickable(),"Close app tile focusable (TV branch="+tv+")");
      check(click(footer),"Close app receives click (TV branch="+tv+")");
      check(a.isFinishing(),"app enters finishing state (TV branch="+tv+")");
    });
    for(int i=0;i<100&&!a.isDestroyed();i++)Thread.sleep(250);
    check(a.isDestroyed(),"activity destroyed after Close app (TV branch="+tv+")");
    check(BOOKMARKS.equals(prefs.getString("favorites","")),"bookmark retained after exit");
  }
  private void motionMath()throws Exception{
    Class<?> math=cls("AirMotionMath");
    Object m=make(math,new Class<?>[]{});
    Class<?>[] types={long.class,float.class,float.class};
    check(!Boolean.TRUE.equals(call(m,"sample",types,1_000_000_000L,0f,0f)),"motion filter first sample anchors");
    int jitters=0;
    for(int i=1;i<=40;i++)if(Boolean.TRUE.equals(call(m,"sample",types,1_000_000_000L+i*20_000_000L,(i%2==0?.001f:-.001f),0f)))jitters++;
    check(jitters==0,"motion filter rejects 40 alternating tiny stationary samples");
    check(Boolean.TRUE.equals(call(m,"sample",types,1_820_000_000L,.04f,0f)),"motion filter accepts intentional yaw");
    check((Float)read(m,"dx")>0f,"intentional yaw contributes rightward movement");
    call(m,"reset");
    check(!Boolean.TRUE.equals(call(m,"sample",types,2_000_000_000L,.5f,0f)),"reset prevents stale movement");
    float[][] p={{0,0},{-.2f,-.2f},{.2f,-.2f},{.2f,.2f},{-.2f,.2f}};
    check(stat(math,"calibration",new Class<?>[]{float[][].class},(Object)p)!=null,"calibration accepts valid synthetic four-corner pose");
  }
  private void secureStore()throws Exception{
    Context ctx=getTargetContext();
    Class<?> vault=cls("AirVault"), ticket=cls("AirLinkProtocol$Ticket"), link=cls("AirLink");
    Object v=make(vault,new Class<?>[]{Context.class},ctx);
    byte[] pin=new byte[32],tok=new byte[32];
    Arrays.fill(pin,(byte)1);Arrays.fill(tok,(byte)2);
    Object t=make(ticket,new Class<?>[]{InetAddress.class,int.class,byte[].class,byte[].class},InetAddress.getByName("192.168.1.200"),41234,pin,tok);
    try {
      Object save=call(v,"savePhone",new Class<?>[]{ticket},t);
      check(!Boolean.FALSE.equals(save),"Android vault accepts synthetic trusted ticket");
      Object loaded=call(v,"loadPhone");
      check(loaded!=null,"Android vault decrypts trusted ticket");
      check(Arrays.equals(pin,(byte[])read(loaded,"pin"))&&Arrays.equals(tok,(byte[])read(loaded,"token"))&&((Integer)read(loaded,"port"))==41234,"decrypted address token and pin round trip");
      String raw=ctx.getSharedPreferences("kannova_air_private",0).getString("savedTv","");
      check(raw!=null&&java.util.Base64.getDecoder().decode(raw).length==98&&!raw.contains(java.util.Base64.getEncoder().encodeToString(tok)),"stored ticket is encrypted blob rather than raw token");
      check(Boolean.TRUE.equals(stat(link,"hasTrusted",new Class<?>[]{Context.class,boolean.class},ctx,false)),"app recognizes saved TV");
    } finally {
      stat(link,"forget",new Class<?>[]{Context.class,boolean.class},ctx,false);
    }
    check(!Boolean.TRUE.equals(stat(link,"hasTrusted",new Class<?>[]{Context.class,boolean.class},ctx,false)),"forget removes trusted TV");
    check(Boolean.FALSE.equals(call(v,"savePhone",new Class<?>[]{ticket},t)),"forgotten old vault cannot re-save stale ticket");
    Object l=make(link,new Class<?>[]{Context.class,cls("AirLinkProtocol$Listener")},ctx,null);
    byte[] fp=(byte[])read(call(l,"serverIdentity"),"pin");
    byte[] fp2=(byte[])read(call(l,"serverIdentity"),"pin");
    check(fp.length==32&&Arrays.equals(fp,fp2),"Android Keystore persistent TLS identity has stable 32-byte public-key fingerprint");
  }

  private void androidHost()throws Exception{
    Class<?> link=cls("AirLink"), listener=cls("AirLinkProtocol$Listener");
    Context ctx=getTargetContext();
    AtomicReference<String> uri=new AtomicReference<>(), closed=new AtomicReference<>();
    java.util.concurrent.CountDownLatch hostSignal=new java.util.concurrent.CountDownLatch(1), joinSignal=new java.util.concurrent.CountDownLatch(1);
    Object hostListener=java.lang.reflect.Proxy.newProxyInstance(listener.getClassLoader(),new Class<?>[]{listener},(proxy,m,args)->{
      if(m.getName().equals("onCode")){uri.set((String)args[0]);hostSignal.countDown();}
      if(m.getName().equals("onClosed")){closed.set((String)args[0]);hostSignal.countDown();}
      return null;
    });
    Object h=make(link,new Class<?>[]{Context.class,listener},ctx,hostListener), j=null;
    try{
      if(call(h,"localNetwork")==null){skip("Android listener bind because the guest has no eligible Wi-Fi/Ethernet interface");return;}
      call(h,"host");
      check(hostSignal.await(15,java.util.concurrent.TimeUnit.SECONDS),"Android host emits a pairing callback");
      check(uri.get()!=null&&closed.get()==null&&uri.get().startsWith("kannova://pair#"),"Android TLS listener binds and generates pairing URI");
      Object joinListener=java.lang.reflect.Proxy.newProxyInstance(listener.getClassLoader(),new Class<?>[]{listener},(proxy,m,args)->{
        if(m.getName().equals("onClosed"))joinSignal.countDown();
        return null;
      });
      j=make(link,new Class<?>[]{Context.class,listener},ctx,joinListener);
      call(j,"join",new Class<?>[]{String.class},uri.get());
      check(joinSignal.await(10,java.util.concurrent.TimeUnit.SECONDS),"production network guard rejects self-IP pairing");
    }finally{
      if(j!=null)call(j,"close");
      call(h,"close");uri.set(null);
    }
  }
  private Object phoneChooser(Activity a)throws Exception{
    Object[] out={null};main(()->{
      bool(a,"tv",false);Object cc=menu(a);
      View tile=locate((View)read(cc,"outer"),"Air Remote");
      check(tile!=null,"Air Remote tile in Main Control");
      check(click(tile),"Air Remote tile opens actual phone chooser");
      Object c=call(a,"airControl");out[0]=c;
      View r=root(c);
      check(locate(r,"Scan TV code")!=null,"phone chooser offers scan");
      check(locate(r,"Paste a pairing link")!=null,"phone chooser offers manual pairing link fallback");
    });return out[0];
  }
  private void remoteUI(Activity a,Object c)throws Exception{
    final String[] required={"Remote settings","Up","Down","Go back on TV","Main Control","Center","Type"};
    main(()->{
      // Explicitly synthetic connected state: UI/lifecycle only, not network pairing.
      Object motion=make(cls("AirMotion"),new Class<?>[]{Activity.class,cls("AirMotion$Listener")},a,c);
      fld(c,"motion").set(c,motion);
      call(c,"createLink"); // Construct a real link object without opening a socket.
      bool(c,"receiver",false);bool(c,"connected",true);
      call(read(c,"panel"),"remote");
      View r=root(c);
      for(String label:required)check(locate(r,label)!=null,"remote UI contains "+label);
      boolean available=Boolean.TRUE.equals(call(motion,"available"));
      if(!available)check(locate(r,"Touch only")!=null||locate(r,"Motion off")!=null,"no sensor has safe touch/motion-off fallback");
      else check(!Boolean.TRUE.equals(call(motion,"enabled")),"motion disabled on opening remote");
      check(locate(r,"Motion off")!=null||locate(r,"Touch only")!=null,"motion starts off");
    });
    Thread.sleep(1500);
    final boolean[] enabled={false};
    main(()->{
      Object motion=read(c,"motion");
      call(motion,"configure",new Class<?>[]{float.class,int.class,boolean.class},1f,5,true);
      if(Boolean.TRUE.equals(call(motion,"available"))){
        enabled[0]=Boolean.TRUE.equals(call(motion,"enable"));
        check(enabled[0],"emulated rotation-vector sensor explicitly enables motion");
      } else skip("motion sensor enable/idle timer because guest lacks sensor");
    });
    if(enabled[0]){
      boolean[] stopped={false};for(int i=0;i<60&&!stopped[0];i++){Thread.sleep(250);main(()->{stopped[0]=!Boolean.TRUE.equals(call(read(c,"motion"),"enabled"))&&!Boolean.TRUE.equals(read(c,"moving"));});}
      check(stopped[0],"stationary emulated sensor idle timer disables motion");
    }
    main(()->{
      View r=root(c);Rect bounds=new Rect();check(r.getGlobalVisibleRect(bounds),"remote panel rendered");
      for(String label:required){View v=locate(r,label);Rect b=new Rect();check(v!=null&&v.getGlobalVisibleRect(b)&&b.width()>=v.getWidth()-2&&b.height()>=v.getHeight()-2&&b.width()>0&&b.height()>0,"remote button visible without scrolling: "+label);}
      check(click(locate(r,"Remote settings")),"remote settings opens");
      call(read(c,"panel"),"remote");
      stat(cls("AirRemoteService"),"begin",new Class<?>[]{Context.class,cls("AirControl")},a,c);
    });
    Thread.sleep(1800);
    main(()->{
      check(Boolean.TRUE.equals(stat(cls("AirRemoteService"),"active",new Class<?>[]{cls("AirControl")},c)),"phone foreground service accepts synthetic remote owner");
      boolean notice=false;for(android.service.notification.StatusBarNotification n:getTargetContext().getSystemService(NotificationManager.class).getActiveNotifications())if(n.getId()==3903)notice=true;
      check(notice,"Android foreground-service notification is actually posted");
      call(c,"onPause");call(c,"onResume");
      check(!Boolean.TRUE.equals(read(c,"moving")),"suspend/resume keeps motion disabled");
      check(Boolean.TRUE.equals(read(c,"connected")),"short background callback retains synthetic session");
      call(c,"close");
      check(!Boolean.TRUE.equals(read(c,"connected")),"disconnect clears synthetic session");
      check(!Boolean.TRUE.equals(stat(cls("AirRemoteService"),"active",new Class<?>[]{cls("AirControl")},c)),"disconnect drops foreground service owner");
    });
  }
  @Override public void onStart(){Bundle out=new Bundle();try{
    prefs=getTargetContext().getSharedPreferences("kannova_settings",0);
    phase("upgrade retention",()->{
      PackageInfo info=getTargetContext().getPackageManager().getPackageInfo(PKG,0);
      check("3.9".equals(info.versionName),"installed app version 3.9");
      check(BOOKMARKS.equals(prefs.getString("favorites","")),"existing 3.8 QA bookmark survived install -r");
      check("https://example.com/".equals(prefs.getString("home","")),"existing 3.8 QA start page survived install -r");
    });
    phase("motion filter",()->motionMath());
    phase("keystore trust",()->secureStore());
    phase("real Android host",()->androidHost());
    prefs.edit().putBoolean("onboarded",true).putString("home","https://example.com/").putBoolean("restore",false).putString("favorites",BOOKMARKS).commit();
    Activity a=launch();check(a!=null,"updated production activity launches");ready(a);
    final Object[] c={null};phase("phone chooser",()->{c[0]=phoneChooser(a);});
    if(c[0]!=null)phase("synthetic connected UI",()->remoteUI(a,c[0]));
    if(c[0]==null)skip("remote UI because chooser was unavailable");
    phase("close and reopen",()->{main(()->call(call(a,"airControl"),"close"));closeApp(a,false);Activity b=launch();check(a!=b,"relaunch makes new activity");ready(b);closeApp(b,true);});
    skip("physical Sony TV/phone sensors, camera QR, real dual-device loopback, Wi-Fi/Bluetooth latency, Discord and YouTube network service behavior");
    out.putString("stream","SUMMARY: "+passes+" checks passed; "+failures+" phases failed; "+skips+" limitation notes\n");
    finish(failures==0?Activity.RESULT_OK:Activity.RESULT_CANCELED,out);
  }catch(Throwable t){out.putString("stream","FATAL: "+android.util.Log.getStackTraceString(t));finish(Activity.RESULT_CANCELED,out);}}
}
