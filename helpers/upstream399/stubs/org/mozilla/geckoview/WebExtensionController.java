package org.mozilla.geckoview;
import java.util.List;
public class WebExtensionController {
    public interface PromptDelegate {
       GeckoResult<WebExtension.PermissionPromptResponse> onInstallPromptRequest(WebExtension e,String[] p,String[] o,String[] d);
       GeckoResult<AllowOrDeny> onOptionalPrompt(WebExtension e,String[] p,String[] o,String[] d);
       GeckoResult<AllowOrDeny> onUpdatePrompt(WebExtension e,String[] p,String[] o,String[] d);
    }
    public interface AddonManagerDelegate {
       default void onInstalling(WebExtension e){}
       default void onInstalled(WebExtension e){}
       default void onReady(WebExtension e){}
       default void onEnabling(WebExtension e){}
       default void onEnabled(WebExtension e){}
       default void onDisabling(WebExtension e){}
       default void onDisabled(WebExtension e){}
       default void onUninstalling(WebExtension e){}
       default void onUninstalled(WebExtension e){}
    }
    public interface ExtensionProcessDelegate {default void onDisabledProcessSpawning(){}}
    public void setExtensionProcessDelegate(ExtensionProcessDelegate d){}
    public void setPromptDelegate(PromptDelegate d){}
    public void setAddonManagerDelegate(AddonManagerDelegate d){}
    public void setTabActive(GeckoSession s,boolean a){}
    public GeckoResult<List<WebExtension>> list(){return null;}
    public GeckoResult<WebExtension> install(String uri,String method){return null;}
    public GeckoResult<WebExtension> enable(WebExtension e,int source){return null;}
    public GeckoResult<WebExtension> disable(WebExtension e,int source){return null;}
    public GeckoResult<Void> uninstall(WebExtension e){return null;}
}
