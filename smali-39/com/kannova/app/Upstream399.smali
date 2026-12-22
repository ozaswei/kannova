.class final Lcom/kannova/app/Upstream399;
.super Ljava/lang/Object;
.source "Upstream399.java"

# interfaces
.implements Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;
.implements Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;
.implements Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/Upstream399$Answer;,
        Lcom/kannova/app/Upstream399$Lease;,
        Lcom/kannova/app/Upstream399$Options;
    }
.end annotation


# static fields
.field private static final FILES:[Ljava/lang/String;

.field private static final IDS:[Ljava/lang/String;

.field private static final MAX_BYTES:J = 0x1000000L

.field private static final NAMES:[Ljava/lang/String;

.field private static final SHA:[Ljava/lang/String;

.field static final SPONSOR:Ljava/lang/String; = "sponsorBlocker@ajay.app"

.field static final UBO:Ljava/lang/String; = "uBlock0@raymondhill.net"

.field private static final VERSIONS:[Ljava/lang/String;

.field private static manager:Lcom/kannova/app/Upstream399;


# instance fields
.field private final controller:Lorg/mozilla/geckoview/WebExtensionController;

.field private current:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/kannova/app/GeckoBrowser;",
            ">;"
        }
    .end annotation
.end field

.field private final installed:[Lorg/mozilla/geckoview/WebExtension;

.field private inventoryKnown:Z

.field private lease:Lcom/kannova/app/Upstream399$Lease;

.field private final main:Landroid/os/Handler;

.field private options:Lcom/kannova/app/Upstream399$Options;

.field private processBlocked:Z

.field private final refreshCompletions:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private refreshId:J

.field private refreshInFlight:Z

.field private resourceRetry:[Z

.field private revision:J

.field private final started:[Z

.field private status:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 25
    const-string v0, "uBlock0@raymondhill.net"

    const-string v1, "sponsorBlocker@ajay.app"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/kannova/app/Upstream399;->IDS:[Ljava/lang/String;

    .line 26
    const-string v0, "uBlock Origin"

    const-string v1, "SponsorBlock"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/kannova/app/Upstream399;->NAMES:[Ljava/lang/String;

    .line 27
    const-string v0, "1.77.4"

    const-string v1, "6.1.7"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/kannova/app/Upstream399;->VERSIONS:[Ljava/lang/String;

    .line 28
    const-string v0, "ublock-origin-1.77.4.xpi"

    const-string v1, "sponsorblock-6.1.7.xpi"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/kannova/app/Upstream399;->FILES:[Ljava/lang/String;

    .line 29
    const-string v0, "5ffd52b863d5a02a639423e90252f7a7f8866c5599e360970f4d1f69dfc4b74a"

    const-string v1, "0d50e1632c6f15ee15a543e670e1c572974605a5c02622916e08e026803df83f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/kannova/app/Upstream399;->SHA:[Ljava/lang/String;

    .line 31
    return-void
.end method

.method private constructor <init>(Lorg/mozilla/geckoview/WebExtensionController;)V
    .registers 4

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/kannova/app/Upstream399;->main:Landroid/os/Handler;

    .line 34
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/kannova/app/Upstream399;->current:Ljava/lang/ref/WeakReference;

    .line 35
    const/4 v0, 0x2

    new-array v1, v0, [Lorg/mozilla/geckoview/WebExtension;

    iput-object v1, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    .line 36
    new-array v1, v0, [Z

    iput-object v1, p0, Lcom/kannova/app/Upstream399;->started:[Z

    .line 37
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/kannova/app/Upstream399;->refreshCompletions:Ljava/util/ArrayList;

    .line 40
    const-string v1, "Checking Gecko extension inventory"

    iput-object v1, p0, Lcom/kannova/app/Upstream399;->status:Ljava/lang/String;

    .line 56
    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/kannova/app/Upstream399;->resourceRetry:[Z

    .line 58
    iput-object p1, p0, Lcom/kannova/app/Upstream399;->controller:Lorg/mozilla/geckoview/WebExtensionController;

    .line 59
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/WebExtensionController;->setPromptDelegate(Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;)V

    .line 60
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/WebExtensionController;->setAddonManagerDelegate(Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;)V

    .line 61
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/WebExtensionController;->setExtensionProcessDelegate(Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;)V

    .line 62
    return-void
.end method

.method static synthetic access$0(Lcom/kannova/app/Upstream399;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/kannova/app/Upstream399;->processBlocked:Z

    return p0
.end method

.method static synthetic access$1(Lcom/kannova/app/Upstream399;)Lcom/kannova/app/Upstream399$Options;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/kannova/app/Upstream399;->options:Lcom/kannova/app/Upstream399$Options;

    return-object p0
.end method

.method static synthetic access$10(Lcom/kannova/app/Upstream399;)Ljava/lang/ref/WeakReference;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/kannova/app/Upstream399;->current:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$2(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;)Z
    .registers 2

    .line 79
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3(Lcom/kannova/app/Upstream399;)[Lorg/mozilla/geckoview/WebExtension;
    .registers 1

    .line 35
    iget-object p0, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    return-object p0
.end method

.method static synthetic access$4(Lorg/mozilla/geckoview/WebExtension;I)Z
    .registers 2

    .line 105
    invoke-static {p0, p1}, Lcom/kannova/app/Upstream399;->authentic(Lorg/mozilla/geckoview/WebExtension;I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$5(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 483
    invoke-static {p0, p1}, Lcom/kannova/app/Upstream399;->sameExtensionOrigin(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$6()[Ljava/lang/String;
    .registers 1

    .line 26
    sget-object v0, Lcom/kannova/app/Upstream399;->NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$7(Lcom/kannova/app/Upstream399;)V
    .registers 1

    .line 488
    invoke-direct {p0}, Lcom/kannova/app/Upstream399;->closeOptions()V

    return-void
.end method

.method static synthetic access$8(Lcom/kannova/app/Upstream399;)Lorg/mozilla/geckoview/WebExtensionController;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/kannova/app/Upstream399;->controller:Lorg/mozilla/geckoview/WebExtensionController;

    return-object p0
.end method

.method static synthetic access$9(Lcom/kannova/app/Upstream399;)Landroid/os/Handler;
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/kannova/app/Upstream399;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static active(Lcom/kannova/app/GeckoBrowser;Z)V
    .registers 5

    .line 83
    sget-object v0, Lcom/kannova/app/Upstream399;->manager:Lcom/kannova/app/Upstream399;

    .line 84
    if-nez v0, :cond_5

    return-void

    .line 85
    :cond_5
    const/4 v1, 0x0

    if-nez p1, :cond_2d

    .line 86
    iget-object p1, v0, Lcom/kannova/app/Upstream399;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, p0, :cond_1b

    iget-object p1, v0, Lcom/kannova/app/Upstream399;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->clear()V

    invoke-direct {v0}, Lcom/kannova/app/Upstream399;->closeOptions()V

    invoke-direct {v0, p0}, Lcom/kannova/app/Upstream399;->cancelFor(Lcom/kannova/app/GeckoBrowser;)V

    .line 87
    :cond_1b
    :try_start_1b
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result p1

    if-eqz p1, :cond_2c

    iget-object p1, v0, Lcom/kannova/app/Upstream399;->controller:Lorg/mozilla/geckoview/WebExtensionController;

    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1, p0, v1}, Lorg/mozilla/geckoview/WebExtensionController;->setTabActive(Lorg/mozilla/geckoview/GeckoSession;Z)V
    :try_end_2a
    .catch Ljava/lang/RuntimeException; {:try_start_1b .. :try_end_2a} :catch_2b

    goto :goto_2c

    :catch_2b
    move-exception p0

    .line 88
    :cond_2c
    :goto_2c
    return-void

    .line 90
    :cond_2d
    invoke-direct {v0, p0}, Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z

    move-result p1

    if-eqz p1, :cond_73

    iget-boolean p1, p0, Lcom/kannova/app/GeckoBrowser;->nativeOwnsForeground399:Z

    if-nez p1, :cond_73

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p1, p1, Lcom/kannova/app/MainActivity;->activityResumed399:Z

    if-nez p1, :cond_3e

    goto :goto_73

    .line 91
    :cond_3e
    iget-object p1, v0, Lcom/kannova/app/Upstream399;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/kannova/app/GeckoBrowser;

    .line 92
    if-eqz p1, :cond_4d

    if-eq p1, p0, :cond_4d

    invoke-static {p1, v1}, Lcom/kannova/app/Upstream399;->active(Lcom/kannova/app/GeckoBrowser;Z)V

    .line 93
    :cond_4d
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, v0, Lcom/kannova/app/Upstream399;->current:Ljava/lang/ref/WeakReference;

    .line 94
    :try_start_54
    iget-object p1, v0, Lcom/kannova/app/Upstream399;->controller:Lorg/mozilla/geckoview/WebExtensionController;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, Lorg/mozilla/geckoview/WebExtensionController;->setTabActive(Lorg/mozilla/geckoview/GeckoSession;Z)V
    :try_end_5c
    .catch Ljava/lang/RuntimeException; {:try_start_54 .. :try_end_5c} :catch_5d

    goto :goto_5e

    :catch_5d
    move-exception p1

    .line 95
    :goto_5e
    iget-boolean p1, v0, Lcom/kannova/app/Upstream399;->inventoryKnown:Z

    if-nez p1, :cond_72

    iget-boolean p1, v0, Lcom/kannova/app/Upstream399;->refreshInFlight:Z

    if-nez p1, :cond_72

    iget-object p1, v0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    if-nez p1, :cond_72

    new-instance p1, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda31;

    invoke-direct {p1, v0, p0}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda31;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;)V

    invoke-direct {v0, p1}, Lcom/kannova/app/Upstream399;->refresh(Ljava/lang/Runnable;)V

    .line 96
    :cond_72
    return-void

    .line 90
    :cond_73
    :goto_73
    return-void
.end method

.method private static activeMetadata(Lorg/mozilla/geckoview/WebExtension;I)Z
    .registers 2

    .line 113
    invoke-static {p0, p1}, Lcom/kannova/app/Upstream399;->authentic(Lorg/mozilla/geckoview/WebExtension;I)Z

    move-result p1

    if-eqz p1, :cond_14

    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget-boolean p1, p1, Lorg/mozilla/geckoview/WebExtension$MetaData;->enabled:Z

    if-eqz p1, :cond_14

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget p0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->disabledFlags:I

    if-nez p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method private afterLocalConsent(Lcom/kannova/app/GeckoBrowser;Ljava/lang/Runnable;I)V
    .registers 6

    .line 307
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z

    move-result v0

    if-eqz v0, :cond_4e

    iget-object v0, p0, Lcom/kannova/app/Upstream399;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_4e

    iget-object v0, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->activityResumed399:Z

    if-eqz v0, :cond_4e

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->managerVisible(Lcom/kannova/app/GeckoBrowser;)Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 308
    iget-object v0, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_4e

    iget-boolean v0, p0, Lcom/kannova/app/Upstream399;->inventoryKnown:Z

    if-eqz v0, :cond_4e

    iget-boolean v0, p0, Lcom/kannova/app/Upstream399;->refreshInFlight:Z

    if-nez v0, :cond_4e

    iget-object v0, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    if-eqz v0, :cond_2d

    goto :goto_4e

    .line 309
    :cond_2d
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->canStart(Lcom/kannova/app/GeckoBrowser;)Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void

    .line 310
    :cond_37
    if-lez p3, :cond_46

    iget-object v0, p0, Lcom/kannova/app/Upstream399;->main:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda10;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;Ljava/lang/Runnable;I)V

    const-wide/16 p1, 0x32

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_4d

    .line 311
    :cond_46
    const-string p2, "Window focus was not restored; no operation started"

    iput-object p2, p0, Lcom/kannova/app/Upstream399;->status:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->redraw(Lcom/kannova/app/GeckoBrowser;)V

    .line 312
    :goto_4d
    return-void

    .line 308
    :cond_4e
    :goto_4e
    return-void
.end method

.method static appendPrivacy(Lcom/kannova/app/ControlCenter;)V
    .registers 4

    .line 223
    const-string v0, "Extensions"

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    .line 224
    const-string v0, "Manage uBlock Origin & SponsorBlock"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 225
    new-instance v1, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda19;-><init>(Lcom/kannova/app/ControlCenter;)V

    .line 224
    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v2, v1}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    .line 226
    return-void
.end method

.method private askInstall(Lcom/kannova/app/GeckoBrowser;I)V
    .registers 6

    .line 314
    iget-boolean v0, p0, Lcom/kannova/app/Upstream399;->processBlocked:Z

    if-nez v0, :cond_5f

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->canStart(Lcom/kannova/app/GeckoBrowser;)Z

    move-result v0

    if-eqz v0, :cond_5f

    iget-object v0, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    aget-object v0, v0, p2

    if-eqz v0, :cond_11

    goto :goto_5f

    .line 315
    :cond_11
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 316
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Install "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/kannova/app/Upstream399;->NAMES:[Ljava/lang/String;

    aget-object v2, v2, p2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/kannova/app/Upstream399;->VERSIONS:[Ljava/lang/String;

    aget-object v2, v2, p2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 317
    const-string v1, "Review the browser permissions on the next screen. This Mozilla-signed extension is optional. Kannova does not grant private browsing or optional telemetry access."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 318
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0, p1, p2}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda32;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;I)V

    const-string p1, "Continue"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 315
    invoke-static {p1}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    .line 321
    return-void

    .line 314
    :cond_5f
    :goto_5f
    return-void
.end method

.method static attach(Lcom/kannova/app/GeckoBrowser;)V
    .registers 4

    .line 73
    :try_start_0
    sget-object v0, Lcom/kannova/app/Upstream399;->manager:Lcom/kannova/app/Upstream399;

    if-nez v0, :cond_9

    sget-object v0, Lcom/kannova/app/GeckoBrowser;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-static {v0}, Lcom/kannova/app/Upstream399;->prepare(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 74
    :cond_9
    sget-object v0, Lcom/kannova/app/Upstream399;->manager:Lcom/kannova/app/Upstream399;

    if-nez v0, :cond_e

    return-void

    .line 75
    :cond_e
    sget-object v0, Lcom/kannova/app/Upstream399;->manager:Lcom/kannova/app/Upstream399;

    .line 76
    iget-object v1, v0, Lcom/kannova/app/Upstream399;->main:Landroid/os/Handler;

    new-instance v2, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda30;

    invoke-direct {v2, v0, p0}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda30;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1a
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_1a} :catch_1b

    goto :goto_1c

    .line 77
    :catch_1b
    move-exception p0

    :goto_1c
    nop

    .line 78
    return-void
.end method

.method private static authentic(Lorg/mozilla/geckoview/WebExtension;I)Z
    .registers 2

    .line 106
    invoke-static {p0, p1}, Lcom/kannova/app/Upstream399;->expected(Lorg/mozilla/geckoview/WebExtension;I)Z

    move-result p1

    if-eqz p1, :cond_f

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget p0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->signedState:I

    const/4 p1, 0x2

    if-ne p0, p1, :cond_f

    const/4 p0, 0x1

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method private beginInstall(Lcom/kannova/app/GeckoBrowser;I)V
    .registers 11

    .line 323
    iget-boolean v0, p0, Lcom/kannova/app/Upstream399;->processBlocked:Z

    if-nez v0, :cond_40

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->canStart(Lcom/kannova/app/GeckoBrowser;)Z

    move-result v0

    if-eqz v0, :cond_40

    iget-object v0, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    aget-object v0, v0, p2

    if-eqz v0, :cond_11

    goto :goto_40

    .line 324
    :cond_11
    new-instance v5, Lcom/kannova/app/Upstream399$Lease;

    iget-object v0, p0, Lcom/kannova/app/Upstream399;->resourceRetry:[Z

    aget-boolean v0, v0, p2

    const-string v1, "install"

    invoke-direct {v5, p2, p1, v1, v0}, Lcom/kannova/app/Upstream399$Lease;-><init>(ILcom/kannova/app/GeckoBrowser;Ljava/lang/String;Z)V

    .line 325
    iput-object v5, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    const-string v0, "Verifying pinned package SHA-256"

    iput-object v0, p0, Lcom/kannova/app/Upstream399;->status:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->redraw(Lcom/kannova/app/GeckoBrowser;)V

    .line 326
    iget-object v0, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 327
    new-instance v0, Ljava/lang/Thread;

    new-instance v7, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda0;

    move-object v1, v7

    move-object v2, p0

    move v4, p2

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/Upstream399;Landroid/content/Context;ILcom/kannova/app/Upstream399$Lease;Lcom/kannova/app/GeckoBrowser;)V

    .line 355
    nop

    .line 327
    const-string p1, "Kannova signed extension verification"

    invoke-direct {v0, v7, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 355
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 356
    return-void

    .line 323
    :cond_40
    :goto_40
    return-void
.end method

.method static busy(Lcom/kannova/app/MainActivity;)Z
    .registers 2

    .line 228
    sget-object v0, Lcom/kannova/app/Upstream399;->manager:Lcom/kannova/app/Upstream399;

    if-eqz v0, :cond_16

    sget-object v0, Lcom/kannova/app/Upstream399;->manager:Lcom/kannova/app/Upstream399;

    iget-object v0, v0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    if-eqz v0, :cond_16

    sget-object v0, Lcom/kannova/app/Upstream399;->manager:Lcom/kannova/app/Upstream399;

    iget-object v0, v0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    iget-object v0, v0, Lcom/kannova/app/Upstream399$Lease;->browser:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    if-ne v0, p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private canStart(Lcom/kannova/app/GeckoBrowser;)Z
    .registers 3

    .line 303
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/kannova/app/Upstream399;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_34

    iget-object v0, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->activityResumed399:Z

    if-eqz v0, :cond_34

    iget-object v0, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_34

    .line 304
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->managerVisible(Lcom/kannova/app/GeckoBrowser;)Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->localFocus(Lcom/kannova/app/GeckoBrowser;)Z

    move-result p1

    if-eqz p1, :cond_34

    iget-boolean p1, p0, Lcom/kannova/app/Upstream399;->inventoryKnown:Z

    if-eqz p1, :cond_34

    iget-boolean p1, p0, Lcom/kannova/app/Upstream399;->refreshInFlight:Z

    if-nez p1, :cond_34

    iget-object p1, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    if-nez p1, :cond_34

    .line 303
    const/4 p1, 0x1

    return p1

    :cond_34
    const/4 p1, 0x0

    return p1
.end method

.method private cancelFor(Lcom/kannova/app/GeckoBrowser;)V
    .registers 5

    .line 394
    iget-object v0, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    .line 395
    if-eqz v0, :cond_41

    iget-object v1, v0, Lcom/kannova/app/Upstream399$Lease;->browser:Lcom/kannova/app/GeckoBrowser;

    if-ne v1, p1, :cond_41

    iget-boolean v1, v0, Lcom/kannova/app/Upstream399$Lease;->cancelled:Z

    if-eqz v1, :cond_d

    goto :goto_41

    .line 396
    :cond_d
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/kannova/app/Upstream399$Lease;->cancelled:Z

    .line 397
    iget-object v1, v0, Lcom/kannova/app/Upstream399$Lease;->prompt:Landroid/app/AlertDialog;

    if-eqz v1, :cond_1c

    iget-object v1, v0, Lcom/kannova/app/Upstream399$Lease;->prompt:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/kannova/app/Upstream399$Lease;->prompt:Landroid/app/AlertDialog;

    .line 398
    :cond_1c
    iget-object v1, v0, Lcom/kannova/app/Upstream399$Lease;->result:Lorg/mozilla/geckoview/GeckoResult;

    if-nez v1, :cond_27

    const-string p1, "Cancelled before Gecko installation"

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1}, Lcom/kannova/app/Upstream399;->terminal(Lcom/kannova/app/Upstream399$Lease;Ljava/lang/String;Z)V

    return-void

    .line 399
    :cond_27
    const-string v1, "Cancellation requested; waiting for Gecko acknowledgement"

    iput-object v1, p0, Lcom/kannova/app/Upstream399;->status:Ljava/lang/String;

    .line 400
    :try_start_2b
    iget-object v1, v0, Lcom/kannova/app/Upstream399$Lease;->result:Lorg/mozilla/geckoview/GeckoResult;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoResult;->cancel()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, v0, p1}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda11;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/Upstream399$Lease;Lcom/kannova/app/GeckoBrowser;)V

    new-instance v0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p1}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda12;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;)V

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_3e
    .catch Ljava/lang/RuntimeException; {:try_start_2b .. :try_end_3e} :catch_3f

    goto :goto_40

    .line 401
    :catch_3f
    move-exception p1

    .line 402
    :goto_40
    return-void

    .line 395
    :cond_41
    :goto_41
    return-void
.end method

.method static cancelPending(Lcom/kannova/app/MainActivity;)V
    .registers 2

    .line 231
    invoke-static {p0}, Lcom/kannova/app/Upstream399;->busy(Lcom/kannova/app/MainActivity;)Z

    move-result p0

    if-eqz p0, :cond_11

    sget-object p0, Lcom/kannova/app/Upstream399;->manager:Lcom/kannova/app/Upstream399;

    sget-object v0, Lcom/kannova/app/Upstream399;->manager:Lcom/kannova/app/Upstream399;

    iget-object v0, v0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    iget-object v0, v0, Lcom/kannova/app/Upstream399$Lease;->browser:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0, v0}, Lcom/kannova/app/Upstream399;->cancelFor(Lcom/kannova/app/GeckoBrowser;)V

    .line 232
    :cond_11
    return-void
.end method

.method private changed()V
    .registers 3

    .line 164
    iget-object v0, p0, Lcom/kannova/app/Upstream399;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/kannova/app/GeckoBrowser;

    .line 165
    invoke-direct {p0, v0}, Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 166
    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->config()V

    .line 167
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/kannova/app/Upstream399;->ready(I)Z

    move-result v1

    if-eqz v1, :cond_1e

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/Upstream399;->clearSponsors(Lcom/kannova/app/MainActivity;)V

    goto :goto_27

    .line 168
    :cond_1e
    iget-object v1, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/kannova/app/MainActivity;->maybeSponsors(Ljava/lang/String;)V

    .line 170
    :cond_27
    :goto_27
    return-void
.end method

.method static clearSponsors(Lcom/kannova/app/MainActivity;)V
    .registers 4

    .line 157
    const-string v0, ""

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->sponsorId:Ljava/lang/String;

    .line 158
    iget-object p0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    .line 159
    if-eqz p0, :cond_27

    iget-boolean v0, p0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-eqz v0, :cond_d

    goto :goto_27

    .line 160
    :cond_d
    :try_start_d
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "url"

    iget-object v2, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "sponsorClear"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/kannova/app/GeckoBrowser;->send(Lorg/json/JSONObject;)V
    :try_end_24
    .catch Lorg/json/JSONException; {:try_start_d .. :try_end_24} :catch_25

    goto :goto_26

    .line 161
    :catch_25
    move-exception p0

    .line 162
    :goto_26
    return-void

    .line 159
    :cond_27
    :goto_27
    return-void
.end method

.method private closeOptions()V
    .registers 3

    .line 488
    iget-object v0, p0, Lcom/kannova/app/Upstream399;->options:Lcom/kannova/app/Upstream399$Options;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/kannova/app/Upstream399;->options:Lcom/kannova/app/Upstream399$Options;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/kannova/app/Upstream399$Options;->close()V

    :cond_a
    return-void
.end method

.method static config(Lcom/kannova/app/GeckoBrowser;Lorg/json/JSONObject;I)V
    .registers 7

    .line 131
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0, v0}, Lcom/kannova/app/Upstream399;->readyFor(Lcom/kannova/app/GeckoBrowser;I)Z

    move-result v1

    .line 132
    if-eqz v1, :cond_15

    iget-object v2, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "uboPrimary413"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_15

    const/4 v2, 0x1

    goto :goto_16

    :cond_15
    move v2, v0

    .line 133
    :goto_16
    if-eqz v2, :cond_1d

    const-string v2, "level"

    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 134
    :cond_1d
    const-string v2, "cosmeticLevel"

    if-eqz v1, :cond_22

    move p2, v0

    :cond_22
    invoke-virtual {p1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 135
    const-string p2, "sponsorEnabled"

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/kannova/app/Upstream399;->sponsorAllowed(Lcom/kannova/app/MainActivity;Ljava/lang/String;)Z

    move-result p0

    invoke-virtual {p1, p2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_32
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_32} :catch_33

    goto :goto_34

    .line 136
    :catch_33
    move-exception p0

    :goto_34
    nop

    .line 137
    return-void
.end method

.method private continueInstall(Lcom/kannova/app/Upstream399$Lease;)V
    .registers 6

    .line 358
    iget-object v0, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    if-ne v0, p1, :cond_8f

    iget-object v0, p1, Lcom/kannova/app/Upstream399$Lease;->result:Lorg/mozilla/geckoview/GeckoResult;

    if-eqz v0, :cond_a

    goto/16 :goto_8f

    .line 359
    :cond_a
    iget-boolean v0, p0, Lcom/kannova/app/Upstream399;->processBlocked:Z

    if-nez v0, :cond_88

    iget-boolean v0, p1, Lcom/kannova/app/Upstream399$Lease;->cancelled:Z

    if-nez v0, :cond_88

    iget-object v0, p1, Lcom/kannova/app/Upstream399$Lease;->browser:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0, v0}, Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p1, Lcom/kannova/app/Upstream399$Lease;->browser:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->activityResumed399:Z

    if-eqz v0, :cond_88

    iget-boolean v0, p0, Lcom/kannova/app/Upstream399;->inventoryKnown:Z

    if-eqz v0, :cond_88

    iget-object v0, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    iget v1, p1, Lcom/kannova/app/Upstream399$Lease;->index:I

    aget-object v0, v0, v1

    if-eqz v0, :cond_2f

    goto :goto_88

    .line 362
    :cond_2f
    const-string v0, "Waiting for Gecko signature and permission decision"

    iput-object v0, p0, Lcom/kannova/app/Upstream399;->status:Ljava/lang/String;

    .line 364
    :try_start_33
    iget-boolean v0, p1, Lcom/kannova/app/Upstream399$Lease;->resource:Z

    if-eqz v0, :cond_4d

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "resource://android/assets/upstream-extensions/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/kannova/app/Upstream399;->FILES:[Ljava/lang/String;

    iget v2, p1, Lcom/kannova/app/Upstream399$Lease;->index:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_57

    :cond_4d
    iget-object v0, p1, Lcom/kannova/app/Upstream399$Lease;->file:Ljava/io/File;

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 365
    :goto_57
    iget-object v1, p0, Lcom/kannova/app/Upstream399;->controller:Lorg/mozilla/geckoview/WebExtensionController;

    const-string v2, "manager"

    invoke-virtual {v1, v0, v2}, Lorg/mozilla/geckoview/WebExtensionController;->install(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 366
    iput-object v0, p1, Lcom/kannova/app/Upstream399$Lease;->result:Lorg/mozilla/geckoview/GeckoResult;

    .line 367
    new-instance v1, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda16;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/Upstream399$Lease;)V

    .line 376
    new-instance v2, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0, p1}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda17;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/Upstream399$Lease;)V

    .line 367
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 377
    iget-object v0, p0, Lcom/kannova/app/Upstream399;->main:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda18;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/Upstream399$Lease;)V

    .line 379
    nop

    .line 377
    const-wide/32 v2, 0x1d4c0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_7c
    .catch Ljava/lang/RuntimeException; {:try_start_33 .. :try_end_7c} :catch_7d

    .line 380
    goto :goto_87

    :catch_7d
    move-exception v0

    iget-boolean v0, p1, Lcom/kannova/app/Upstream399$Lease;->resource:Z

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "Install request failed"

    invoke-direct {p0, p1, v1, v0}, Lcom/kannova/app/Upstream399;->terminal(Lcom/kannova/app/Upstream399$Lease;Ljava/lang/String;Z)V

    .line 381
    :goto_87
    return-void

    .line 360
    :cond_88
    :goto_88
    const-string v0, "Inventory changed, unavailable or install cancelled"

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/kannova/app/Upstream399;->terminal(Lcom/kannova/app/Upstream399$Lease;Ljava/lang/String;Z)V

    return-void

    .line 358
    :cond_8f
    :goto_8f
    return-void
.end method

.method private static expected(Lorg/mozilla/geckoview/WebExtension;I)Z
    .registers 4

    .line 102
    if-eqz p0, :cond_2c

    sget-object v0, Lcom/kannova/app/Upstream399;->IDS:[Ljava/lang/String;

    aget-object v0, v0, p1

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension;->isBuiltIn:Z

    if-nez v0, :cond_2c

    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    if-eqz v0, :cond_2c

    .line 103
    sget-object v0, Lcom/kannova/app/Upstream399;->VERSIONS:[Ljava/lang/String;

    aget-object p1, v0, p1

    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtension$MetaData;->version:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2c

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget-boolean p0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->temporary:Z

    if-nez p0, :cond_2c

    .line 102
    const/4 p0, 0x1

    return p0

    :cond_2c
    const/4 p0, 0x0

    return p0
.end method

.method private finishRefresh(J)V
    .registers 5

    .line 216
    iget-wide v0, p0, Lcom/kannova/app/Upstream399;->refreshId:J

    cmp-long p1, p1, v0

    if-nez p1, :cond_38

    iget-boolean p1, p0, Lcom/kannova/app/Upstream399;->refreshInFlight:Z

    if-nez p1, :cond_b

    goto :goto_38

    .line 217
    :cond_b
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/kannova/app/Upstream399;->refreshInFlight:Z

    iget-wide p1, p0, Lcom/kannova/app/Upstream399;->refreshId:J

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/kannova/app/Upstream399;->refreshId:J

    .line 218
    new-instance p1, Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/kannova/app/Upstream399;->refreshCompletions:Ljava/util/ArrayList;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 219
    iget-object p2, p0, Lcom/kannova/app/Upstream399;->refreshCompletions:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    .line 220
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_25
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_2c

    .line 221
    return-void

    .line 220
    :cond_2c
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Runnable;

    :try_start_32
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V
    :try_end_35
    .catch Ljava/lang/RuntimeException; {:try_start_32 .. :try_end_35} :catch_36

    goto :goto_25

    :catch_36
    move-exception p2

    goto :goto_25

    .line 216
    :cond_38
    :goto_38
    return-void
.end method

.method private static hex([B)Ljava/lang/String;
    .registers 7

    .line 383
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 384
    array-length v1, p0

    const/4 v2, 0x0

    :goto_a
    if-lt v2, v1, :cond_11

    .line 385
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 384
    :cond_11
    aget-byte v3, p0, v2

    ushr-int/lit8 v4, v3, 0x4

    and-int/lit8 v4, v4, 0xf

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    and-int/lit8 v3, v3, 0xf

    invoke-static {v3, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_a
.end method

.method private static index(Ljava/lang/String;)I
    .registers 3

    .line 98
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lcom/kannova/app/Upstream399;->IDS:[Ljava/lang/String;

    array-length v1, v1

    if-lt v0, v1, :cond_8

    .line 99
    const/4 p0, -0x1

    return p0

    .line 98
    :cond_8
    sget-object v1, Lcom/kannova/app/Upstream399;->IDS:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    return v0

    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method static synthetic lambda$0(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;)V
    .registers 2

    .line 76
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z

    move-result p0

    if-eqz p0, :cond_10

    iget-object p0, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p0, p0, Lcom/kannova/app/MainActivity;->activityResumed399:Z

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    invoke-static {p1, p0}, Lcom/kannova/app/Upstream399;->active(Lcom/kannova/app/GeckoBrowser;Z)V

    :cond_10
    return-void
.end method

.method static synthetic lambda$1(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;)V
    .registers 2

    .line 95
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->redraw(Lcom/kannova/app/GeckoBrowser;)V

    return-void
.end method

.method static synthetic lambda$32([ZLorg/mozilla/geckoview/GeckoResult;)V
    .registers 5

    .line 426
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    aget-boolean v2, p0, v0

    if-nez v2, :cond_14

    const/4 v2, 0x1

    aput-boolean v2, p0, v0

    new-instance p0, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;

    invoke-direct {p0, v1, v1, v1}, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;-><init>(Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;)V

    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    :cond_14
    return-void
.end method

.method static synthetic lambda$33(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 429
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$35(Ljava/lang/Runnable;Lcom/kannova/app/Upstream399$Lease;Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .registers 4

    .line 435
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    iget-object p0, p1, Lcom/kannova/app/Upstream399$Lease;->prompt:Landroid/app/AlertDialog;

    if-ne p0, p2, :cond_a

    const/4 p0, 0x0

    iput-object p0, p1, Lcom/kannova/app/Upstream399$Lease;->prompt:Landroid/app/AlertDialog;

    :cond_a
    return-void
.end method

.method static synthetic lambda$36(Ljava/lang/Runnable;Landroid/app/AlertDialog;)V
    .registers 2

    .line 436
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p0

    if-eqz p0, :cond_c

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_c
    return-void
.end method

.method static synthetic lambda$5(Lcom/kannova/app/ControlCenter;I)V
    .registers 2

    .line 225
    iget-object p0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-static {p0}, Lcom/kannova/app/Upstream399;->show(Lcom/kannova/app/MainActivity;)V

    return-void
.end method

.method static synthetic lambda$6(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;)V
    .registers 2

    .line 238
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->redraw(Lcom/kannova/app/GeckoBrowser;)V

    return-void
.end method

.method private localFocus(Lcom/kannova/app/GeckoBrowser;)Z
    .registers 4

    .line 298
    iget-object v0, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    .line 299
    iget-object v1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->hasWindowFocus()Z

    move-result v1

    if-nez v1, :cond_2c

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->managerVisible(Lcom/kannova/app/GeckoBrowser;)Z

    move-result p1

    if-eqz p1, :cond_2a

    iget-object p1, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_2a

    .line 300
    iget-object p1, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->hasWindowFocus()Z

    move-result p1

    if-nez p1, :cond_2c

    .line 299
    :cond_2a
    const/4 p1, 0x0

    return p1

    :cond_2c
    const/4 p1, 0x1

    return p1
.end method

.method private managerVisible(Lcom/kannova/app/GeckoBrowser;)Z
    .registers 4

    .line 294
    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    .line 295
    if-eqz p1, :cond_1e

    const-string v0, "upstream399"

    iget-object v1, p1, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object v0, p1, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_1e

    iget-object p1, p1, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_1e

    const/4 p1, 0x1

    return p1

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method

.method private openOptions(Lcom/kannova/app/GeckoBrowser;I)V
    .registers 7

    .line 476
    iget-boolean v0, p0, Lcom/kannova/app/Upstream399;->processBlocked:Z

    const-string v1, "Settings"

    if-nez v0, :cond_53

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->canStart(Lcom/kannova/app/GeckoBrowser;)Z

    move-result v0

    if-eqz v0, :cond_53

    iget-object v0, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    aget-object v0, v0, p2

    invoke-static {v0, p2}, Lcom/kannova/app/Upstream399;->authentic(Lorg/mozilla/geckoview/WebExtension;I)Z

    move-result v0

    if-eqz v0, :cond_53

    iget-object v0, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    aget-object v0, v0, p2

    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget-boolean v0, v0, Lorg/mozilla/geckoview/WebExtension$MetaData;->enabled:Z

    if-eqz v0, :cond_53

    iget-object v0, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    aget-object v0, v0, p2

    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget v0, v0, Lorg/mozilla/geckoview/WebExtension$MetaData;->disabledFlags:I

    if-eqz v0, :cond_2b

    goto :goto_53

    .line 477
    :cond_2b
    invoke-direct {p0}, Lcom/kannova/app/Upstream399;->closeOptions()V

    .line 478
    iget-object v0, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    aget-object v0, v0, p2

    .line 479
    iget-object v2, v0, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget-object v2, v2, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionsPageUrl:Ljava/lang/String;

    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtension$MetaData;->baseUrl:Ljava/lang/String;

    .line 480
    invoke-static {v0, v2}, Lcom/kannova/app/Upstream399;->sameExtensionOrigin(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_48

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    const-string p2, "Extension settings address not recognized."

    invoke-virtual {p1, v1, p2}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 481
    :cond_48
    new-instance v1, Lcom/kannova/app/Upstream399$Options;

    invoke-direct {v1, p0, p1, p2, v0}, Lcom/kannova/app/Upstream399$Options;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;ILjava/lang/String;)V

    iput-object v1, p0, Lcom/kannova/app/Upstream399;->options:Lcom/kannova/app/Upstream399$Options;

    invoke-virtual {v1, v2}, Lcom/kannova/app/Upstream399$Options;->show(Ljava/lang/String;)V

    .line 482
    return-void

    .line 476
    :cond_53
    :goto_53
    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    const-string p2, "Enable the authentic extension before opening its settings."

    invoke-virtual {p1, v1, p2}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private operate(Lcom/kannova/app/GeckoBrowser;ILjava/lang/String;)V
    .registers 7

    .line 404
    iget-boolean v0, p0, Lcom/kannova/app/Upstream399;->processBlocked:Z

    if-eqz v0, :cond_c

    const-string v0, "enable"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5f

    :cond_c
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->canStart(Lcom/kannova/app/GeckoBrowser;)Z

    move-result v0

    if-eqz v0, :cond_5f

    iget-object v0, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    aget-object v0, v0, p2

    invoke-static {v0, p2}, Lcom/kannova/app/Upstream399;->authentic(Lorg/mozilla/geckoview/WebExtension;I)Z

    move-result v0

    if-nez v0, :cond_1d

    goto :goto_5f

    .line 405
    :cond_1d
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/kannova/app/Upstream399;->NAMES:[Ljava/lang/String;

    aget-object v2, v2, p2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 406
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda36;

    invoke-direct {v1, p0, p1, p3, p2}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda36;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;I)V

    const-string p1, "Continue"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 405
    invoke-static {p1}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    .line 419
    return-void

    .line 404
    :cond_5f
    :goto_5f
    return-void
.end method

.method private panel(Lcom/kannova/app/GeckoBrowser;)V
    .registers 13

    .line 244
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 245
    :cond_7
    new-instance v0, Lcom/kannova/app/ControlCenter;

    iget-object v1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Lcom/kannova/app/ControlCenter;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "upstream399"

    iput-object v1, v0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    .line 246
    iget-object v2, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_28

    iget-object v2, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    iget-object v2, v2, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    move v1, v3

    goto :goto_29

    :cond_28
    move v1, v4

    :goto_29
    iput-boolean v1, v0, Lcom/kannova/app/ControlCenter;->replace:Z

    .line 247
    const-string v1, "Extensions"

    const-string v2, "uBlock Origin & SponsorBlock"

    invoke-virtual {v0, v1, v2}, Lcom/kannova/app/ControlCenter;->start(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_36

    return-void

    .line 248
    :cond_36
    iget-object v1, p0, Lcom/kannova/app/Upstream399;->status:Ljava/lang/String;

    .line 249
    iget-object v2, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    if-eqz v2, :cond_6f

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "\nOperation in progress: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/kannova/app/Upstream399;->NAMES:[Ljava/lang/String;

    iget-object v5, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    iget v5, v5, Lcom/kannova/app/Upstream399$Lease;->index:I

    aget-object v2, v2, v5

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    iget-object v2, v2, Lcom/kannova/app/Upstream399$Lease;->action:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 250
    :cond_6f
    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    iget v5, v0, Lcom/kannova/app/ControlCenter;->fg:I

    const/16 v6, 0xe

    invoke-virtual {v0, v1, v6, v5, v4}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 251
    iget-boolean v1, p0, Lcom/kannova/app/Upstream399;->processBlocked:Z

    if-eqz v1, :cond_8d

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    const-string v2, "Gecko stopped extension process spawning after repeated failures. Restart Kannova before starting extensions again; safety limits remain enabled."

    iget v5, v0, Lcom/kannova/app/ControlCenter;->fg:I

    invoke-virtual {v0, v2, v6, v5, v4}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 252
    :cond_8d
    iget-object v1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v1, v1, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v1, :cond_a1

    .line 253
    iget-object p1, v0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    const-string v1, "Manage extensions in a normal browsing session."

    iget v2, v0, Lcom/kannova/app/ControlCenter;->fg:I

    invoke-virtual {v0, v1, v6, v2, v4}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 255
    :cond_a1
    move v1, v4

    :goto_a2
    const/4 v2, 0x2

    const/4 v5, 0x0

    if-lt v1, v2, :cond_d3

    .line 286
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    const-string v7, "Kannova network filtering resumes at your chosen level when uBlock Origin is inactive. Reload open pages after switching. SponsorBlock may send video identifiers/optional view telemetry to its service."

    iget v8, v0, Lcom/kannova/app/ControlCenter;->fg:I

    invoke-virtual {v0, v7, v6, v8, v4}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 287
    iget-object v1, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    const-string v6, "Back"

    if-nez v1, :cond_c2

    new-array v1, v2, [Ljava/lang/String;

    const-string v2, "Refresh status"

    aput-object v2, v1, v4

    aput-object v6, v1, v3

    goto :goto_ca

    :cond_c2
    new-array v1, v2, [Ljava/lang/String;

    const-string v2, "Cancel pending operation"

    aput-object v2, v1, v4

    aput-object v6, v1, v3

    :goto_ca
    new-instance v2, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda28;

    invoke-direct {v2, p0, v0, p1}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda28;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/ControlCenter;Lcom/kannova/app/GeckoBrowser;)V

    invoke-virtual {v0, v1, v5, v5, v2}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    .line 292
    return-void

    .line 256
    :cond_d3
    nop

    .line 257
    new-instance v7, Ljava/lang/StringBuilder;

    sget-object v8, Lcom/kannova/app/Upstream399;->NAMES:[Ljava/lang/String;

    aget-object v8, v8, v1

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v8, Lcom/kannova/app/Upstream399;->VERSIONS:[Ljava/lang/String;

    aget-object v8, v8, v1

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    .line 258
    iget-object v7, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    aget-object v7, v7, v1

    .line 259
    if-nez v7, :cond_ff

    const-string v8, "Not installed"

    goto :goto_11c

    :cond_ff
    invoke-static {v7, v1}, Lcom/kannova/app/Upstream399;->authentic(Lorg/mozilla/geckoview/WebExtension;I)Z

    move-result v8

    if-nez v8, :cond_108

    const-string v8, "Unexpected version/signature or package type"

    goto :goto_11c

    .line 260
    :cond_108
    iget-object v8, v7, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget-boolean v8, v8, Lorg/mozilla/geckoview/WebExtension$MetaData;->enabled:Z

    if-nez v8, :cond_111

    const-string v8, "Disabled"

    goto :goto_11c

    :cond_111
    invoke-direct {p0, v1}, Lcom/kannova/app/Upstream399;->ready(I)Z

    move-result v8

    if-eqz v8, :cond_11a

    const-string v8, "Enabled • browser ready"

    goto :goto_11c

    :cond_11a
    const-string v8, "Enabled • waiting for browser"

    .line 259
    :goto_11c
    nop

    .line 261
    iget-object v9, v0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    iget-boolean v10, p0, Lcom/kannova/app/Upstream399;->inventoryKnown:Z

    if-eqz v10, :cond_124

    goto :goto_126

    :cond_124
    const-string v8, "Checking installed extensions…"

    :goto_126
    iget v10, v0, Lcom/kannova/app/ControlCenter;->fg:I

    invoke-virtual {v0, v8, v6, v10, v4}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 262
    iget-boolean v8, p0, Lcom/kannova/app/Upstream399;->inventoryKnown:Z

    if-eqz v8, :cond_1d0

    iget-object v8, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    if-eqz v8, :cond_139

    goto/16 :goto_1d0

    .line 263
    :cond_139
    iget-boolean v8, p0, Lcom/kannova/app/Upstream399;->processBlocked:Z

    const-string v9, "Disable"

    const-string v10, "Uninstall"

    if-eqz v8, :cond_162

    .line 264
    invoke-static {v7, v1}, Lcom/kannova/app/Upstream399;->authentic(Lorg/mozilla/geckoview/WebExtension;I)Z

    move-result v8

    if-eqz v8, :cond_1d0

    iget-object v8, v7, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget-boolean v8, v8, Lorg/mozilla/geckoview/WebExtension$MetaData;->enabled:Z

    if-eqz v8, :cond_154

    new-array v2, v2, [Ljava/lang/String;

    aput-object v9, v2, v4

    aput-object v10, v2, v3

    goto :goto_158

    :cond_154
    new-array v2, v3, [Ljava/lang/String;

    aput-object v10, v2, v4

    :goto_158
    new-instance v8, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda24;

    invoke-direct {v8, p0, p1, v1, v7}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda24;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;ILorg/mozilla/geckoview/WebExtension;)V

    invoke-virtual {v0, v2, v5, v5, v8}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    .line 267
    goto/16 :goto_1d0

    :cond_162
    if-nez v7, :cond_17c

    iget-object v2, p0, Lcom/kannova/app/Upstream399;->resourceRetry:[Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_16d

    const-string v2, "Retry install"

    goto :goto_16f

    :cond_16d
    if-nez v1, :install_sponsor415
    const-string v2, "Install uBlock Origin"
    goto :goto_16f
    :install_sponsor415
    const-string v2, "Install SponsorBlock"

    :goto_16f
    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    new-instance v7, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda25;

    invoke-direct {v7, p0, p1, v1}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda25;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;I)V

    invoke-virtual {v0, v2, v5, v5, v7}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    goto :goto_1d0

    .line 268
    :cond_17c
    invoke-static {v7, v1}, Lcom/kannova/app/Upstream399;->authentic(Lorg/mozilla/geckoview/WebExtension;I)Z

    move-result v2

    if-eqz v2, :cond_1d0

    .line 269
    iget-object v2, v7, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget-boolean v2, v2, Lorg/mozilla/geckoview/WebExtension$MetaData;->enabled:Z

    if-eqz v2, :cond_189

    goto :goto_18b

    :cond_189
    const-string v9, "Enable"

    :goto_18b
    const-string v2, "Settings"

    filled-new-array {v9, v2, v10}, [Ljava/lang/String;

    move-result-object v2

    new-instance v8, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda26;

    invoke-direct {v8, p0, p1, v1, v7}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda26;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;ILorg/mozilla/geckoview/WebExtension;)V

    invoke-virtual {v0, v2, v5, v5, v8}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    .line 272
    if-nez v1, :cond_1d0

    invoke-static {p1, v4}, Lcom/kannova/app/Upstream399;->readyFor(Lcom/kannova/app/GeckoBrowser;I)Z

    move-result v2

    if-eqz v2, :cond_1d0

    .line 273
    iget-object v2, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "uboPrimary413"

    invoke-interface {v2, v7, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 274
    iget-object v7, v0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_1b2

    .line 275
    const-string v8, "uBlock Origin handles network lists. Kannova still guards new windows. Manage site exceptions in uBlock Origin."

    goto :goto_1b4

    .line 276
    :cond_1b2
    const-string v8, "Both network filters are active. After checking the uBlock Origin lists, you can avoid duplicate filtering."

    :goto_1b4
    iget v9, v0, Lcom/kannova/app/ControlCenter;->fg:I

    .line 274
    invoke-virtual {v0, v8, v6, v9, v4}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 277
    if-eqz v2, :cond_1c2

    const-string v7, "Restore Kannova network filtering"

    goto :goto_1c4

    :cond_1c2
    const-string v7, "Use uBlock Origin for network lists"

    :goto_1c4
    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda27;

    invoke-direct {v8, p0, p1, v2}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda27;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;Z)V

    invoke-virtual {v0, v7, v5, v5, v8}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    .line 255
    :cond_1d0
    :goto_1d0
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_a2
.end method

.method static prepare(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .registers 2

    .line 67
    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtensionController;

    move-result-object p0

    .line 68
    sget-object v0, Lcom/kannova/app/Upstream399;->manager:Lcom/kannova/app/Upstream399;

    if-eqz v0, :cond_e

    sget-object v0, Lcom/kannova/app/Upstream399;->manager:Lcom/kannova/app/Upstream399;

    iget-object v0, v0, Lcom/kannova/app/Upstream399;->controller:Lorg/mozilla/geckoview/WebExtensionController;

    if-eq v0, p0, :cond_18

    :cond_e
    new-instance v0, Lcom/kannova/app/Upstream399;

    invoke-direct {v0, p0}, Lcom/kannova/app/Upstream399;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    sput-object v0, Lcom/kannova/app/Upstream399;->manager:Lcom/kannova/app/Upstream399;
    :try_end_15
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_15} :catch_16

    goto :goto_17

    .line 69
    :catch_16
    move-exception p0

    :goto_17
    nop

    .line 70
    :cond_18
    return-void
.end method

.method private ready(I)Z
    .registers 4

    .line 109
    iget-object v0, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    aget-object v0, v0, p1

    .line 110
    iget-boolean v1, p0, Lcom/kannova/app/Upstream399;->processBlocked:Z

    if-nez v1, :cond_16

    iget-object v1, p0, Lcom/kannova/app/Upstream399;->started:[Z

    aget-boolean v1, v1, p1

    if-eqz v1, :cond_16

    invoke-static {v0, p1}, Lcom/kannova/app/Upstream399;->activeMetadata(Lorg/mozilla/geckoview/WebExtension;I)Z

    move-result p1

    if-eqz p1, :cond_16

    const/4 p1, 0x1

    return p1

    :cond_16
    const/4 p1, 0x0

    return p1
.end method

.method static readyFor(Lcom/kannova/app/GeckoBrowser;I)Z
    .registers 4

    .line 124
    sget-object v0, Lcom/kannova/app/Upstream399;->manager:Lcom/kannova/app/Upstream399;

    .line 125
    if-eqz v0, :cond_18

    invoke-direct {v0, p0}, Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z

    move-result v1

    if-eqz v1, :cond_18

    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez p0, :cond_18

    invoke-direct {v0, p1}, Lcom/kannova/app/Upstream399;->ready(I)Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method private redraw(Lcom/kannova/app/GeckoBrowser;)V
    .registers 4

    .line 241
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz v0, :cond_1d

    iget-object v0, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    iget-object v0, v0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    const-string v1, "upstream399"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->panel(Lcom/kannova/app/GeckoBrowser;)V

    .line 242
    :cond_1d
    return-void
.end method

.method private refresh(Ljava/lang/Runnable;)V
    .registers 3

    .line 172
    if-eqz p1, :cond_7

    iget-object v0, p0, Lcom/kannova/app/Upstream399;->refreshCompletions:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 173
    :cond_7
    iget-boolean p1, p0, Lcom/kannova/app/Upstream399;->refreshInFlight:Z

    if-nez p1, :cond_f

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->startRefresh(I)V

    .line 174
    :cond_f
    return-void
.end method

.method private retainReady(ILorg/mozilla/geckoview/WebExtension;)Z
    .registers 4

    .line 120
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->ready(I)Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-static {p2, p1}, Lcom/kannova/app/Upstream399;->activeMetadata(Lorg/mozilla/geckoview/WebExtension;I)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 121
    iget-object v0, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    aget-object p1, v0, p1

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension$MetaData;->baseUrl:Ljava/lang/String;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension$MetaData;->baseUrl:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/kannova/app/Upstream399;->sameExtensionOrigin(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_20

    .line 120
    const/4 p1, 0x1

    return p1

    :cond_20
    const/4 p1, 0x0

    return p1
.end method

.method private static sameExtensionOrigin(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 484
    const-string v0, "moz-extension"

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/net/URI;

    invoke-direct {v2, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    new-instance p0, Ljava/net/URI;

    invoke-direct {p0, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_44

    invoke-virtual {p0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_44

    .line 485
    invoke-virtual {v2}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_44

    invoke-virtual {v2}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_44

    invoke-virtual {p0}, Ljava/net/URI;->getUserInfo()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_44

    invoke-virtual {p0}, Ljava/net/URI;->getPort()I

    move-result p0
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3f} :catch_45

    const/4 p1, -0x1

    if-ne p0, p1, :cond_44

    const/4 p0, 0x1

    return p0

    :cond_44
    return v1

    .line 486
    :catch_45
    move-exception p0

    return v1
.end method

.method static show(Lcom/kannova/app/MainActivity;)V
    .registers 3

    .line 234
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    .line 235
    sget-object v1, Lcom/kannova/app/Upstream399;->manager:Lcom/kannova/app/Upstream399;

    if-eqz v1, :cond_1f

    if-nez v0, :cond_9

    goto :goto_1f

    .line 236
    :cond_9
    sget-object p0, Lcom/kannova/app/Upstream399;->manager:Lcom/kannova/app/Upstream399;

    .line 237
    invoke-direct {p0, v0}, Lcom/kannova/app/Upstream399;->panel(Lcom/kannova/app/GeckoBrowser;)V

    .line 238
    iget-boolean v1, p0, Lcom/kannova/app/Upstream399;->inventoryKnown:Z

    if-nez v1, :cond_1e

    iget-boolean v1, p0, Lcom/kannova/app/Upstream399;->refreshInFlight:Z

    if-nez v1, :cond_1e

    new-instance v1, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0, v0}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda22;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;)V

    invoke-direct {p0, v1}, Lcom/kannova/app/Upstream399;->refresh(Ljava/lang/Runnable;)V

    .line 239
    :cond_1e
    return-void

    .line 235
    :cond_1f
    :goto_1f
    const-string v0, "Extensions"

    const-string v1, "Browser not ready. Open a website and retry."

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static sponsorAllowed(Lcom/kannova/app/MainActivity;Ljava/lang/String;)Z
    .registers 6

    .line 139
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    .line 140
    const/4 v1, 0x0

    if-eqz v0, :cond_57

    iget-boolean v2, v0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-nez v2, :cond_57

    iget-boolean v2, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v2, :cond_57

    if-eqz p1, :cond_57

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_57

    .line 141
    iget-object v2, v0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_57

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/kannova/app/Upstream399;->readyFor(Lcom/kannova/app/GeckoBrowser;I)Z

    move-result v3

    if-nez v3, :cond_57

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->challenge(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_57

    invoke-virtual {v0, p1}, Lcom/kannova/app/GeckoBrowser;->protectedPage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_57

    .line 142
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->isException(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_57

    const/4 v0, 0x3

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/MainActivity;->testActive(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_57

    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/MainActivity;->testActive(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_57

    .line 143
    iget-object p0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "sponsorSkip"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_57

    invoke-static {p1}, Lcom/kannova/app/MediaPolicy;->youtubePlayback(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_57

    .line 140
    return v2

    :cond_57
    return v1
.end method

.method static sponsors(Lcom/kannova/app/MainActivity;Ljava/lang/String;Lorg/json/JSONArray;)V
    .registers 6

    .line 146
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    .line 147
    if-eqz v0, :cond_48

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/kannova/app/Upstream399;->sponsorAllowed(Lcom/kannova/app/MainActivity;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_48

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->youtubeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    .line 148
    if-eqz p2, :cond_48

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/16 v2, 0x1f4

    if-le v1, v2, :cond_23

    goto :goto_48

    .line 150
    :cond_23
    :try_start_23
    iput-object p1, p0, Lcom/kannova/app/MainActivity;->sponsorId:Ljava/lang/String;

    .line 151
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "url"

    iget-object v2, v0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v1, "sponsorSegments"

    invoke-virtual {p0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p2, "videoId"

    invoke-virtual {p0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    .line 153
    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->config()V

    invoke-virtual {v0, p0}, Lcom/kannova/app/GeckoBrowser;->send(Lorg/json/JSONObject;)V
    :try_end_44
    .catch Lorg/json/JSONException; {:try_start_23 .. :try_end_44} :catch_45

    goto :goto_46

    .line 154
    :catch_45
    move-exception p0

    :goto_46
    nop

    .line 155
    return-void

    .line 148
    :cond_48
    :goto_48
    return-void
.end method

.method private startRefresh(I)V
    .registers 13

    .line 176
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/Upstream399;->refreshInFlight:Z

    .line 177
    iget-wide v0, p0, Lcom/kannova/app/Upstream399;->refreshId:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/kannova/app/Upstream399;->refreshId:J

    .line 178
    iget-wide v8, p0, Lcom/kannova/app/Upstream399;->revision:J

    .line 180
    :try_start_c
    iget-object v2, p0, Lcom/kannova/app/Upstream399;->controller:Lorg/mozilla/geckoview/WebExtensionController;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/WebExtensionController;->list()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v2

    new-instance v3, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda13;

    move-object v4, v3

    move-object v5, p0

    move-wide v6, v0

    move v10, p1

    invoke-direct/range {v4 .. v10}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda13;-><init>(Lcom/kannova/app/Upstream399;JJI)V

    .line 199
    new-instance p1, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda14;

    invoke-direct {p1, p0, v0, v1}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda14;-><init>(Lcom/kannova/app/Upstream399;J)V

    .line 180
    invoke-virtual {v2, v3, p1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_23
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_23} :catch_24

    .line 204
    goto :goto_39

    :catch_24
    move-exception p1

    .line 205
    iget-wide v2, p0, Lcom/kannova/app/Upstream399;->refreshId:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_39

    iget-boolean p1, p0, Lcom/kannova/app/Upstream399;->refreshInFlight:Z

    if-eqz p1, :cond_39

    .line 206
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/kannova/app/Upstream399;->inventoryKnown:Z

    const-string p1, "Extension inventory unavailable"

    iput-object p1, p0, Lcom/kannova/app/Upstream399;->status:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/kannova/app/Upstream399;->finishRefresh(J)V

    .line 209
    :cond_39
    :goto_39
    iget-object p1, p0, Lcom/kannova/app/Upstream399;->main:Landroid/os/Handler;

    new-instance v2, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0, v0, v1}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda15;-><init>(Lcom/kannova/app/Upstream399;J)V

    .line 213
    nop

    .line 209
    const-wide/32 v0, 0x1d4c0

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 214
    return-void
.end method

.method private state(Lorg/mozilla/geckoview/WebExtension;ZZZ)V
    .registers 10

    .line 442
    if-nez p1, :cond_4

    const/4 v0, -0x1

    goto :goto_a

    :cond_4
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/Upstream399;->index(Ljava/lang/String;)I

    move-result v0

    :goto_a
    if-gez v0, :cond_d

    return-void

    .line 443
    :cond_d
    iget-wide v1, p0, Lcom/kannova/app/Upstream399;->revision:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/kannova/app/Upstream399;->revision:J

    .line 445
    if-nez p3, :cond_2d

    iget-boolean v1, p0, Lcom/kannova/app/Upstream399;->processBlocked:Z

    if-nez v1, :cond_2d

    .line 447
    if-eqz p2, :cond_23

    .line 446
    invoke-static {p1, v0}, Lcom/kannova/app/Upstream399;->activeMetadata(Lorg/mozilla/geckoview/WebExtension;I)Z

    move-result p2

    if-eqz p2, :cond_2d

    goto :goto_2b

    .line 447
    :cond_23
    if-eqz p4, :cond_2d

    invoke-direct {p0, v0, p1}, Lcom/kannova/app/Upstream399;->retainReady(ILorg/mozilla/geckoview/WebExtension;)Z

    move-result p2

    if-eqz p2, :cond_2d

    .line 445
    :goto_2b
    const/4 p2, 0x1

    goto :goto_2e

    :cond_2d
    const/4 p2, 0x0

    .line 448
    :goto_2e
    iget-object p4, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    if-eqz p3, :cond_33

    const/4 p1, 0x0

    :cond_33
    aput-object p1, p4, v0

    .line 449
    iget-object p1, p0, Lcom/kannova/app/Upstream399;->started:[Z

    aput-boolean p2, p1, v0

    .line 450
    iget-object p1, p0, Lcom/kannova/app/Upstream399;->options:Lcom/kannova/app/Upstream399$Options;

    if-eqz p1, :cond_4c

    iget-object p1, p0, Lcom/kannova/app/Upstream399;->options:Lcom/kannova/app/Upstream399$Options;

    iget p1, p1, Lcom/kannova/app/Upstream399$Options;->index:I

    if-ne p1, v0, :cond_4c

    invoke-direct {p0, v0}, Lcom/kannova/app/Upstream399;->ready(I)Z

    move-result p1

    if-nez p1, :cond_4c

    invoke-direct {p0}, Lcom/kannova/app/Upstream399;->closeOptions()V

    .line 451
    :cond_4c
    invoke-direct {p0}, Lcom/kannova/app/Upstream399;->changed()V

    .line 452
    iget-object p1, p0, Lcom/kannova/app/Upstream399;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z

    move-result p2

    if-eqz p2, :cond_60

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->redraw(Lcom/kannova/app/GeckoBrowser;)V

    .line 453
    :cond_60
    return-void
.end method

.method private terminal(Lcom/kannova/app/Upstream399$Lease;Ljava/lang/String;Z)V
    .registers 6

    .line 388
    iget-object v0, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    if-eq v0, p1, :cond_5

    return-void

    .line 389
    :cond_5
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    iget-object v1, p1, Lcom/kannova/app/Upstream399$Lease;->prompt:Landroid/app/AlertDialog;

    if-eqz v1, :cond_13

    iget-object v1, p1, Lcom/kannova/app/Upstream399$Lease;->prompt:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    iput-object v0, p1, Lcom/kannova/app/Upstream399$Lease;->prompt:Landroid/app/AlertDialog;

    :cond_13
    iget-object v0, p1, Lcom/kannova/app/Upstream399$Lease;->file:Ljava/io/File;

    if-eqz v0, :cond_1c

    iget-object v0, p1, Lcom/kannova/app/Upstream399$Lease;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 390
    :cond_1c
    const-string v0, "install"

    iget-object v1, p1, Lcom/kannova/app/Upstream399$Lease;->action:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/kannova/app/Upstream399;->resourceRetry:[Z

    iget v1, p1, Lcom/kannova/app/Upstream399$Lease;->index:I

    aput-boolean p3, v0, v1

    .line 391
    :cond_2c
    iput-object p2, p0, Lcom/kannova/app/Upstream399;->status:Ljava/lang/String;

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/kannova/app/Upstream399;->inventoryKnown:Z

    invoke-direct {p0}, Lcom/kannova/app/Upstream399;->changed()V

    new-instance p2, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda33;

    invoke-direct {p2, p0, p1}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda33;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/Upstream399$Lease;)V

    invoke-direct {p0, p2}, Lcom/kannova/app/Upstream399;->refresh(Ljava/lang/Runnable;)V

    iget-object p1, p1, Lcom/kannova/app/Upstream399$Lease;->browser:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->redraw(Lcom/kannova/app/GeckoBrowser;)V

    .line 392
    return-void
.end method

.method private valid(Lcom/kannova/app/GeckoBrowser;)Z
    .registers 3

    .line 80
    if-eqz p1, :cond_26

    iget-object v0, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-ne v0, p1, :cond_26

    iget-boolean v0, p1, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-nez v0, :cond_26

    iget-object v0, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_26

    iget-object v0, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_26

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result p1

    if-eqz p1, :cond_26

    const/4 p1, 0x1

    return p1

    :cond_26
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method synthetic lambda$10$com-kannova-app-Upstream399(Lcom/kannova/app/GeckoBrowser;ZI)V
    .registers 5

    .line 278
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z

    move-result p3

    if-eqz p3, :cond_2c

    iget-object p3, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    if-nez p3, :cond_2c

    const/4 p3, 0x0

    invoke-static {p1, p3}, Lcom/kannova/app/Upstream399;->readyFor(Lcom/kannova/app/GeckoBrowser;I)Z

    move-result p3

    if-nez p3, :cond_12

    goto :goto_2c

    .line 279
    :cond_12
    iget-object p3, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object p3, p3, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    xor-int/lit8 p2, p2, 0x1

    const-string v0, "uboPrimary413"

    invoke-interface {p3, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 280
    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->config()V

    .line 281
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->panel(Lcom/kannova/app/GeckoBrowser;)V

    .line 282
    return-void

    .line 278
    :cond_2c
    :goto_2c
    return-void
.end method

.method synthetic lambda$11$com-kannova-app-Upstream399(Lcom/kannova/app/ControlCenter;Lcom/kannova/app/GeckoBrowser;I)V
    .registers 5

    .line 288
    const/4 v0, 0x1

    if-ne p3, v0, :cond_7

    invoke-virtual {p1}, Lcom/kannova/app/ControlCenter;->goBack()V

    goto :goto_17

    .line 289
    :cond_7
    iget-object p1, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    if-eqz p1, :cond_f

    invoke-direct {p0, p2}, Lcom/kannova/app/Upstream399;->cancelFor(Lcom/kannova/app/GeckoBrowser;)V

    goto :goto_17

    .line 290
    :cond_f
    new-instance p1, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0, p2}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;)V

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->refresh(Ljava/lang/Runnable;)V

    .line 291
    :goto_17
    return-void
.end method

.method synthetic lambda$12$com-kannova-app-Upstream399(Lcom/kannova/app/GeckoBrowser;)V
    .registers 2

    .line 290
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->redraw(Lcom/kannova/app/GeckoBrowser;)V

    return-void
.end method

.method synthetic lambda$13$com-kannova-app-Upstream399(Lcom/kannova/app/GeckoBrowser;Ljava/lang/Runnable;I)V
    .registers 4

    .line 310
    add-int/lit8 p3, p3, -0x1

    invoke-direct {p0, p1, p2, p3}, Lcom/kannova/app/Upstream399;->afterLocalConsent(Lcom/kannova/app/GeckoBrowser;Ljava/lang/Runnable;I)V

    return-void
.end method

.method synthetic lambda$14$com-kannova-app-Upstream399(Lcom/kannova/app/GeckoBrowser;ILandroid/content/DialogInterface;I)V
    .registers 5

    .line 319
    iget-object p3, p0, Lcom/kannova/app/Upstream399;->main:Landroid/os/Handler;

    new-instance p4, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda20;

    invoke-direct {p4, p0, p1, p2}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda20;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;I)V

    invoke-virtual {p3, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 320
    return-void
.end method

.method synthetic lambda$15$com-kannova-app-Upstream399(Lcom/kannova/app/GeckoBrowser;I)V
    .registers 4

    .line 319
    new-instance v0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1, p2}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;I)V

    const/16 p2, 0x14

    invoke-direct {p0, p1, v0, p2}, Lcom/kannova/app/Upstream399;->afterLocalConsent(Lcom/kannova/app/GeckoBrowser;Ljava/lang/Runnable;I)V

    return-void
.end method

.method synthetic lambda$16$com-kannova-app-Upstream399(Lcom/kannova/app/GeckoBrowser;I)V
    .registers 3

    .line 319
    invoke-direct {p0, p1, p2}, Lcom/kannova/app/Upstream399;->beginInstall(Lcom/kannova/app/GeckoBrowser;I)V

    return-void
.end method

.method synthetic lambda$17$com-kannova-app-Upstream399(Landroid/content/Context;ILcom/kannova/app/Upstream399$Lease;Lcom/kannova/app/GeckoBrowser;)V
    .registers 15

    .line 328
    nop

    .line 330
    const/4 v0, 0x0

    :try_start_2
    const-string v1, "signed-extension-"

    const-string v2, ".xpi"

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    invoke-static {v1, v2, v3}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_e} :catch_b2

    .line 331
    :try_start_e
    const-string v2, "SHA-256"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_14} :catch_af

    .line 332
    :try_start_14
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "upstream-extensions/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/kannova/app/Upstream399;->FILES:[Ljava/lang/String;

    aget-object v4, v4, p2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_2f
    .catchall {:try_start_14 .. :try_end_2f} :catchall_a5

    :try_start_2f
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_34
    .catchall {:try_start_2f .. :try_end_34} :catchall_95

    .line 333
    const v4, 0x8000

    :try_start_37
    new-array v4, v4, [B

    .line 334
    const-wide/16 v5, 0x0

    :goto_3b
    invoke-virtual {p1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v7
    :try_end_3f
    .catchall {:try_start_37 .. :try_end_3f} :catchall_8f

    const/4 v8, -0x1

    if-ne v7, v8, :cond_76

    .line 338
    :try_start_42
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_95

    if-eqz p1, :cond_4a

    :try_start_47
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_a5

    .line 339
    :cond_4a
    :try_start_4a
    sget-object p1, Lcom/kannova/app/Upstream399;->SHA:[Ljava/lang/String;

    aget-object p1, p1, p2

    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-static {v0}, Lcom/kannova/app/Upstream399;->hex([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6e

    .line 340
    nop

    .line 341
    iget-object p1, p0, Lcom/kannova/app/Upstream399;->main:Landroid/os/Handler;

    new-instance v0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda34;

    move-object v4, v0

    move-object v5, p0

    move-object v6, p3

    move-object v7, v1

    move-object v8, p4

    move v9, p2

    invoke-direct/range {v4 .. v9}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda34;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/Upstream399$Lease;Ljava/io/File;Lcom/kannova/app/GeckoBrowser;I)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 351
    goto :goto_c2

    .line 339
    :cond_6e
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Package hash mismatch"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_76} :catch_af

    .line 335
    :cond_76
    int-to-long v8, v7

    add-long/2addr v5, v8

    const-wide/32 v8, 0x1000000

    cmp-long v8, v5, v8

    if-gtz v8, :cond_87

    .line 336
    const/4 v8, 0x0

    :try_start_80
    invoke-virtual {v2, v4, v8, v7}, Ljava/security/MessageDigest;->update([BII)V

    invoke-virtual {v3, v4, v8, v7}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_3b

    .line 335
    :cond_87
    new-instance p2, Ljava/io/IOException;

    const-string p4, "Package bound"

    invoke-direct {p2, p4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_8f
    .catchall {:try_start_80 .. :try_end_8f} :catchall_8f

    .line 338
    :catchall_8f
    move-exception p2

    move-object v0, p2

    :try_start_91
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    throw v0
    :try_end_95
    .catchall {:try_start_91 .. :try_end_95} :catchall_95

    :catchall_95
    move-exception p2

    if-nez v0, :cond_9a

    move-object v0, p2

    goto :goto_9f

    :cond_9a
    if-eq v0, p2, :cond_9f

    :try_start_9c
    invoke-virtual {v0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9f
    :goto_9f
    if-eqz p1, :cond_a4

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_a4
    throw v0
    :try_end_a5
    .catchall {:try_start_9c .. :try_end_a5} :catchall_a5

    :catchall_a5
    move-exception p1

    if-eqz v0, :cond_ae

    if-eq v0, p1, :cond_ad

    :try_start_aa
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_ad
    move-object p1, v0

    :cond_ae
    throw p1
    :try_end_af
    .catch Ljava/lang/Exception; {:try_start_aa .. :try_end_af} :catch_af

    .line 351
    :catch_af
    move-exception p1

    .line 352
    move-object v0, v1

    goto :goto_b3

    .line 351
    :catch_b2
    move-exception p1

    .line 352
    :goto_b3
    if-eqz v0, :cond_b8

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 353
    :cond_b8
    iget-object p1, p0, Lcom/kannova/app/Upstream399;->main:Landroid/os/Handler;

    new-instance p2, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda35;

    invoke-direct {p2, p0, p3}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda35;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/Upstream399$Lease;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 355
    :goto_c2
    return-void
.end method

.method synthetic lambda$18$com-kannova-app-Upstream399(Lcom/kannova/app/Upstream399$Lease;Ljava/io/File;Lcom/kannova/app/GeckoBrowser;I)V
    .registers 6

    .line 342
    iget-object v0, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    if-eq v0, p1, :cond_8

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    return-void

    .line 343
    :cond_8
    iput-object p2, p1, Lcom/kannova/app/Upstream399$Lease;->file:Ljava/io/File;

    .line 344
    iget-boolean p2, p1, Lcom/kannova/app/Upstream399$Lease;->cancelled:Z

    if-nez p2, :cond_2c

    invoke-direct {p0, p3}, Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z

    move-result p2

    if-eqz p2, :cond_2c

    iget-object p2, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    aget-object p2, p2, p4

    if-eqz p2, :cond_1b

    goto :goto_2c

    .line 345
    :cond_1b
    iget-boolean p2, p0, Lcom/kannova/app/Upstream399;->inventoryKnown:Z

    if-nez p2, :cond_28

    .line 348
    new-instance p2, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda23;

    invoke-direct {p2, p0, p1}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda23;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/Upstream399$Lease;)V

    invoke-direct {p0, p2}, Lcom/kannova/app/Upstream399;->refresh(Ljava/lang/Runnable;)V

    .line 349
    goto :goto_2b

    :cond_28
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->continueInstall(Lcom/kannova/app/Upstream399$Lease;)V

    .line 350
    :goto_2b
    return-void

    .line 344
    :cond_2c
    :goto_2c
    const-string p2, "Installation cancelled"

    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, p3}, Lcom/kannova/app/Upstream399;->terminal(Lcom/kannova/app/Upstream399$Lease;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$19$com-kannova-app-Upstream399(Lcom/kannova/app/Upstream399$Lease;)V
    .registers 2

    .line 348
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->continueInstall(Lcom/kannova/app/Upstream399$Lease;)V

    return-void
.end method

.method synthetic lambda$2$com-kannova-app-Upstream399(JJILjava/util/List;)V
    .registers 10

    .line 181
    iget-wide v0, p0, Lcom/kannova/app/Upstream399;->refreshId:J

    cmp-long v0, p1, v0

    if-nez v0, :cond_6a

    iget-boolean v0, p0, Lcom/kannova/app/Upstream399;->refreshInFlight:Z

    if-nez v0, :cond_b

    goto :goto_6a

    .line 182
    :cond_b
    iget-wide v0, p0, Lcom/kannova/app/Upstream399;->revision:J

    cmp-long p3, p3, v0

    const/4 p4, 0x0

    const/4 v0, 0x1

    if-eqz p3, :cond_24

    .line 185
    iput-boolean p4, p0, Lcom/kannova/app/Upstream399;->inventoryKnown:Z

    .line 186
    if-lez p5, :cond_1c

    sub-int/2addr p5, v0

    invoke-direct {p0, p5}, Lcom/kannova/app/Upstream399;->startRefresh(I)V

    return-void

    .line 187
    :cond_1c
    const-string p3, "Inventory changed repeatedly; retry"

    iput-object p3, p0, Lcom/kannova/app/Upstream399;->status:Ljava/lang/String;

    .line 188
    invoke-direct {p0, p1, p2}, Lcom/kannova/app/Upstream399;->finishRefresh(J)V

    return-void

    .line 190
    :cond_24
    const/4 p3, 0x2

    new-array p5, p3, [Lorg/mozilla/geckoview/WebExtension;

    .line 191
    invoke-interface {p6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p6

    :cond_2b
    :goto_2b
    invoke-interface {p6}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_59

    .line 192
    nop

    :goto_32
    if-lt p4, p3, :cond_46

    .line 197
    iput-boolean v0, p0, Lcom/kannova/app/Upstream399;->inventoryKnown:Z

    const-string p3, "Choose an extension below to install or manage it."

    iput-object p3, p0, Lcom/kannova/app/Upstream399;->status:Ljava/lang/String;

    .line 198
    :try_start_3a
    invoke-direct {p0}, Lcom/kannova/app/Upstream399;->changed()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_41

    invoke-direct {p0, p1, p2}, Lcom/kannova/app/Upstream399;->finishRefresh(J)V

    .line 199
    return-void

    .line 198
    :catchall_41
    move-exception p3

    invoke-direct {p0, p1, p2}, Lcom/kannova/app/Upstream399;->finishRefresh(J)V

    throw p3

    .line 193
    :cond_46
    iget-object p6, p0, Lcom/kannova/app/Upstream399;->started:[Z

    aget-object v1, p5, p4

    invoke-direct {p0, p4, v1}, Lcom/kannova/app/Upstream399;->retainReady(ILorg/mozilla/geckoview/WebExtension;)Z

    move-result v1

    aput-boolean v1, p6, p4

    .line 194
    iget-object p6, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    aget-object v1, p5, p4

    aput-object v1, p6, p4

    .line 192
    add-int/lit8 p4, p4, 0x1

    goto :goto_32

    .line 191
    :cond_59
    invoke-interface {p6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/WebExtension;

    iget-object v2, v1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-static {v2}, Lcom/kannova/app/Upstream399;->index(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_2b

    aput-object v1, p5, v2

    goto :goto_2b

    .line 181
    :cond_6a
    :goto_6a
    return-void
.end method

.method synthetic lambda$20$com-kannova-app-Upstream399(Lcom/kannova/app/Upstream399$Lease;)V
    .registers 4

    .line 353
    const-string v0, "Package verification failed; no install"

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/kannova/app/Upstream399;->terminal(Lcom/kannova/app/Upstream399$Lease;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$21$com-kannova-app-Upstream399(Lcom/kannova/app/Upstream399$Lease;Lorg/mozilla/geckoview/WebExtension;)V
    .registers 9

    .line 368
    iget-object v0, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    if-eq v0, p1, :cond_5

    return-void

    .line 369
    :cond_5
    iget v0, p1, Lcom/kannova/app/Upstream399$Lease;->index:I

    invoke-static {p2, v0}, Lcom/kannova/app/Upstream399;->authentic(Lorg/mozilla/geckoview/WebExtension;I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_29

    .line 372
    iget v0, p1, Lcom/kannova/app/Upstream399$Lease;->index:I

    invoke-direct {p0, v0}, Lcom/kannova/app/Upstream399;->ready(I)Z

    move-result v0

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    iget v2, p1, Lcom/kannova/app/Upstream399$Lease;->index:I

    aput-object p2, v0, v2

    .line 373
    :cond_1c
    iget-wide v2, p0, Lcom/kannova/app/Upstream399;->revision:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/kannova/app/Upstream399;->revision:J

    .line 374
    const-string p2, "Authentic package installed; startup event is separate"

    invoke-direct {p0, p1, p2, v1}, Lcom/kannova/app/Upstream399;->terminal(Lcom/kannova/app/Upstream399$Lease;Ljava/lang/String;Z)V

    .line 375
    goto :goto_2e

    :cond_29
    const-string p2, "Installed result did not match pinned identity"

    invoke-direct {p0, p1, p2, v1}, Lcom/kannova/app/Upstream399;->terminal(Lcom/kannova/app/Upstream399$Lease;Ljava/lang/String;Z)V

    .line 376
    :goto_2e
    return-void
.end method

.method synthetic lambda$22$com-kannova-app-Upstream399(Lcom/kannova/app/Upstream399$Lease;Ljava/lang/Throwable;)V
    .registers 4

    .line 376
    iget-boolean p2, p1, Lcom/kannova/app/Upstream399$Lease;->resource:Z

    if-nez p2, :cond_a

    iget-boolean p2, p1, Lcom/kannova/app/Upstream399$Lease;->cancelled:Z

    if-nez p2, :cond_a

    const/4 p2, 0x1

    goto :goto_b

    :cond_a
    const/4 p2, 0x0

    :goto_b
    const-string v0, "Gecko did not complete installation"

    invoke-direct {p0, p1, v0, p2}, Lcom/kannova/app/Upstream399;->terminal(Lcom/kannova/app/Upstream399$Lease;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$23$com-kannova-app-Upstream399(Lcom/kannova/app/Upstream399$Lease;)V
    .registers 3

    .line 378
    iget-object v0, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    if-ne v0, p1, :cond_d

    const-string v0, "Gecko still checking installation. Wait or cancel; new installs stay locked."

    iput-object v0, p0, Lcom/kannova/app/Upstream399;->status:Ljava/lang/String;

    iget-object p1, p1, Lcom/kannova/app/Upstream399$Lease;->browser:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->redraw(Lcom/kannova/app/GeckoBrowser;)V

    .line 379
    :cond_d
    return-void
.end method

.method synthetic lambda$24$com-kannova-app-Upstream399(Lcom/kannova/app/Upstream399$Lease;)V
    .registers 2

    .line 391
    iget-object p1, p1, Lcom/kannova/app/Upstream399$Lease;->browser:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->redraw(Lcom/kannova/app/GeckoBrowser;)V

    return-void
.end method

.method synthetic lambda$25$com-kannova-app-Upstream399(Lcom/kannova/app/Upstream399$Lease;Lcom/kannova/app/GeckoBrowser;Ljava/lang/Boolean;)V
    .registers 5

    .line 400
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_f

    const-string p2, "Cancelled"

    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, p3}, Lcom/kannova/app/Upstream399;->terminal(Lcom/kannova/app/Upstream399$Lease;Ljava/lang/String;Z)V

    goto :goto_12

    :cond_f
    invoke-direct {p0, p2}, Lcom/kannova/app/Upstream399;->redraw(Lcom/kannova/app/GeckoBrowser;)V

    :goto_12
    return-void
.end method

.method synthetic lambda$26$com-kannova-app-Upstream399(Lcom/kannova/app/GeckoBrowser;Ljava/lang/Throwable;)V
    .registers 3

    .line 400
    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->redraw(Lcom/kannova/app/GeckoBrowser;)V

    return-void
.end method

.method synthetic lambda$27$com-kannova-app-Upstream399(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .registers 6

    .line 406
    iget-object p4, p0, Lcom/kannova/app/Upstream399;->main:Landroid/os/Handler;

    new-instance p5, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda21;

    invoke-direct {p5, p0, p1, p2, p3}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda21;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;I)V

    invoke-virtual {p4, p5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 418
    return-void
.end method

.method synthetic lambda$28$com-kannova-app-Upstream399(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;I)V
    .registers 5

    .line 406
    new-instance v0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda29;

    invoke-direct {v0, p0, p2, p1, p3}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda29;-><init>(Lcom/kannova/app/Upstream399;Ljava/lang/String;Lcom/kannova/app/GeckoBrowser;I)V

    .line 418
    nop

    .line 406
    const/16 p2, 0x14

    invoke-direct {p0, p1, v0, p2}, Lcom/kannova/app/Upstream399;->afterLocalConsent(Lcom/kannova/app/GeckoBrowser;Ljava/lang/Runnable;I)V

    .line 418
    return-void
.end method

.method synthetic lambda$29$com-kannova-app-Upstream399(Ljava/lang/String;Lcom/kannova/app/GeckoBrowser;I)V
    .registers 9

    .line 407
    iget-boolean v0, p0, Lcom/kannova/app/Upstream399;->processBlocked:Z

    const-string v1, "enable"

    if-eqz v0, :cond_c

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7c

    :cond_c
    invoke-direct {p0, p2}, Lcom/kannova/app/Upstream399;->canStart(Lcom/kannova/app/GeckoBrowser;)Z

    move-result v0

    if-eqz v0, :cond_7c

    iget-object v0, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    aget-object v0, v0, p3

    invoke-static {v0, p3}, Lcom/kannova/app/Upstream399;->authentic(Lorg/mozilla/geckoview/WebExtension;I)Z

    move-result v0

    if-nez v0, :cond_1d

    goto :goto_7c

    .line 408
    :cond_1d
    new-instance v0, Lcom/kannova/app/Upstream399$Lease;

    const/4 v2, 0x0

    invoke-direct {v0, p3, p2, p1, v2}, Lcom/kannova/app/Upstream399$Lease;-><init>(ILcom/kannova/app/GeckoBrowser;Ljava/lang/String;Z)V

    iput-object v0, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    .line 409
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2f

    iget-object v3, p0, Lcom/kannova/app/Upstream399;->started:[Z

    aput-boolean v2, v3, p3

    .line 410
    :cond_2f
    invoke-direct {p0}, Lcom/kannova/app/Upstream399;->changed()V

    .line 412
    :try_start_32
    const-string v3, "disable"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_46

    iget-object v1, p0, Lcom/kannova/app/Upstream399;->controller:Lorg/mozilla/geckoview/WebExtensionController;

    iget-object v3, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    aget-object p3, v3, p3

    invoke-virtual {v1, p3, v4}, Lorg/mozilla/geckoview/WebExtensionController;->disable(Lorg/mozilla/geckoview/WebExtension;I)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p3

    goto :goto_61

    .line 413
    :cond_46
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_57

    iget-object v1, p0, Lcom/kannova/app/Upstream399;->controller:Lorg/mozilla/geckoview/WebExtensionController;

    iget-object v3, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    aget-object p3, v3, p3

    invoke-virtual {v1, p3, v4}, Lorg/mozilla/geckoview/WebExtensionController;->enable(Lorg/mozilla/geckoview/WebExtension;I)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p3

    goto :goto_61

    :cond_57
    iget-object v1, p0, Lcom/kannova/app/Upstream399;->controller:Lorg/mozilla/geckoview/WebExtensionController;

    iget-object v3, p0, Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;

    aget-object p3, v3, p3

    invoke-virtual {v1, p3}, Lorg/mozilla/geckoview/WebExtensionController;->uninstall(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p3

    .line 412
    :goto_61
    nop

    .line 414
    iput-object p3, v0, Lcom/kannova/app/Upstream399$Lease;->result:Lorg/mozilla/geckoview/GeckoResult;

    .line 415
    new-instance v1, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0, p1}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/Upstream399$Lease;Ljava/lang/String;)V

    new-instance v3, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, v0, p1}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/Upstream399$Lease;Ljava/lang/String;)V

    invoke-virtual {p3, v1, v3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_71
    .catch Ljava/lang/RuntimeException; {:try_start_32 .. :try_end_71} :catch_72

    .line 416
    goto :goto_78

    :catch_72
    move-exception p1

    const-string p1, "Extension operation failed"

    invoke-direct {p0, v0, p1, v2}, Lcom/kannova/app/Upstream399;->terminal(Lcom/kannova/app/Upstream399$Lease;Ljava/lang/String;Z)V

    .line 417
    :goto_78
    invoke-direct {p0, p2}, Lcom/kannova/app/Upstream399;->redraw(Lcom/kannova/app/GeckoBrowser;)V

    .line 418
    return-void

    .line 407
    :cond_7c
    :goto_7c
    return-void
.end method

.method synthetic lambda$3$com-kannova-app-Upstream399(JLjava/lang/Throwable;)V
    .registers 6

    .line 200
    iget-wide v0, p0, Lcom/kannova/app/Upstream399;->refreshId:J

    cmp-long p3, p1, v0

    if-nez p3, :cond_16

    iget-boolean p3, p0, Lcom/kannova/app/Upstream399;->refreshInFlight:Z

    if-nez p3, :cond_b

    goto :goto_16

    .line 201
    :cond_b
    const/4 p3, 0x0

    iput-boolean p3, p0, Lcom/kannova/app/Upstream399;->inventoryKnown:Z

    const-string p3, "Extension inventory failed; retry"

    iput-object p3, p0, Lcom/kannova/app/Upstream399;->status:Ljava/lang/String;

    .line 202
    invoke-direct {p0, p1, p2}, Lcom/kannova/app/Upstream399;->finishRefresh(J)V

    .line 203
    return-void

    .line 200
    :cond_16
    :goto_16
    return-void
.end method

.method synthetic lambda$30$com-kannova-app-Upstream399(Lcom/kannova/app/Upstream399$Lease;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    .line 415
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Extension "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " completed"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, p3}, Lcom/kannova/app/Upstream399;->terminal(Lcom/kannova/app/Upstream399$Lease;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$31$com-kannova-app-Upstream399(Lcom/kannova/app/Upstream399$Lease;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5

    .line 415
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Extension "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " failed"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, p3}, Lcom/kannova/app/Upstream399;->terminal(Lcom/kannova/app/Upstream399$Lease;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$34$com-kannova-app-Upstream399([ZLcom/kannova/app/Upstream399$Lease;Ljava/lang/Runnable;Lorg/mozilla/geckoview/GeckoResult;Landroid/content/DialogInterface;I)V
    .registers 8

    .line 430
    const/4 p5, 0x0

    .line 432
    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p6

    .line 430
    aget-boolean v0, p1, p5

    if-eqz v0, :cond_a

    return-void

    .line 431
    :cond_a
    iget-boolean v0, p0, Lcom/kannova/app/Upstream399;->processBlocked:Z

    if-nez v0, :cond_37

    iget-object v0, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    if-ne v0, p2, :cond_37

    iget-boolean v0, p2, Lcom/kannova/app/Upstream399$Lease;->cancelled:Z

    if-nez v0, :cond_37

    iget-object v0, p2, Lcom/kannova/app/Upstream399$Lease;->browser:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0, v0}, Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z

    move-result v0

    if-eqz v0, :cond_37

    iget-object p2, p2, Lcom/kannova/app/Upstream399$Lease;->browser:Lcom/kannova/app/GeckoBrowser;

    iget-object p2, p2, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p2, p2, Lcom/kannova/app/MainActivity;->activityResumed399:Z

    if-nez p2, :cond_27

    goto :goto_37

    .line 432
    :cond_27
    const/4 p2, 0x1

    aput-boolean p2, p1, p5

    new-instance p1, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-direct {p1, p2, p6, p6}, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;-><init>(Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;)V

    invoke-virtual {p4, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 433
    return-void

    .line 431
    :cond_37
    :goto_37
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$4$com-kannova-app-Upstream399(J)V
    .registers 5

    .line 210
    iget-wide v0, p0, Lcom/kannova/app/Upstream399;->refreshId:J

    cmp-long v0, p1, v0

    if-nez v0, :cond_16

    iget-boolean v0, p0, Lcom/kannova/app/Upstream399;->refreshInFlight:Z

    if-nez v0, :cond_b

    goto :goto_16

    .line 211
    :cond_b
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/Upstream399;->inventoryKnown:Z

    const-string v0, "Inventory timed out; no install started"

    iput-object v0, p0, Lcom/kannova/app/Upstream399;->status:Ljava/lang/String;

    .line 212
    invoke-direct {p0, p1, p2}, Lcom/kannova/app/Upstream399;->finishRefresh(J)V

    .line 213
    return-void

    .line 210
    :cond_16
    :goto_16
    return-void
.end method

.method synthetic lambda$7$com-kannova-app-Upstream399(Lcom/kannova/app/GeckoBrowser;ILorg/mozilla/geckoview/WebExtension;I)V
    .registers 5

    .line 265
    iget-object p3, p3, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget-boolean p3, p3, Lorg/mozilla/geckoview/WebExtension$MetaData;->enabled:Z

    if-eqz p3, :cond_b

    if-nez p4, :cond_b

    const-string p3, "disable"

    goto :goto_d

    :cond_b
    const-string p3, "uninstall"

    :goto_d
    invoke-direct {p0, p1, p2, p3}, Lcom/kannova/app/Upstream399;->operate(Lcom/kannova/app/GeckoBrowser;ILjava/lang/String;)V

    .line 266
    return-void
.end method

.method synthetic lambda$8$com-kannova-app-Upstream399(Lcom/kannova/app/GeckoBrowser;II)V
    .registers 4

    .line 267
    invoke-direct {p0, p1, p2}, Lcom/kannova/app/Upstream399;->askInstall(Lcom/kannova/app/GeckoBrowser;I)V

    return-void
.end method

.method synthetic lambda$9$com-kannova-app-Upstream399(Lcom/kannova/app/GeckoBrowser;ILorg/mozilla/geckoview/WebExtension;I)V
    .registers 6

    .line 270
    const/4 v0, 0x1

    if-ne p4, v0, :cond_7

    invoke-direct {p0, p1, p2}, Lcom/kannova/app/Upstream399;->openOptions(Lcom/kannova/app/GeckoBrowser;I)V

    goto :goto_1b

    :cond_7
    const/4 v0, 0x2

    if-ne p4, v0, :cond_d

    const-string p3, "uninstall"

    goto :goto_18

    :cond_d
    iget-object p3, p3, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget-boolean p3, p3, Lorg/mozilla/geckoview/WebExtension$MetaData;->enabled:Z

    if-eqz p3, :cond_16

    const-string p3, "disable"

    goto :goto_18

    :cond_16
    const-string p3, "enable"

    :goto_18
    invoke-direct {p0, p1, p2, p3}, Lcom/kannova/app/Upstream399;->operate(Lcom/kannova/app/GeckoBrowser;ILjava/lang/String;)V

    .line 271
    :goto_1b
    return-void
.end method

.method public onDisabled(Lorg/mozilla/geckoview/WebExtension;)V
    .registers 3

    .line 458
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0, v0}, Lcom/kannova/app/Upstream399;->state(Lorg/mozilla/geckoview/WebExtension;ZZZ)V

    return-void
.end method

.method public onDisabledProcessSpawning()V
    .registers 5

    .line 464
    iget-boolean v0, p0, Lcom/kannova/app/Upstream399;->processBlocked:Z

    if-eqz v0, :cond_5

    return-void

    .line 465
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/Upstream399;->processBlocked:Z

    iget-wide v0, p0, Lcom/kannova/app/Upstream399;->revision:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/kannova/app/Upstream399;->revision:J

    .line 466
    iget-object v0, p0, Lcom/kannova/app/Upstream399;->started:[Z

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([ZZ)V

    .line 467
    invoke-direct {p0}, Lcom/kannova/app/Upstream399;->closeOptions()V

    .line 468
    iget-object v0, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    .line 469
    if-eqz v0, :cond_35

    const-string v1, "install"

    iget-object v2, v0, Lcom/kannova/app/Upstream399$Lease;->action:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_30

    const-string v1, "enable"

    iget-object v2, v0, Lcom/kannova/app/Upstream399$Lease;->action:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    :cond_30
    iget-object v0, v0, Lcom/kannova/app/Upstream399$Lease;->browser:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0, v0}, Lcom/kannova/app/Upstream399;->cancelFor(Lcom/kannova/app/GeckoBrowser;)V

    .line 470
    :cond_35
    invoke-direct {p0}, Lcom/kannova/app/Upstream399;->changed()V

    .line 471
    iget-object v0, p0, Lcom/kannova/app/Upstream399;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0, v0}, Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z

    move-result v1

    if-eqz v1, :cond_49

    invoke-direct {p0, v0}, Lcom/kannova/app/Upstream399;->redraw(Lcom/kannova/app/GeckoBrowser;)V

    .line 474
    :cond_49
    return-void
.end method

.method public onDisabling(Lorg/mozilla/geckoview/WebExtension;)V
    .registers 3

    .line 457
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0, v0}, Lcom/kannova/app/Upstream399;->state(Lorg/mozilla/geckoview/WebExtension;ZZZ)V

    return-void
.end method

.method public onEnabled(Lorg/mozilla/geckoview/WebExtension;)V
    .registers 4

    .line 460
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v0, v1}, Lcom/kannova/app/Upstream399;->state(Lorg/mozilla/geckoview/WebExtension;ZZZ)V

    return-void
.end method

.method public onEnabling(Lorg/mozilla/geckoview/WebExtension;)V
    .registers 3

    .line 459
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0, v0}, Lcom/kannova/app/Upstream399;->state(Lorg/mozilla/geckoview/WebExtension;ZZZ)V

    return-void
.end method

.method public onInstallPromptRequest(Lorg/mozilla/geckoview/WebExtension;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;",
            ">;"
        }
    .end annotation

    .line 421
    iget-object v6, p0, Lcom/kannova/app/Upstream399;->lease:Lcom/kannova/app/Upstream399$Lease;

    .line 422
    iget-boolean v0, p0, Lcom/kannova/app/Upstream399;->processBlocked:Z

    if-nez v0, :cond_df

    if-eqz v6, :cond_df

    iget-boolean v0, v6, Lcom/kannova/app/Upstream399$Lease;->cancelled:Z

    if-nez v0, :cond_df

    const-string v0, "install"

    iget-object v1, v6, Lcom/kannova/app/Upstream399$Lease;->action:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_df

    iget v0, v6, Lcom/kannova/app/Upstream399$Lease;->index:I

    invoke-static {p1, v0}, Lcom/kannova/app/Upstream399;->expected(Lorg/mozilla/geckoview/WebExtension;I)Z

    move-result p1

    if-eqz p1, :cond_df

    iget-object p1, v6, Lcom/kannova/app/Upstream399$Lease;->browser:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z

    move-result p1

    if-eqz p1, :cond_df

    iget-object p1, v6, Lcom/kannova/app/Upstream399$Lease;->browser:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0, p1}, Lcom/kannova/app/Upstream399;->localFocus(Lcom/kannova/app/GeckoBrowser;)Z

    move-result p1

    if-nez p1, :cond_30

    goto/16 :goto_df

    .line 424
    :cond_30
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 425
    const/4 v0, 0x1

    new-array v2, v0, [Z

    .line 426
    new-instance v7, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda5;

    invoke-direct {v7, v2, p1}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda5;-><init>([ZLorg/mozilla/geckoview/GeckoResult;)V

    .line 427
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Permissions: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\nOrigins: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\nData categories: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p4}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\nPrivate mode and optional technical tracking remain off."

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 428
    new-instance p3, Landroid/app/AlertDialog$Builder;

    iget-object p4, v6, Lcom/kannova/app/Upstream399$Lease;->browser:Lcom/kannova/app/GeckoBrowser;

    iget-object p4, p4, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {p3, p4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance p4, Ljava/lang/StringBuilder;

    sget-object v0, Lcom/kannova/app/Upstream399;->NAMES:[Ljava/lang/String;

    iget v1, v6, Lcom/kannova/app/Upstream399$Lease;->index:I

    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " permissions"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 429
    new-instance p3, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda6;

    invoke-direct {p3, v7}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda6;-><init>(Ljava/lang/Runnable;)V

    const-string p4, "Deny"

    invoke-virtual {p2, p4, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p3, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda7;

    move-object v0, p3

    move-object v1, p0

    move-object v3, v6

    move-object v4, v7

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda7;-><init>(Lcom/kannova/app/Upstream399;[ZLcom/kannova/app/Upstream399$Lease;Ljava/lang/Runnable;Lorg/mozilla/geckoview/GeckoResult;)V

    const-string p4, "Allow"

    invoke-virtual {p2, p4, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 433
    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p2

    .line 428
    nop

    .line 434
    iput-object p2, v6, Lcom/kannova/app/Upstream399$Lease;->prompt:Landroid/app/AlertDialog;

    .line 435
    new-instance p3, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda8;

    invoke-direct {p3, v7, v6, p2}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda8;-><init>(Ljava/lang/Runnable;Lcom/kannova/app/Upstream399$Lease;Landroid/app/AlertDialog;)V

    invoke-virtual {p2, p3}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    :try_start_c6
    invoke-static {p2}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V
    :try_end_c9
    .catch Ljava/lang/RuntimeException; {:try_start_c6 .. :try_end_c9} :catch_d7

    .line 436
    iget-object p3, p0, Lcom/kannova/app/Upstream399;->main:Landroid/os/Handler;

    new-instance p4, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda9;

    invoke-direct {p4, v7, p2}, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda9;-><init>(Ljava/lang/Runnable;Landroid/app/AlertDialog;)V

    const-wide/32 v0, 0x1d4c0

    invoke-virtual {p3, p4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 437
    return-object p1

    .line 435
    :catch_d7
    move-exception p2

    invoke-interface {v7}, Ljava/lang/Runnable;->run()V

    const/4 p2, 0x0

    iput-object p2, v6, Lcom/kannova/app/Upstream399$Lease;->prompt:Landroid/app/AlertDialog;

    return-object p1

    .line 423
    :cond_df
    :goto_df
    new-instance p1, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-direct {p1, p3, p4, p2}, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;-><init>(Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;)V

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public onInstalled(Lorg/mozilla/geckoview/WebExtension;)V
    .registers 4

    .line 455
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v0, v1}, Lcom/kannova/app/Upstream399;->state(Lorg/mozilla/geckoview/WebExtension;ZZZ)V

    return-void
.end method

.method public onInstalling(Lorg/mozilla/geckoview/WebExtension;)V
    .registers 3

    .line 454
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0, v0}, Lcom/kannova/app/Upstream399;->state(Lorg/mozilla/geckoview/WebExtension;ZZZ)V

    return-void
.end method

.method public onOptionalPrompt(Lorg/mozilla/geckoview/WebExtension;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    .line 439
    invoke-static {}, Lorg/mozilla/geckoview/GeckoResult;->deny()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public onReady(Lorg/mozilla/geckoview/WebExtension;)V
    .registers 4

    .line 456
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1, v1}, Lcom/kannova/app/Upstream399;->state(Lorg/mozilla/geckoview/WebExtension;ZZZ)V

    return-void
.end method

.method public onUninstalled(Lorg/mozilla/geckoview/WebExtension;)V
    .registers 4

    .line 462
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1, v0}, Lcom/kannova/app/Upstream399;->state(Lorg/mozilla/geckoview/WebExtension;ZZZ)V

    return-void
.end method

.method public onUninstalling(Lorg/mozilla/geckoview/WebExtension;)V
    .registers 3

    .line 461
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0, v0}, Lcom/kannova/app/Upstream399;->state(Lorg/mozilla/geckoview/WebExtension;ZZZ)V

    return-void
.end method

.method public onUpdatePrompt(Lorg/mozilla/geckoview/WebExtension;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    .line 440
    invoke-static {}, Lorg/mozilla/geckoview/GeckoResult;->deny()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
