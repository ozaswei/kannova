package com.kannova.app.updates;

import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInstaller;
import android.os.Build;
import java.io.File;
import java.io.FileInputStream;
import java.io.OutputStream;

/** Android owns the final installation and any required confirmation screen. */
public final class InstallResult extends BroadcastReceiver {
    private static final String ACTION = "com.kannova.app.edition.UPDATE_RESULT";

    static void install(Context context, File apk, boolean automatic) throws Exception {
        PackageInstaller installer = context.getPackageManager().getPackageInstaller();
        PackageInstaller.SessionParams params = new PackageInstaller.SessionParams(
                PackageInstaller.SessionParams.MODE_FULL_INSTALL);
        params.setAppPackageName(context.getPackageName());
        params.setSize(apk.length());
        if (Build.VERSION.SDK_INT >= 31) {
            params.setRequireUserAction(automatic
                    ? PackageInstaller.SessionParams.USER_ACTION_NOT_REQUIRED
                    : PackageInstaller.SessionParams.USER_ACTION_REQUIRED);
        }
        int id = installer.createSession(params);
        boolean submitted = false;
        try (PackageInstaller.Session session = installer.openSession(id)) {
            try (FileInputStream in = new FileInputStream(apk);
                    OutputStream out = session.openWrite("base.apk", 0, apk.length())) {
                byte[] data = new byte[131072];
                for (int n; (n = in.read(data)) != -1;) out.write(data, 0, n);
                session.fsync(out);
            }
            // Android must be able to attach status extras. Restrict the callback
            // to our explicit, non-exported receiver and one session.
            Intent result = new Intent(context, InstallResult.class).setAction(ACTION);
            int flags = PendingIntent.FLAG_UPDATE_CURRENT;
            if (Build.VERSION.SDK_INT >= 31) flags |= PendingIntent.FLAG_MUTABLE;
            PendingIntent callback = PendingIntent.getBroadcast(context, id, result, flags);
            Updates.submitted(id);
            session.commit(callback.getIntentSender());
            submitted = true;
        } finally {
            if (!submitted) installer.abandonSession(id);
        }
    }

    @Override @SuppressWarnings("deprecation")
    public void onReceive(Context context, Intent intent) {
        if (!ACTION.equals(intent.getAction())) return;
        int status = intent.getIntExtra(PackageInstaller.EXTRA_STATUS, PackageInstaller.STATUS_FAILURE);
        Intent prompt = status == PackageInstaller.STATUS_PENDING_USER_ACTION
                ? (Intent)intent.getParcelableExtra(Intent.EXTRA_INTENT) : null;
        Updates.result(intent.getIntExtra(PackageInstaller.EXTRA_SESSION_ID, -1), status, prompt);
    }
}
