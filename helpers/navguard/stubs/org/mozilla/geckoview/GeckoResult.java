package org.mozilla.geckoview;
public class GeckoResult<T> {
    public GeckoResult(){}
    public static native <U> GeckoResult<U> fromValue(U value);
    public native void complete(T value);
    public static native GeckoResult<AllowOrDeny> allow();
    public static native GeckoResult<AllowOrDeny> deny();
}
