package dev.kannova.themeprobe;
import android.app.*;
import android.os.*;
import android.graphics.Color;
import android.content.*;
import android.widget.*;
import java.lang.reflect.*;
public final class ThemeProbe extends Instrumentation {
 private Activity current;
 private final Bundle report=new Bundle();
 private int n;
 @Override public void onCreate(Bundle args){ super.onCreate(args); start(); }
 static Object field(Object o,String name)throws Exception{
  Field f=o.getClass().getDeclaredField(name); f.setAccessible(true); return f.get(o);
 }
 static Object call(Object o,String name,int... arg)throws Exception{
  Method m=o.getClass().getDeclaredMethod(name,arg.length==0?new Class<?>[0]:new Class<?>[]{int.class});
  m.setAccessible(true);return m.invoke(o,arg.length==0?new Object[0]:new Object[]{arg[0]});
 }
 private void check(boolean ok,String label){
  if(!ok)throw new AssertionError(label); n++;
 }
 private void validate()throws Exception{
  Object a=current;
  ClassLoader cl=current.getClassLoader();
  Class<?> c=cl.loadClass("com.kannova.app.ControlCenter");
  Constructor<?> create=c.getDeclaredConstructor(a.getClass()); create.setAccessible(true);
  Field colors=cl.loadClass("com.kannova.app.Palettes").getDeclaredField("COLORS");colors.setAccessible(true);
  String[][] p=(String[][])colors.get(null);
  SharedPreferences prefs=(SharedPreferences)field(a,"prefs");
  int old=prefs.getInt("theme",4),legacy=prefs.getInt("uiTheme",5);
  int[] choices={1,2,3,5,6,7,8,4,0};
  for(int index:choices){
   call(a,"chooseDefaultTheme",index);
   check(prefs.getInt("theme",-1)==index,"website choice");
   check(prefs.getInt("uiTheme",-1)==index,"menu preference");
   int ui=(Integer)field(a,"uiTheme");
   check(index==0?(ui==1||ui==5):index==ui,"menu choice");
   Object panel=create.newInstance(a);
   String[] names={"bg","panel","fg","accent"};
   for(int k=0;k<4;k++)check((Integer)field(panel,names[k])==Color.parseColor(p[ui][k]),names[k]);
   check(((TextView)field(a,"edge")).getCurrentTextColor()==Color.parseColor(p[ui][2]),"bubble");
   if(index==1||index==6||index==8){
    call(panel,"main");
    check(((TextView)field(panel,"address")).getCurrentTextColor()==Color.parseColor(p[ui][2]),"address");
    check(((Dialog)field(panel,"dialog")).isShowing(),"main visible");
    call(panel,"closeAll");
   }
   android.util.Log.i("ThemeProbe","verified palette "+index);
  }
  call(a,"chooseDefaultTheme",old);
  call(a,"syncInterfaceTheme",legacy);
 }
 @Override public void onStart(){
  try{
   Intent i=new Intent(Intent.ACTION_MAIN).setClassName(getTargetContext(),"com.kannova.app.MainActivity").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
   current=startActivitySync(i);
   runOnMainSync(new Runnable(){public void run(){try{validate();}catch(Throwable e){report.putString("error",android.util.Log.getStackTraceString(e));}}});
  }catch(Throwable e){report.putString("error",android.util.Log.getStackTraceString(e));}
  report.putInt("passed",n); finish(report.containsKey("error")?1:Activity.RESULT_OK,report);
 }
}
