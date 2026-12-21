package qa.kannova;
import android.view.*;
import android.widget.TextView;
import org.json.JSONObject;

// Disposable Android instrumentation. Only invokes the app's own labeled choice.
public class Primary extends AdScan {
    View named(View v,String label){
        if(v==null)return null;
        if((v instanceof TextView && label.contentEquals(((TextView)v).getText())) ||
           (v.getContentDescription()!=null && label.contentEquals(v.getContentDescription())))return v;
        if(v instanceof ViewGroup)for(int j=0;j<((ViewGroup)v).getChildCount();j++){
            View match=named(((ViewGroup)v).getChildAt(j),label);if(match!=null)return match;
        }
        return null;
    }
    boolean clickLocal(String label)throws Exception{
        Object panel=field(a,"activeControls");
        if(panel==null||!"upstream399".equals(field(panel,"kind")))return false;
        View parent=(View)field(panel,"content"),b=named(parent,label);
        while(b!=null&&b!=parent){
            if(b.isEnabled()&&b.isClickable())return b.performClick();
            if(!(b.getParent() instanceof View))return false;b=(View)b.getParent();
        }
        return false;
    }
    boolean config(int network,int cosmetic)throws Exception{
        JSONObject obj=new JSONObject().put("level",1);
        staticCall(managerType,"config",new Class<?>[]{webType,JSONObject.class,int.class},web,obj,1);
        return obj.getInt("level")==network && obj.getInt("cosmeticLevel")==cosmetic;
    }
    void activate(boolean selected)throws Exception{
        String lab=selected?"Use uBlock Origin for network lists":"Restore Kannova network filtering";
        require(uiWait(10000,()->clickLocal(lab)),"real local control "+lab);
        require(uiWait(10000,()->config(selected?0:1,0)),"effective app configuration reflects choice primary="+selected);
    }
    @Override void testUbo()throws Exception {
        if(!android.os.Build.HARDWARE.startsWith("ranchu"))throw new AssertionError("guest only");
        setLevel(1);
        openManager();require(uiWait(12000,()->addon(0)==null&&config(1,1)),"local fallback without extension");
        setLevel(0);
        witness("A0",true);
        install(0);
        try{
            closeControlsAndFocus();
            Thread.sleep(45000);
            require(awaitActualFiltering(),"actual uBO filtering warm-up");
            setLevel(1);
            openManager();
            require(uiWait(9000,()->config(1,0)),"default network guard remains and duplicate cosmetics are off");
            activate(true);activate(false);activate(true);
            witness("B",false);
            try(java.io.BufferedReader r=new java.io.BufferedReader(new java.io.InputStreamReader(getContext().getAssets().open("observe.js")))){
              StringBuilder s=new StringBuilder();String line;while((line=r.readLine())!=null)s.append(line).append("\n");script=s.toString();
            }
            visit("GoGoAnime","https://gogoanime.by/");
            visit("123Videos","https://123videos.net/");
            // Leave the public webview before interacting with any local controls.
            witness("RECOVER",false);
        }finally{
            uninstall(0);
            require(uiWait(8000,()->config(1,1)),"native list fallback after removal with preference still selected");
            setLevel(0);
            witness("A1",true);
        }
    }
}
