// GeckoView 162.0.20261214154921 compilation signatures verified against recovered APK classes2.dex.
package org.mozilla.geckoview;
public class GeckoSession {
    public native boolean isOpen();
    public native void setMediaDelegate(MediaDelegate d);
    public interface PermissionDelegate {
        interface Callback {void grant();void reject();}
        interface MediaCallback {void grant(MediaSource video,MediaSource audio);void reject();}
        class MediaSource {
            public static final int TYPE_VIDEO=0,TYPE_AUDIO=1,SOURCE_CAMERA=0,SOURCE_MICROPHONE=2;
            // Blank final fields deliberately mirror real Gecko runtime fields.
            // Constant declaration initializers would be inlined into the caller by javac.
            public final String id,name; public final int type,source;
            protected MediaSource(){id=null;name=null;type=0;source=0;}
        }
    }
    public interface MediaDelegate {
        default void onRecordingStatusChanged(GeckoSession session,RecordingDevice[] devices){}
        class RecordingDevice {
            // Runtime fields, never compile-time constants.
            public final long type,status;
            protected RecordingDevice(){type=0;status=1;}
            public static class Type {public static final long MICROPHONE=1L;}
            public static class Status {public static final long RECORDING=0L,INACTIVE=1L;}
        }
    }
}
