.class Lcom/kannova/app/Upstream399$Options$1;
.super Ljava/lang/Object;
.source "Upstream399.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/Upstream399$Options;->show(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kannova/app/Upstream399$Options;


# direct methods
.method constructor <init>(Lcom/kannova/app/Upstream399$Options;)V
    .registers 2

    .line 499
    iput-object p1, p0, Lcom/kannova/app/Upstream399$Options$1;->this$1:Lcom/kannova/app/Upstream399$Options;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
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

    .line 500
    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options$1;->this$1:Lcom/kannova/app/Upstream399$Options;

    invoke-virtual {v0, p1}, Lcom/kannova/app/Upstream399$Options;->validOption(Lorg/mozilla/geckoview/GeckoSession;)Z

    move-result p1

    if-eqz p1, :cond_19

    iget-object p1, p0, Lcom/kannova/app/Upstream399$Options$1;->this$1:Lcom/kannova/app/Upstream399$Options;

    iget-object p1, p1, Lcom/kannova/app/Upstream399$Options;->base:Ljava/lang/String;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    # invokes: Lcom/kannova/app/Upstream399;->sameExtensionOrigin(Ljava/lang/String;Ljava/lang/String;)Z
    invoke-static {p1, p2}, Lcom/kannova/app/Upstream399;->access$5(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_19

    invoke-static {}, Lorg/mozilla/geckoview/GeckoResult;->allow()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    goto :goto_1d

    :cond_19
    invoke-static {}, Lorg/mozilla/geckoview/GeckoResult;->deny()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    :goto_1d
    return-object p1
.end method

.method public onLocationChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/util/List;Ljava/lang/Boolean;)V
    .registers 5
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

    .line 501
    iget-object p3, p0, Lcom/kannova/app/Upstream399$Options$1;->this$1:Lcom/kannova/app/Upstream399$Options;

    invoke-virtual {p3, p1}, Lcom/kannova/app/Upstream399$Options;->validOption(Lorg/mozilla/geckoview/GeckoSession;)Z

    move-result p1

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/kannova/app/Upstream399$Options$1;->this$1:Lcom/kannova/app/Upstream399$Options;

    iput-object p2, p1, Lcom/kannova/app/Upstream399$Options;->currentUri:Ljava/lang/String;

    :cond_c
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

    .line 502
    const/4 p1, 0x0

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
