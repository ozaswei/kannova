.class public final Lcom/kannova/app/AirRemoteService;
.super Landroid/app/Service;
.source "AirRemoteService.java"


# static fields
.field static final CHANNEL:Ljava/lang/String; = "air_remote_connection"

.field private static final DISCONNECT:Ljava/lang/String; = "com.kannova.app.DISCONNECT_REMOTE"

.field static final ID:I = 0xf3f

.field private static epoch:I

.field private static owner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/kannova/app/AirControl;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private notified:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 20
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/kannova/app/AirRemoteService;->owner:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method static active(Lcom/kannova/app/AirControl;)Z
    .registers 2

    .line 24
    if-eqz p0, :cond_1a

    sget-object v0, Lcom/kannova/app/AirRemoteService;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne p0, v0, :cond_1a

    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->connected:Z

    if-eqz v0, :cond_1a

    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z

    if-nez v0, :cond_1a

    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->hid()Z

    move-result p0

    if-nez p0, :cond_1a

    const/4 p0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    :goto_1b
    return p0
.end method

.method static begin(Landroid/content/Context;Lcom/kannova/app/AirControl;)V
    .registers 3

    .line 27
    if-eqz p1, :cond_47

    iget-boolean v0, p1, Lcom/kannova/app/AirControl;->connected:Z

    if-eqz v0, :cond_47

    iget-boolean v0, p1, Lcom/kannova/app/AirControl;->receiver:Z

    if-nez v0, :cond_47

    invoke-virtual {p1}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v0

    if-nez v0, :cond_47

    invoke-static {p1}, Lcom/kannova/app/AirRemoteService;->active(Lcom/kannova/app/AirControl;)Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_47

    .line 28
    :cond_17
    sget-object v0, Lcom/kannova/app/AirRemoteService;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/kannova/app/AirControl;

    .line 29
    if-eqz v0, :cond_24

    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->close()V

    .line 30
    :cond_24
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/kannova/app/AirRemoteService;->owner:Ljava/lang/ref/WeakReference;

    .line 31
    sget p1, Lcom/kannova/app/AirRemoteService;->epoch:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lcom/kannova/app/AirRemoteService;->epoch:I

    .line 33
    :try_start_31
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/kannova/app/AirRemoteService;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object p1

    if-nez p1, :cond_41

    .line 34
    invoke-static {p0}, Lcom/kannova/app/AirRemoteService;->unavailable(Landroid/content/Context;)V
    :try_end_41
    .catch Ljava/lang/RuntimeException; {:try_start_31 .. :try_end_41} :catch_42

    .line 38
    :cond_41
    goto :goto_46

    .line 36
    :catch_42
    move-exception p1

    .line 37
    invoke-static {p0}, Lcom/kannova/app/AirRemoteService;->unavailable(Landroid/content/Context;)V

    .line 39
    :goto_46
    return-void

    .line 27
    :cond_47
    :goto_47
    return-void
.end method

.method static finish(Landroid/content/Context;Lcom/kannova/app/AirControl;)V
    .registers 3

    .line 45
    if-eqz p1, :cond_1e

    sget-object v0, Lcom/kannova/app/AirRemoteService;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq p1, v0, :cond_b

    goto :goto_1e

    .line 46
    :cond_b
    sget-object p1, Lcom/kannova/app/AirRemoteService;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->clear()V

    .line 47
    :try_start_10
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/kannova/app/AirRemoteService;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_1a
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_1a} :catch_1b

    goto :goto_1c

    .line 48
    :catch_1b
    move-exception p0

    :goto_1c
    nop

    .line 49
    return-void

    .line 45
    :cond_1e
    :goto_1e
    return-void
.end method

