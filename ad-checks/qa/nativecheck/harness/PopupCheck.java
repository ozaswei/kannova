package qa.kannova;
import android.view.MotionEvent;
import android.view.InputDevice;
import android.os.SystemClock;
import android.view.View;
public class PopupCheck extends AdScan {
  static final String URL="https://127.0.0.1:18449/page";
  void loadPage()throws Exception{
    closeControlsAndFocus();
    ui(()->call(a,"open",new Class<?>[]{String.class},URL));
    require(uiWait(65000,()->URL.equals(field(web,"url"))&&"Kannova popup check".equals(field(web,"title"))&&Boolean.TRUE.equals(field(a,"pageReady"))&&a.hasWindowFocus()),"owned popup fixture rendered, Kannova foreground");
    Thread.sleep(2000);
  }
  void clickPage()throws Exception{
    int[] xy=new int[2];
    ui(()->{
        if(!a.hasWindowFocus() || !URL.equals(field(web,"url")) || !"Kannova popup check".equals(field(web,"title"))) throw new AssertionError("owned page lost focus");
        View v=a.getWindow().getDecorView();v.getLocationOnScreen(xy);
        xy[0]+=v.getWidth()/2;xy[1]+=v.getHeight()/2;
    });
    long t=SystemClock.uptimeMillis();
    for(int action:new int[]{0,1}){
        MotionEvent ev=MotionEvent.obtain(t,SystemClock.uptimeMillis(),action,xy[0],xy[1],0);
        ev.setSource(InputDevice.SOURCE_TOUCHSCREEN);
        try{require(getUiAutomation().injectInputEvent(ev,true),"local touch "+action);}finally{ev.recycle();}
    }
  }
  @Override void testUbo()throws Exception{
    try{testWindows();}
    finally{
      ui(()->{
        java.lang.reflect.Field level=a.getClass().getDeclaredField("level");
        level.setAccessible(true);level.setInt(a,1);call(web,"config");
      });
      closeControlsAndFocus();filter="123Videos,GoGoAnime";useUBO=false;
      super.testUbo();
    }
  }
  void testWindows()throws Exception{
    if(!android.os.Build.HARDWARE.startsWith("ranchu"))throw new AssertionError("guest only");
    ui(()->require(addon(0)==null,"independent mode"));
    loadPage();
    clickPage();
    require(uiWait(12000,()->"https://example.com/fixture".equals(field(field(web,"nav39a"),"pendingUrl"))),"Balanced asks for an unknown deliberate external window on the controlled site");
    ui(()->call(field(web,"nav39a"),"rejectPrompt",new Class<?>[]{boolean.class},true));
    // Clear transient decline state, so it cannot silently produce a false pass.
    ui(()->{
        Object guard=field(web,"nav39a");
        Object policy=field(guard,"policy");
        ((java.util.Map)field(policy,"declined")).clear();
        ((java.util.Map)field(policy,"cooldowns")).clear();
        java.lang.reflect.Field level=a.getClass().getDeclaredField("level");level.setAccessible(true);level.setInt(a,3);call(web,"config");
    });
    loadPage();
    int[] previous={0};ui(()->previous[0]=pop());
    clickPage();
    require(uiWait(12000,()->pop()>previous[0]),"Maximum denied clicked new window in native Gecko navigation delegate");
    ui(()->require(URL.equals(field(web,"url"))&&field(field(web,"nav39a"),"pendingUrl")==null,"no app prompt or page replacement"));
  }
}
