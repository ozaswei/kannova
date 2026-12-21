package org.mozilla.geckoview;
public class GeckoRuntime {
 public interface Delegate {void onShutdown();}
 public Delegate getDelegate(){return null;}
 public void setDelegate(Delegate d){}
 public void shutdown(){}
}