.method private notification()Landroid/app/Notification;
    .registers 7

    .line 52
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirRemoteService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 53
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "Air Remote connection"

    const/4 v3, 0x2

    const-string v4, "air_remote_connection"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 54
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 55
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 56
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/kannova/app/AirRemoteService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 57
    const-string v1, "com.kannova.app.DISCONNECT_REMOTE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "session"

    sget v3, Lcom/kannova/app/AirRemoteService;->epoch:I

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    .line 58
    sget v1, Lcom/kannova/app/AirRemoteService;->epoch:I

    const/high16 v3, 0x14000000

    invoke-static {p0, v1, v0, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 60
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lcom/kannova/app/MainActivity;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 61
    const/high16 v3, 0x30020000

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v1

    .line 62
    const/16 v3, 0xf3f

    const/high16 v5, 0xc000000

    invoke-static {p0, v3, v1, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 63
    new-instance v3, Landroid/app/Notification$Builder;

    invoke-direct {v3, p0, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 64
    const-string v4, "Kannova Air Remote connected"

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 65
    const-string v4, "Motion pauses when you leave Kannova."

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 66
    const v4, 0x1080052

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 67
    invoke-virtual {v3, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v3, "service"

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 68
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 69
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v1

    new-instance v2, Landroid/app/Notification$Action$Builder;

    const v4, 0x1080038

    const-string v5, "Disconnect"

    invoke-direct {v2, v4, v5, v0}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 71
    invoke-virtual {v2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v0

    .line 70
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 72
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_99

    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setForegroundServiceBehavior(I)Landroid/app/Notification$Builder;

    .line 73
    :cond_99
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method

.method private static unavailable(Landroid/content/Context;)V
    .registers 3

    .line 41
    sget-object v0, Lcom/kannova/app/AirRemoteService;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    .line 42
    const-string v0, "Keep Kannova open. Background connection unavailable."

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 43
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    .line 105
    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .registers 3

    .line 101
    iget v0, p0, Lcom/kannova/app/AirRemoteService;->notified:I

    sget v1, Lcom/kannova/app/AirRemoteService;->epoch:I

    if-ne v0, v1, :cond_b

    sget-object v0, Lcom/kannova/app/AirRemoteService;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    .line 102
    :cond_b
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirRemoteService;->stopForeground(I)V

    .line 103
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 104
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 7

    .line 77
    sget-object p2, Lcom/kannova/app/AirRemoteService;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/kannova/app/AirControl;

    .line 78
    invoke-static {p2}, Lcom/kannova/app/AirRemoteService;->active(Lcom/kannova/app/AirControl;)Z

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_13

    .line 79
    invoke-virtual {p0, p3}, Lcom/kannova/app/AirRemoteService;->stopSelfResult(I)Z

    .line 80
    return v1

    .line 82
    :cond_13
    if-eqz p1, :cond_33

    const-string v0, "com.kannova.app.DISCONNECT_REMOTE"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 83
    const-string v0, "session"

    const/4 v2, -0x1

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    sget v0, Lcom/kannova/app/AirRemoteService;->epoch:I

    if-ne p1, v0, :cond_32

    .line 84
    invoke-virtual {p2}, Lcom/kannova/app/AirControl;->close()V

    .line 85
    invoke-virtual {p0, p3}, Lcom/kannova/app/AirRemoteService;->stopSelfResult(I)Z

    .line 87
    :cond_32
    return v1

    .line 90
    :cond_33
    :try_start_33
    invoke-direct {p0}, Lcom/kannova/app/AirRemoteService;->notification()Landroid/app/Notification;

    move-result-object p1

    .line 91
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    const/16 v2, 0xf3f

    if-lt p2, v0, :cond_45

    const/16 p2, 0x10

    invoke-virtual {p0, v2, p1, p2}, Lcom/kannova/app/AirRemoteService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_48

    .line 92
    :cond_45
    invoke-virtual {p0, v2, p1}, Lcom/kannova/app/AirRemoteService;->startForeground(ILandroid/app/Notification;)V

    .line 93
    :goto_48
    sget p1, Lcom/kannova/app/AirRemoteService;->epoch:I

    iput p1, p0, Lcom/kannova/app/AirRemoteService;->notified:I
    :try_end_4c
    .catch Ljava/lang/RuntimeException; {:try_start_33 .. :try_end_4c} :catch_4d

    .line 97
    goto :goto_54

    .line 94
    :catch_4d
    move-exception p1

    .line 95
    invoke-static {p0}, Lcom/kannova/app/AirRemoteService;->unavailable(Landroid/content/Context;)V

    .line 96
    invoke-virtual {p0, p3}, Lcom/kannova/app/AirRemoteService;->stopSelfResult(I)Z

    .line 98
    :goto_54
    return v1
.end method
