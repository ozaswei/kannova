.class Lcom/kannova/app/GeckoBrowser$2;
.super Ljava/lang/Object;
.source "GeckoBrowser.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/GeckoBrowser;-><init>(Lcom/kannova/app/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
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

    .line 75
    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageStart(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0,p2}, Lcom/kannova/app/NavGuard39a;->pageStart(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)V
    invoke-static {v0}, Lcom/kannova/app/Location418;->reset(Lcom/kannova/app/GeckoBrowser;)V
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->pageStart(Lcom/kannova/app/GeckoBrowser;)V

    .line 76
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/kannova/app/GeckoBrowser;->loading:Z

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-object p2, p1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;

    const-string v0, ""

    iput-object v0, p1, Lcom/kannova/app/GeckoBrowser;->title:Ljava/lang/String;

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;

    const/4 v0, 0x0

    iput v0, p1, Lcom/kannova/app/GeckoBrowser;->scrollY:I

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;

    const/4 v1, 0x0

    iput-object v1, p1, Lcom/kannova/app/GeckoBrowser;->mediaPosition:Lorg/mozilla/geckoview/MediaSession$PositionState;

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-object v1, p1, Lcom/kannova/app/GeckoBrowser;->mediaElement:Lorg/mozilla/geckoview/MediaSession$ElementMetadata;

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iput-boolean v0, p1, Lcom/kannova/app/MainActivity;->mediaPlaying:Z

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->applyAwake()V

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->resetPort()V

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1, p2}, Lcom/kannova/app/MainActivity;->pageStarted(Ljava/lang/String;)V

    return-void
.end method

.method public onPageStop(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .registers 4

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0,p2}, Lcom/kannova/app/NavGuard39a;->pageStop(Lcom/kannova/app/GeckoBrowser;Z)V

    .line 77
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/kannova/app/GeckoBrowser;->loading:Z

    if-eqz p2, :cond_22

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_22

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object p2, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p2, p2, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/kannova/app/MainActivity;->pageFinished(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$2;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->config()V

    return-void

    :cond_22
    return-void
.end method
