.class final Lcom/kannova/app/SiteStorage399;
.super Ljava/lang/Object;
.source "SiteStorage399.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/SiteStorage399$Request;
    }
.end annotation


# instance fields
.field private final a:Lcom/kannova/app/MainActivity;

.field private final attempted:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final b:Lcom/kannova/app/GeckoBrowser;

.field private last:J

.field private pending:Lcom/kannova/app/SiteStorage399$Request;


# direct methods
.method constructor <init>(Lcom/kannova/app/GeckoBrowser;)V
    .registers 3

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/SiteStorage399;->attempted:Ljava/util/HashSet;

    .line 20
    iput-object p1, p0, Lcom/kannova/app/SiteStorage399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iput-object p1, p0, Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;

    return-void
.end method

.method static synthetic access$0(Lcom/kannova/app/SiteStorage399;)Lcom/kannova/app/MainActivity;
    .registers 1

    .line 16
    iget-object p0, p0, Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;

    return-object p0
.end method

.method static synthetic access$1(Lcom/kannova/app/SiteStorage399;)Lcom/kannova/app/GeckoBrowser;
    .registers 1

    .line 15
    iget-object p0, p0, Lcom/kannova/app/SiteStorage399;->b:Lcom/kannova/app/GeckoBrowser;

    return-object p0
.end method

.method static synthetic access$2(Lcom/kannova/app/SiteStorage399;)Lcom/kannova/app/SiteStorage399$Request;
    .registers 1

    .line 17
    iget-object p0, p0, Lcom/kannova/app/SiteStorage399;->pending:Lcom/kannova/app/SiteStorage399$Request;

    return-object p0
.end method

.method static synthetic access$3(Lcom/kannova/app/SiteStorage399;Lcom/kannova/app/SiteStorage399$Request;)V
    .registers 2

    .line 17
    iput-object p1, p0, Lcom/kannova/app/SiteStorage399;->pending:Lcom/kannova/app/SiteStorage399$Request;

    return-void
.end method

.method static synthetic access$4(Lcom/kannova/app/SiteStorage399;Lorg/mozilla/geckoview/GeckoSession;)Z
    .registers 2

    .line 21
    invoke-direct {p0, p1}, Lcom/kannova/app/SiteStorage399;->active(Lorg/mozilla/geckoview/GeckoSession;)Z

    move-result p0

    return p0
.end method

.method private active(Lorg/mozilla/geckoview/GeckoSession;)Z
    .registers 4

    .line 22
    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, p0, Lcom/kannova/app/SiteStorage399;->b:Lcom/kannova/app/GeckoBrowser;

    if-ne v0, v1, :cond_42

    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-boolean v0, v0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-nez v0, :cond_42

    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-ne v0, p1, :cond_42

    if-eqz p1, :cond_42

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result p1

    if-eqz p1, :cond_42

    iget-object p1, p0, Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p1, p1, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    if-nez p1, :cond_42

    .line 23
    iget-object p1, p0, Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_42

    iget-object p1, p0, Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_42

    iget-object p1, p0, Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_42

    .line 22
    const/4 p1, 0x1

    return p1

    :cond_42
    const/4 p1, 0x0

    return p1
.end method

.method private static answer(I)Lorg/mozilla/geckoview/GeckoResult;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 25
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method cancel(Z)V
    .registers 4

    .line 41
    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->pending:Lcom/kannova/app/SiteStorage399$Request;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->pending:Lcom/kannova/app/SiteStorage399$Request;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/kannova/app/SiteStorage399$Request;->finish(Z)V

    .line 42
    :cond_a
    if-eqz p1, :cond_15

    iget-object p1, p0, Lcom/kannova/app/SiteStorage399;->attempted:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->clear()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/kannova/app/SiteStorage399;->last:J

    .line 43
    :cond_15
    return-void
.end method

