package org.mozilla.geckoview;
public class GeckoResult<T> {
    public interface Consumer<T>{void accept(T value);}
    public static <T> GeckoResult<T> fromValue(T v){return null;}
    public static GeckoResult<AllowOrDeny> allow(){return null;}
    public static GeckoResult<AllowOrDeny> deny(){return null;}
    public GeckoResult<Void> accept(Consumer<T> ok,Consumer<Throwable> failure){return null;}
    public GeckoResult<Boolean> cancel(){return null;}
    public void complete(T t){}
}
