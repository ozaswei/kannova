package qa.kannova;
import android.app.*;
import android.content.*;
import android.os.*;
import android.view.*;
import android.widget.*;
import java.lang.reflect.*;

/** QA-only Android instrumentation. Run exclusively in a disposable emulator.
 * Delivers the same messages as a paired phone, after the transport layer. */
public final class AirInputSmoke extends Instrumentation {
    static final String PKG="com.kannova.app";
    Activity a; Method receive;
    interface Step { void perform() throws Exception; }
    void ui(Step action) throws Exception {
        Throwable[] error=new Throwable[1];
        runOnMainSync(()->{try {action.perform();} catch(Throwable t){error[0]=t;}});
        if(error[0]!=null) throw new AssertionError(error[0]);
    }
    Field field(Object o,String name) throws Exception {
        Field f=o.getClass().getDeclaredField(name);f.setAccessible(true);return f;
    }
    Object get(Object o,String name) throws Exception {return field(o,name).get(o);}
    void pass(boolean condition,String message){
        if(!condition) throw new AssertionError(message);
        Bundle out=new Bundle();out.putString("stream","PASS "+message+"\n");sendStatus(0,out);
    }
    void trace(String label)throws Exception{
        Object c=controls();
        Dialog d=c==null?null:(Dialog)get(c,"dialog");
        Bundle info=new Bundle();
        info.putString("stream","TRACE "+label+" mode="+get(a,"mode")+" inMenu="+get(a,"inMenu")
            +" activityFocus="+a.hasWindowFocus()+" activeDialog="+(d!=null)
            +" dialogShowing="+(d!=null && d.isShowing())+" dialogFocus="+(d!=null && d.getWindow().getDecorView().hasWindowFocus())
            +" finishing="+a.isFinishing()+" destroyed="+a.isDestroyed()+" pip="+a.isInPictureInPictureMode()+" private="+get(a,"privateSession")+"\n");
        sendStatus(0,info);
    }
    Object controls() throws Exception {return get(a,"activeControls");}
    Object receiver() throws Exception {return get(a,"airInput");}
    void send(String op)throws Exception{receive.invoke(a,"{\"op\":\""+op+"\"}");}
    void key(int k)throws Exception{receive.invoke(a,"{\"op\":\"key\",\"code\":"+k+"}");}
    boolean ready(boolean menu) throws Exception {
        for(int i=0;i<100;i++){
            boolean[] ok={false};
            ui(()->{
                if((Boolean)get(a,"launchInProgress"))return;
                Object c=controls();
                if(menu && c!=null) {
                    Dialog dialog=(Dialog)get(c,"dialog");
                    ok[0]=dialog.isShowing() && dialog.getWindow().getDecorView().hasWindowFocus()
                        && dialog.getWindow().getDecorView().getWidth()>0;
                }else if(!menu && c==null) ok[0]=a.hasWindowFocus() && !(Boolean)get(a,"inMenu");
            });
            if(ok[0]) return true;
            Thread.sleep(180);
        }
        ui(()->trace("ready timeout"));
        return false;
    }
    View find(View v,String desc){
        if(desc.equals(String.valueOf(v.getContentDescription()))) return v;
        if(v instanceof ViewGroup) {
            ViewGroup g=(ViewGroup)v;
            for(int i=0;i<g.getChildCount();i++) {
                View found=find(g.getChildAt(i),desc); if(found!=null) return found;
            }
        }
        return null;
    }
    @Override public void onCreate(Bundle args){super.onCreate(args);start();}
    @Override public void onStart(){
        Bundle done=new Bundle();
        try {
            getTargetContext().getSharedPreferences("kannova_settings",0).edit()
                .putBoolean("onboarded",true).putString("home","https://example.com/")
                .putBoolean("restore",false).putInt("cursorMode",0).commit();
            a=startActivitySync(new Intent(Intent.ACTION_MAIN).setComponent(new ComponentName(PKG,PKG+".MainActivity")).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
            receive=a.getClass().getDeclaredMethod("airCommand",String.class);
            receive.setAccessible(true);
            pass(ready(false),"Activity ready");
            ui(()->{
                field(a,"tv").setBoolean(a,true);
                send("menu");
            });
            pass(ready(true),"Air menu opens Main Control");
            ui(()->{
                Object cc=controls();
                Dialog d=(Dialog)get(cc,"dialog");
                View decor=d.getWindow().getDecorView();
                send("center");
                pass(get(receiver(),"host")==decor && (Boolean)get(receiver(),"visible"),"pointer attached to active native dialog");
                send("down");
                pass(get(receiver(),"drag")==decor,"drag routed to dialog");
                send("hide");
                pass(get(receiver(),"host")==null && get(receiver(),"drag")==null && !(Boolean)get(receiver(),"visible"),"hide removes overlay and cancels drag");
                pass(((Integer)get(a,"mode"))==0,"idle leaves selected cursor mode unchanged");
                key(KeyEvent.KEYCODE_DPAD_DOWN);
                pass(d.getCurrentFocus()!=null,"remote arrow focuses control");
                pass(find(decor,"Close app")!=null,"Close app tile retained");
                ScrollView sc=(ScrollView)get(cc,"scroll");sc.scrollTo(0,0);
                receive.invoke(a,"{\"op\":\"scroll\",\"amount\":0.12}");
            });
            Thread.sleep(550);
            ui(()->{
                ScrollView sc=(ScrollView)get(controls(),"scroll");
                if(sc.getChildAt(0).getHeight()>sc.getHeight())
                    pass(sc.getScrollY()>0,"remote scroll moves overflowing content");
                Dialog d=(Dialog)get(controls(),"dialog");
                View decor=d.getWindow().getDecorView(),close=find(decor,"Close Main Control");
                pass(close!=null,"header close icon reachable");
                int[] xy=new int[2];close.getLocationInWindow(xy);
                float dx=(xy[0]+close.getWidth()/2f)/decor.getWidth()-.5f;
                float dy=(xy[1]+close.getHeight()/2f)/decor.getHeight()-.5f;
                send("center");
                receive.invoke(a,"{\"op\":\"move\",\"x\":"+dx+",\"y\":"+dy+"}");
                send("click");
            });
            pass(ready(false),"relative movement and click dismiss dialog via X");
            ui(()->{field(a,"mode").setInt(a,2);trace("before menu");send("menu");trace("after menu");});
            boolean opened=ready(true);
            if (!opened) {
                boolean[] replay={false};
                ui(()->{
                    if (controls()==null && !(Boolean)get(a,"inMenu") && a.hasWindowFocus()){
                        trace("RETRY before menu");
                        replay[0]=true;
                        send("menu");
                        trace("RETRY after menu");
                    }
                });
                if(replay[0]) pass(ready(true),"menu opens after retry");
            }
            pass(opened,"menu opens in Focus mode without pointer on the first try");
            ui(()->{key(KeyEvent.KEYCODE_BACK);});
            pass(ready(false),"remote Back dismisses Main Control");
            ui(()->{
                send("hide");
                pass(((Integer)get(a,"mode"))==2,"Focus preference retained across hide and Back");
                a.finish();
            });
            done.putString("stream","PASS AirInput native dialog checks\n");
            finish(Activity.RESULT_OK,done);
        } catch(Throwable t) {
            done.putString("stream","FAIL "+android.util.Log.getStackTraceString(t));
            finish(Activity.RESULT_CANCELED,done);
        }
    }
}
