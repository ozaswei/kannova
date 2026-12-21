package org.mozilla.geckoview;
import android.view.inputmethod.*;
public class GeckoSession {
    public SessionTextInput getTextInput() { throw new AssertionError(); }
    public interface TextInputDelegate {
        void showSoftInput(GeckoSession session);
        void hideSoftInput(GeckoSession session);
        void restartInput(GeckoSession session,int reason);
        void updateSelection(GeckoSession session,int start,int end,int candStart,int candEnd);
        void updateExtractedText(GeckoSession session,ExtractedTextRequest req,ExtractedText text);
        void updateCursorAnchorInfo(GeckoSession session,CursorAnchorInfo info);
    }
}
