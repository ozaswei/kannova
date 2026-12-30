.class Lcom/kannova/app/GeckoBrowser$6;
.super Ljava/lang/Object;
.source "GeckoBrowser.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;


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

    .line 97
    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser$6;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAndroidPermissionsRequest(Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;)V
    .locals 1

    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser$6;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-static {p0,p1,p2,p3}, Lcom/kannova/app/Location418;->android(Lcom/kannova/app/GeckoBrowser;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;)Z
    move-result v0
    if-eqz v0, :media418
    return-void
    :media418
    invoke-static/range {p0 .. p3}, Lcom/kannova/app/VoiceControl399;->androidRequest(Lcom/kannova/app/GeckoBrowser;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;)V
    return-void
.end method

.method public onContentPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget v0, p2, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I
    if-nez v0, :other418
    iget-object v0,p0,Lcom/kannova/app/GeckoBrowser$6;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0,p1,p2}, Lcom/kannova/app/Location418;->ask(Lcom/kannova/app/GeckoBrowser;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;)Lorg/mozilla/geckoview/GeckoResult;
    move-result-object v0
    return-object v0
    :other418
    const/16 v1, 0x8
    if-ne v0, v1, :storage399_unchanged
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$6;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0, p1, p2}, Lcom/kannova/app/NavGuard39a;->storageAccess(Lcom/kannova/app/GeckoBrowser;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;)Lorg/mozilla/geckoview/GeckoResult;
    move-result-object v0
    return-object v0
    :storage399_unchanged
    .line 104
    iget p1, p2, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    const/4 v0, 0x4

    const/4 v1, 0x1

    if-eq p1, v0, :cond_13

    iget p1, p2, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    const/4 v0, 0x5

    if-eq p1, v0, :cond_13

    iget p1, p2, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    const/4 v0, 0x6

    if-ne p1, v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p1, 0x2

    goto :goto_14

    :cond_13
    :goto_13
    move p1, v1

    .line 105
    :goto_14
    iget p2, p2, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    const/16 v0, 0x8

    if-ne p2, v0, :cond_31

    iget-object p2, p0, Lcom/kannova/app/GeckoBrowser$6;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p2, p2, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$6;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p2, v0}, Lcom/kannova/app/MainActivity;->isException(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_32

    iget-object p2, p0, Lcom/kannova/app/GeckoBrowser$6;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p2, p2, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p2, p2, Lcom/kannova/app/MainActivity;->thirdCookies:Z

    if-eqz p2, :cond_31

    goto :goto_32

    :cond_31
    move v1, p1

    .line 106
    :cond_32
    :goto_32
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public onMediaPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;)V
    .locals 0

    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser$6;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-static/range {p0 .. p5}, Lcom/kannova/app/VoiceControl399;->mediaRequest(Lcom/kannova/app/GeckoBrowser;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;)V
    return-void
.end method
