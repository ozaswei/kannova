package org.mozilla.geckoview;
import java.util.List;
public class GeckoSession {
    public GeckoSession(GeckoSessionSettings s){}
    public boolean isOpen(){return false;}
    public void open(GeckoRuntime r){}
    public void close(){}
    public void loadUri(String s){}
    public void setNavigationDelegate(NavigationDelegate d){}
    public void setPromptDelegate(PromptDelegate d){}
    public interface PermissionDelegate {class ContentPermission {}}
    public interface NavigationDelegate {
        class LoadRequest {public String uri;}
        default GeckoResult<AllowOrDeny> onLoadRequest(GeckoSession s,LoadRequest r){return null;}
        default void onLocationChange(GeckoSession s,String uri,List<PermissionDelegate.ContentPermission> p,Boolean g){}
        default GeckoResult<GeckoSession> onNewSession(GeckoSession s,String uri){return null;}
    }
    public interface PromptDelegate {
        class PromptResponse {}
        class AlertPrompt {public String message; public PromptResponse dismiss(){return null;}}
        class ButtonPrompt {public String message;public PromptResponse dismiss(){return null;} public PromptResponse confirm(int i){return null;}}
        default GeckoResult<PromptResponse> onAlertPrompt(GeckoSession s,AlertPrompt p){return null;}
        default GeckoResult<PromptResponse> onButtonPrompt(GeckoSession s,ButtonPrompt p){return null;}
    }
}
