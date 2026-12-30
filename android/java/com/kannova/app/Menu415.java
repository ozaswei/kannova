package com.kannova.app;

import android.widget.TextView;
import com.kannova.app.updates.Updates;

/** Reuse the existing focusable grid, back stack, installer and media actions. */
final class Menu415 {
    private Menu415() {}

    static void main(ControlCenter c) {
        MainActivity a = c.a;
        c.section("Quick controls");
        c.grid(new String[]{
            "Advanced Display", "Air Remote", "Cursor & input", "Tabs & history",
            "Picture-in-picture", "Download video", "Download library", "Playback",
            "Extensions", "Ad blocking", "Privacy", "Page tools"},
            new String[]{
            "Fit, text & themes", a.tv ? "Receive control" : "Receiver or remote", "Motion & controls", "Recent pages",
            "Float the video", "Save current media", "Offline files", "Video preferences",
            "uBlock Origin & SponsorBlock", "Filters & exceptions", "Cookies & data", "Find & share"},
            new String[]{
            "palette","air","cursor","clock", "play","download","tools","settings",
            "shield","shield","globe","tools"},
            i -> {
                switch(i) {
                    case 7: a.videoMenu(); break;
                    case 8: Upstream399.show(a); break;
                    case 9: a.privacyAdvanced(); break;
                    default: c.route415(new int[]{4,3,5,7,0,1,2,-1,-1,-1,6,8}[i]);
                }
            });
        c.section("System");
        c.grid(new String[]{"Settings","Guide & setup","Diagnostics",Updates.title()},
            new String[]{"Startup & performance","Tour & extensions","Connection & audio","Check for updates"},
            new String[]{"settings","help","tools","refresh"},
            i -> {
                switch(i) {
                    case 0: c.route415(9); break;
                    case 1: setup(a,false); break;
                    case 2: a.diagnostic(); break;
                    case 3: c.route415(11); break;
                }
            });
    }

    private static void note(ControlCenter c, String label) {
        TextView caption=c.text(label,14,c.fg,false);
        int space=Math.round(6*c.a.getResources().getDisplayMetrics().density);
        caption.setPadding(space,space,space,space);
        c.content.addView(caption);
    }

    static void first(MainActivity a) { setup(a,true); }

    private static void setup(MainActivity a, boolean first) {
        ControlCenter c=new ControlCenter(a);
        c.kind="setup415";
        if (!c.start(first ? "Welcome to Kannova" : "Guide & setup","Optional extensions")) return;
        // Present once even if the user dismisses the sheet or backs out of Gecko.
        // This only acknowledges the welcome screen, never extension consent.
        if (first) a.put("onboarded",true);
        c.section("Install uBlock Origin and SponsorBlock?");
        note(c,"uBlock Origin filters ads and trackers. SponsorBlock skips reported sponsor segments on supported videos and can send video identifiers to its service.");
        note(c,"Choose Extensions, then Install under either name. Review each permission request separately. You can return anytime from Main Control → Extensions.");
        c.grid(new String[]{"Extensions","Take the tour",first ? "Not now" : "Back"},
            new String[]{"Install or manage","Learn the controls",first ? "Continue without installing" : "Main Control"},
            new String[]{"shield","help","back"}, i -> {
                if (i==0) { Upstream399.show(a); return; }
                if(first) c.closeAll(); else c.goBack();
                if (i==1) a.guide(0);
                else if (first) a.finishGuide();
            });
        if (!first) {
            c.section("Air Remote");
            note(c,a.tv ? "This TV only receives control. Scan its code from Use as remote on a phone or tablet."
                : "Choose Receive control on the screen you want to control. Choose Use as remote on the device in your hand, then scan the code. TVs only receive control.");
            note(c,"Scroll over a panel to control it. Keep holding to stay in the same area. Tap Top or Bottom for the page, or hold either for the panel under the pointer.");
            if (!a.tv) note(c,"For Bluetooth, tap Recenter, position the pointer with the touchpad, then aim at the screen and confirm. For Wi-Fi voice, approve the phone on the receiving device and start Microphone on your phone. Tap again to mute. Hold to stop.");
        }
    }

    static void display(ControlCenter c) {
        c.grid(new String[]{"Text size","Reader view","Color & contrast","Reset zoom"},
            null,new String[]{"settings","globe","palette","refresh"},
            i -> c.a.routeDisplay415(new int[]{7,9,4,8}[i]));
        c.section("Screen brightness");
        c.brightnessControls();
    }

    static void receiver(AirPanel p) {
        VoicePeer399.receiver(p);
    }
}
