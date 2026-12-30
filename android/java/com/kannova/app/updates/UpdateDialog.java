package com.kannova.app.updates;

import android.app.Activity;
import android.app.Dialog;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;

/** A separate, focusable application window. Android owns the installer above it. */
final class UpdateDialog extends Dialog {
    private final TextView heading, detail;
    private final ProgressBar bar, spinner;
    private final float density;
    private int last = -1;

    UpdateDialog(Activity activity, View updates) {
        super(activity, android.R.style.Theme_Material_NoActionBar);
        setOwnerActivity(activity);
        setCancelable(false);
        setCanceledOnTouchOutside(false);
        density = activity.getResources().getDisplayMetrics().density;
        Window window = getWindow();
        window.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        window.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_HIDDEN);

        FrameLayout surface = new FrameLayout(activity);
        surface.setClickable(true);
        surface.setFocusableInTouchMode(true);
        if (!nativeBlur(activity, window)) {
            // One small, filtered still of the Updates window. Never sample web/video frames.
            surface.setBackgroundColor(0xff171320);
            if (updates != null && updates.isShown()) backdrop(surface, updates.getRootView());
        }
        FrameLayout shade = new FrameLayout(activity);
        shade.setBackgroundColor(0x9e0c0916);
        surface.addView(shade, -1, -1);

        LinearLayout card = new LinearLayout(activity) {
            @Override protected void onMeasure(int width, int height) {
                int available = MeasureSpec.getSize(width);
                int target = Math.min(dp(348), Math.max(1, available - dp(32)));
                super.onMeasure(MeasureSpec.makeMeasureSpec(target, MeasureSpec.EXACTLY), height);
            }
        };
        card.setOrientation(LinearLayout.VERTICAL);
        card.setGravity(Gravity.CENTER);
        card.setPadding(dp(24),dp(22),dp(24),dp(22));
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0xff241d36);
        bg.setStroke(dp(1), 0xff655282);
        bg.setCornerRadius(dp(22));
        card.setBackground(bg);
        card.setElevation(dp(12));
        shade.addView(card, new FrameLayout.LayoutParams(-2, -2, Gravity.CENTER));

        ColorStateList lilac = ColorStateList.valueOf(0xffc9adff);
        spinner = new ProgressBar(activity);
        spinner.setIndeterminateTintList(lilac);
        spinner.setVisibility(View.GONE);
        card.addView(spinner, dp(34), dp(34));
        heading = new TextView(activity);
        heading.setTextSize(21);
        heading.setTextColor(Color.WHITE);
        heading.setGravity(Gravity.CENTER);
        heading.setPadding(0, dp(6), 0, dp(6));
        heading.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
        card.addView(heading,-1,-2);
        bar = new ProgressBar(activity,null,android.R.attr.progressBarStyleHorizontal);
        bar.setMax(100);
        bar.setProgressTintList(lilac);
        bar.setProgressBackgroundTintList(ColorStateList.valueOf(0xff534369));
        card.addView(bar, -1, dp(18));
        detail = new TextView(activity);
        detail.setTextColor(0xffe0d8f4);
        detail.setTextSize(15);
        detail.setGravity(Gravity.CENTER);
        detail.setPadding(0, dp(4), 0, 0);
        card.addView(detail, -1, -2);
        setContentView(surface);
        window.setLayout(-1,-1);
    }

    private int dp(int n) { return Math.round(n * density); }

    private boolean nativeBlur(Activity a, Window w) {
        if (Build.VERSION.SDK_INT < 31) return false;
        try {
            if (!a.getWindowManager().isCrossWindowBlurEnabled()) return false;
            WindowManager.LayoutParams params = w.getAttributes();
            params.setBlurBehindRadius(dp(16));
            params.flags |= WindowManager.LayoutParams.FLAG_BLUR_BEHIND;
            w.setAttributes(params);
            return true;
        } catch (RuntimeException unsupported) { return false; }
    }

    private void backdrop(View target, View root) {
        int w = root.getWidth(), h = root.getHeight();
        if (w < 2 || h < 2) return;
        try {
            float factor = Math.min(1f / dp(12), 96f / Math.max(w,h));
            Bitmap thumbnail = Bitmap.createBitmap(Math.max(1, Math.round(w*factor)),
                    Math.max(1, Math.round(h*factor)), Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(thumbnail);
            canvas.drawColor(0xff171320);
            canvas.scale((float)thumbnail.getWidth()/w, (float)thumbnail.getHeight()/h);
            root.draw(canvas);
            BitmapDrawable blurred = new BitmapDrawable(target.getResources(), thumbnail);
            blurred.setFilterBitmap(true);
            target.setBackground(blurred);
        } catch (RuntimeException unsupported) {
            // Some Android views cannot draw into a software canvas. Keep the opaque curtain.
        }
    }

    void progress(int percent, int build) {
        if (last == percent) return;
        if (percent >= 100) {
            bar.setVisibility(View.GONE);
            spinner.setVisibility(View.VISIBLE);
            heading.setText("Updating…");
            detail.setText("Approve the Android prompt if asked. Please wait while Kannova updates.");
        } else {
            if (last < 0) {
                heading.setText("Downloading update");
                spinner.setVisibility(View.GONE);
                bar.setVisibility(View.VISIBLE);
            }
            bar.setProgress(percent);
            detail.setText("Build " + build + "   •   " + percent + "%");
        }
        last = percent;
    }
}
