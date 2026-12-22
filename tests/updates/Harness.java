package com.kannova.app.updates;

import android.app.Activity;
import android.os.Bundle;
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
                                return files.open("candidate.apk");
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
        setContentView(Updates.panel(this));
    }

    @Override protected void onResume() { super.onResume(); Updates.onResume(this); }
    @Override protected void onPause() { Updates.onPause(this); super.onPause(); }
    @Override protected void onStop() { Updates.onStop(this); super.onStop(); }
}
