package com.kannova.app;

import android.graphics.Color;
import android.view.Gravity;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Role selection stays local. Only the receiver creates a short-lived pairing ticket. */
final class Pairing419 {
    private Pairing419() {}

    static void roles(AirPanel panel) {
        if (panel.a.tv) return;
        panel.trustNote("Control this screen from another device on the same Wi-Fi.");
        panel.trustAction("Receive control", false, panel.c::host);
        panel.trustNote("Control another screen using this device.");
        panel.trustAction("Use as remote", false, panel::controller419);
    }

    static void offerLink(AirPanel panel, String ticket) {
        if (ticket == null || ticket.isEmpty()) return;
        TextView toggle = panel.action419("Show pairing link", false, () -> {});
        LinearLayout stack = (LinearLayout)toggle.getParent();
        TextView link = new TextView(panel.a);
        link.setTextColor(Color.WHITE);
        link.setGravity(Gravity.CENTER);
        link.setTextSize(14);
        link.setTextIsSelectable(true);
        link.setSaveEnabled(false);
        link.setImportantForAutofill(View.IMPORTANT_FOR_AUTOFILL_NO_EXCLUDE_DESCENDANTS);
        link.setVisibility(View.GONE);
        stack.addView(link, -1, -2);
        toggle.setOnClickListener(v -> {
            boolean reveal = link.getVisibility() != View.VISIBLE;
            link.setText(reveal ? ticket : "");
            link.setVisibility(reveal ? View.VISIBLE : View.GONE);
            toggle.setText(reveal ? "Hide pairing link" : "Show pairing link");
            if (reveal) link.post(() -> link.requestRectangleOnScreen(
                new android.graphics.Rect(0, 0, link.getWidth(), link.getHeight())));
        });
    }
}
