package qa.kannova;
import android.os.Bundle;
import android.os.SystemClock;
import android.webkit.ValueCallback;
import java.io.*;
import java.net.URI;
import java.util.concurrent.atomic.AtomicReference;
public class AdScan extends Upstream400Smoke {
 String filter="";boolean useUBO, pauseInstall;
 String script;
 @Override public void onCreate(Bundle b){
    filter=b.getString("scan","");useUBO="yes".equals(b.getString("genuine","no"));
    pauseInstall="yes".equals(b.getString("pauseInstall","no"));
    super.onCreate(b);
 }
 String host(String s){try{String name=new URI(s).getHost();return name==null?"":name;}catch(Exception e){return "";}}
 String pagehost()throws Exception{return host(String.valueOf(field(web,"url")));}
 String probe()throws Exception {
    AtomicReference<String> result=new AtomicReference<>();
    ValueCallback<String> cb=(v)->result.set(v==null?"null":v);
    ui(()->call(web,"evaluateJavascript",new Class<?>[]{String.class,ValueCallback.class},script,cb));
    for(int j=0;j<24&&result.get()==null;j++)Thread.sleep(180);
    String v=result.get();
    if(v==null)return "NA";
    v=v.replace("\"","");
    return v.length()<170&&v.matches("[-A-Za-z0-9.|:]+")?v:"unknown";
 }
 int pop()throws Exception{return (Integer)field(field(web,"nav39a"),"blockedPopup");}
 void visit(String label,String dest)throws Exception{
    String[] prior={""};int[] prev={0};
    ui(()->{prior[0]=pagehost();prev[0]=pop();});
    out("BEGIN "+label+" "+System.currentTimeMillis());
    long start=SystemClock.elapsedRealtime();
    ui(()->call(a,"open",new Class<?>[]{String.class},dest));
    Thread.sleep(11500);
    String observation="NA";
    long deadline=start+53000;
    int attempts=0;
    while(SystemClock.elapsedRealtime()<deadline){
       attempts++;
       observation=probe();
       String[] fields=observation.split("\\|");
       if(fields.length>=13 && !fields[0].equals(prior[0]) && !"0".equals(fields[2]))break;
       if(SystemClock.elapsedRealtime()+1700>=deadline)break;Thread.sleep(1700);
    }
    final String[] observed=observation.split("\\|");
    if(observed.length>=13 && observed[0].equals(prior[0]))observation="NA";
    out("PROBES "+label+" "+attempts);
    // Never write actual page text. Confirm that a non-stale title arrived separately.
    ui(()->{
       String title=String.valueOf(field(web,"title")).toLowerCase(java.util.Locale.ROOT);
       String key=label.toLowerCase(java.util.Locale.ROOT).replace("fmovies3","fmovies");
       out("TITLE_MATCH "+label+" "+(!prior[0].equals(pagehost()) && title.replace(" ","").contains(key)));
    });
    final String stats=observation;
    ui(()->{
        Object g=field(web,"nav39a");
        String title=String.valueOf(field(web,"title"));
        String restricted=title.matches("(?i).*(forbidden|site unavailable|cloudflare|access denied|just a moment|attention required|bad gateway|captcha|too many requests|not found).*")?"blocked":"unknown";
        String hn=pagehost();if(hn==null||hn.length()>100)hn="-";
        out("SITE "+label+" host="+hn+" ready="+field(a,"pageReady")+" loading="+field(web,"loading")+" error="+field(g,"errorCode")+" prompt="+(field(g,"pendingUrl")!=null)+" closed="+(pop()-prev[0])+" title="+restricted+" ubo="+call(manager,"ready",new Class<?>[]{int.class},0)+" ms="+(SystemClock.elapsedRealtime()-start)+" obs="+stats);
    });
 }
 private boolean awaitActualFiltering()throws Exception {
        // Per genuine pinned uBO release src/js/start.js first install
        // intentionally unsuspends early. Use a NEW owned URL on each probe,
        // real JS result and fresh server log. probes are never the strict B.
        closeControlsAndFocus();long deadline=SystemClock.elapsedRealtime()+240000;
        for(int i=1;i<=12&&SystemClock.elapsedRealtime()<deadline;i++){
            String phase=nonce+"-WARMUP"+i,uri=base+phase+"/page.html";
            ui(()->call(a,"open",new Class<?>[]{String.class},uri));
            long remain=Math.min(30000,Math.max(1,deadline-SystemClock.elapsedRealtime()));
            boolean completed=uiWait(remain,()->uri.equals(field(web,"url"))&&String.valueOf(field(web,"title")).matches("KannovaWitness "+phase+" N[01] A[01]"));
            if(completed){final String[] observed={""};ui(()->observed[0]=String.valueOf(field(web,"title")));
                out("READINESS owned warm-up (not B): "+observed[0]);
                if(("KannovaWitness "+phase+" N1 A0").equals(observed[0]))return true;
            }else out("READINESS owned warm-up did not render: "+phase);
            long pause=Math.min(8000,Math.max(0,deadline-SystemClock.elapsedRealtime()));
            if(pause>0)Thread.sleep(pause);
        }
        return false;
    }
 @Override void testUbo()throws Exception{
    if(!android.os.Build.HARDWARE.startsWith("ranchu"))throw new AssertionError("guest only");
    ui(()->out("Default protection level "+field(a,"level")));
    try(BufferedReader r=new BufferedReader(new InputStreamReader(getContext().getAssets().open("observe.js")))){
      StringBuilder s=new StringBuilder();String line;while((line=r.readLine())!=null)s.append(line).append("\n");script=s.toString();}
    if(useUBO){
      boolean[] has={false};ui(()->has[0]=addon(0)!=null);
      if(!has[0])install(0);
      closeControlsAndFocus();
      out("List warmup "+awaitActualFiltering());
      try{witness("B",false);}catch(AssertionError err){out("FILTER MISMATCH "+err);}
      if(pauseInstall){out("INSTALL_PAUSE");Thread.sleep(12000);}
    }else{ui(()->require(addon(0)==null,"no optional uBO in default test"));}
    try(BufferedReader r=new BufferedReader(new InputStreamReader(getContext().getAssets().open("sites.tsv")))){
      String s;while((s=r.readLine())!=null){
        String[] pair=s.split("\\t");
        if(!filter.isEmpty()&&!java.util.Arrays.asList(filter.split(",")).contains(pair[0]))continue;
        visit(pair[0],pair[1]);
      }
    }
 }
}
