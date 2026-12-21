package com.kannova.app;

import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Intent;

/** Optional independent call in the official installed Discord phone app.
 * Never relays PCM into Kannova, transfers accounts, starts calls, or grants permissions. */
final class VoiceCompanion399 {
    private static final String DISCORD="com.discord";
    static boolean eligible(AirPanel p){return p!=null&&p.a!=null&&p.c!=null&&!p.a.tv&&!p.a.privateSession
            &&!p.a.isFinishing()&&!p.a.isDestroyed()&&p.c.connected&&!p.c.receiver&&!p.c.hid()&&!p.a.launchInProgress;}
    static void settings(AirPanel p){
        if(!eligible(p))return;
        VoicePeer399.phoneSettings(p);
        p.trustNote("Use a separate voice call on your phone, in the Discord app. This does not supply a microphone to the TV browser.");
        p.trustAction("Open Discord on phone",false,()->ask(p));
    }
    private static void ask(AirPanel p){
        if(!eligible(p))return;
        AlertDialog d=new AlertDialog.Builder(p.a).setTitle("Open Discord on this phone?")
                .setMessage("Air Remote motion will stay locked while you use the separate Discord phone app. Return to Kannova to use the remote. This won't start a call or link the phone microphone to the TV.")
                .setNegativeButton("Cancel",null).setPositiveButton("Open Discord",(dialog,which)->{
                    if(!eligible(p)||!(dialog instanceof AlertDialog))return;
                    AlertDialog local=(AlertDialog)dialog;
                    if(!local.isShowing()||local.getWindow()==null||!local.getWindow().getDecorView().hasWindowFocus())return;
                    Intent intent=p.a.getPackageManager().getLaunchIntentForPackage(DISCORD);
                    // Android package visibility can hide getLaunchIntentForPackage without preventing an explicit package launch.
                    if(intent==null)intent=new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER).setPackage(DISCORD);
                    try{p.c.lock();p.a.startActivity(intent);}catch(ActivityNotFoundException|SecurityException absent){p.a.toast("Install or enable the official Discord app first.");}
                }).create();
        LegacyDialogs.showLocal(d);
    }
    private VoiceCompanion399(){}
}
