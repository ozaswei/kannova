package com.kannova.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.widget.TextView;
import android.widget.LinearLayout;
import android.util.TypedValue;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;

/** Native controls share the existing Air transport and permission gates. */
final class Remote415 {
    private Remote415() {}

    static void spacer(AirPanel p,LinearLayout row) {
        p.cell415(row,new android.widget.Space(p.a),1f);
    }

    static void reload(AirPanel p, LinearLayout row) {
        if (p.c.hid()) return;
        TextView key=p.button415("\u21bb",false,()->p.c.op("reload"));
        key.setTextSize(23);
        key.setContentDescription("Reload website");
        key.setTooltipText("Reload website");
        p.cell415(row,key,1f);
    }

    static void boundary(AirPanel p,LinearLayout rail,boolean top) {
        if (p.c.hid()) return; // Standard Bluetooth mouse reports have a relative wheel.
        String op=top?"top":"bottom";
        TextView key=p.button415(top?"Top":"Bottom",true,()->p.c.sendBoundary415(op));
        key.setContentDescription((top?"Top":"Bottom")+" of page. Hold for current panel.");
        key.setOnLongClickListener(v->{ p.c.op(op); return true; });
        p.cell415(rail,key,0.82f);
    }

    static String calibrationStore(Activity activity) {
        if (!(activity instanceof MainActivity)) return "air_motion";
        MainActivity a=(MainActivity)activity;
        if (a.air==null || !a.air.hid()) return "air_motion";
        if (a.hid==null || a.hid.host==null) return "air_motion_hid";
        try {
            // Isolate the host's pointer sensitivity from the Wi-Fi screen.
            // Do not use a Bluetooth address or device name as a filename.
            byte[] digest=MessageDigest.getInstance("SHA-256").digest(
                a.hid.host.getAddress().getBytes(StandardCharsets.UTF_8));
            StringBuilder key=new StringBuilder("air_hid_");
            for(int i=0;i<12;i++) key.append(Integer.toHexString(256+(digest[i]&255)).substring(1));
            return key.toString();
        } catch(Exception denied) { return "air_motion_hid"; }
    }

    static void aim(AirPanel p,LinearLayout row) {
        final AirMotion sensor=p.c.motion;
        TextView aim=p.button415("Recenter",false,()->{});
        p.motion.setOnClickListener(view->{
            if (p.aiming415) {
                p.aiming415=false;
                aim.setText("Recenter");
            }
            p.c.toggleMotion();
        });
        aim.setOnClickListener(view->{
            if (!p.c.connected || p.c.motion!=sensor || !p.c.hid()) return;
            if (!sensor.available()) {p.a.toast("Motion sensor unavailable. Use the touchpad.");return;}
            if (p.aiming415) {
                p.aiming415=false;
                boolean ok=sensor.enable();
                if(ok) sensor.recenter();
                aim.setText("Recenter");
                p.motionChanged();
                p.a.toast(ok?"Aim reset. Motion is on.":"Motion unavailable. Use the touchpad.");
                return;
            }
            AlertDialog prompt=new AlertDialog.Builder(p.a).setTitle("Recenter Bluetooth mouse")
                .setMessage("The paired device controls its mouse position. Pause motion, use the touchpad to move its pointer to the middle, then point your phone at the middle and tap Set aim.")
                .setNegativeButton("Cancel",null)
                .setNeutralButton("Calibrate", (d,w)->{
                    if(p.c.hid() && p.c.motion==sensor) sensor.calibrate();
                })
                .setPositiveButton("Pause motion",(d,w)->{
                    if(!p.c.hid() || p.c.motion!=sensor || !aim.isAttachedToWindow()) return;
                    sensor.disable();
                    p.aiming415=true;
                    p.motionChanged();
                    aim.setText("Set aim");
                    p.a.toast("Center with the touchpad, point, then tap Set aim.");
                }).create();
            LegacyDialogs.showLocal(prompt);
        });
        p.cell415(row,aim,1f);
    }

    private static VoicePeer399 live(AirPanel p) {
        VoicePeer399 peer=VoicePeer399.active;
        return peer!=null && !peer.tv && peer.control==p.c && peer.streaming ? peer : null;
    }

    static void update(VoicePeer399 session) {
        final AirPanel p=session.control.panel;
        if (p!=null) p.a.runOnUiThread(()->render(p));
    }

    private static void render(AirPanel p) {
        TextView mic=p.mic415;
        if(mic==null) return;
        VoicePeer399 peer=live(p);
        mic.setText(peer==null?"Microphone":peer.muted415?"Unmute":"Mute mic");
        mic.setContentDescription(peer==null?"Phone microphone":
            (peer.muted415?"Microphone muted. Tap to unmute":"Microphone live. Tap to mute")+". Hold to stop.");
    }

    static void mic(AirPanel p,LinearLayout row) {
        TextView mic=p.button415("Microphone",false,()->{
            VoicePeer399 peer=live(p);
            if (peer!=null) {
                peer.muted415=!peer.muted415;
                render(p);
                p.a.toast(peer.muted415?"Muted. Hold Unmute to stop capture.":"Microphone live. Hold Mute mic to stop.");
            } else if (VoiceCompanion399.eligible(p)) VoicePeer399.choosePhone(p);
            else p.a.toast("Use a paired Wi-Fi remote in a normal session for voice.");
        });
        mic.setMaxLines(2);
        mic.setAutoSizeTextTypeUniformWithConfiguration(9,15,1,TypedValue.COMPLEX_UNIT_SP);
        mic.setOnLongClickListener(v->{
            if(live(p)!=null) VoicePeer399.choosePhone(p);
            else p.a.toast("Approve the phone microphone on the receiving TV first. Tap to start or mute. Hold to stop.");
            render(p);
            return true;
        });
        p.mic415=mic;
        render(p);
        p.cell415(row,mic,1.3f);
    }
}
