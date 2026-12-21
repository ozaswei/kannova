.class final Lcom/kannova/app/VoiceControl399;
.super Ljava/lang/Object;
.source "VoiceControl399.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/VoiceControl399$AndroidRequest;,
        Lcom/kannova/app/VoiceControl399$Api31;,
        Lcom/kannova/app/VoiceControl399$LocalMicRequest;,
        Lcom/kannova/app/VoiceControl399$MediaRequest;
    }
.end annotation


# static fields
.field private static final IDS:Lcom/kannova/app/VoicePolicy399$RequestIds;

.field private static routeOwner:Lcom/kannova/app/VoiceControl399;


# instance fields
.field private final a:Lcom/kannova/app/MainActivity;

.field private android:Lcom/kannova/app/VoiceControl399$AndroidRequest;

.field private final b:Lcom/kannova/app/GeckoBrowser;

.field private clearAttempts:I

.field private final generation:Lcom/kannova/app/VoicePolicy399$Generation;

.field private localMic:Lcom/kannova/app/VoiceControl399$LocalMicRequest;

.field private media:Lcom/kannova/app/VoiceControl399$MediaRequest;

.field private micActive:Z

.field private micAuthorized:Z

.field private route:Lcom/kannova/app/VoicePolicy399$RouteLease;

.field private routeManager:Landroid/media/AudioManager;

.field private final routeTick:Ljava/lang/Runnable;

.field private final timer:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$lkVz9qpc4p6q9MmQd2yHb-MlHZY(Lcom/kannova/app/VoiceControl399;)V
    .registers 1

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->tick()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 34
    new-instance v0, Lcom/kannova/app/VoicePolicy399$RequestIds;

    invoke-direct {v0}, Lcom/kannova/app/VoicePolicy399$RequestIds;-><init>()V

    sput-object v0, Lcom/kannova/app/VoiceControl399;->IDS:Lcom/kannova/app/VoicePolicy399$RequestIds;

    .line 36
    return-void
.end method

.method private constructor <init>(Lcom/kannova/app/GeckoBrowser;)V
    .registers 4

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;

    .line 40
    new-instance v0, Lcom/kannova/app/VoicePolicy399$Generation;

    invoke-direct {v0}, Lcom/kannova/app/VoicePolicy399$Generation;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/VoiceControl399;->generation:Lcom/kannova/app/VoicePolicy399$Generation;

    .line 48
    new-instance v0, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda9;-><init>(Lcom/kannova/app/VoiceControl399;)V

    iput-object v0, p0, Lcom/kannova/app/VoiceControl399;->routeTick:Ljava/lang/Runnable;

    .line 50
    iput-object p1, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iput-object p1, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    return-void
.end method

