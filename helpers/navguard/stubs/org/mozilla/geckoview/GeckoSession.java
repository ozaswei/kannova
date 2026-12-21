package org.mozilla.geckoview;
public class GeckoSession {
    public native boolean isOpen();
    public interface PermissionDelegate {
        class ContentPermission { public int permission;public boolean privateMode;public String uri,thirdPartyOrigin; }
    }
    public interface NavigationDelegate {
        public static class LoadRequest {
            public final String uri,triggerUri;
            public final boolean isDirectNavigation,hasUserGesture,isRedirect;
            public final int target;
            public LoadRequest(String u, String t, boolean d,boolean g,boolean r,int k) {uri=u;triggerUri=t;isDirectNavigation=d;hasUserGesture=g;isRedirect=r;target=k;}
        }
    }
}
