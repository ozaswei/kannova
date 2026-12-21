package com.kannova.app;

import android.app.*;
import android.content.*;
import android.content.pm.ServiceInfo;
import android.os.Build;
import android.os.IBinder;
import android.widget.Toast;
import java.lang.ref.WeakReference;

/**
 * A foreground connection notice for the phone while an approved Wi-Fi link exists.
 * All entry points run on the main looper. No wake lock, microphone or sensor access.
 * AirControl owns the socket. The service neither starts a server nor restores sessions.
 */
public final class AirRemoteService extends Service {
    static final String CHANNEL = "air_remote_connection";
    static final int ID = 3903;
    private static final String DISCONNECT = "com.kannova.app.DISCONNECT_REMOTE";
    private static WeakReference<AirControl> owner = new WeakReference<>(null);
    private static int epoch;

    static boolean active(AirControl control) {
        return control != null && control == owner.get() && control.connected && !control.receiver && !control.hid();
    }
    static void begin(Context context, AirControl control) {
        if (control == null || !control.connected || control.receiver || control.hid() || active(control)) return;
        AirControl previous = owner.get();
        if (previous != null) previous.close();
        owner = new WeakReference<>(control);
        epoch++;
        try {
            if (context.startForegroundService(new Intent(context, AirRemoteService.class)) == null) {
                unavailable(context);
            }
        } catch (RuntimeException denied) {
            unavailable(context);
        }
    }
    private static void unavailable(Context context) {
        owner.clear();
        Toast.makeText(context, "Keep Kannova open. Background connection unavailable.", Toast.LENGTH_LONG).show();
    }
    static void finish(Context context, AirControl control) {
        if (control == null || control != owner.get()) return;
        owner.clear();
        try { context.stopService(new Intent(context, AirRemoteService.class)); }
        catch (RuntimeException ignored) { /* The OS may already be removing our service. */ }
    }

    private Notification notification() {
        NotificationManager nm = getSystemService(NotificationManager.class);
        NotificationChannel ch = new NotificationChannel(CHANNEL,"Air Remote connection", NotificationManager.IMPORTANCE_LOW);
        ch.setShowBadge(false);
        nm.createNotificationChannel(ch);
        Intent disconnect = new Intent(this, AirRemoteService.class)
                .setAction(DISCONNECT).putExtra("session",epoch);
        PendingIntent stop = PendingIntent.getService(this, epoch, disconnect,
                PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_CANCEL_CURRENT);
        Intent open = new Intent(this, MainActivity.class)
                .setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_REORDER_TO_FRONT | Intent.FLAG_ACTIVITY_SINGLE_TOP);
        PendingIntent resume = PendingIntent.getActivity(this, ID, open, PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT);
        Notification.Builder b = new Notification.Builder(this,CHANNEL)
                .setContentTitle("Kannova Air Remote connected")
                .setContentText("Motion pauses when you leave Kannova.")
                .setSmallIcon(android.R.drawable.ic_menu_share)
                .setContentIntent(resume).setCategory(Notification.CATEGORY_SERVICE)
                .setOngoing(true).setOnlyAlertOnce(true).setShowWhen(false)
                .setVisibility(Notification.VISIBILITY_PRIVATE)
                .addAction(new Notification.Action.Builder(android.R.drawable.ic_menu_close_clear_cancel,
                        "Disconnect",stop).build());
        if (Build.VERSION.SDK_INT >= 31) b.setForegroundServiceBehavior(Notification.FOREGROUND_SERVICE_IMMEDIATE);
        return b.build();
    }
    private int notified;
    @Override public int onStartCommand(Intent intent, int flags, int startId) {
        AirControl control = owner.get();
        if (!active(control)) {
            stopSelfResult(startId);
            return START_NOT_STICKY;
        }
        if (intent != null && DISCONNECT.equals(intent.getAction())) {
            if (intent.getIntExtra("session", -1) == epoch) {
                control.close();
                stopSelfResult(startId);
            }
            return START_NOT_STICKY;
        }
        try {
            Notification n = notification();
            if (Build.VERSION.SDK_INT >= 29) startForeground(ID, n, ServiceInfo.FOREGROUND_SERVICE_TYPE_CONNECTED_DEVICE);
            else startForeground(ID,n);
            notified = epoch;
        } catch (RuntimeException denied) {
            unavailable(this);
            stopSelfResult(startId);
        }
        return START_NOT_STICKY;
    }
    @Override public void onDestroy() {
        if (notified == epoch) owner.clear();
        stopForeground(STOP_FOREGROUND_REMOVE);
        super.onDestroy();
    }
    @Override public IBinder onBind(Intent ignored) { return null; }
}
