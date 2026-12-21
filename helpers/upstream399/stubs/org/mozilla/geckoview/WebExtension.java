package org.mozilla.geckoview;
public class WebExtension {
    public String id;public boolean isBuiltIn;public MetaData metaData;
    public class MetaData {
        public String version,optionsPageUrl,baseUrl;
        public boolean temporary,enabled;
        public int signedState,disabledFlags;
    }
    public static class PermissionPromptResponse {public PermissionPromptResponse(Boolean a,Boolean b,Boolean c){}}
}