.method static synthetic access$0(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoicePolicy399$Document;)Z
    .registers 2

    .line 77
    invoke-direct {p0, p1}, Lcom/kannova/app/VoiceControl399;->current(Lcom/kannova/app/VoicePolicy399$Document;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/MainActivity;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    return-object p0
.end method

.method static synthetic access$10(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/VoiceControl399$LocalMicRequest;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/kannova/app/VoiceControl399;->localMic:Lcom/kannova/app/VoiceControl399$LocalMicRequest;

    return-object p0
.end method

.method static synthetic access$11(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoiceControl399$LocalMicRequest;)V
    .registers 2

    .line 42
    iput-object p1, p0, Lcom/kannova/app/VoiceControl399;->localMic:Lcom/kannova/app/VoiceControl399$LocalMicRequest;

    return-void
.end method

.method static synthetic access$12(Lcom/kannova/app/VoiceControl399;Lorg/mozilla/geckoview/GeckoSession;[Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;)V
    .registers 3

    .line 201
    invoke-direct {p0, p1, p2}, Lcom/kannova/app/VoiceControl399;->captureStatus(Lorg/mozilla/geckoview/GeckoSession;[Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;)V

    return-void
.end method

.method static synthetic access$2(Lcom/kannova/app/VoiceControl399;)Landroid/os/Handler;
    .registers 1

    .line 39
    iget-object p0, p0, Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$3(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/VoiceControl399$AndroidRequest;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/kannova/app/VoiceControl399;->android:Lcom/kannova/app/VoiceControl399$AndroidRequest;

    return-object p0
.end method

.method static synthetic access$4(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoiceControl399$AndroidRequest;)V
    .registers 2

    .line 41
    iput-object p1, p0, Lcom/kannova/app/VoiceControl399;->android:Lcom/kannova/app/VoiceControl399$AndroidRequest;

    return-void
.end method

.method static synthetic access$5(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/VoiceControl399$MediaRequest;
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/kannova/app/VoiceControl399;->media:Lcom/kannova/app/VoiceControl399$MediaRequest;

    return-object p0
.end method

.method static synthetic access$6(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoiceControl399$MediaRequest;)V
    .registers 2

    .line 43
    iput-object p1, p0, Lcom/kannova/app/VoiceControl399;->media:Lcom/kannova/app/VoiceControl399$MediaRequest;

    return-void
.end method

.method static synthetic access$7(Lcom/kannova/app/VoiceControl399;Landroid/app/AlertDialog;)Z
    .registers 2

    .line 79
    invoke-direct {p0, p1}, Lcom/kannova/app/VoiceControl399;->focused(Landroid/app/AlertDialog;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$8(Lcom/kannova/app/VoiceControl399;Ljava/lang/String;)Z
    .registers 2

    .line 78
    invoke-direct {p0, p1}, Lcom/kannova/app/VoiceControl399;->osGrant(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$9(Lcom/kannova/app/VoiceControl399;Z)V
    .registers 2

    .line 44
    iput-boolean p1, p0, Lcom/kannova/app/VoiceControl399;->micAuthorized:Z

    return-void
.end method

.method static androidRequest(Lcom/kannova/app/GeckoBrowser;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;)V
    .registers 5

    .line 82
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    if-nez v0, :cond_8

    invoke-interface {p3}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;->reject()V

    return-void

    .line 83
    :cond_8
    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    invoke-direct {p0, p1, p2, p3}, Lcom/kannova/app/VoiceControl399;->requestAndroid(Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;)V

    .line 84
    return-void
.end method

.method static androidResult(Lcom/kannova/app/MainActivity;I[Ljava/lang/String;[I)Z
    .registers 9

    .line 103
    invoke-static {p0, p1, p2, p3}, Lcom/kannova/app/VoicePeer399;->permissionResult(Lcom/kannova/app/MainActivity;I[Ljava/lang/String;[I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 104
    :cond_8
    sget-object v0, Lcom/kannova/app/VoiceControl399;->IDS:Lcom/kannova/app/VoicePolicy399$RequestIds;

    invoke-virtual {v0, p1}, Lcom/kannova/app/VoicePolicy399$RequestIds;->reserved(I)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_12

    return v2

    .line 105
    :cond_12
    iget-object p0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    .line 106
    if-eqz p0, :cond_62

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    if-eqz v0, :cond_62

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    iget-object v0, v0, Lcom/kannova/app/VoiceControl399;->android:Lcom/kannova/app/VoiceControl399$AndroidRequest;

    .line 107
    iget-object v3, p0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    iget-object v3, v3, Lcom/kannova/app/VoiceControl399;->localMic:Lcom/kannova/app/VoiceControl399$LocalMicRequest;

    .line 108
    if-eqz v3, :cond_2c

    iget v4, v3, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->code:I

    if-ne v4, p1, :cond_2c

    invoke-virtual {v3, p2, p3}, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->result([Ljava/lang/String;[I)V

    return v1

    .line 109
    :cond_2c
    if-eqz v0, :cond_62

    iget v3, v0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->code:I

    if-ne v3, p1, :cond_62

    .line 110
    iget-boolean p1, v0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->requested:Z

    if-eqz p1, :cond_4a

    iget-object p1, v0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->permissions:[Ljava/lang/String;

    invoke-static {p1, p2, p3}, Lcom/kannova/app/VoicePolicy399;->grantedResult([Ljava/lang/String;[Ljava/lang/String;[I)Z

    move-result p1

    if-eqz p1, :cond_4a

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    iget-object p2, v0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->document:Lcom/kannova/app/VoicePolicy399$Document;

    invoke-direct {p1, p2}, Lcom/kannova/app/VoiceControl399;->current(Lcom/kannova/app/VoicePolicy399$Document;)Z

    move-result p1

    if-eqz p1, :cond_4a

    move p1, v1

    goto :goto_4b

    :cond_4a
    move p1, v2

    .line 111
    :goto_4b
    if-eqz p1, :cond_5f

    iget-object p2, v0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->permissions:[Ljava/lang/String;

    array-length p3, p2

    :goto_50
    if-lt v2, p3, :cond_53

    goto :goto_5f

    :cond_53
    aget-object v3, p2, v2

    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    invoke-direct {v4, v3}, Lcom/kannova/app/VoiceControl399;->osGrant(Ljava/lang/String;)Z

    move-result v3

    and-int/2addr p1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_50

    .line 112
    :cond_5f
    :goto_5f
    invoke-virtual {v0, p1}, Lcom/kannova/app/VoiceControl399$AndroidRequest;->finish(Z)V

    .line 115
    :cond_62
    return v1
.end method

.method private askLocalMicPermission()V
    .registers 5

    .line 262
    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->canProbe()Z

    move-result v0

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Close active voice/media requests before testing your microphone."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 263
    :cond_e
    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->doc()Lcom/kannova/app/VoicePolicy399$Document;

    move-result-object v0

    .line 264
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Allow microphone for local tests?"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 265
    const-string v2, "Android will ask whether Kannova may access the microphone. This alone does not start recording, enable a website microphone or place a call."

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 266
    const-string v2, "Cancel"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, v0}, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda8;-><init>(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoicePolicy399$Document;)V

    const-string v0, "Request permission"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 270
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 264
    nop

    .line 271
    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V

    .line 272
    return-void
.end method

.method static attach(Lcom/kannova/app/GeckoBrowser;)V
    .registers 3

    .line 52
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    if-eqz v0, :cond_5

    return-void

    .line 53
    :cond_5
    new-instance v0, Lcom/kannova/app/VoiceControl399;

    invoke-direct {v0, p0}, Lcom/kannova/app/VoiceControl399;-><init>(Lcom/kannova/app/GeckoBrowser;)V

    iput-object v0, p0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    .line 54
    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/kannova/app/VoiceControl399$1;

    invoke-direct {v1, v0}, Lcom/kannova/app/VoiceControl399$1;-><init>(Lcom/kannova/app/VoiceControl399;)V

    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setMediaDelegate(Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;)V

    .line 57
    return-void
.end method

.method private audioTests()V
    .registers 8

    .line 254
    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->available()Z

    move-result v0

    if-eqz v0, :cond_54

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->navReady()Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_54

    .line 255
    :cond_f
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Audio tests and input"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 256
    iget-object v1, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v1, v1, Lcom/kannova/app/MainActivity;->tv:Z

    const-string v2, "Speaker output"

    const/4 v3, 0x1

    const-string v4, "Microphone input"

    const/4 v5, 0x0

    const/4 v6, 0x2

    if-eqz v1, :cond_35

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    aput-object v4, v1, v5

    aput-object v2, v1, v3

    const-string v2, "Paired phone microphone (start/stop)"

    aput-object v2, v1, v6

    goto :goto_3b

    .line 257
    :cond_35
    new-array v1, v6, [Ljava/lang/String;

    aput-object v4, v1, v5

    aput-object v2, v1, v3

    :goto_3b
    new-instance v2, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/VoiceControl399;)V

    .line 256
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 258
    const-string v1, "Close"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 255
    nop

    .line 259
    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->show(Landroid/app/Dialog;)V

    .line 260
    return-void

    .line 254
    :cond_54
    :goto_54
    return-void
.end method

.method private available()Z
    .registers 3

    .line 72
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    if-ne v0, v1, :cond_5a

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-boolean v0, v0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-nez v0, :cond_5a

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_5a

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_5a

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    if-nez v0, :cond_5a

    .line 73
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_5a

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_5a

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/kannova/app/GeckoBrowser;->protectedPage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5a

    .line 74
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/VoicePolicy399;->secureOrigin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5a

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 72
    const/4 v0, 0x1

    return v0

    :cond_5a
    const/4 v0, 0x0

    return v0
.end method

.method private canProbe()Z
    .registers 2

    .line 307
    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->available()Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->navReady()Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->android:Lcom/kannova/app/VoiceControl399$AndroidRequest;

    if-nez v0, :cond_44

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->localMic:Lcom/kannova/app/VoiceControl399$LocalMicRequest;

    if-nez v0, :cond_44

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->media:Lcom/kannova/app/VoiceControl399$MediaRequest;

    if-nez v0, :cond_44

    iget-boolean v0, p0, Lcom/kannova/app/VoiceControl399;->micAuthorized:Z

    if-nez v0, :cond_44

    iget-boolean v0, p0, Lcom/kannova/app/VoiceControl399;->micActive:Z

    if-nez v0, :cond_44

    sget-object v0, Lcom/kannova/app/VoiceControl399;->routeOwner:Lcom/kannova/app/VoiceControl399;

    if-nez v0, :cond_44

    .line 308
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/VoicePeer399;->busy(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_44

    invoke-static {}, Lcom/kannova/app/VoiceMicProbe399;->busy()Z

    move-result v0

    if-nez v0, :cond_44

    invoke-static {}, Lcom/kannova/app/VoiceSpeakerProbe399;->busy()Z

    move-result v0

    if-nez v0, :cond_44

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/VoiceMicProbe399;->idleHardware(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 307
    const/4 v0, 0x1

    return v0

    :cond_44
    const/4 v0, 0x0

    return v0
.end method

.method private captureStatus(Lorg/mozilla/geckoview/GeckoSession;[Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;)V
    .registers 10

    .line 202
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-ne p1, v0, :cond_3d

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->available()Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_3d

    .line 203
    :cond_d
    nop

    .line 204
    iget-boolean p1, p0, Lcom/kannova/app/VoiceControl399;->micAuthorized:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_24

    if-eqz p2, :cond_24

    array-length p1, p2

    move v1, v0

    :goto_17
    if-lt v1, p1, :cond_1a

    goto :goto_24

    :cond_1a
    aget-object v2, p2, v1

    .line 205
    if-eqz v2, :cond_21

    iget-wide v3, v2, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;->type:J
    const-wide/16 v5, 0x1
    cmp-long v3, v3, v5
    if-nez v3, :cond_21

    iget-wide v3, v2, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;->status:J
    const-wide/16 v5, 0x0
    cmp-long v3, v3, v5
    if-nez v3, :cond_21

    const/4 v0, 0x1
    goto :cond_24

    .line 204
    :cond_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    .line 207
    :cond_24
    :goto_24
    iget-boolean p1, p0, Lcom/kannova/app/VoiceControl399;->micActive:Z
    iput-boolean v0, p0, Lcom/kannova/app/VoiceControl399;->micActive:Z

    .line 208
    if-eqz p1, :cond_35
    if-nez v0, :cond_35

    iput-boolean v0, p0, Lcom/kannova/app/VoiceControl399;->micAuthorized:Z

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->releaseRoute()V

    goto :goto_3c

    .line 209
    :cond_35
    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->route:Lcom/kannova/app/VoicePolicy399$RouteLease;

    if-eqz p1, :cond_3c

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->tick()V

    .line 210
    :cond_3c
    :goto_3c
    return-void

    .line 202
    :cond_3d
    :goto_3d
    return-void
.end method

.method private static categories([Landroid/media/AudioDeviceInfo;Z)Ljava/lang/String;
    .registers 8

    .line 233
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 234
    if-eqz p0, :cond_43

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_a
    if-lt v3, v1, :cond_d

    goto :goto_43

    :cond_d
    aget-object v4, p0, v3

    if-eqz v4, :cond_40

    if-eqz p1, :cond_1a

    invoke-virtual {v4}, Landroid/media/AudioDeviceInfo;->isSource()Z

    move-result v5

    if-nez v5, :cond_21

    goto :goto_40

    :cond_1a
    invoke-virtual {v4}, Landroid/media/AudioDeviceInfo;->isSink()Z

    move-result v5

    if-nez v5, :cond_21

    goto :goto_40

    :cond_21
    invoke-virtual {v4}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v4

    invoke-static {v4}, Lcom/kannova/app/VoiceControl399;->typeName(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_40
    :goto_40
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 235
    :cond_43
    :goto_43
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4c

    const-string p0, "None reported"

    return-object p0

    :cond_4c
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_59
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_64

    .line 236
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 235
    :cond_64
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 236
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_75

    const-string v1, ", "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_75
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00d7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_59
.end method

.method private chooseMicProbe()V
    .registers 5

    .line 311
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-direct {p0, v0}, Lcom/kannova/app/VoiceControl399;->osGrant(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->askLocalMicPermission()V

    return-void

    .line 312
    :cond_c
    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->canProbe()Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Close active voice/media requests before testing your microphone."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 313
    :cond_1a
    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->doc()Lcom/kannova/app/VoicePolicy399$Document;

    move-result-object v0

    .line 314
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Test local microphone?"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 315
    const-string v2, "Speak briefly after starting. Kannova checks sample delivery and input signal for up to 2 seconds. No recording is saved or sent."

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 316
    const-string v2, "Cancel"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoicePolicy399$Document;)V

    const-string v0, "Start test"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 319
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 314
    nop

    .line 320
    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V

    .line 321
    return-void
.end method

.method private chooseRoute()V
    .registers 11

    .line 323
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_125

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->available()Z

    move-result v0

    if-eqz v0, :cond_125

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->navReady()Z

    move-result v0

    if-nez v0, :cond_16

    goto/16 :goto_125

    .line 324
    :cond_16
    invoke-static {}, Lcom/kannova/app/VoiceMicProbe399;->busy()Z

    move-result v0

    if-nez v0, :cond_11d

    invoke-static {}, Lcom/kannova/app/VoiceSpeakerProbe399;->busy()Z

    move-result v0

    if-eqz v0, :cond_24

    goto/16 :goto_11d

    .line 325
    :cond_24
    sget-object v0, Lcom/kannova/app/VoiceControl399;->routeOwner:Lcom/kannova/app/VoiceControl399;

    const/4 v1, 0x0

    const-string v2, "Cancel"

    if-eqz v0, :cond_58

    .line 326
    sget-object v0, Lcom/kannova/app/VoiceControl399;->routeOwner:Lcom/kannova/app/VoiceControl399;

    .line 327
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "Restore automatic communication routing?"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 328
    const-string v4, "This clears only Kannova\'s previously requested communication route. Choose another endpoint afterwards."

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 329
    invoke-virtual {v3, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0}, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda5;-><init>(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoiceControl399;)V

    const-string v0, "Restore automatic"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 332
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 327
    nop

    .line 332
    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V

    return-void

    .line 334
    :cond_58
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-class v3, Landroid/media/AudioManager;

    invoke-virtual {v0, v3}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/media/AudioManager;

    if-nez v8, :cond_66

    return-void

    .line 336
    :cond_66
    :try_start_66
    invoke-static {v8}, Lcom/kannova/app/VoiceControl399$Api31;->available(Landroid/media/AudioManager;)Ljava/util/List;

    move-result-object v0

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 337
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_73
    :goto_73
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_f9

    .line 338
    const/4 v0, 0x0

    new-array v4, v0, [Landroid/media/AudioDeviceInfo;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, [Landroid/media/AudioDeviceInfo;
    :try_end_83
    .catch Ljava/lang/RuntimeException; {:try_start_66 .. :try_end_83} :catch_114

    .line 339
    array-length v3, v6

    if-nez v3, :cond_8e

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "No communication endpoints reported by Android."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 340
    :cond_8e
    array-length v3, v6

    new-array v4, v3, [Ljava/lang/String;

    move v5, v0

    :goto_92
    if-lt v5, v3, :cond_d2

    .line 341
    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->doc()Lcom/kannova/app/VoicePolicy399$Document;

    move-result-object v5

    const/4 v3, 0x1

    new-array v7, v3, [I

    .line 342
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v9, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v3, v9}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-boolean v9, p0, Lcom/kannova/app/VoiceControl399;->micActive:Z

    if-eqz v9, :cond_a9

    const-string v9, "Choose active call route"

    goto :goto_ab

    :cond_a9
    const-string v9, "Prepare communication route"

    :goto_ab
    invoke-virtual {v3, v9}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 343
    new-instance v9, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda6;

    invoke-direct {v9, v7}, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda6;-><init>([I)V

    invoke-virtual {v3, v4, v0, v9}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 344
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda7;

    move-object v3, v1

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda7;-><init>(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoicePolicy399$Document;[Landroid/media/AudioDeviceInfo;[ILandroid/media/AudioManager;)V

    const-string v2, "Use"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 352
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 342
    nop

    .line 353
    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V

    .line 354
    return-void

    .line 340
    :cond_d2
    new-instance v7, Ljava/lang/StringBuilder;

    aget-object v9, v6, v5

    invoke-virtual {v9}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v9

    invoke-static {v9}, Lcom/kannova/app/VoiceControl399;->typeName(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, " \u00b7 "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    add-int/lit8 v9, v5, 0x1

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v4, v5

    move v5, v9

    goto :goto_92

    .line 337
    :cond_f9
    :try_start_f9
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/media/AudioDeviceInfo;

    if-eqz v4, :cond_73

    invoke-virtual {v4}, Landroid/media/AudioDeviceInfo;->isSink()Z

    move-result v5

    if-eqz v5, :cond_73

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/16 v6, 0x20

    if-ge v5, v6, :cond_73

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_112
    .catch Ljava/lang/RuntimeException; {:try_start_f9 .. :try_end_112} :catch_114

    goto/16 :goto_73

    .line 338
    :catch_114
    move-exception v0

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Audio routes unavailable."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 324
    :cond_11d
    :goto_11d
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Wait for the local audio test to finish."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 323
    :cond_125
    :goto_125
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Open a secure website first."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private chooseSpeakerProbe()V
    .registers 5

    .line 296
    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->canProbe()Z

    move-result v0

    if-eqz v0, :cond_41

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/VoiceSpeakerProbe399;->idleOutput(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_41

    .line 297
    :cond_f
    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->doc()Lcom/kannova/app/VoicePolicy399$Document;

    move-result-object v0

    .line 298
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Test speaker output?"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 299
    const-string v2, "Kannova will play a short, quiet generated tone through the current Android audio output. This does not change the selected route or system volume."

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 300
    const-string v2, "Cancel"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, v0}, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda10;-><init>(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoicePolicy399$Document;)V

    const-string v0, "Start test"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 303
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 298
    nop

    .line 304
    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V

    .line 305
    return-void

    .line 296
    :cond_41
    :goto_41
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Pause playback and close active voice/media requests before testing the speaker."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private current(Lcom/kannova/app/VoicePolicy399$Document;)Z
    .registers 9

    .line 77
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v2, v0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->generation:Lcom/kannova/app/VoicePolicy399$Generation;

    invoke-virtual {v0}, Lcom/kannova/app/VoicePolicy399$Generation;->current()J

    move-result-wide v3

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v5, v0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->available()Z

    move-result v6

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Lcom/kannova/app/VoicePolicy399$Document;->matches(Ljava/lang/Object;JLjava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method static dispose(Lcom/kannova/app/GeckoBrowser;)V
    .registers 1

    .line 61
    invoke-static {p0}, Lcom/kannova/app/VoiceControl399;->pageStart(Lcom/kannova/app/GeckoBrowser;)V

    return-void
.end method

.method private doc()Lcom/kannova/app/VoicePolicy399$Document;
    .registers 6

    .line 76
    new-instance v0, Lcom/kannova/app/VoicePolicy399$Document;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v2, p0, Lcom/kannova/app/VoiceControl399;->generation:Lcom/kannova/app/VoicePolicy399$Generation;

    invoke-virtual {v2}, Lcom/kannova/app/VoicePolicy399$Generation;->current()J

    move-result-wide v2

    iget-object v4, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v4, v4, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/kannova/app/VoicePolicy399$Document;-><init>(Ljava/lang/Object;JLjava/lang/String;)V

    return-object v0
.end method

.method private focused(Landroid/app/AlertDialog;)Z
    .registers 3

    .line 79
    if-eqz p1, :cond_1e

    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1e

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->hasWindowFocus()Z

    move-result p1

    if-eqz p1, :cond_1e

    const/4 p1, 0x1

    return p1

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method

.method private invalidate(Z)V
    .registers 3

    .line 63
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    invoke-static {v0}, Lcom/kannova/app/VoicePeer399;->stopBrowser(Lcom/kannova/app/GeckoBrowser;)V

    .line 64
    invoke-static {p0}, Lcom/kannova/app/VoiceMicProbe399;->cancel(Lcom/kannova/app/VoiceControl399;)V

    .line 65
    invoke-static {p0}, Lcom/kannova/app/VoiceSpeakerProbe399;->cancel(Lcom/kannova/app/VoiceControl399;)V

    .line 66
    const/4 v0, 0x0

    if-eqz p1, :cond_25

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->generation:Lcom/kannova/app/VoicePolicy399$Generation;

    invoke-virtual {p1}, Lcom/kannova/app/VoicePolicy399$Generation;->advance()J

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->android:Lcom/kannova/app/VoiceControl399$AndroidRequest;

    if-eqz p1, :cond_1c

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->android:Lcom/kannova/app/VoiceControl399$AndroidRequest;

    invoke-virtual {p1, v0}, Lcom/kannova/app/VoiceControl399$AndroidRequest;->finish(Z)V

    :cond_1c
    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->localMic:Lcom/kannova/app/VoiceControl399$LocalMicRequest;

    if-eqz p1, :cond_25

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->localMic:Lcom/kannova/app/VoiceControl399$LocalMicRequest;

    invoke-virtual {p1, v0}, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->finish(Z)V

    .line 67
    :cond_25
    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->media:Lcom/kannova/app/VoiceControl399$MediaRequest;

    if-eqz p1, :cond_2e

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->media:Lcom/kannova/app/VoiceControl399$MediaRequest;

    invoke-virtual {p1, v0}, Lcom/kannova/app/VoiceControl399$MediaRequest;->finish(Z)V

    .line 68
    :cond_2e
    iput-boolean v0, p0, Lcom/kannova/app/VoiceControl399;->micAuthorized:Z

    iput-boolean v0, p0, Lcom/kannova/app/VoiceControl399;->micActive:Z

    .line 69
    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->releaseRoute()V

    .line 70
    return-void
.end method

.method static synthetic lambda$1(Lcom/kannova/app/VoiceControl399;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 248
    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->audioTests()V

    return-void
.end method

.method static synthetic lambda$10([ILandroid/content/DialogInterface;I)V
    .registers 3

    .line 343
    const/4 p1, 0x0

    aput p2, p0, p1

    return-void
.end method

.method static synthetic lambda$2(Lcom/kannova/app/VoiceControl399;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 249
    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->chooseRoute()V

    return-void
.end method

.method static location(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)V
    .registers 3

    .line 59
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    invoke-static {p0}, Lcom/kannova/app/VoiceControl399;->pageStart(Lcom/kannova/app/GeckoBrowser;)V

    :cond_b
    return-void
.end method

.method static mediaRequest(Lcom/kannova/app/GeckoBrowser;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;)V
    .registers 13

    .line 135
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    if-nez v0, :cond_8

    invoke-interface {p5}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;->reject()V

    return-void

    .line 136
    :cond_8
    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/kannova/app/VoiceControl399;->requestMedia(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;)V

    .line 137
    return-void
.end method

.method static nativeReport(Lcom/kannova/app/MainActivity;)Ljava/lang/String;
    .registers 8

    .line 213
    const-class v0, Landroid/media/AudioManager;

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-nez v0, :cond_d

    const-string p0, "Voice device inventory unavailable"

    return-object p0

    .line 215
    :cond_d
    :try_start_d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 216
    const-string v2, "\nInputs: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/kannova/app/VoiceControl399;->categories([Landroid/media/AudioDeviceInfo;Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    const-string v2, "\nOutputs: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/kannova/app/VoiceControl399;->categories([Landroid/media/AudioDeviceInfo;Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 218
    const-string v2, "\nOS microphone permission: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v3}, Lcom/kannova/app/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3
    :try_end_43
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_43} :catch_11c

    const-string v5, "Granted"

    const-string v6, "Not granted"

    if-nez v3, :cond_4b

    move-object v3, v5

    goto :goto_4c

    :cond_4b
    move-object v3, v6

    :goto_4c
    :try_start_4c
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 219
    const-string v2, "\nOS camera permission: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "android.permission.CAMERA"

    invoke-virtual {p0, v3}, Lcom/kannova/app/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_5e

    goto :goto_5f

    :cond_5e
    move-object v5, v6

    :goto_5f
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    const-string v2, "\nMicrophone mute: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Landroid/media/AudioManager;->isMicrophoneMute()Z

    move-result v3

    if-eqz v3, :cond_71

    const-string v3, "On"

    goto :goto_73

    :cond_71
    const-string v3, "Off"

    :goto_73
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_9f

    invoke-virtual {v0}, Landroid/media/AudioManager;->getActiveRecordingConfigurations()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v3, v4

    :goto_85
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_93

    .line 222
    if-eqz v3, :cond_9f

    const-string v2, "\nAndroid reports a silenced recording configuration."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9f

    .line 221
    :cond_93
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/media/AudioRecordingConfiguration;

    invoke-virtual {v5}, Landroid/media/AudioRecordingConfiguration;->isClientSilenced()Z

    move-result v5

    or-int/2addr v3, v5

    goto :goto_85

    .line 223
    :cond_9f
    :goto_9f
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v2, v3, :cond_d9

    invoke-static {v0}, Lcom/kannova/app/VoiceControl399$Api31;->current(Landroid/media/AudioManager;)Landroid/media/AudioDeviceInfo;

    move-result-object v2

    const-string v3, "\nCommunication output: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v2, :cond_b4

    const-string v2, "System selection"

    goto :goto_bc

    :cond_b4
    invoke-virtual {v2}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v2

    invoke-static {v2}, Lcom/kannova/app/VoiceControl399;->typeName(I)Ljava/lang/String;

    move-result-object v2

    :goto_bc
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399$Api31;->available(Landroid/media/AudioManager;)Ljava/util/List;

    move-result-object v0

    const-string v2, "\nAvailable communication endpoints: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-array v3, v4, [Landroid/media/AudioDeviceInfo;

    invoke-interface {v0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/media/AudioDeviceInfo;

    invoke-static {v0, v4}, Lcom/kannova/app/VoiceControl399;->categories([Landroid/media/AudioDeviceInfo;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_de

    .line 225
    :cond_d9
    const-string v0, "\nCommunication endpoint selection requires Android 12 or newer."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 226
    :goto_de
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-nez v0, :cond_e4

    const/4 p0, 0x0

    goto :goto_e8

    :cond_e4
    iget-object p0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    .line 227
    :goto_e8
    const-string v0, "\nWebsite recording: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p0, :cond_f7

    iget-boolean p0, p0, Lcom/kannova/app/VoiceControl399;->micActive:Z

    if-eqz p0, :cond_f7

    const-string p0, "Active"

    goto :goto_f9

    :cond_f7
    const-string p0, "Not observed"

    :goto_f9
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    sget-object p0, Lcom/kannova/app/VoiceControl399;->routeOwner:Lcom/kannova/app/VoiceControl399;

    if-eqz p0, :cond_117

    sget-object p0, Lcom/kannova/app/VoiceControl399;->routeOwner:Lcom/kannova/app/VoiceControl399;

    iget-object p0, p0, Lcom/kannova/app/VoiceControl399;->route:Lcom/kannova/app/VoicePolicy399$RouteLease;

    if-eqz p0, :cond_117

    const-string p0, "\nApp route: "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lcom/kannova/app/VoiceControl399;->routeOwner:Lcom/kannova/app/VoiceControl399;

    iget-object v0, v0, Lcom/kannova/app/VoiceControl399;->route:Lcom/kannova/app/VoicePolicy399$RouteLease;

    invoke-virtual {v0}, Lcom/kannova/app/VoicePolicy399$RouteLease;->status()Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 229
    :cond_117
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_11b
    .catch Ljava/lang/RuntimeException; {:try_start_4c .. :try_end_11b} :catch_11c

    return-object p0

    .line 230
    :catch_11c
    move-exception p0

    const-string p0, "\nAudio inventory unavailable; Android refused or failed the query."

    return-object p0
.end method

.method private osGrant(Ljava/lang/String;)Z
    .registers 3

    .line 78
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method static pageStart(Lcom/kannova/app/GeckoBrowser;)V
    .registers 2

    .line 58
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    if-eqz v0, :cond_a

    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/kannova/app/VoiceControl399;->invalidate(Z)V

    :cond_a
    return-void
.end method

.method static pause(Lcom/kannova/app/GeckoBrowser;)V
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    if-eqz v0, :cond_a

    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/kannova/app/VoiceControl399;->invalidate(Z)V

    :cond_a
    return-void
.end method

.method private releaseRoute()V
    .registers 5

    .line 368
    sget-object v0, Lcom/kannova/app/VoiceControl399;->routeOwner:Lcom/kannova/app/VoiceControl399;

    if-ne v0, p0, :cond_56

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->route:Lcom/kannova/app/VoicePolicy399$RouteLease;

    if-nez v0, :cond_9

    goto :goto_56

    :cond_9
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399;->routeTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->route:Lcom/kannova/app/VoicePolicy399$RouteLease;

    invoke-virtual {v0}, Lcom/kannova/app/VoicePolicy399$RouteLease;->clearNeeded()Z

    .line 369
    :try_start_15
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->routeManager:Landroid/media/AudioManager;

    invoke-static {v0}, Lcom/kannova/app/VoiceControl399$Api31;->clear(Landroid/media/AudioManager;)V

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->route:Lcom/kannova/app/VoicePolicy399$RouteLease;

    invoke-virtual {v0}, Lcom/kannova/app/VoicePolicy399$RouteLease;->cleared()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/kannova/app/VoiceControl399;->route:Lcom/kannova/app/VoicePolicy399$RouteLease;

    iput-object v0, p0, Lcom/kannova/app/VoiceControl399;->routeManager:Landroid/media/AudioManager;

    sput-object v0, Lcom/kannova/app/VoiceControl399;->routeOwner:Lcom/kannova/app/VoiceControl399;

    const/4 v0, 0x0

    iput v0, p0, Lcom/kannova/app/VoiceControl399;->clearAttempts:I
    :try_end_29
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_29} :catch_2a

    goto :goto_55

    .line 370
    :catch_2a
    move-exception v0

    iget v0, p0, Lcom/kannova/app/VoiceControl399;->clearAttempts:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/kannova/app/VoiceControl399;->clearAttempts:I

    const/4 v1, 0x3

    if-gt v0, v1, :cond_3e

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399;->routeTick:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_55

    :cond_3e
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_55

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_55

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Could not confirm route clearance; reopen voice settings to retry."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 371
    :cond_55
    :goto_55
    return-void

    .line 368
    :cond_56
    :goto_56
    return-void
.end method

.method private requestAndroid(Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;)V
    .registers 12

    .line 86
    if-nez p3, :cond_3

    return-void

    .line 87
    :cond_3
    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->available()Z

    move-result v0

    if-eqz v0, :cond_80

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-ne p1, v0, :cond_80

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->android:Lcom/kannova/app/VoiceControl399$AndroidRequest;

    if-nez p1, :cond_80

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->localMic:Lcom/kannova/app/VoiceControl399$LocalMicRequest;

    if-nez p1, :cond_80

    if-eqz p2, :cond_80

    array-length p1, p2

    if-eqz p1, :cond_80

    array-length p1, p2

    const/4 v0, 0x2

    if-le p1, v0, :cond_21

    goto :goto_80

    .line 88
    :cond_21
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 89
    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_29
    if-lt v2, v0, :cond_62

    .line 93
    invoke-static {p0}, Lcom/kannova/app/VoiceMicProbe399;->cancel(Lcom/kannova/app/VoiceControl399;)V

    .line 94
    invoke-static {p0}, Lcom/kannova/app/VoiceSpeakerProbe399;->cancel(Lcom/kannova/app/VoiceControl399;)V

    .line 95
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_3b

    invoke-interface {p3}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;->grant()V

    return-void

    .line 97
    :cond_3b
    sget-object p2, Lcom/kannova/app/VoiceControl399;->IDS:Lcom/kannova/app/VoicePolicy399$RequestIds;

    invoke-virtual {p2}, Lcom/kannova/app/VoicePolicy399$RequestIds;->take()I

    move-result v4

    if-gez v4, :cond_47

    invoke-interface {p3}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;->reject()V

    return-void

    .line 98
    :cond_47
    new-instance p2, Lcom/kannova/app/VoiceControl399$AndroidRequest;

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->doc()Lcom/kannova/app/VoicePolicy399$Document;

    move-result-object v5

    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    move-object v6, p1

    check-cast v6, [Ljava/lang/String;

    move-object v2, p2

    move-object v3, p0

    move-object v7, p3

    invoke-direct/range {v2 .. v7}, Lcom/kannova/app/VoiceControl399$AndroidRequest;-><init>(Lcom/kannova/app/VoiceControl399;ILcom/kannova/app/VoicePolicy399$Document;[Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;)V

    .line 99
    iput-object p2, p0, Lcom/kannova/app/VoiceControl399;->android:Lcom/kannova/app/VoiceControl399$AndroidRequest;

    .line 100
    invoke-virtual {p2}, Lcom/kannova/app/VoiceControl399$AndroidRequest;->startWhenFocused()V

    .line 101
    return-void

    .line 89
    :cond_62
    aget-object v3, p2, v2

    .line 90
    invoke-static {v3}, Lcom/kannova/app/VoicePolicy399;->permitted(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6e

    invoke-interface {p3}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;->reject()V

    return-void

    .line 91
    :cond_6e
    invoke-direct {p0, v3}, Lcom/kannova/app/VoiceControl399;->osGrant(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_7d

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7d

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 89
    :cond_7d
    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    .line 87
    :cond_80
    :goto_80
    invoke-interface {p3}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;->reject()V

    return-void
.end method

.method private requestMedia(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;)V
    .registers 12

    .line 149
    if-nez p5, :cond_3

    return-void

    .line 150
    :cond_3
    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->available()Z

    move-result v0

    if-eqz v0, :cond_62

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-ne p1, v0, :cond_62

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->media:Lcom/kannova/app/VoiceControl399$MediaRequest;

    if-nez p1, :cond_62

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->localMic:Lcom/kannova/app/VoiceControl399$LocalMicRequest;

    if-nez p1, :cond_62

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {p2, p1}, Lcom/kannova/app/VoicePolicy399;->sameOrigin(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_62

    .line 151
    if-nez p3, :cond_25

    if-eqz p4, :cond_62

    :cond_25
    const/4 p1, 0x0

    invoke-static {p3, p1}, Lcom/kannova/app/VoiceControl399;->validSources([Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Z)Z

    move-result p1

    if-eqz p1, :cond_62

    const/4 p1, 0x1

    invoke-static {p4, p1}, Lcom/kannova/app/VoiceControl399;->validSources([Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Z)Z

    move-result p1

    if-eqz p1, :cond_62

    .line 152
    if-eqz p3, :cond_3d

    const-string p1, "android.permission.CAMERA"

    invoke-direct {p0, p1}, Lcom/kannova/app/VoiceControl399;->osGrant(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_62

    :cond_3d
    if-eqz p4, :cond_48

    const-string p1, "android.permission.RECORD_AUDIO"

    invoke-direct {p0, p1}, Lcom/kannova/app/VoiceControl399;->osGrant(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_48

    goto :goto_62

    .line 155
    :cond_48
    invoke-static {p0}, Lcom/kannova/app/VoiceMicProbe399;->cancel(Lcom/kannova/app/VoiceControl399;)V

    .line 156
    invoke-static {p0}, Lcom/kannova/app/VoiceSpeakerProbe399;->cancel(Lcom/kannova/app/VoiceControl399;)V

    .line 157
    new-instance p1, Lcom/kannova/app/VoiceControl399$MediaRequest;

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->doc()Lcom/kannova/app/VoicePolicy399$Document;

    move-result-object v2

    move-object v0, p1

    move-object v1, p0

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/kannova/app/VoiceControl399$MediaRequest;-><init>(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoicePolicy399$Document;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;)V

    iput-object p1, p0, Lcom/kannova/app/VoiceControl399;->media:Lcom/kannova/app/VoiceControl399$MediaRequest;

    .line 158
    invoke-virtual {p1}, Lcom/kannova/app/VoiceControl399$MediaRequest;->showWhenFocused()V

    .line 159
    return-void

    .line 153
    :cond_62
    :goto_62
    invoke-interface {p5}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;->reject()V

    return-void
.end method

.method static showReport(Lcom/kannova/app/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 245
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move-object v0, v1

    goto :goto_b

    :cond_7
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    .line 246
    :goto_b
    if-eqz v0, :cond_68

    invoke-direct {v0}, Lcom/kannova/app/VoiceControl399;->available()Z

    move-result v2

    if-eqz v2, :cond_68

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2}, Lcom/kannova/app/GeckoBrowser;->navReady()Z

    move-result v2

    if-nez v2, :cond_1c

    goto :goto_68

    .line 247
    :cond_1c
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v2, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/kannova/app/VoiceControl399;->nativeReport(Lcom/kannova/app/MainActivity;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 248
    const-string p1, "Close"

    invoke-virtual {p0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda1;

    invoke-direct {p1, v0}, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/VoiceControl399;)V

    const-string p2, "Audio tests"

    invoke-virtual {p0, p2, p1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 247
    nop

    .line 249
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1f

    if-lt p1, p2, :cond_60

    new-instance p1, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda2;

    invoke-direct {p1, v0}, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/VoiceControl399;)V

    const-string p2, "Communication route"

    invoke-virtual {p0, p2, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 251
    :cond_60
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->show(Landroid/app/Dialog;)V

    .line 252
    return-void

    .line 246
    :cond_68
    :goto_68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/kannova/app/VoiceControl399;->nativeReport(Lcom/kannova/app/MainActivity;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private tick()V
    .registers 8

    .line 356
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399;->routeTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 357
    sget-object v0, Lcom/kannova/app/VoiceControl399;->routeOwner:Lcom/kannova/app/VoiceControl399;

    if-ne v0, p0, :cond_6f

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->route:Lcom/kannova/app/VoicePolicy399$RouteLease;

    if-nez v0, :cond_10

    goto :goto_6f

    .line 358
    :cond_10
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->route:Lcom/kannova/app/VoicePolicy399$RouteLease;

    invoke-virtual {v0}, Lcom/kannova/app/VoicePolicy399$RouteLease;->status()Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    move-result-object v0

    sget-object v1, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->CLEAR_PENDING:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    if-ne v0, v1, :cond_1e

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->releaseRoute()V

    return-void

    .line 360
    :cond_1e
    :try_start_1e
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->routeManager:Landroid/media/AudioManager;

    invoke-static {v0}, Lcom/kannova/app/VoiceControl399$Api31;->current(Landroid/media/AudioManager;)Landroid/media/AudioDeviceInfo;

    move-result-object v0

    if-nez v0, :cond_28

    const/4 v0, -0x1

    goto :goto_2c

    :cond_28
    invoke-virtual {v0}, Landroid/media/AudioDeviceInfo;->getId()I

    move-result v0

    :goto_2c
    move v6, v0

    .line 361
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->route:Lcom/kannova/app/VoicePolicy399$RouteLease;

    invoke-virtual {v0}, Lcom/kannova/app/VoicePolicy399$RouteLease;->status()Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    move-result-object v0

    .line 362
    iget-object v1, p0, Lcom/kannova/app/VoiceControl399;->route:Lcom/kannova/app/VoicePolicy399$RouteLease;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-object v4, p0, Lcom/kannova/app/VoiceControl399;->route:Lcom/kannova/app/VoicePolicy399$RouteLease;

    iget-object v4, v4, Lcom/kannova/app/VoicePolicy399$RouteLease;->document:Lcom/kannova/app/VoicePolicy399$Document;

    invoke-direct {p0, v4}, Lcom/kannova/app/VoiceControl399;->current(Lcom/kannova/app/VoicePolicy399$Document;)Z

    move-result v4

    iget-boolean v5, p0, Lcom/kannova/app/VoiceControl399;->micActive:Z

    invoke-virtual/range {v1 .. v6}, Lcom/kannova/app/VoicePolicy399$RouteLease;->check(JZZI)Z

    move-result v1

    if-nez v1, :cond_4d

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->releaseRoute()V

    return-void

    .line 363
    :cond_4d
    sget-object v1, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->WAIT_CONFIRM:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    if-ne v0, v1, :cond_60

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399;->route:Lcom/kannova/app/VoicePolicy399$RouteLease;

    invoke-virtual {v1}, Lcom/kannova/app/VoicePolicy399$RouteLease;->status()Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    move-result-object v1

    if-eq v1, v0, :cond_60

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Android confirmed communication route. Start the call within 60 seconds if not active."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 364
    :cond_60
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399;->routeTick:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_69
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_69} :catch_6a

    .line 365
    goto :goto_6e

    :catch_6a
    move-exception v0

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->releaseRoute()V

    .line 366
    :goto_6e
    return-void

    .line 357
    :cond_6f
    :goto_6f
    return-void
.end method

.method static typeName(I)Ljava/lang/String;
    .registers 1

    .line 238
    packed-switch p0, :pswitch_data_28

    .line 242
    :pswitch_3
    const-string p0, "Other audio"

    return-object p0

    :pswitch_6
    const-string p0, "Bluetooth LE Audio"

    return-object p0

    .line 241
    :pswitch_9
    const-string p0, "Hearing aid"

    return-object p0

    :pswitch_c
    const-string p0, "Built-in mic"

    return-object p0

    :pswitch_f
    const-string p0, "USB audio"

    return-object p0

    .line 240
    :pswitch_12
    const-string p0, "HDMI"

    return-object p0

    :pswitch_15
    const-string p0, "Bluetooth A2DP"

    return-object p0

    :pswitch_18
    const-string p0, "Bluetooth SCO"

    return-object p0

    .line 239
    :pswitch_1b
    const-string p0, "Wired headphones"

    return-object p0

    :pswitch_1e
    const-string p0, "Wired headset"

    return-object p0

    :pswitch_21
    const-string p0, "Speaker"

    return-object p0

    :pswitch_24
    const-string p0, "Earpiece"

    return-object p0

    nop

    :pswitch_data_28
    .packed-switch 0x1
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_3
        :pswitch_3
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_12
        :pswitch_f
        :pswitch_f
        :pswitch_3
        :pswitch_3
        :pswitch_c
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_f
        :pswitch_9
        :pswitch_21
        :pswitch_3
        :pswitch_6
        :pswitch_6
        :pswitch_3
        :pswitch_12
        :pswitch_6
    .end packed-switch
.end method

.method private static validSources([Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Z)Z
    .registers 9

    .line 139
    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    .line 140
    :cond_4
    array-length v1, p0

    const/4 v2, 0x0

    if-eqz v1, :cond_34

    array-length v1, p0

    const/16 v3, 0x20

    if-le v1, v3, :cond_e

    goto :goto_34

    .line 141
    :cond_e
    array-length v1, p0

    move v3, v2

    :goto_10
    if-lt v3, v1, :cond_13

    .line 146
    return v0

    .line 141
    :cond_13
    aget-object v4, p0, v3

    .line 142
    if-eqz v4, :cond_33

    iget-object v5, v4, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->id:Ljava/lang/String;

    if-eqz v5, :cond_33

    iget-object v5, v4, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->id:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_24

    goto :goto_33

    .line 143
    :cond_24
    if-eqz p1, :cond_2a

    iget v5, v4, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->type:I
    if-ne v5, v0, :cond_33

    iget v5, v4, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->source:I
    const/4 v6, 0x2
    if-ne v5, v6, :cond_33
    goto :voice_source_valid

    :cond_2a
    iget v5, v4, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->type:I
    if-nez v5, :cond_33

    iget v5, v4, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->source:I
    if-nez v5, :cond_33

    :voice_source_valid
    .line 141
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 142
    :cond_33
    :goto_33
    return v2

    .line 140
    :cond_34
    :goto_34
    return v2
.end method


# virtual methods
.method synthetic lambda$11$com-kannova-app-VoiceControl399(Lcom/kannova/app/VoicePolicy399$Document;[Landroid/media/AudioDeviceInfo;[ILandroid/media/AudioManager;Landroid/content/DialogInterface;I)V
    .registers 13

    .line 345
    instance-of p6, p5, Landroid/app/AlertDialog;

    if-eqz p6, :cond_87

    check-cast p5, Landroid/app/AlertDialog;

    invoke-direct {p0, p5}, Lcom/kannova/app/VoiceControl399;->focused(Landroid/app/AlertDialog;)Z

    move-result p5

    if-eqz p5, :cond_87

    invoke-direct {p0, p1}, Lcom/kannova/app/VoiceControl399;->current(Lcom/kannova/app/VoicePolicy399$Document;)Z

    move-result p5

    if-eqz p5, :cond_87

    sget-object p5, Lcom/kannova/app/VoiceControl399;->routeOwner:Lcom/kannova/app/VoiceControl399;

    if-eqz p5, :cond_17

    goto :goto_87

    .line 346
    :cond_17
    const/4 p5, 0x0

    aget p3, p3, p5

    aget-object p2, p2, p3

    .line 347
    :try_start_1c
    invoke-static {p4}, Lcom/kannova/app/VoiceControl399$Api31;->available(Landroid/media/AudioManager;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_24
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p6
    :try_end_28
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_28} :catch_7e

    if-nez p6, :cond_33

    .line 350
    nop

    .line 351
    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-string p2, "Audio endpoint disconnected. Choose another route."

    invoke-virtual {p1, p2}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 352
    return-void

    .line 347
    :cond_33
    :try_start_33
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p6

    check-cast p6, Landroid/media/AudioDeviceInfo;

    invoke-virtual {p6}, Landroid/media/AudioDeviceInfo;->isSink()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-virtual {p6}, Landroid/media/AudioDeviceInfo;->getId()I

    move-result v0

    invoke-virtual {p2}, Landroid/media/AudioDeviceInfo;->getId()I

    move-result v1

    if-ne v0, v1, :cond_24

    invoke-virtual {p6}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v0

    invoke-virtual {p2}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v1

    if-ne v0, v1, :cond_24

    .line 348
    invoke-static {p4, p6}, Lcom/kannova/app/VoiceControl399$Api31;->select(Landroid/media/AudioManager;Landroid/media/AudioDeviceInfo;)Z

    move-result p2

    if-nez p2, :cond_61

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-string p2, "Android refused the requested route."

    invoke-virtual {p1, p2}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 349
    :cond_61
    iput-object p4, p0, Lcom/kannova/app/VoiceControl399;->routeManager:Landroid/media/AudioManager;

    sput-object p0, Lcom/kannova/app/VoiceControl399;->routeOwner:Lcom/kannova/app/VoiceControl399;

    new-instance p2, Lcom/kannova/app/VoicePolicy399$RouteLease;

    invoke-virtual {p6}, Landroid/media/AudioDeviceInfo;->getId()I

    move-result v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-boolean v5, p0, Lcom/kannova/app/VoiceControl399;->micActive:Z

    move-object v0, p2

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/kannova/app/VoicePolicy399$RouteLease;-><init>(ILcom/kannova/app/VoicePolicy399$Document;JZ)V

    iput-object p2, p0, Lcom/kannova/app/VoiceControl399;->route:Lcom/kannova/app/VoicePolicy399$RouteLease;

    iput p5, p0, Lcom/kannova/app/VoiceControl399;->clearAttempts:I

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->tick()V
    :try_end_7d
    .catch Ljava/lang/RuntimeException; {:try_start_33 .. :try_end_7d} :catch_7e

    return-void

    .line 350
    :catch_7e
    move-exception p1

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-string p2, "Android audio route selection failed."

    invoke-virtual {p1, p2}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 345
    :cond_87
    :goto_87
    return-void
.end method

.method synthetic lambda$3$com-kannova-app-VoiceControl399(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 257
    if-nez p2, :cond_6

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->chooseMicProbe()V

    goto :goto_1b

    :cond_6
    const/4 p1, 0x1

    if-ne p2, p1, :cond_d

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->chooseSpeakerProbe()V

    goto :goto_1b

    :cond_d
    const/4 p1, 0x2

    if-ne p2, p1, :cond_1b

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p1, p1, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz p1, :cond_1b

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {p1}, Lcom/kannova/app/VoicePeer399;->chooseTV(Lcom/kannova/app/MainActivity;)V

    :cond_1b
    :goto_1b
    return-void
.end method

.method synthetic lambda$4$com-kannova-app-VoiceControl399(Lcom/kannova/app/VoicePolicy399$Document;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 267
    instance-of p3, p2, Landroid/app/AlertDialog;

    if-eqz p3, :cond_3e

    check-cast p2, Landroid/app/AlertDialog;

    invoke-direct {p0, p2}, Lcom/kannova/app/VoiceControl399;->focused(Landroid/app/AlertDialog;)Z

    move-result p2

    if-eqz p2, :cond_3e

    invoke-direct {p0, p1}, Lcom/kannova/app/VoiceControl399;->current(Lcom/kannova/app/VoicePolicy399$Document;)Z

    move-result p2

    if-eqz p2, :cond_3e

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->canProbe()Z

    move-result p2

    if-eqz p2, :cond_3e

    const-string p2, "android.permission.RECORD_AUDIO"

    invoke-direct {p0, p2}, Lcom/kannova/app/VoiceControl399;->osGrant(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_21

    goto :goto_3e

    .line 268
    :cond_21
    sget-object p2, Lcom/kannova/app/VoiceControl399;->IDS:Lcom/kannova/app/VoicePolicy399$RequestIds;

    invoke-virtual {p2}, Lcom/kannova/app/VoicePolicy399$RequestIds;->take()I

    move-result p2

    if-gez p2, :cond_31

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-string p2, "Microphone permission request unavailable."

    invoke-virtual {p1, p2}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 269
    :cond_31
    new-instance p3, Lcom/kannova/app/VoiceControl399$LocalMicRequest;

    invoke-direct {p3, p0, p2, p1}, Lcom/kannova/app/VoiceControl399$LocalMicRequest;-><init>(Lcom/kannova/app/VoiceControl399;ILcom/kannova/app/VoicePolicy399$Document;)V

    iput-object p3, p0, Lcom/kannova/app/VoiceControl399;->localMic:Lcom/kannova/app/VoiceControl399$LocalMicRequest;

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->localMic:Lcom/kannova/app/VoiceControl399$LocalMicRequest;

    invoke-virtual {p1}, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->startWhenFocused()V

    .line 270
    return-void

    .line 267
    :cond_3e
    :goto_3e
    return-void
.end method

.method synthetic lambda$5$com-kannova-app-VoiceControl399(Lcom/kannova/app/VoicePolicy399$Document;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 301
    instance-of p3, p2, Landroid/app/AlertDialog;

    if-eqz p3, :cond_2e

    check-cast p2, Landroid/app/AlertDialog;

    invoke-direct {p0, p2}, Lcom/kannova/app/VoiceControl399;->focused(Landroid/app/AlertDialog;)Z

    move-result p2

    if-eqz p2, :cond_2e

    invoke-direct {p0, p1}, Lcom/kannova/app/VoiceControl399;->current(Lcom/kannova/app/VoicePolicy399$Document;)Z

    move-result p2

    if-eqz p2, :cond_2e

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->canProbe()Z

    move-result p2

    if-nez p2, :cond_19

    goto :goto_2e

    .line 302
    :cond_19
    iget-object p2, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    new-instance p3, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p1}, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoicePolicy399$Document;)V

    invoke-static {p2, p0, p3}, Lcom/kannova/app/VoiceSpeakerProbe399;->start(Lcom/kannova/app/MainActivity;Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoiceSpeakerProbe399$Result;)Z

    move-result p1

    if-nez p1, :cond_2d

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-string p2, "Speaker test unavailable. Pause audio playback and retry."

    invoke-virtual {p1, p2}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 303
    :cond_2d
    return-void

    .line 301
    :cond_2e
    :goto_2e
    return-void
.end method

.method synthetic lambda$6$com-kannova-app-VoiceControl399(Lcom/kannova/app/VoicePolicy399$Document;Ljava/lang/String;)V
    .registers 4

    .line 302
    invoke-direct {p0, p1}, Lcom/kannova/app/VoiceControl399;->current(Lcom/kannova/app/VoicePolicy399$Document;)Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "Speaker test"

    invoke-virtual {p1, v0, p2}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method synthetic lambda$7$com-kannova-app-VoiceControl399(Lcom/kannova/app/VoicePolicy399$Document;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 317
    instance-of p3, p2, Landroid/app/AlertDialog;

    if-eqz p3, :cond_36

    check-cast p2, Landroid/app/AlertDialog;

    invoke-direct {p0, p2}, Lcom/kannova/app/VoiceControl399;->focused(Landroid/app/AlertDialog;)Z

    move-result p2

    if-eqz p2, :cond_36

    invoke-direct {p0, p1}, Lcom/kannova/app/VoiceControl399;->current(Lcom/kannova/app/VoicePolicy399$Document;)Z

    move-result p2

    if-eqz p2, :cond_36

    invoke-direct {p0}, Lcom/kannova/app/VoiceControl399;->canProbe()Z

    move-result p2

    if-eqz p2, :cond_36

    const-string p2, "android.permission.RECORD_AUDIO"

    invoke-direct {p0, p2}, Lcom/kannova/app/VoiceControl399;->osGrant(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_21

    goto :goto_36

    .line 318
    :cond_21
    iget-object p2, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    new-instance p3, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda11;

    invoke-direct {p3, p0, p1}, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda11;-><init>(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoicePolicy399$Document;)V

    invoke-static {p0, p2, p3}, Lcom/kannova/app/VoiceMicProbe399;->start(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/MainActivity;Lcom/kannova/app/VoiceMicProbe399$Result;)Z

    move-result p1

    if-nez p1, :cond_35

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-string p2, "Microphone test unavailable."

    invoke-virtual {p1, p2}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 319
    :cond_35
    return-void

    .line 317
    :cond_36
    :goto_36
    return-void
.end method

.method synthetic lambda$8$com-kannova-app-VoiceControl399(Lcom/kannova/app/VoicePolicy399$Document;Ljava/lang/String;)V
    .registers 4

    .line 318
    invoke-direct {p0, p1}, Lcom/kannova/app/VoiceControl399;->current(Lcom/kannova/app/VoicePolicy399$Document;)Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "Microphone test"

    invoke-virtual {p1, v0, p2}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method synthetic lambda$9$com-kannova-app-VoiceControl399(Lcom/kannova/app/VoiceControl399;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 330
    instance-of p3, p2, Landroid/app/AlertDialog;

    if-eqz p3, :cond_21

    check-cast p2, Landroid/app/AlertDialog;

    invoke-direct {p0, p2}, Lcom/kannova/app/VoiceControl399;->focused(Landroid/app/AlertDialog;)Z

    move-result p2

    if-eqz p2, :cond_21

    sget-object p2, Lcom/kannova/app/VoiceControl399;->routeOwner:Lcom/kannova/app/VoiceControl399;

    if-ne p2, p1, :cond_21

    invoke-direct {p1}, Lcom/kannova/app/VoiceControl399;->releaseRoute()V

    .line 331
    iget-object p1, p0, Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;

    sget-object p2, Lcom/kannova/app/VoiceControl399;->routeOwner:Lcom/kannova/app/VoiceControl399;

    if-nez p2, :cond_1c

    const-string p2, "Automatic routing restored."

    goto :goto_1e

    :cond_1c
    const-string p2, "Route clearance not confirmed."

    :goto_1e
    invoke-virtual {p1, p2}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 332
    :cond_21
    return-void
.end method
