package com.kannova.app;

import android.Manifest;
import android.app.AlertDialog;
import android.content.pm.PackageManager;
import android.os.Build;

/** Extra actions inside Kannova's existing menu. Never visible as controls in remote mode. */
final class AirTrustUi {
    static void approval(AirPanel p) {
        if (p.c.phone.startsWith("Legacy • ")) { p.trustNote("Update both devices to remember this pairing."); return; }
        if (AirLink.hasTrusted(p.a,true))
            p.trustNote("Pairing replaces the saved remote. It can reconnect while Kannova is open on this device.");
        else
            p.trustNote("A paired remote can reconnect without scanning while Kannova is open on this device.");
        p.trustAction("Pair & remember",false,p.c::remember);
    }
    static void phone(AirPanel p) {
        if (AirLink.hasTrusted(p.a,false)) {
            p.trustAction("Reconnect saved device",true,p.c::reconnect);
            unpair(p,false);
        }
    }
    static void retry(AirPanel p) {
        if (!p.c.receiver && AirLink.hasTrusted(p.a,false))
            p.trustAction("Reconnect saved device",false,p.c::reconnect);
    }
    static void tv(AirPanel p) {
        if (AirLink.hasTrusted(p.a,true)) {
            p.trustNote("Your saved remote can reconnect whenever Kannova is open on this device.");
            unpair(p,true);
        }
    }
    static void settings(AirPanel p) {
        if (p.c.hid()) return;
        p.trustNote("Motion pauses when you leave Kannova. Turn it back on when you're ready.");
        if (Build.VERSION.SDK_INT >= 33 && p.a.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS)
                != PackageManager.PERMISSION_GRANTED) {
            p.trustAction("Allow connection notification",false,()->
                    p.a.requestPermissions(new String[]{Manifest.permission.POST_NOTIFICATIONS},3903));
        }
        if (AirLink.hasTrusted(p.a,false)) unpair(p,false);
    }
    private static void unpair(AirPanel p, boolean tv) {
        String label = tv ? "Unpair saved remote" : "Unpair saved device";
        p.trustAction(label,false,()->{
            if (p.a.isFinishing() || p.a.isDestroyed()) return;
            new AlertDialog.Builder(p.a).setTitle(label+"?")
                    .setMessage("This disconnects Air Remote and removes the saved pairing on this device. Scan again to pair.")
                    .setNegativeButton("Cancel",null)
                    .setPositiveButton("Unpair",(dialog,which)->{
                        if (p.a.isFinishing() || p.a.isDestroyed()) return;
                        AirLink.forget(p.a,tv);
                        p.c.close();
                        p.a.toast(AirLink.hasTrusted(p.a,tv)?"Couldn't remove the pairing. Try again.":"Pairing removed.");
                    }).show();
        });
    }
}
