package qa.kannova;
import android.app.Instrumentation;
import android.os.Bundle;
import android.content.Context;
import android.net.ConnectivityManager;
import android.net.Network;
import java.net.InetAddress;
import java.lang.reflect.Method;
public final class Probe413 extends Instrumentation {
    @Override public void onCreate(Bundle args){super.onCreate(args);start();}
    StringBuilder log=new StringBuilder();
    void check(boolean ok,String msg) {
        log.append(ok?"PASS ":"FAIL ").append(msg).append("\n");
        if(!ok)throw new AssertionError(msg);
    }
    @Override public void onStart() {
        int status=1;
        try {
            Context c=getTargetContext();
            check(c.getPackageManager().getPackageInfo(c.getPackageName(),0).versionCode==413,"Installed package is 413");
            check(android.os.Build.VERSION.SDK_INT==28,"Native Android API 28");
            Class<?> cls=Class.forName("com.kannova.app.SecureRetryAndroid410",true,c.getClassLoader());
            ConnectivityManager cm=c.getSystemService(ConnectivityManager.class);
            Method resolve=cls.getDeclaredMethod("legacyResolve",Network.class,String.class);
            Method probe=cls.getDeclaredMethod("probe",Context.class,String.class);
            resolve.setAccessible(true);probe.setAccessible(true);
            check((int)probe.invoke(null,c,"http://localhost/")==4,"Plain HTTP rejected");
            Network n=cm.getActiveNetwork();
            check(n!=null && cm.getDefaultProxy()==null,"Default active network with no proxy");
            InetAddress[] loopback=(InetAddress[])resolve.invoke(null,n,"localhost");
            check(loopback!=null && loopback.length>0 && loopback[0].isLoopbackAddress(),"API 28 resolves hostname on actual network");
            InetAddress[] again=(InetAddress[])resolve.invoke(null,n,"localhost");
            check(again!=null && again.length>0,"Next resolution allowed");
            int res=(int)probe.invoke(null,c,"https://localhost:18443/");
            log.append("Android result: ").append(res).append("\n");
            check(res==2,"Untrusted lab CA rejected via real hostname TLS comparison");
            check((int)probe.invoke(null,c,"https://localhost:18444/")==2,"Wrong server identity rejected");
            check((int)probe.invoke(null,c,"https://localhost:18449/")==4,"Closed port reports unavailable");
            status=-1;
        }catch(Throwable e){log.append(e.toString());}
        Bundle b=new Bundle();b.putString("stream",log.toString());finish(status,b);
    }
}