.method request(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 16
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

    .line 27
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x2

    if-ne v0, v1, :cond_b6

    if-eqz p2, :cond_b6

    iget v0, p2, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    const/16 v1, 0x8

    if-eq v0, v1, :cond_15

    goto/16 :goto_b6

    .line 28
    :cond_15
    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->thirdCookies:Z

    const/4 v1, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_2b

    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;

    iget-object v4, p0, Lcom/kannova/app/SiteStorage399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v4, v4, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/kannova/app/MainActivity;->isException(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2b

    move v10, v3

    goto :goto_2c

    :cond_2b
    move v10, v1

    .line 29
    :goto_2c
    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v4, v0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    iget-object v5, p2, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->uri:Ljava/lang/String;

    iget-object v6, p2, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->thirdPartyOrigin:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/kannova/app/SiteStorage399;->active(Lorg/mozilla/geckoview/GeckoSession;)Z

    move-result v7

    iget-boolean v0, p2, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->privateMode:Z

    if-nez v0, :cond_44

    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_44

    move v8, v3

    goto :goto_45

    :cond_44
    move v8, v1

    :goto_45
    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;

    iget v9, v0, Lcom/kannova/app/MainActivity;->level:I

    invoke-static/range {v4 .. v10}, Lcom/kannova/app/SiteStoragePolicy399;->decision(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZIZ)I

    move-result v0

    .line 30
    const/4 v4, 0x3

    if-eq v0, v4, :cond_55

    invoke-static {v0}, Lcom/kannova/app/SiteStorage399;->answer(I)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 31
    :cond_55
    iget-object v0, p2, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->uri:Ljava/lang/String;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->thirdPartyOrigin:Ljava/lang/String;

    invoke-static {v0, p2}, Lcom/kannova/app/SiteStoragePolicy399;->requestingOrigin(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 32
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    .line 33
    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->inMenu:Z

    if-nez v0, :cond_b1

    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_b1

    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->blocksRemote(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_b1

    .line 34
    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->attempted:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v4

    iget-wide v5, p0, Lcom/kannova/app/SiteStorage399;->last:J

    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->attempted:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v9

    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->pending:Lcom/kannova/app/SiteStorage399$Request;

    if-eqz v0, :cond_8b

    move v10, v1

    goto :goto_8c

    :cond_8b
    move v10, v3

    :goto_8c
    move-wide v7, v11

    invoke-static/range {v4 .. v10}, Lcom/kannova/app/SiteStoragePolicy399;->canPrompt(IJJZZ)Z

    move-result v0

    if-nez v0, :cond_94

    goto :goto_b1

    .line 35
    :cond_94
    iget-object v0, p0, Lcom/kannova/app/SiteStorage399;->attempted:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iput-wide v11, p0, Lcom/kannova/app/SiteStorage399;->last:J

    .line 36
    new-instance v0, Lcom/kannova/app/SiteStorage399$Request;

    iget-object v1, p0, Lcom/kannova/app/SiteStorage399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-direct {v0, p0, p1, v1, p2}, Lcom/kannova/app/SiteStorage399$Request;-><init>(Lcom/kannova/app/SiteStorage399;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/kannova/app/SiteStorage399;->pending:Lcom/kannova/app/SiteStorage399$Request;

    .line 37
    :try_start_a6
    invoke-virtual {v0}, Lcom/kannova/app/SiteStorage399$Request;->show()V
    :try_end_a9
    .catch Ljava/lang/RuntimeException; {:try_start_a6 .. :try_end_a9} :catch_aa

    goto :goto_ae

    :catch_aa
    move-exception p1

    invoke-virtual {v0, v3}, Lcom/kannova/app/SiteStorage399$Request;->finish(Z)V

    .line 38
    :goto_ae
    iget-object p1, v0, Lcom/kannova/app/SiteStorage399$Request;->result:Lorg/mozilla/geckoview/GeckoResult;

    return-object p1

    .line 34
    :cond_b1
    :goto_b1
    invoke-static {v2}, Lcom/kannova/app/SiteStorage399;->answer(I)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 27
    :cond_b6
    :goto_b6
    invoke-static {v2}, Lcom/kannova/app/SiteStorage399;->answer(I)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
