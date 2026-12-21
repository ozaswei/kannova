package org.mozilla.geckoview;
public class WebRequestError {
    public final int category,code;
    public java.security.cert.X509Certificate certificate;
    public WebRequestError(int cat,int c){category=cat;code=c;}
}
