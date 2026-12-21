.class Lcom/kannova/app/GeckoBrowser$4;
.super Ljava/lang/Object;
.source "GeckoBrowser.java"

# interfaces
.implements Lorg/mozilla/geckoview/MediaSession$Delegate;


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

    .line 87
    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivated(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .registers 4

    # Stale disposal/session recovery guard. Crash callback intentionally allows closed current session.
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-virtual {v0, p1}, Lcom/kannova/app/GeckoBrowser;->acceptVisibleMedia(Lorg/mozilla/geckoview/GeckoSession;)Z
    move-result v0
    if-nez v0, :k399_accept
    return-void
    :k399_accept

    .line 88
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-object p2, p1, Lcom/kannova/app/GeckoBrowser;->mediaSession:Lorg/mozilla/geckoview/MediaSession;

    return-void
.end method

.method public onDeactivated(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .registers 4

    # Stale disposal/session recovery guard. Crash callback intentionally allows closed current session.
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-virtual {v0, p1, p2}, Lcom/kannova/app/GeckoBrowser;->acceptMediaSession(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)Z
    move-result v0
    if-nez v0, :k399_accept
    return-void
    :k399_accept

    .line 92
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;

    const/4 p2, 0x0

    iput-object p2, p1, Lcom/kannova/app/GeckoBrowser;->mediaSession:Lorg/mozilla/geckoview/MediaSession;

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-object p2, p1, Lcom/kannova/app/GeckoBrowser;->mediaPosition:Lorg/mozilla/geckoview/MediaSession$PositionState;

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-object p2, p1, Lcom/kannova/app/GeckoBrowser;->mediaElement:Lorg/mozilla/geckoview/MediaSession$ElementMetadata;

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/kannova/app/MainActivity;->mediaPlaying:Z

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->applyAwake()V

    return-void
.end method

.method public onFullscreen(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;ZLorg/mozilla/geckoview/MediaSession$ElementMetadata;)V
    .registers 6

    # Stale disposal/session recovery guard. Crash callback intentionally allows closed current session.
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-virtual {v0, p1, p2}, Lcom/kannova/app/GeckoBrowser;->acceptMediaSession(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)Z
    move-result v0
    if-nez v0, :k399_accept
    return-void
    :k399_accept

    .line 94
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-object p4, p1, Lcom/kannova/app/GeckoBrowser;->mediaElement:Lorg/mozilla/geckoview/MediaSession$ElementMetadata;

    return-void
.end method

.method public onPause(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .registers 4

    # Stale disposal/session recovery guard. Crash callback intentionally allows closed current session.
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-virtual {v0, p1, p2}, Lcom/kannova/app/GeckoBrowser;->acceptMediaSession(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)Z
    move-result v0
    if-nez v0, :k399_accept
    return-void
    :k399_accept

    .line 90
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/kannova/app/MainActivity;->mediaPlaying:Z

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->applyAwake()V

    return-void
.end method

.method public onPlay(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .registers 4

    # Stale disposal/session recovery guard. Crash callback intentionally allows closed current session.
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-virtual {v0, p1, p2}, Lcom/kannova/app/GeckoBrowser;->acceptMediaSession(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)Z
    move-result v0
    if-nez v0, :k399_accept
    return-void
    :k399_accept

    .line 89
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-object p2, p1, Lcom/kannova/app/GeckoBrowser;->mediaSession:Lorg/mozilla/geckoview/MediaSession;

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/kannova/app/MainActivity;->mediaPlaying:Z

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->applyAwake()V

    return-void
.end method

.method public onPositionState(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;Lorg/mozilla/geckoview/MediaSession$PositionState;)V
    .registers 5

    # Stale disposal/session recovery guard. Crash callback intentionally allows closed current session.
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-virtual {v0, p1, p2}, Lcom/kannova/app/GeckoBrowser;->acceptMediaSession(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)Z
    move-result v0
    if-nez v0, :k399_accept
    return-void
    :k399_accept

    .line 93
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-object p3, p1, Lcom/kannova/app/GeckoBrowser;->mediaPosition:Lorg/mozilla/geckoview/MediaSession$PositionState;

    return-void
.end method

.method public onStop(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .registers 4

    # Stale disposal/session recovery guard. Crash callback intentionally allows closed current session.
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-virtual {v0, p1, p2}, Lcom/kannova/app/GeckoBrowser;->acceptMediaSession(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)Z
    move-result v0
    if-nez v0, :k399_accept
    return-void
    :k399_accept

    .line 91
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/kannova/app/MainActivity;->mediaPlaying:Z

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$4;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->applyAwake()V

    return-void
.end method
