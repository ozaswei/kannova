package com.kannova.app.updates;

import android.app.Activity;
import android.os.Bundle;
import android.util.Log;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import android.app.Dialog;
import java.io.*;
import java.net.*;
import java.security.cert.Certificate;
import javax.net.ssl.HttpsURLConnection;

/** Standalone emulator fixture. Never included in the Edition APK.
 * Serve two local assets in place of a public GitHub release. The production
 * DEX, signature checks, settings, Android installer and callbacks are unchanged.
 */
public final class Harness extends Activity {
    private static boolean configured;

    @Override public void onCreate(Bundle b) {
        super.onCreate(b);
        if (!configured) {
            configured = true;
            final android.content.res.AssetManager files = getApplicationContext().getAssets();
            URL.setURLStreamHandlerFactory(protocol -> !"https".equals(protocol) ? null :
                new URLStreamHandler() {
                    @Override protected URLConnection openConnection(URL to) {
                        return new HttpsURLConnection(to) {
                            public int getResponseCode() { return 200; }
                            public InputStream getInputStream() throws IOException {
                                if (Release.API.equals(url.toString())) return files.open("release.json");
                                if (!url.getPath().equals("/ozaswei/kannova/releases/download/test/Kannova-415-edition.apk"))
                                    throw new IOException();
                                return new FilterInputStream(files.open("candidate.apk")) {
                                    @Override public int read(byte[] b,int off,int len) throws IOException {
                                        android.os.SystemClock.sleep(120);
                                        return super.read(b,off,Math.min(2048,len));
                                    }
                                };
                            }
                            public void connect() {}
                            public void disconnect() {}
                            public boolean usingProxy() { return false; }
                            public String getCipherSuite() { throw new UnsupportedOperationException(); }
                            public Certificate[] getLocalCertificates() { throw new UnsupportedOperationException(); }
                            public Certificate[] getServerCertificates() { throw new UnsupportedOperationException(); }
                        };
                    }
                });
        }
        panel = Updates.panel(this);
        setContentView(panel);
        if (getIntent().getBooleanExtra("exercise", false)) panel.postDelayed(this::exercise, 500);
    }

    private View panel;
    private int step, ticks;
    private static TextView text(View root, String token) {
        if (root instanceof TextView && ((TextView) root).getText().toString().contains(token))
            return (TextView)root;
        if (root instanceof ViewGroup) {
            ViewGroup v = (ViewGroup)root;
            for (int i=0; i<v.getChildCount(); i++) {
                TextView t = text(v.getChildAt(i), token);
                if (t != null) return t;
            }
        }
        return null;
    }

    private void exercise() {
        try {
            if (++ticks > 600) throw new AssertionError("Timeout at " + step);
            if (step==0 && text(panel,"is available")!=null) {
                text(panel,"Update").performClick();
                if (!Updates.blocking()) throw new AssertionError("No immediate lock");
                Log.i("Update419","PASS immediate lock");
                step++;
            }
            if (step>0) {
                java.lang.reflect.Field f=Updates.class.getDeclaredField("dialog");
                f.setAccessible(true);
                Dialog d=(Dialog)f.get(null);
                if (d!=null && d.isShowing()) {
                    View root=d.getWindow().getDecorView();
                    if (step==1 && text(root,"%")!=null) {
                        for (int code : new int[]{KeyEvent.KEYCODE_BACK,KeyEvent.KEYCODE_DPAD_CENTER,
                                KeyEvent.KEYCODE_BUTTON_A,KeyEvent.KEYCODE_ENTER}) {
                            d.dispatchKeyEvent(new KeyEvent(KeyEvent.ACTION_DOWN,code));
                            d.dispatchKeyEvent(new KeyEvent(KeyEvent.ACTION_UP,code));
                        }
                        if (!d.isShowing() || !Updates.blocking() || text(panel,"Check now").isEnabled())
                            throw new AssertionError("Input escaped");
                        Log.i("Update419","PASS download percentage and modal keys");
                        step++;
                    }
                    if (step==2 && text(root,"Updating…")!=null) {
                        java.lang.reflect.Field spin=UpdateDialog.class.getDeclaredField("spinner");
                        spin.setAccessible(true);
                        if (!((View)spin.get(d)).isShown()) throw new AssertionError("Invisible spinner");
                        Log.i("Update419","PASS Updating spinner");
                        step++;
                    }
                }
                if (!Updates.blocking()) {
                    if (d!=null || !text(panel,"Check now").isEnabled() || !text(panel,"Update").isEnabled())
                        throw new AssertionError("Retry disabled");
                    Log.i("Update419","PASS unlocked and ready to retry after " +
                        (text(panel,"cancelled")!=null?"cancel":text(panel,"certificate does not match")!=null?"signature rejection":"other result"));
                    return;
                }
            }
            panel.postDelayed(this::exercise,100);
        } catch (Throwable e) { Log.e("Update419","FAIL",e); }
    }

    @Override protected void onResume() { super.onResume(); Updates.onResume(this);
        if (step>=2) Log.i("Update419","Resumed with lock="+Updates.blocking()); }
    @Override protected void onPause() { Updates.onPause(this); super.onPause(); }
    @Override protected void onStop() { Updates.onStop(this); super.onStop(); }
}
