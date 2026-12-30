package dev.kannova.themeprobe;

import android.app.*;
import android.content.*;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.os.Bundle;
import android.view.*;
import android.widget.*;
import com.google.zxing.*;
import com.google.zxing.common.HybridBinarizer;
import com.google.zxing.qrcode.QRCodeReader;
import java.lang.reflect.*;

/** Install only with the disposable emulator test identity. Never log QR contents. */
public final class Roles419 extends Instrumentation {
    private Activity screen;
    private Object control, panel;
    private int checks;
    private Bitmap image;
    private String ticket;
    private static Field field(Object target, String name) throws Exception {
        Field f = target.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f;
    }
    private static Object get(Object target, String name) throws Exception {
        return field(target,name).get(target);
    }
    private static Object call(Object target, String name) throws Exception {
        Method m = target.getClass().getDeclaredMethod(name);
        m.setAccessible(true);
        return m.invoke(target);
    }
    private void require(boolean ok, String reason) {
        if (!ok) throw new AssertionError(reason);
        checks++;
    }
    private interface Step { void run() throws Exception; }
    private void ui(Step step) throws Exception {
        Throwable[] error = {null};
        runOnMainSync(() -> {try {step.run();} catch (Throwable e) {error[0]=e;}});
        if (error[0]!=null) throw new Exception(error[0]);
    }
    private static View find(View v, String name) {
        if (v==null) return null;
        if (name.equals(v.getContentDescription()) ||
                (v instanceof TextView && name.contentEquals(((TextView)v).getText()))) return v;
        if (v instanceof ViewGroup) {
            ViewGroup group=(ViewGroup)v;
            for (int i=0;i<group.getChildCount();i++) {
                View match=find(group.getChildAt(i),name);
                if (match!=null) return match;
            }
        }
        return null;
    }
    private View node(String name) throws Exception { return find((View)get(panel,"root"),name); }
    private void click(String name) throws Exception {
        View v=node(name);
        require(v!=null && v.isEnabled() && v.performClick(),"Cannot select "+name);
    }
    private void code(boolean tv) throws Exception {
        image=null;
        for(int i=0;i<160 && image==null;i++){
            Thread.sleep(250);
            ui(()->{
                ImageView v=(ImageView)node("One-time pairing code");
                if (v!=null) image=((BitmapDrawable)v.getDrawable()).getBitmap();
                if (node("New code")!=null) throw new AssertionError("Receiver could not open a LAN session");
            });
        }
        require(image!=null,"No QR image");
        int w=image.getWidth(), h=image.getHeight();
        int[] pixels=new int[w*h];image.getPixels(pixels,0,w,0,0,w,h);
        String decoded=new QRCodeReader().decode(new BinaryBitmap(new HybridBinarizer(
                new RGBLuminanceSource(w,h,pixels)))).getText();
        ui(()->{
            ticket=(String)get(control,"ticket419");
            require(decoded.equals(ticket) && decoded.startsWith("kannova-edition://pair#"),"QR payload mismatch");
            require(node("Receiver")!=null && (boolean)get(control,"receiver"),"receiver label");
            require(node("Use as remote")==null && node("Use as Bluetooth mouse")==null,"controller path exposed");
            require((node("Change role")==null)==tv,"role change visibility");
            require(node(ticket)==null,"link was exposed");
            click("Show pairing link");
            require(node(ticket)!=null,"link missing");
            click("Hide pairing link");
            require(node(ticket)==null,"link still visible");
        });
    }
    private void runChecks() throws Exception {
        ui(()->{
            field(screen,"tv").setBoolean(screen,false);
            call(screen,"openAirControl");
            control=get(screen,"air"); panel=get(control,"panel");
            require(node("Use as remote")!=null && node("Receive control")!=null,"mobile roles");
            require(get(control,"link")==null,"unexpected network work");
            click("Use as remote");
            require(node("Scan pairing code")!=null && node("Paste a pairing link")!=null,"remote options");
            require(node("One-time pairing code")==null,"remote hosting");
            click("Paste a pairing link");
            require(node("Pair by link")!=null,"paste page");
            call(control,"choose");
            click("Receive control");
        });
        code(false);
        ui(()->{
            click("Change role");
            require(get(control,"link")==null && get(control,"ticket419")==null,"stale receiver");
            click("Use as remote");
            require(!(boolean)get(control,"receiver"),"wrong role");
            call(control,"close");
            field(screen,"tv").setBoolean(screen,true);
            call(screen,"openAirControl");
            require((boolean)get(control,"receiver"),"TV direct receiver");
        });
        code(true);
        ui(()->{
            require(!(boolean)call(control,"canControl419"),"TV outbound guard");
            call(panel,"controller419");
            require(node("Scan pairing code")==null,"TV opened scan");
            call(control,"choose");
            require(!(boolean)call(panel,"visible"),"TV back exposed menu");
            Method join=control.getClass().getDeclaredMethod("join",String.class);
            join.setAccessible(true); join.invoke(control,ticket);
            require(!(boolean)call(panel,"visible") && get(control,"link")==null,"TV pairing URI");
            call(screen,"openAirHid");
            require(get(screen,"hid")==null,"TV Bluetooth mouse");
            field(screen,"tv").setBoolean(screen,false);
            field(screen,"privateSession").setBoolean(screen,true);
            call(screen,"openAirControl");
            require(!(boolean)call(panel,"visible"),"private pairing");
            field(screen,"privateSession").setBoolean(screen,false);
        });
    }
    @Override public void onCreate(Bundle options) { super.onCreate(options);start(); }
    @Override public void onStart() {
        Bundle out=new Bundle();
        try {
            Context c=getTargetContext();
            c.getSharedPreferences("kannova_settings",0).edit().putBoolean("onboarded",true)
              .putBoolean("bookmarkHome418",true).putBoolean("restore",false).commit();
            screen=startActivitySync(new Intent(Intent.ACTION_MAIN).setClassName(c,"com.kannova.app.MainActivity")
              .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
            for (int i=0;i<240 && get(screen,"activeControls")==null;i++) Thread.sleep(125);
            runChecks();
        } catch(Throwable failure){out.putString("error",android.util.Log.getStackTraceString(failure));}
        out.putInt("passed",checks);
        finish(out.containsKey("error")?1:Activity.RESULT_OK,out);
    }
}
