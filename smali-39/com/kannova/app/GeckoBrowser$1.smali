.class Lcom/kannova/app/GeckoBrowser$1;
.super Ljava/lang/Object;
.source "GeckoBrowser.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;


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

    .line 55
    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onLoadRequest$0$com-kannova-app-GeckoBrowser$1(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)V
    .registers 3

    .line 63
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method public onCanGoBack(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .registers 3

    .line 56
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-boolean p2, p1, Lcom/kannova/app/GeckoBrowser;->back:Z

    return-void
.end method

.method public onCanGoForward(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .registers 3

    .line 57
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-boolean p2, p1, Lcom/kannova/app/GeckoBrowser;->forward:Z

    return-void
.end method

.method public onLoadRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0, p2}, Lcom/kannova/app/NavGuard39a;->load(Lcom/kannova/app/GeckoBrowser;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;
    move-result-object v0
    return-object v0
.end method

.method public onLoadError(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 5
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0, p2, p3}, Lcom/kannova/app/NavGuard39a;->loadError(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)V
    const/4 v0, 0x0
    return-object v0
.end method

.method public onLocationChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/util/List;Ljava/lang/Boolean;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;",
            ">;",
            "Ljava/lang/Boolean;",
            ")V"
        }
    .end annotation

    invoke-static {p3}, Lcom/kannova/app/Location418;->document(Ljava/util/List;)V
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0, p2}, Lcom/kannova/app/NavGuard39a;->location(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)V
    invoke-static {v0, p2}, Lcom/kannova/app/VoiceControl399;->location(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)V

    .line 71
    invoke-static {p2}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_7

    goto :goto_62

    :cond_7
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iget-object p3, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-object p2, p3, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    iget-object p3, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p3, p3, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iput-object p2, p3, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    iget-object p3, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p3, p3, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iput-object p2, p3, Lcom/kannova/app/MainActivity;->topUrl:Ljava/lang/String;

    if-nez p1, :cond_62

    .line 72
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-boolean p1, p1, Lcom/kannova/app/GeckoBrowser;->loading:Z

    if-nez p1, :cond_62

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget p3, p1, Lcom/kannova/app/GeckoBrowser;->filterGeneration:I

    add-int/lit8 p3, p3, 0x1

    iput p3, p1, Lcom/kannova/app/GeckoBrowser;->filterGeneration:I

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;

    const-string p3, ""

    iput-object p3, p1, Lcom/kannova/app/GeckoBrowser;->syncInFlight:Ljava/lang/String;

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-eqz p1, :cond_51

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->portUrl:Ljava/lang/String;

    invoke-static {p1}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_51

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-object p2, p1, Lcom/kannova/app/GeckoBrowser;->portUrl:Ljava/lang/String;

    :cond_51
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1, p2}, Lcom/kannova/app/MainActivity;->pageFinished(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->config()V

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->syncFilterRules()V

    :cond_62
    :goto_62
    return-void
.end method

.method public onNewSession(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;"
        }
    .end annotation

    const/4 p1, 0x0

    .line 69
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
