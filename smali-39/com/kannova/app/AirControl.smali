.class final Lcom/kannova/app/AirControl;
.super Ljava/lang/Object;
.source "AirControl.java"

# interfaces
.implements Lcom/kannova/app/AirMotion$Listener;
.implements Lcom/kannova/app/AirPad$Listener;


# instance fields
.field private final a:Lcom/kannova/app/MainActivity;

.field private askCamera:Z
.field ambient:Z
.field ambientRetries:I

.field private bluetooth:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private bluetoothDisconnect:Ljava/lang/Runnable;

.field connected:Z

.field private direction:I

.field private dragging:Z

.field private generation:J

.field private final hide:Ljava/lang/Runnable;

.field hideDelay:I

.field link:Lcom/kannova/app/AirLink;

.field lockDelay:I

.field private final main:Landroid/os/Handler;

.field motion:Lcom/kannova/app/AirMotion;

.field moving:Z

.field final panel:Lcom/kannova/app/AirPanel;

.field private paused:Z

.field phone:Ljava/lang/String;
.field ticket419:Ljava/lang/String;

.field receiver:Z

.field private final repeat:Ljava/lang/Runnable;

.field private scanOnResume:Z

.field private scanner:Lcom/kannova/app/AirScanner;

.field sensitivity:I

.field stabilize:Z



.field private started:J

.field step:I


# direct methods
.method constructor <init>(Lcom/kannova/app/MainActivity;)V
    .registers 6

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/kannova/app/AirControl;->main:Landroid/os/Handler;

    .line 44
    const-string v0, ""

    iput-object v0, p0, Lcom/kannova/app/AirControl;->phone:Ljava/lang/String;

    .line 250
    new-instance v0, Lcom/kannova/app/AirControl$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirControl$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/AirControl;)V

    iput-object v0, p0, Lcom/kannova/app/AirControl;->hide:Ljava/lang/Runnable;

    .line 299
    new-instance v0, Lcom/kannova/app/AirControl$2;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirControl$2;-><init>(Lcom/kannova/app/AirControl;)V

    iput-object v0, p0, Lcom/kannova/app/AirControl;->repeat:Ljava/lang/Runnable;

    .line 47
    iput-object p1, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    .line 48
    new-instance v0, Lcom/kannova/app/AirPanel;

    invoke-direct {v0, p1, p0}, Lcom/kannova/app/AirPanel;-><init>(Lcom/kannova/app/MainActivity;Lcom/kannova/app/AirControl;)V

    iput-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    const/16 v0, 0xf

    .line 49
    const-string v1, "airStep"

    const/4 v2, 0x7

    const/4 v3, 0x2

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/kannova/app/AirControl;->setting(Ljava/lang/String;III)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/AirControl;->step:I

    const/16 v0, 0xa

    .line 50
    const-string v1, "airHide"

    const/4 v2, 0x5

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/kannova/app/AirControl;->setting(Ljava/lang/String;III)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/AirControl;->hideDelay:I

    const/16 v0, 0x1e

    const/16 v1, 0x12c

    .line 51
    const-string v3, "airLock"

    invoke-direct {p0, v3, v0, v2, v1}, Lcom/kannova/app/AirControl;->setting(Ljava/lang/String;III)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/AirControl;->lockDelay:I

    const/16 v0, 0x28

    const/16 v1, 0xfa

    .line 52
    const-string v2, "airGain"

    const/16 v3, 0x64

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/kannova/app/AirControl;->setting(Ljava/lang/String;III)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/AirControl;->sensitivity:I

    .line 53
    iget-object p1, p1, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "airStable"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/kannova/app/AirControl;->stabilize:Z

    return-void
.end method

.method static synthetic access$000(Lcom/kannova/app/AirControl;)J
    .registers 3

    .line 17
    iget-wide v0, p0, Lcom/kannova/app/AirControl;->generation:J

    return-wide v0
.end method

