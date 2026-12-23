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
        for(int i=0;i<240;i++){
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
        if(v instanceof TextView && desc.contentEquals(((TextView)v).getText()))return v;
        if(v instanceof ViewGroup) {
            ViewGroup g=(ViewGroup)v;
            for(int i=0;i<g.getChildCount();i++) {
                View found=find(g.getChildAt(i),desc); if(found!=null) return found;
            }
        }
        return null;
    }
    Object call(Object target,String name)throws Exception{
        Method m=target.getClass().getDeclaredMethod(name);m.setAccessible(true);return m.invoke(target);
    }
    Dialog focused()throws Exception{
        Class<?> registry=Class.forName(PKG+".LegacyDialogs");
        Method get=registry.getDeclaredMethod("focused",a.getClass());get.setAccessible(true);
        return (Dialog)get.invoke(null,a);
    }
    void extraChecks()throws Exception{
        Object[] saved=new Object[3];
        ui(()->{
            Object air=get(a,"air");saved[0]=air;
            if(air==null){
                Constructor<?> init=Class.forName(PKG+".AirControl").getDeclaredConstructor(a.getClass());
                init.setAccessible(true);air=init.newInstance(a);field(a,"air").set(a,air);
            }
            saved[1]=get(air,"connected");saved[2]=get(air,"receiver");
            field(air,"receiver").setBoolean(air,true);field(air,"connected").setBoolean(air,true);
            field(air,"phone").set(air,"Test phone");
            call(get(air,"panel"),"status");
        });
        Thread.sleep(1200);
        ui(()->{
            Dialog panel=focused();pass(panel!=null,"connected TV Air Remote panel registered");
            send("center");View root=panel.getWindow().getDecorView();
            pass(get(receiver(),"host")==root,"cursor attached to TV Air Remote panel");
            pass(find(root,"TV audio output")!=null,"system audio controls reachable");
            Object air=get(a,"air");panel.dismiss();
            field(air,"connected").set(air,saved[1]);field(air,"receiver").set(air,saved[2]);field(a,"air").set(a,saved[0]);
        });
        pass(ready(false),"Air Remote panel releases focus");
        ui(()->send("menu"));pass(ready(true),"reopen controls");
        ui(()->{
            Class<?> type=controls().getClass();
            Constructor<?> init=type.getDeclaredConstructor(a.getClass());init.setAccessible(true);
            call(init.newInstance(a),"appearance");
        });
        Thread.sleep(1250);
        ui(()->{
            View root=((Dialog)get(controls(),"dialog")).getWindow().getDecorView();
            View picker=find(root,"Theme rendering strategy, Automatic (adaptive)");
            if(picker==null)picker=find(root,"Automatic (adaptive)   ▾");
            pass(picker!=null,"theme strategy visible");picker.performClick();
        });
        Thread.sleep(900);
        ui(()->{
            Dialog dialog=focused();pass(dialog!=null,"theme strategy registered");
            send("center");
            pass(get(receiver(),"host")==dialog.getWindow().getDecorView(),"theme strategy receives phone cursor");
            dialog.dismiss();
        });
        Thread.sleep(450);
        ui(()->{
            View root=((Dialog)get(controls(),"dialog")).getWindow().getDecorView();
            View button=find(root,"Theme for this site");
            pass(button!=null,"site theme entry");while(!button.isClickable())button=(View)button.getParent();
            button.performClick();
        });
        Thread.sleep(900);
        ui(()->{
            Dialog picker=focused();pass(picker!=null,"site theme picker registered");
            send("center");pass(get(receiver(),"host")==picker.getWindow().getDecorView(),"site picker receives phone cursor");
            picker.dismiss();
        });
    }
    @Override public void onCreate(Bundle args){super.onCreate(args);start();}
    @Override public void onStart(){
        Bundle done=new Bundle();
        try {
            org.json.JSONArray pins=new org.json.JSONArray();
            for(int i=1;i<=8;i++)
                pins.put(new org.json.JSONObject().put("url","https://test"+i+".example/").put("name","Pin"+i));
            getTargetContext().getSharedPreferences("kannova_settings",0).edit()
                .putBoolean("onboarded",true).putString("home","https://example.com/")
                .putString("favorites",pins.toString()).putBoolean("restore",false).putInt("cursorMode",0).commit();
            a=startActivitySync(new Intent(Intent.ACTION_MAIN).setComponent(new ComponentName(getTargetContext(),PKG+".MainActivity")).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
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
                pass(find(decor,"Top 6 bookmarks")!=null,"bookmark heading");
                View all=find(decor,"View all & manage");
                pass(all!=null && all.isClickable() && all.isFocusable() && all.getWidth()>0,"visible bookmark manager");
                for(int pin=1;pin<=6;pin++)
                    pass(find(decor,"Pin"+pin)!=null,"bookmark "+pin);
                pass(find(decor,"Pin7")==null && find(decor,"Pin8")==null,"six bookmark cap");
                if((Integer)get(cc,"columns")>=4){
                    int[] first=new int[2], last=new int[2];
                    find(decor,"Pin1").getLocationOnScreen(first);
                    find(decor,"Pin6").getLocationOnScreen(last);
                    pass(first[1]==last[1] && first[0]!=last[0],"six bookmarks in one TV row");
                }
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
            });
            extraChecks();
            ui(()->{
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
