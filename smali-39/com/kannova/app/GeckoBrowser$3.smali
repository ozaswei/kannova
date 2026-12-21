.class Lcom/kannova/app/GeckoBrowser$3;
.super Ljava/lang/Object;
.source "GeckoBrowser.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;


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

    .line 80
    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onCrash$0$com-kannova-app-GeckoBrowser$3()V
    .registers 3

    .line 84
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-boolean v0, v0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;

    if-ne v0, v1, :cond_15

    iget-object v0, v1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->recoverEngine()V

    :cond_15
    return-void
.end method

.method synthetic lambda$onKill$1$com-kannova-app-GeckoBrowser$3()V
    .registers 3

    .line 85
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-boolean v0, v0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;

    if-ne v0, v1, :cond_15

    iget-object v0, v1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->recoverEngine()V

    :cond_15
    return-void
.end method

.method public onCrash(Lorg/mozilla/geckoview/GeckoSession;)V
    .registers 4

    # Stale disposal/session recovery guard. Crash callback intentionally allows closed current session.
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-virtual {v0, p1}, Lcom/kannova/app/GeckoBrowser;->ownsSession(Lorg/mozilla/geckoview/GeckoSession;)Z
    move-result v0
    if-nez v0, :k399_accept
    return-void
    :k399_accept

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->dispose(Lcom/kannova/app/GeckoBrowser;)V

    .line 84
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/kannova/app/GeckoBrowser$3$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/kannova/app/GeckoBrowser$3$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/GeckoBrowser$3;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onExternalResponse(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebResponse;)V
    .registers 8

    # Stale disposal/session recovery guard. Crash callback intentionally allows closed current session.
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-virtual {v0, p1}, Lcom/kannova/app/GeckoBrowser;->acceptSession(Lorg/mozilla/geckoview/GeckoSession;)Z
    move-result v0
    if-nez v0, :k399_accept
    goto :try_start_1f
    :k399_accept

    .line 83
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, p2, Lorg/mozilla/geckoview/WebResponse;->uri:Ljava/lang/String;

    iget-object v1, p2, Lorg/mozilla/geckoview/WebResponse;->headers:Ljava/util/Map;

    const-string v2, "Content-Disposition"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p2, Lorg/mozilla/geckoview/WebResponse;->headers:Ljava/util/Map;

    const-string v3, "Content-Type"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, ""

    invoke-virtual {p1, v0, v3, v1, v2}, Lcom/kannova/app/MainActivity;->confirmDownload(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :try_start_1f
    iget-object p1, p2, Lorg/mozilla/geckoview/WebResponse;->body:Ljava/io/InputStream;

    if-eqz p1, :cond_28

    iget-object p1, p2, Lorg/mozilla/geckoview/WebResponse;->body:Ljava/io/InputStream;

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_28} :catch_28

    :catch_28
    :cond_28
    return-void
.end method

.method public onFullScreen(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .registers 4

    # Stale disposal/session recovery guard. Crash callback intentionally allows closed current session.
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-virtual {v0, p1}, Lcom/kannova/app/GeckoBrowser;->acceptVisibleMedia(Lorg/mozilla/geckoview/GeckoSession;)Z
    move-result v0
    if-nez v0, :k399_accept
    return-void
    :k399_accept

    .line 82
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1, p2}, Lcom/kannova/app/MainActivity;->fullscreenChanged(Z)V

    return-void
.end method

.method public onKill(Lorg/mozilla/geckoview/GeckoSession;)V
    .registers 4

    # Stale disposal/session recovery guard. Crash callback intentionally allows closed current session.
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-virtual {v0, p1}, Lcom/kannova/app/GeckoBrowser;->ownsSession(Lorg/mozilla/geckoview/GeckoSession;)Z
    move-result v0
    if-nez v0, :k399_accept
    return-void
    :k399_accept

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->dispose(Lcom/kannova/app/GeckoBrowser;)V

    .line 85
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/kannova/app/GeckoBrowser$3$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/kannova/app/GeckoBrowser$3$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/GeckoBrowser$3;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onTitleChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V
    .registers 4

    # Stale disposal/session recovery guard. Crash callback intentionally allows closed current session.
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-virtual {v0, p1}, Lcom/kannova/app/GeckoBrowser;->acceptSession(Lorg/mozilla/geckoview/GeckoSession;)Z
    move-result v0
    if-nez v0, :k399_accept
    return-void
    :k399_accept

    .line 81
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-object p2, p1, Lcom/kannova/app/GeckoBrowser;->title:Ljava/lang/String;

    return-void
.end method
