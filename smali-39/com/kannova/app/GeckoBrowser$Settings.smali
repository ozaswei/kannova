.class final Lcom/kannova/app/GeckoBrowser$Settings;
.super Ljava/lang/Object;
.source "GeckoBrowser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/GeckoBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Settings"
.end annotation


# instance fields
.field textZoom:I

.field final synthetic this$0:Lcom/kannova/app/GeckoBrowser;


# direct methods
.method constructor <init>(Lcom/kannova/app/GeckoBrowser;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 254
    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser$Settings;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x64

    iput p1, p0, Lcom/kannova/app/GeckoBrowser$Settings;->textZoom:I

    return-void
.end method


# virtual methods
.method getTextZoom()I
    .registers 2

    .line 254
    iget v0, p0, Lcom/kannova/app/GeckoBrowser$Settings;->textZoom:I

    return v0
.end method

.method setTextZoom(I)V
    .registers 4

    .line 254
    iput p1, p0, Lcom/kannova/app/GeckoBrowser$Settings;->textZoom:I

    sget-object v0, Lcom/kannova/app/GeckoBrowser;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntime;->getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    move-result-object v0

    int-to-float p1, p1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setFontSizeFactor(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    return-void
.end method
