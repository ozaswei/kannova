package com.kannova.app;

import android.widget.LinearLayout;
import android.widget.TextView;

/** Keep the heading and both actions visible even on a narrow phone. */
final class Bookmarks417 {
    private Bookmarks417() {}
    static void tools(ControlCenter c, LinearLayout row, Runnable action) {
        TextView all = c.actionLabel("View all & manage", "View all bookmarks and bookmark settings", action);
        final int wrap = LinearLayout.LayoutParams.WRAP_CONTENT;
        if (c.panelDp < 520 * Math.max(1f, c.a.getResources().getConfiguration().fontScale)) {
            // Give each action a full line instead of clipping a weighted label.
            row.setOrientation(LinearLayout.VERTICAL);
            if (row.getChildCount() > 1)
                row.getChildAt(1).setLayoutParams(new LinearLayout.LayoutParams(-1, wrap));
            LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-1, wrap);
            params.topMargin = c.dp(4);
            row.addView(all, params);
        } else {
            row.addView(all, new LinearLayout.LayoutParams(wrap, wrap));
        }
    }
}