.method static synthetic access$100(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;
    .registers 1

    .line 17
    iget-object p0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    return-object p0
.end method

.method static synthetic access$200(Lcom/kannova/app/AirControl;)Z
    .registers 1

    .line 17
    iget-boolean p0, p0, Lcom/kannova/app/AirControl;->paused:Z

    return p0
.end method

.method static synthetic access$300(Lcom/kannova/app/AirControl;)Lcom/kannova/app/AirPanel;
    .registers 1

    .line 17
    iget-object p0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    return-object p0
.end method

.method static synthetic access$400(Lcom/kannova/app/AirControl;)V
    .registers 1

    .line 17
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->stopLink()V

    return-void
.end method

.method static synthetic access$500(Lcom/kannova/app/AirControl;)Landroid/os/Handler;
    .registers 1

    .line 17
    iget-object p0, p0, Lcom/kannova/app/AirControl;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$600(Lcom/kannova/app/AirControl;)I
    .registers 1

    .line 17
    iget p0, p0, Lcom/kannova/app/AirControl;->direction:I

    return p0
.end method

.method static synthetic access$700(Lcom/kannova/app/AirControl;)J
    .registers 3

    .line 17
    iget-wide v0, p0, Lcom/kannova/app/AirControl;->started:J

    return-wide v0
.end method

.method static synthetic access$800(Lcom/kannova/app/AirControl;D)V
    .registers 3

    .line 17
    invoke-direct {p0, p1, p2}, Lcom/kannova/app/AirControl;->scroll(D)V

    return-void
.end method

.method private createLink()Lcom/kannova/app/AirLink;
    .registers 6

    .line 183
    iget-wide v0, p0, Lcom/kannova/app/AirControl;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/kannova/app/AirControl;->generation:J

    .line 184
    new-instance v2, Lcom/kannova/app/AirLink;

    iget-object v3, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    new-instance v4, Lcom/kannova/app/AirControl$1;

    invoke-direct {v4, p0, v0, v1}, Lcom/kannova/app/AirControl$1;-><init>(Lcom/kannova/app/AirControl;J)V

    invoke-direct {v2, v3, v4}, Lcom/kannova/app/AirLink;-><init>(Landroid/content/Context;Lcom/kannova/app/AirLinkProtocol$Listener;)V

    iput-object v2, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    return-object v2
.end method

.method private cursor()V
    .registers 7

    .line 252
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 253
    :cond_7
    iget-object v0, p0, Lcom/kannova/app/AirControl;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/AirControl;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 254
    iget-object v0, p0, Lcom/kannova/app/AirControl;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/AirControl;->hide:Ljava/lang/Runnable;

    iget v2, p0, Lcom/kannova/app/AirControl;->hideDelay:I

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private scroll(D)V
    .registers 5

    .line 289
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->paused:Z

    if-nez v0, :cond_21

    const-wide/16 v0, 0x0

    cmpl-double v0, p1, v0

    if-eqz v0, :cond_21

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"op\":\"scroll\",\"amount\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lcom/kannova/app/AirControl;->send(Ljava/lang/String;Z)Z

    :cond_21
    return-void
.end method

.method private send(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    .line 243
    invoke-direct {p0, p1, v0}, Lcom/kannova/app/AirControl;->send(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method private send(Ljava/lang/String;Z)Z
    .registers 5

    .line 246
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_11

    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->connected:Z

    if-eqz v0, :cond_11

    iget-object p2, p0, Lcom/kannova/app/AirControl;->bluetooth:Ljava/util/function/Consumer;

    invoke-interface {p2, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return v1

    .line 247
    :cond_11
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z

    if-nez v0, :cond_24

    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->connected:Z

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    if-eqz v0, :cond_24

    invoke-virtual {v0, p1, p2}, Lcom/kannova/app/AirLink;->send(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_24

    return v1

    :cond_24
    const/4 p1, 0x0

    return p1
.end method

.method private setting(Ljava/lang/String;III)I
    .registers 6

    .line 57
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1, p3, p4}, Lcom/kannova/app/AirPanelPolicy;->bound(III)I

    move-result p1

    return p1
.end method

.method private stopLink()V
    .registers 6

    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->stopControl(Lcom/kannova/app/AirControl;)V

    invoke-static {p0}, Lcom/kannova/app/AirEditor39a;->clear(Lcom/kannova/app/AirControl;)V

    const/4 v4, 0x0
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z
    if-eqz v0, :not_previous_receiver
    iget-boolean v4, p0, Lcom/kannova/app/AirControl;->connected:Z
    :not_previous_receiver
    .line 167
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->lock()V

    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0, p0}, Lcom/kannova/app/AirRemoteService;->finish(Landroid/content/Context;Lcom/kannova/app/AirControl;)V

    .line 168
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->connected:Z

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->endAirInput()V

    .line 169
    :cond_10
    iget-wide v0, p0, Lcom/kannova/app/AirControl;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/kannova/app/AirControl;->generation:J

    .line 170
    iget-object v0, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Lcom/kannova/app/AirLink;->close()V

    :cond_1e
    const/4 v0, 0x0

    .line 171
    iput-object v0, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;
    iput-object v0, p0, Lcom/kannova/app/AirControl;->ticket419:Ljava/lang/String;

    const/4 v1, 0x0

    .line 172
    iput-boolean v1, p0, Lcom/kannova/app/AirControl;->connected:Z
    iput-boolean v1, p0, Lcom/kannova/app/AirControl;->ambient:Z
    if-eqz v4, :skip_restore
    iget-object v2, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v2}, Lcom/kannova/app/AirUi39a;->disconnected(Lcom/kannova/app/MainActivity;)V
    :skip_restore

    .line 173
    const-string v1, ""

    iput-object v1, p0, Lcom/kannova/app/AirControl;->phone:Ljava/lang/String;

    .line 174
    iput-object v0, p0, Lcom/kannova/app/AirControl;->motion:Lcom/kannova/app/AirMotion;

    .line 175
    iget-object v1, p0, Lcom/kannova/app/AirControl;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 176
    iget-object v1, p0, Lcom/kannova/app/AirControl;->bluetoothDisconnect:Ljava/lang/Runnable;

    .line 177
    iput-object v0, p0, Lcom/kannova/app/AirControl;->bluetoothDisconnect:Ljava/lang/Runnable;

    .line 178
    iput-object v0, p0, Lcom/kannova/app/AirControl;->bluetooth:Ljava/util/function/Consumer;

    if-eqz v1, :cond_3a

    .line 179
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    :cond_3a
    return-void
.end method


# virtual methods
.method approve(Z)V
    .registers 4

    .line 161
    iget-object v0, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->connected:Z

    if-eqz v0, :cond_d

    goto :goto_1e

    .line 162
    :cond_d
    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    if-eqz p1, :cond_14

    const-string v1, "Connecting your remote\u2026"

    goto :goto_16

    :cond_14
    const-string v1, "Declining request\u2026"

    :goto_16
    invoke-virtual {v0, v1}, Lcom/kannova/app/AirPanel;->waiting(Ljava/lang/String;)V

    .line 163
    iget-object v0, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    invoke-virtual {v0, p1}, Lcom/kannova/app/AirLink;->approve(Z)V

    :cond_1e
    :goto_1e
    return-void
.end method

.method center()V
    .registers 2

    .line 271
    iget-object v0, p0, Lcom/kannova/app/AirControl;->motion:Lcom/kannova/app/AirMotion;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/kannova/app/AirMotion;->recenter()V

    .line 272
    :cond_7
    const-string v0, "center"

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirControl;->op(Ljava/lang/String;)V

    .line 273
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->cursor()V

    return-void
.end method

.method choose()V
    .registers 2

    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->tv:Z
    if-eqz v0, :roles419
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->close()V
    return-void
    :roles419
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->scanOnResume:Z
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->askCamera:Z
    .line 73
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->stopLink()V

    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z
    .line 74
    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    invoke-virtual {v0}, Lcom/kannova/app/AirPanel;->choose()V

    return-void
.end method

.method close()V
    .registers 2

    const/4 v0, 0x0

    .line 150
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->scanOnResume:Z

    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->askCamera:Z

    .line 151
    iget-object v0, p0, Lcom/kannova/app/AirControl;->scanner:Lcom/kannova/app/AirScanner;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/kannova/app/AirScanner;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/kannova/app/AirControl;->scanner:Lcom/kannova/app/AirScanner;

    .line 152
    :cond_f
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->stopLink()V

    .line 153
    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    invoke-virtual {v0}, Lcom/kannova/app/AirPanel;->dismiss()V

    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->scheduleTrusted()V
    return-void
.end method

.method configure()V
    .registers 5

    .line 61
    iget-object v0, p0, Lcom/kannova/app/AirControl;->motion:Lcom/kannova/app/AirMotion;

    if-eqz v0, :cond_11

    iget v1, p0, Lcom/kannova/app/AirControl;->sensitivity:I

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    iget v2, p0, Lcom/kannova/app/AirControl;->lockDelay:I

    iget-boolean v3, p0, Lcom/kannova/app/AirControl;->stabilize:Z

    invoke-virtual {v0, v1, v2, v3}, Lcom/kannova/app/AirMotion;->configure(FIZ)V

    :cond_11
    return-void
.end method

.method connect(Ljava/lang/String;)V
    .registers 4
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->canControl419()Z
    move-result v0
    if-nez v0, :allowed419
    return-void
    :allowed419


    .line 93
    iget-object v0, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    if-nez v0, :cond_20

    invoke-static {p1}, Lcom/kannova/app/AirLink;->valid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->paused:Z

    if-eqz v0, :cond_f

    goto :goto_20

    :cond_f
    const/4 v0, 0x0

    .line 94
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z

    .line 95
    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    const-string v1, "Connecting over your local network\u2026"

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirPanel;->waiting(Ljava/lang/String;)V

    .line 96
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->createLink()Lcom/kannova/app/AirLink;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/kannova/app/AirLink;->join(Ljava/lang/String;)V

    :cond_20
    :goto_20
    return-void
.end method

.method hid()Z
    .registers 2

    .line 26
    iget-object v0, p0, Lcom/kannova/app/AirControl;->bluetooth:Ljava/util/function/Consumer;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method holdScroll(I)V
    .registers 5

    .line 308
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->stopRepeat()V

    .line 309
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/kannova/app/AirControl;->started:J

    .line 310
    iput p1, p0, Lcom/kannova/app/AirControl;->direction:I

    .line 311
    invoke-virtual {p0, p1}, Lcom/kannova/app/AirControl;->tapScroll(I)V

    .line 312
    iget-object p1, p0, Lcom/kannova/app/AirControl;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/kannova/app/AirControl;->repeat:Ljava/lang/Runnable;

    const-wide/16 v1, 0x15e

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method host()V
    .registers 3

    .line 78
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->stopLink()V

    const/4 v0, 0x1

    .line 79
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z

    .line 80
    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    const-string v1, "Preparing your private pairing code\u2026"

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirPanel;->waiting(Ljava/lang/String;)V

    .line 81
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->createLink()Lcom/kannova/app/AirLink;

    move-result-object v0

    invoke-virtual {v0}, Lcom/kannova/app/AirLink;->host()V

    return-void
.end method

.method join(Ljava/lang/String;)V
    .registers 3
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->canControl419()Z
    move-result v0
    if-nez v0, :allowed419
    return-void
    :allowed419


    .line 86
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_35

    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_35

    .line 87
    :cond_11
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->connected:Z
    if-nez v0, :cond_2e
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->ambient:Z
    if-eqz v0, :no_listener419
    invoke-static {p1}, Lcom/kannova/app/AirLink;->valid(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :no_listener419
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->stopLink()V
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z
    :no_listener419
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->connected:Z

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    if-eqz v0, :cond_1a

    goto :goto_2e

    .line 88
    :cond_1a
    invoke-static {p1}, Lcom/kannova/app/AirLink;->valid(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_28

    iget-object p1, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "Scan a fresh Kannova pairing code."

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 89
    :cond_28
    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    invoke-virtual {v0, p1}, Lcom/kannova/app/AirPanel;->confirm(Ljava/lang/String;)V

    return-void

    .line 87
    :cond_2e
    :goto_2e
    iget-object p1, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "Disconnect your current Air Remote first."

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    :cond_35
    :goto_35
    return-void
.end method

.method key(I)V
    .registers 4

    const/16 v0, 0x17
    if-ne p1, v0, :skip_steady
    iget-object v0, p0, Lcom/kannova/app/AirControl;->motion:Lcom/kannova/app/AirMotion;
    if-eqz v0, :skip_steady
    invoke-virtual {v0}, Lcom/kannova/app/AirMotion;->steadyClick()V
    :skip_steady
    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"op\":\"key\",\"code\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/kannova/app/AirControl;->send(Ljava/lang/String;)Z

    return-void
.end method

.method synthetic lambda$new$1$com-kannova-app-AirControl()V
    .registers 2

    return-void
.end method

.method synthetic lambda$new$2$com-kannova-app-AirControl()V
    .registers 2

    .line 250
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->dragging:Z

    if-nez v0, :cond_f

    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "{\"op\":\"hide\"}"

    invoke-direct {p0, v0}, Lcom/kannova/app/AirControl;->send(Ljava/lang/String;)Z

    :cond_f
    return-void
.end method

.method synthetic lambda$scan$0$com-kannova-app-AirControl(Ljava/lang/String;)V
    .registers 3

    .line 0
    const/4 v0, 0x0

    .line 107
    iput-object v0, p0, Lcom/kannova/app/AirControl;->scanner:Lcom/kannova/app/AirScanner;

    if-eqz p1, :cond_14

    .line 108
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->paused:Z

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    invoke-virtual {v0}, Lcom/kannova/app/AirPanel;->visible()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {p0, p1}, Lcom/kannova/app/AirControl;->connect(Ljava/lang/String;)V

    :cond_14
    return-void
.end method

.method leavePanel()V
    .registers 2

    .line 157
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->connected:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    invoke-virtual {v0}, Lcom/kannova/app/AirPanel;->dismiss()V

    return-void

    :cond_e
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->close()V

    return-void
.end method

.method lock()V
    .registers 4

    .line 257
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->stopRepeat()V

    .line 258
    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    iget-object v0, v0, Lcom/kannova/app/AirPanel;->pad:Lcom/kannova/app/AirPad;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    iget-object v0, v0, Lcom/kannova/app/AirPanel;->pad:Lcom/kannova/app/AirPad;

    invoke-virtual {v0}, Lcom/kannova/app/AirPad;->cancel()V

    .line 259
    :cond_10
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->dragging:Z

    if-eqz v0, :cond_18

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirControl;->onDrag(Z)V

    .line 260
    :cond_18
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->moving:Z

    .line 261
    iget-object v1, p0, Lcom/kannova/app/AirControl;->motion:Lcom/kannova/app/AirMotion;

    if-eqz v1, :cond_21

    invoke-virtual {v1}, Lcom/kannova/app/AirMotion;->disable()V

    .line 262
    :cond_21
    iget-object v1, p0, Lcom/kannova/app/AirControl;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/kannova/app/AirControl;->hide:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-nez v0, :cond_37

    .line 263
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z

    if-nez v0, :cond_37

    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->connected:Z

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/kannova/app/AirControl;->hide:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_37
    return-void
.end method

.method onCameraPermission(Z)V
    .registers 3

    .line 113
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->askCamera:Z

    if-nez v0, :cond_5

    goto :goto_27

    :cond_5
    const/4 v0, 0x0

    .line 114
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->askCamera:Z

    if-eqz p1, :cond_1e

    .line 115
    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    invoke-virtual {v0}, Lcom/kannova/app/AirPanel;->visible()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 117
    iget-boolean p1, p0, Lcom/kannova/app/AirControl;->paused:Z

    if-eqz p1, :cond_1a

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/kannova/app/AirControl;->scanOnResume:Z

    return-void

    :cond_1a
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->scan()V

    return-void

    :cond_1e
    if-nez p1, :cond_27

    .line 118
    iget-object p1, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "Camera permission is needed for scanning. You can paste a pairing link instead."

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    :cond_27
    :goto_27
    return-void
.end method

.method public onClick()V
    .registers 2

    iget-object v0, p0, Lcom/kannova/app/AirControl;->motion:Lcom/kannova/app/AirMotion;
    if-eqz v0, :skip_steady
    invoke-virtual {v0}, Lcom/kannova/app/AirMotion;->steadyClick()V
    :skip_steady
    .line 284
    const-string v0, "click"

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirControl;->op(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/kannova/app/AirControl;->cursor()V

    return-void
.end method

.method onConfigurationChanged()V
    .registers 2

    .line 145
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->lock()V

    .line 146
    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    invoke-virtual {v0}, Lcom/kannova/app/AirPanel;->visible()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    invoke-virtual {v0}, Lcom/kannova/app/AirPanel;->relayout()V

    :cond_10
    return-void
.end method

.method public onContextClick()V
    .registers 2

    iget-object v0, p0, Lcom/kannova/app/AirControl;->motion:Lcom/kannova/app/AirMotion;
    if-eqz v0, :skip_steady
    invoke-virtual {v0}, Lcom/kannova/app/AirMotion;->steadyClick()V
    :skip_steady
    .line 285
    const-string v0, "rightclick"

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirControl;->op(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/kannova/app/AirControl;->cursor()V

    return-void
.end method

.method public onDrag(Z)V
    .registers 2

    .line 286
    iput-boolean p1, p0, Lcom/kannova/app/AirControl;->dragging:Z

    if-eqz p1, :cond_7

    const-string p1, "down"

    goto :goto_9

    :cond_7
    const-string p1, "up"

    :goto_9
    invoke-virtual {p0, p1}, Lcom/kannova/app/AirControl;->op(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/kannova/app/AirControl;->cursor()V

    return-void
.end method

.method public onMotion(Z)V
    .registers 3

    .line 276
    iput-boolean p1, p0, Lcom/kannova/app/AirControl;->moving:Z

    .line 277
    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    invoke-virtual {v0}, Lcom/kannova/app/AirPanel;->motionChanged()V

    if-nez p1, :cond_15

    .line 278
    iget-object p1, p0, Lcom/kannova/app/AirControl;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/kannova/app/AirControl;->hide:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/kannova/app/AirControl;->hide:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_15
    return-void
.end method

.method public onMove(FF)V
    .registers 5

    .line 281
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->paused:Z

    if-nez v0, :cond_36

    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-static {p2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_36

    .line 282
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"op\":\"move\",\"x\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ",\"y\":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lcom/kannova/app/AirControl;->send(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_36

    invoke-direct {p0}, Lcom/kannova/app/AirControl;->cursor()V

    :cond_36
    :goto_36
    return-void
.end method

.method onPause()V
    .registers 5

    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->stopControl(Lcom/kannova/app/AirControl;)V

    const/4 v0, 0x1

    .line 126
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->paused:Z

    .line 127
    iget-object v0, p0, Lcom/kannova/app/AirControl;->scanner:Lcom/kannova/app/AirScanner;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/kannova/app/AirScanner;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/kannova/app/AirControl;->scanner:Lcom/kannova/app/AirScanner;

    .line 128
    :cond_d
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->lock()V


    # The phone's Wi-Fi session continues, with sensors locked.
    # Never accept control in a background TV or auto-complete a pending pairing.
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->hid()Z
    move-result v0
    if-nez v0, :shutdown
    iget-object v0, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;
    if-eqz v0, :done
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z
    if-nez v0, :shutdown
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->connected:Z
    if-nez v0, :done
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->stopLink()V
    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;
    const-string v1, "Pairing paused. Try again."
    invoke-virtual {v0, v1}, Lcom/kannova/app/AirPanel;->failed(Ljava/lang/String;)V
    :done
    return-void
    :shutdown
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->close()V
    return-void
.end method

.method onResume()V
    .registers 4

    const/4 v0, 0x0

    .line 139
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->paused:Z

    .line 141
    iget-boolean v1, p0, Lcom/kannova/app/AirControl;->scanOnResume:Z

    if-eqz v1, :cond_1b

    iget-object v1, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    invoke-virtual {v1}, Lcom/kannova/app/AirPanel;->visible()Z

    move-result v1

    if-eqz v1, :cond_1b

    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->scanOnResume:Z

    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->scan()V

    :cond_1b
    const/4 v0, 0x0
    iput v0, p0, Lcom/kannova/app/AirControl;->ambientRetries:I
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->startTrusted()V
    return-void
.end method

.method public onScroll(F)V
    .registers 4

    .line 287
    iget v0, p0, Lcom/kannova/app/AirControl;->step:I

    invoke-static {p1, v0}, Lcom/kannova/app/AirPanelPolicy;->gesture(FI)D

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/kannova/app/AirControl;->scroll(D)V

    return-void
.end method

.method op(Ljava/lang/String;)V
    .registers 4

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"op\":\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\"}"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/kannova/app/AirControl;->send(Ljava/lang/String;)Z

    return-void
.end method

.method open(Z)V
    .registers 3

    .line 65
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_2e

    .line 66
    :cond_11
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->connected:Z

    if-eqz v0, :cond_25

    .line 67
    iget-boolean p1, p0, Lcom/kannova/app/AirControl;->receiver:Z

    if-eqz p1, :cond_1f

    iget-object p1, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    invoke-virtual {p1}, Lcom/kannova/app/AirPanel;->status()V

    return-void

    :cond_1f
    iget-object p1, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    invoke-virtual {p1}, Lcom/kannova/app/AirPanel;->remote()V

    return-void

    :cond_25
    if-eqz p1, :cond_2b

    .line 68
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->host()V

    return-void

    .line 69
    :cond_2b
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->choose()V

    :cond_2e
    :goto_2e
    return-void
.end method

.method openBluetooth(Ljava/util/function/Consumer;Ljava/lang/Runnable;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->canControl419()Z
    move-result v0
    if-nez v0, :allowed419
    return-void
    :allowed419


    .line 28
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_38

    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_38

    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->paused:Z

    if-nez v0, :cond_38

    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->connected:Z

    if-eqz v0, :cond_19

    goto :goto_38

    .line 29
    :cond_19
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->stopLink()V

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z

    const/4 v0, 0x1

    .line 31
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->connected:Z

    .line 32
    iput-object p1, p0, Lcom/kannova/app/AirControl;->bluetooth:Ljava/util/function/Consumer;

    .line 33
    iput-object p2, p0, Lcom/kannova/app/AirControl;->bluetoothDisconnect:Ljava/lang/Runnable;

    .line 34
    new-instance p1, Lcom/kannova/app/AirMotion;

    iget-object p2, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {p1, p2, p0}, Lcom/kannova/app/AirMotion;-><init>(Landroid/app/Activity;Lcom/kannova/app/AirMotion$Listener;)V

    iput-object p1, p0, Lcom/kannova/app/AirControl;->motion:Lcom/kannova/app/AirMotion;

    .line 35
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->configure()V

    .line 36
    iget-object p1, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    invoke-virtual {p1}, Lcom/kannova/app/AirPanel;->remote()V

    return-void

    .line 28
    :cond_38
    :goto_38
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method scan()V
    .registers 4
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->canControl419()Z
    move-result v0
    if-nez v0, :allowed419
    return-void
    :allowed419


    .line 100
    iget-object v0, p0, Lcom/kannova/app/AirControl;->scanner:Lcom/kannova/app/AirScanner;

    if-nez v0, :cond_33

    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->askCamera:Z

    if-nez v0, :cond_33

    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->paused:Z

    if-eqz v0, :cond_d

    goto :goto_33

    .line 101
    :cond_d
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "android.permission.CAMERA"

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_26

    const/4 v0, 0x1

    .line 102
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->askCamera:Z

    .line 103
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xe75

    invoke-virtual {v0, v1, v2}, Lcom/kannova/app/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void

    .line 106
    :cond_26
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    new-instance v1, Lcom/kannova/app/AirControl$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirControl$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/AirControl;)V

    invoke-static {v0, v1}, Lcom/kannova/app/AirScanner;->scan(Landroid/app/Activity;Ljava/util/function/Consumer;)Lcom/kannova/app/AirScanner;

    move-result-object v0

    iput-object v0, p0, Lcom/kannova/app/AirControl;->scanner:Lcom/kannova/app/AirScanner;

    :cond_33
    :goto_33
    return-void
.end method

.method stopRepeat()V
    .registers 3

    const/4 v0, 0x0

    .line 314
    iput v0, p0, Lcom/kannova/app/AirControl;->direction:I

    iget-object v0, p0, Lcom/kannova/app/AirControl;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/AirControl;->repeat:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method tapScroll(I)V
    .registers 5

    .line 306
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x7

    goto :goto_a

    :cond_8
    iget v0, p0, Lcom/kannova/app/AirControl;->step:I

    :goto_a
    const-wide/16 v1, 0x0

    invoke-static {v0, p1, v1, v2}, Lcom/kannova/app/AirPanelPolicy;->scroll(IIJ)D

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/kannova/app/AirControl;->scroll(D)V

    return-void
.end method

.method toggleMotion()V
    .registers 3

    .line 266
    iget-object v0, p0, Lcom/kannova/app/AirControl;->motion:Lcom/kannova/app/AirMotion;

    if-eqz v0, :cond_1e

    iget-boolean v1, p0, Lcom/kannova/app/AirControl;->paused:Z

    if-eqz v1, :cond_9

    goto :goto_1e

    .line 267
    :cond_9
    iget-boolean v1, p0, Lcom/kannova/app/AirControl;->moving:Z

    if-eqz v1, :cond_11

    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->lock()V

    return-void

    .line 268
    :cond_11
    invoke-virtual {v0}, Lcom/kannova/app/AirMotion;->enable()Z

    move-result v0

    if-nez v0, :cond_1e

    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Motion unavailable. Use the touchpad."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    :cond_1e
    :goto_1e
    return-void
.end method

.method type(Ljava/lang/String;Z)Z
    .registers 5

    .line 295
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"op\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p2, :cond_c

    const-string p2, "\"urlField\",\"url\":"

    goto :goto_e

    :cond_c
    const-string p2, "\"text\",\"text\":"

    :goto_e
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/kannova/app/AirControl;->send(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method volume(I)V
    .registers 4

    .line 293
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"op\":\"volume\",\"amount\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/kannova/app/AirControl;->send(Ljava/lang/String;)Z

    return-void
.end method

.method remember()V
    .locals 3
    iget-object v0, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;
    if-eqz v0, :done
    iget-boolean v1, p0, Lcom/kannova/app/AirControl;->receiver:Z
    if-eqz v1, :done
    iget-boolean v1, p0, Lcom/kannova/app/AirControl;->connected:Z
    if-nez v1, :done
    iget-boolean v1, p0, Lcom/kannova/app/AirControl;->paused:Z
    if-nez v1, :done
    iget-object v1, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;
    const-string v2, "Pairing your remote…"
    invoke-virtual {v1, v2}, Lcom/kannova/app/AirPanel;->waiting(Ljava/lang/String;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1, v1}, Lcom/kannova/app/AirLink;->approve(ZZ)V
    :done
    return-void
.end method

.method reconnect()V
    .locals 2
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->canControl419()Z
    move-result v0
    if-nez v0, :allowed419
    return-void
    :allowed419

    iget-object v0, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;
    if-nez v0, :done
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->connected:Z
    if-nez v0, :done
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->paused:Z
    if-nez v0, :done
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z
    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;
    const-string v1, "Searching for your saved device… Keep Kannova open on the receiver."
    invoke-virtual {v0, v1}, Lcom/kannova/app/AirPanel;->waiting(Ljava/lang/String;)V
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->createLink()Lcom/kannova/app/AirLink;
    move-result-object v0
    invoke-virtual {v0}, Lcom/kannova/app/AirLink;->reconnect()V
    :done
    return-void
.end method

# Automatic remembered-TV listener, never a QR pairing session. Eligibility is
# rechecked after a delayed retry, including trust deletion and activity pause.
.method private eligibleTrusted()Z
    .registers 3
    const/4 v1, 0x0
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->paused:Z
    if-nez v0, :no
    iget-object v0, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;
    if-nez v0, :no
    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;
    invoke-virtual {v0}, Lcom/kannova/app/AirPanel;->visible()Z
    move-result v0
    if-nez v0, :no
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->privateSession:Z
    if-nez v0, :no
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z
    move-result v0
    if-nez v0, :no
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z
    move-result v0
    if-nez v0, :no
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    const/4 v1, 0x1
    invoke-static {v0, v1}, Lcom/kannova/app/AirLink;->hasTrusted(Landroid/content/Context;Z)Z
    move-result v1
    :no
    return v1
.end method

.method startTrusted()V
    .registers 2
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->eligibleTrusted()Z
    move-result v0
    if-eqz v0, :done
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->ambient:Z
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->createLink()Lcom/kannova/app/AirLink;
    move-result-object v0
    invoke-virtual {v0}, Lcom/kannova/app/AirLink;->hostTrusted()V
    :done
    return-void
.end method

.method scheduleTrusted()V
    .registers 6
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->eligibleTrusted()Z
    move-result v0
    if-eqz v0, :done
    iget v0, p0, Lcom/kannova/app/AirControl;->ambientRetries:I
    const/16 v1, 0x5
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I
    move-result v0
    add-int/lit8 v1, v0, 0x1
    iput v1, p0, Lcom/kannova/app/AirControl;->ambientRetries:I
    const/16 v1, 0x5dc
    shl-int/2addr v1, v0
    int-to-long v2, v1
    new-instance v0, Lcom/kannova/app/AirControl$Ambient;
    invoke-direct {v0, p0}, Lcom/kannova/app/AirControl$Ambient;-><init>(Lcom/kannova/app/AirControl;)V
    iget-object v1, p0, Lcom/kannova/app/AirControl;->main:Landroid/os/Handler;
    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :done
    return-void
.end method

.method sendEditorFrame(Ljava/lang/String;)Z
    .registers 4
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->connected:Z
    if-eqz v0, :no
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->paused:Z
    if-nez v0, :no
    iget-object v0, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;
    if-eqz v0, :no
    const/4 v1, 0x0
    invoke-virtual {v0,p1,v1}, Lcom/kannova/app/AirLink;->send(Ljava/lang/String;Z)Z
    move-result v0
    return v0
    :no
    const/4 v0, 0x0
    return v0
.end method


# Coalesced touchpad scroll in both axes (LAN only). HID keeps its vertical wheel.
.method public onScrollXY(FF)V
    .registers 10
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->paused:Z
    if-nez v0, :xy_done
    iget v0, p0, Lcom/kannova/app/AirControl;->step:I
    invoke-static {p1, v0}, Lcom/kannova/app/AirPanelPolicy;->gesture(FI)D
    move-result-wide v2
    invoke-static {p2, v0}, Lcom/kannova/app/AirPanelPolicy;->gesture(FI)D
    move-result-wide v4
    const-wide/16 v0, 0x0
    cmpg-double v6, v2, v0
    if-nez v6, :xy_send
    cmpg-double v6, v4, v0
    if-eqz v6, :xy_done
    :xy_send
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "{\"op\":\"scroll\",\"amount\":"
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    const-string v1, ",\"horizontal\":"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    const-string v1, "}"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0x1
    invoke-direct {p0, v0, v1}, Lcom/kannova/app/AirControl;->send(Ljava/lang/String;Z)Z
    :xy_done
    return-void
.end method

# Voice-only authenticated return path. Ordinary remote commands still use send().
.method voiceActivity()Lcom/kannova/app/MainActivity;
    .registers 2
    iget-object v0,p0,Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    return-object v0
.end method

.method voiceReady()Z
    .registers 2
    iget-boolean v0,p0,Lcom/kannova/app/AirControl;->connected:Z
    if-eqz v0,:no
    iget-boolean v0,p0,Lcom/kannova/app/AirControl;->paused:Z
    if-nez v0,:no
    iget-object v0,p0,Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;
    if-eqz v0,:no
    const/4 v0,0x1
    return v0
    :no
    const/4 v0,0x0
    return v0
.end method

.method sendVoiceFrame(Ljava/lang/String;Z)Z
    .registers 4
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->voiceReady()Z
    move-result v0
    if-eqz v0,:no
    iget-object v0,p0,Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;
    if-eqz v0,:no
    invoke-virtual {v0,p1,p2}, Lcom/kannova/app/AirLink;->send(Ljava/lang/String;Z)Z
    move-result v0
    return v0
    :no
    const/4 v0,0x0
    return v0
.end method

.method sendBoundary415(Ljava/lang/String;)V
    .registers 3
    const-string v0, "top"
    invoke-virtual {v0,p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :end415
    const-string v0, "{\"op\":\"top\",\"page\":true}"
    goto :send415
    :end415
    const-string v0, "{\"op\":\"bottom\",\"page\":true}"
    :send415
    invoke-direct {p0,v0}, Lcom/kannova/app/AirControl;->send(Ljava/lang/String;)Z
    return-void
.end method

.method private canControl419()Z
    .locals 1
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->tv:Z
    if-nez v0, :deny
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->privateSession:Z
    if-nez v0, :deny
    invoke-static {}, Lcom/kannova/app/updates/Updates;->blocking()Z
    move-result v0
    if-nez v0, :deny
    const/4 v0, 0x1
    return v0
    :deny
    const/4 v0, 0x0
    return v0
.end method
