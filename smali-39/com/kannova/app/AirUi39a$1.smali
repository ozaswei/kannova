.class Lcom/kannova/app/AirUi39a$1;
.super Ljava/lang/Object;
.source "AirUi39a.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/AirUi39a;->configureGecko(Lcom/kannova/app/MainActivity;Lorg/mozilla/geckoview/GeckoSession;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Lcom/kannova/app/MainActivity;

.field private final synthetic val$original:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;


# direct methods
.method constructor <init>(Lcom/kannova/app/MainActivity;Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;)V
    .registers 3

    .line 134
    iput-object p1, p0, Lcom/kannova/app/AirUi39a$1;->val$a:Lcom/kannova/app/MainActivity;

    iput-object p2, p0, Lcom/kannova/app/AirUi39a$1;->val$original:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hideSoftInput(Lorg/mozilla/geckoview/GeckoSession;)V
    .registers 3

    .line 138
    iget-object v0, p0, Lcom/kannova/app/AirUi39a$1;->val$original:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;->hideSoftInput(Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method public restartInput(Lorg/mozilla/geckoview/GeckoSession;I)V
    .registers 4

    .line 139
    iget-object v0, p0, Lcom/kannova/app/AirUi39a$1;->val$original:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;->restartInput(Lorg/mozilla/geckoview/GeckoSession;I)V

    return-void
.end method

.method public showSoftInput(Lorg/mozilla/geckoview/GeckoSession;)V
    .registers 3

    .line 136
    iget-object v0, p0, Lcom/kannova/app/AirUi39a$1;->val$a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/AirUi39a;->suppressIme(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/kannova/app/AirUi39a$1;->val$original:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;->showSoftInput(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 137
    :cond_d
    return-void
.end method

.method public updateCursorAnchorInfo(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/inputmethod/CursorAnchorInfo;)V
    .registers 4

    .line 147
    iget-object v0, p0, Lcom/kannova/app/AirUi39a$1;->val$original:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;->updateCursorAnchorInfo(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/inputmethod/CursorAnchorInfo;)V

    .line 148
    return-void
.end method

.method public updateExtractedText(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/inputmethod/ExtractedTextRequest;Landroid/view/inputmethod/ExtractedText;)V
    .registers 5

    .line 144
    iget-object v0, p0, Lcom/kannova/app/AirUi39a$1;->val$original:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;->updateExtractedText(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/inputmethod/ExtractedTextRequest;Landroid/view/inputmethod/ExtractedText;)V

    .line 145
    return-void
.end method

.method public updateSelection(Lorg/mozilla/geckoview/GeckoSession;IIII)V
    .registers 12

    .line 141
    iget-object v0, p0, Lcom/kannova/app/AirUi39a$1;->val$original:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-interface/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;->updateSelection(Lorg/mozilla/geckoview/GeckoSession;IIII)V

    .line 142
    return-void
.end method
