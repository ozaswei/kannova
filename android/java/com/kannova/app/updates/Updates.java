package com.kannova.app.updates;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.pm.PackageInstaller;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.net.ConnectivityManager;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.view.Gravity;
import android.view.View;
import android.widget.*;
import java.io.File;
import java.lang.ref.WeakReference;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** One foreground check per app opening. All UI state is confined to the main thread. */
public final class Updates {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService IO = Executors.newSingleThreadExecutor();
    private static WeakReference<Activity> screen = new WeakReference<>(null);
    private static WeakReference<Panel> visible = new WeakReference<>(null);
    private static boolean opening = true, busy, waitingForPermission;
    private static Release next;
    private static int percent = -1;
    private static UpdateDialog dialog;
    private static int session = -1;

    /** Called by the Air Remote dispatcher before routing text or pointer actions. */
    public static boolean blocking() { return percent >= 0; }

    private static void dismissProgress() {
        UpdateDialog old = dialog;
        dialog = null;
        if (old != null) old.dismiss();
    }

    private static void progress(int value) {
        percent = value;
        Activity owner = current();
        if (dialog != null && dialog.getOwnerActivity() != owner && owner != null)
            dismissProgress();
        if (dialog == null && owner != null) {
            Panel panel = visible.get();
            try {
                dialog = new UpdateDialog(owner, panel != null && panel.host == owner ? panel : null);
                dialog.progress(value, attempted);
                dialog.show();
            } catch (android.view.WindowManager.BadTokenException gone) {
                dialog = null; // Resume attaches to the replacement activity.
            }
        } else if (dialog != null) dialog.progress(value, attempted);
    }

    private static void unlock() {
        percent = -1;
        MAIN.removeCallbacks(CHECK_INSTALL);
        dismissProgress();
    }

    // The installer can return to the app before replacement. Resuming alone is
    // never evidence of cancellation. Recover if Android drops the final callback.
    private static final Runnable CHECK_INSTALL = new Runnable() {
        @Override public void run() {
            Activity a = current();
            if (a == null || !blocking() || session < 0) return;
            try {
                if (a.getPackageManager().getPackageInstaller().getSessionInfo(session) == null) {
                    if (Release.build(a.getPackageManager().getPackageInfo(a.getPackageName(),0)) >= attempted) {
                        next = null;
                        finish("Update installed. Reopen Kannova.");
                    } else finish("Installation stopped. Choose Update to retry.");
                    return;
                }
            } catch (Exception unavailable) {
                finish("Couldn’t confirm installation. Check Updates before retrying.");
                return;
            }
            MAIN.postDelayed(this, 30000);
        }
    };

    static void submitted(int id) {
        MAIN.post(() -> {
            session = id;
            MAIN.removeCallbacks(CHECK_INSTALL);
            MAIN.postDelayed(CHECK_INSTALL, 30000);
        });
    }
    private static Intent pending;
    private static int attempted, announced;
    private static String status = "Checking for updates…";
    private static final String AUTO = "auto";
    private Updates() {}

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences("edition_updates", Context.MODE_PRIVATE);
    }

    private static Activity current() {
        Activity a = screen.get();
        return a == null || a.isFinishing() || a.isDestroyed() ? null : a;
    }

    public static String title() {
        return next == null ? "Updates" : "Updates • " + next.code;
    }

    public static View panel(Activity a) { return new Panel(a); }

    public static void onResume(Activity a) {
        screen = new WeakReference<>(a);
        boolean checkNow = opening;
        opening = false;
        if (waitingForPermission) {
            waitingForPermission = false;
            if (allowed(a)) start(a, false);
            else finish("Installation permission is off. Choose Update to try again.");
        } else if (pending != null) {
            if (blocking()) confirm(a);
            else show("Open Updates and confirm installation to finish.");
        } else if (checkNow && !busy) {
            MAIN.postDelayed(ON_OPEN, 1200);
        }
        if (blocking()) {
            progress(percent);
            if (session >= 0) {
                MAIN.removeCallbacks(CHECK_INSTALL);
                MAIN.postDelayed(CHECK_INSTALL, 15000);
            }
        }
        render();
    }

    private static final Runnable ON_OPEN = () -> {
        Activity a = current();
        if (a != null && !busy && pending == null && !waitingForPermission) check(a);
        else if (a == null) opening = true;
    };

    public static void onPause(Activity a) {
        if (screen.get() == a) screen.clear();
    }

    public static void onStop(Activity a) {
        if (dialog != null && dialog.getOwnerActivity() == a) dismissProgress();
        if (!a.isChangingConfigurations() && current() == null) {
            MAIN.removeCallbacks(ON_OPEN);
            opening = true;
        }
    }

    private static void render() {
        Panel p = visible.get();
        if (p != null) p.render();
    }

    private static void show(String text) {
        status = text;
        render();
    }

    private static void finish(String text) {
        busy = false;
        session = -1;
        unlock();
        show(text);
    }

    private static boolean allowed(Context c) {
        try { return c.getPackageManager().canRequestPackageInstalls(); }
        catch (RuntimeException unavailable) { return false; }
    }

    private static boolean unmetered(Context c) {
        try {
            ConnectivityManager manager = c.getSystemService(ConnectivityManager.class);
            return manager != null && manager.getActiveNetwork() != null && !manager.isActiveNetworkMetered();
        } catch (RuntimeException unavailable) { return false; }
    }

    private static void check(Activity activity) {
        if (busy || pending != null || waitingForPermission) return;
        MAIN.removeCallbacks(ON_OPEN);
        Context c = activity.getApplicationContext();
        busy = true;
        show("Checking GitHub for a new release…");
        IO.execute(() -> {
            try {
                long installed = Release.build(c.getPackageManager().getPackageInfo(c.getPackageName(), 0));
                Release release = Release.latest();
                MAIN.post(() -> {
                    next = release != null && release.code > installed ? release : null;
                    if (next == null) {
                        finish(release == null ? "No Edition update has been published." : "Kannova is up to date.");
                        return;
                    }
                    finish("Build " + next.code + " is available  •  " + ((next.bytes + 1048575) / 1048576) + " MB");
                    Activity a = current();
                    if (a == null) return;
                    if (announced != next.code && visible.get() == null) {
                        announced = next.code;
                        Toast.makeText(a, "Kannova update available in Main Control → Updates",
                                Toast.LENGTH_LONG).show();
                    }
                    auto(a);
                });
            } catch (Exception e) {
                String reason = e instanceof Release.Problem ? e.getMessage()
                        : "Couldn’t check GitHub. Check your connection and try again.";
                MAIN.post(() -> finish(reason));
            }
        });
    }

    private static void auto(Activity a) {
        if (busy || pending != null || next == null || !prefs(a).getBoolean(AUTO, false)) return;
        if (!allowed(a)) show("Select Update to allow installations from Kannova.");
        else if (!unmetered(a)) show("Waiting for an unmetered connection. Update now to use this network.");
        else if (attempted != next.code) start(a, true);
    }

    private static void manual(Activity a) {
        if (pending != null) { confirm(a); return; }
        if (busy || next == null || waitingForPermission) return;
        if (allowed(a)) { start(a, false); return; }
        attempted = next.code;
        progress(0);
        waitingForPermission = true;
        show("Allow Kannova to install updates, then return here.");
        try {
            a.startActivity(new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                    Uri.parse("package:" + a.getPackageName())));
        } catch (RuntimeException unsupported) {
            try { a.startActivity(new Intent(Settings.ACTION_SECURITY_SETTINGS)); }
            catch (RuntimeException unavailable) {
                waitingForPermission = false;
                finish("Allow installs from Kannova in Android settings, then retry.");
            }
        }
    }

    private static void start(Activity a, boolean automatic) {
        if (busy || next == null || pending != null) return;
        Context c = a.getApplicationContext();
        Release update = next;
        attempted = update.code;
        busy = true;
        progress(0);
        show("Preparing download…");
        IO.execute(() -> {
            File file = new File(c.getCacheDir(), "edition-update.apk");
            try {
                if (file.exists() && !file.delete()) throw new Release.Problem("Cannot clear the previous download.");
                if (c.getCacheDir().getUsableSpace() < update.bytes * 2)
                    throw new Release.Problem("Free up storage on this device and try again.");
                update.fetch(file, percent -> {
                    if (automatic && (!prefs(c).getBoolean(AUTO, false) || !unmetered(c)))
                        throw new Release.Problem("Auto-update stopped. You can retry with Update.");
                    MAIN.post(() -> progress(percent));
                });
                MAIN.post(() -> show("Verifying update and signing certificate…"));
                update.checkPackage(c, file);
                if (automatic && !prefs(c).getBoolean(AUTO, false))
                    throw new Release.Problem("Auto-update turned off.");
                MAIN.post(() -> show("Waiting for Android to install the update…"));
                InstallResult.install(c, file, automatic);
            } catch (Exception e) {
                String reason = e instanceof Release.Problem ? e.getMessage()
                        : "Update stopped. Check your network, storage and installation permission, then retry.";
                MAIN.post(() -> finish(reason));
            } finally { file.delete(); }
        });
    }

    private static void confirm(Activity a) {
        progress(100);
        try {
            a.startActivity(pending);
            pending = null;
            show("Finish the update in Android’s installer.");
        } catch (RuntimeException unavailable) {
            unlock();
            show("Couldn’t open the Android installer. Select Confirm to retry.");
        }
    }

    static void result(int id, int statusCode, Intent prompt) {
        if (id >= 0 && session >= 0 && id != session) return;
        if (statusCode == PackageInstaller.STATUS_PENDING_USER_ACTION && prompt != null) session = id;
        pending = prompt;
        if (pending != null) {
            busy = true;
            Activity a = current();
            if (a != null) confirm(a);
            else show("Waiting for Android installation approval.");
        } else if (statusCode == PackageInstaller.STATUS_SUCCESS) {
            next = null;
            // A running self-update is replaced by Android. Keep the modal through that gap.
            if (blocking()) MAIN.postDelayed(CHECK_INSTALL, 15000);
            else finish("Update installed. Reopen Kannova.");
        } else if (statusCode == PackageInstaller.STATUS_FAILURE_ABORTED) {
            finish("Update cancelled. You can retry with Update.");
        } else if (statusCode == PackageInstaller.STATUS_FAILURE_STORAGE) {
            finish("Android needs more storage. Free up space and retry.");
        } else {
            finish("Android couldn’t install the update. Check permissions and try again.");
        }
    }

    private static final class Panel extends LinearLayout {
        final Activity host;
        final TextView message, notes;
        final Button update, refresh;
        final CheckBox automatic;

        Panel(Activity a) {
            super(a);
            host = a;
            setOrientation(VERTICAL);
            setPadding(dp(12), dp(10), dp(12), dp(12));
            setBackground(shape(0xff211c30, false));
            TextView version = label(17, 0xffd6c6ff);
            try {
                PackageInfo installed = a.getPackageManager().getPackageInfo(a.getPackageName(), 0);
                version.setText("Version " + installed.versionName + "   •   Installed build " + Release.build(installed));
            } catch (Exception ignored) { version.setText("Installed version unavailable"); }
            message = label(16, Color.WHITE);
            message.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
            LinearLayout actions = new LinearLayout(a);
            addView(actions, -1, -2);
            update = button(actions, "Update");
            update.setOnClickListener(v -> manual(host));
            refresh = button(actions, "Check now");
            refresh.setOnClickListener(v -> check(host));
            automatic = new CheckBox(a);
            automatic.setText("Auto-update");
            automatic.setTextColor(Color.WHITE);
            automatic.setButtonTintList(android.content.res.ColorStateList.valueOf(0xffddccff));
            automatic.setMinHeight(dp(48));
            automatic.setTextSize(16);
            automatic.setBackground(buttonBackground());
            automatic.setChecked(prefs(a).getBoolean(AUTO, false));
            automatic.setOnCheckedChangeListener((v, checked) -> {
                prefs(host).edit().putBoolean(AUTO, checked).apply();
                if (checked && next != null) auto(host);
                else if (checked && !busy) check(host);
                else if (!busy && next != null) show("Build " + next.code + " is available.");
            });
            addView(automatic, -1, -2);
            label(14, 0xffd3cce6).setText("Checks on every launch. Auto-update downloads on unmetered networks. "
                    + "Android may ask you to approve installation.");
            notes = label(15, Color.WHITE);
            render();
        }

        @Override protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            visible = new WeakReference<>(this);
            render();
        }

        @Override protected void onDetachedFromWindow() {
            if (visible.get() == this) visible.clear();
            super.onDetachedFromWindow();
        }

        void render() {
            message.setText(status);
            update.setText(pending == null ? "Update" : "Confirm");
            update.setVisibility(next != null || pending != null ? VISIBLE : GONE);
            update.setEnabled(pending != null || (!busy && !waitingForPermission));
            refresh.setEnabled(!busy && pending == null && !waitingForPermission);
            notes.setVisibility(next == null || next.notes.isEmpty() ? GONE : VISIBLE);
            notes.setText(next == null ? "" : next.notes);
        }

        private int dp(int value) {
            return Math.round(value * getResources().getDisplayMetrics().density);
        }

        private TextView label(int sp, int color) {
            TextView t = new TextView(host);
            t.setTextSize(sp);
            t.setTextColor(color);
            t.setPadding(dp(4), dp(4), dp(4), dp(6));
            addView(t, -1, -2);
            return t;
        }

        private GradientDrawable shape(int color, boolean border) {
            GradientDrawable d = new GradientDrawable();
            d.setColor(color);
            d.setCornerRadius(dp(12));
            if (border) d.setStroke(dp(2), Color.WHITE);
            return d;
        }

        private StateListDrawable buttonBackground() {
            StateListDrawable d = new StateListDrawable();
            d.addState(new int[]{-android.R.attr.state_enabled}, shape(0xff393446, false));
            d.addState(new int[]{android.R.attr.state_pressed}, shape(0xff53349a, true));
            d.addState(new int[]{android.R.attr.state_focused}, shape(0xff6246a1, true));
            d.addState(new int[]{android.R.attr.state_hovered}, shape(0xff6246a1, true));
            d.addState(new int[]{}, shape(0xff473a68, false));
            return d;
        }

        private Button button(LinearLayout row, String title) {
            Button b = new Button(host);
            b.setAllCaps(false);
            b.setText(title);
            b.setTextSize(16);
            b.setGravity(Gravity.CENTER);
            b.setMinHeight(dp(48));
            b.setTextColor(Color.WHITE);
            b.setBackground(buttonBackground());
            b.setPadding(dp(6), dp(6), dp(6), dp(6));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, -2, 1);
            lp.setMargins(dp(3), dp(6), dp(3), dp(10));
            row.addView(b, lp);
            return b;
        }
    }
}
