.class final Lcom/kannova/app/AirHid;
.super Ljava/lang/Object;
.source "AirHid.java"

# interfaces
.implements Landroid/bluetooth/BluetoothProfile$ServiceListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/AirHid$Callbacks;
    }
.end annotation


# instance fields
.field private final a:Lcom/kannova/app/MainActivity;

.field private adapter:Landroid/bluetooth/BluetoothAdapter;

.field private closed:Z

.field private connected:Z

.field private dialog:Landroid/app/AlertDialog;

.field private host:Landroid/bluetooth/BluetoothDevice;

.field private final main:Landroid/os/Handler;

.field private profile:Landroid/bluetooth/BluetoothHidDevice;

.field private final reports:Lcom/kannova/app/AirHidReport;

.field private requested:Z

.field private final sender:Ljava/util/concurrent/ThreadPoolExecutor;

.field private final timeout:Ljava/lang/Runnable;


# direct methods
.method public static synthetic $r8$lambda$HrFOv78oSuUW2SYoQWC601E1QB4(Lcom/kannova/app/AirHid;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/kannova/app/AirHid;->command(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/kannova/app/MainActivity;)V
    .registers 11

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/kannova/app/AirHid;->main:Landroid/os/Handler;

    .line 17
    new-instance v0, Lcom/kannova/app/AirHidReport;

    invoke-direct {v0}, Lcom/kannova/app/AirHidReport;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/AirHid;->reports:Lcom/kannova/app/AirHidReport;

    .line 18
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v0, 0x10

    invoke-direct {v7, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda5;

    invoke-direct {v8}, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda5;-><init>()V

    const/4 v2, 0x1

    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v1, p0, Lcom/kannova/app/AirHid;->sender:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 24
    new-instance v0, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/AirHid;)V

    iput-object v0, p0, Lcom/kannova/app/AirHid;->timeout:Ljava/lang/Runnable;

    .line 27
    iput-object p1, p0, Lcom/kannova/app/AirHid;->a:Lcom/kannova/app/MainActivity;

    return-void
.end method

.method static synthetic access$100(Lcom/kannova/app/AirHid;)Z
    .registers 1

    .line 14
    iget-boolean p0, p0, Lcom/kannova/app/AirHid;->closed:Z

    return p0
.end method

.method static synthetic access$200(Lcom/kannova/app/AirHid;Ljava/lang/String;)V
    .registers 2

    .line 14
    invoke-direct {p0, p1}, Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothHidDevice;
    .registers 1

    .line 14
    iget-object p0, p0, Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;

    return-object p0
.end method

.method static synthetic access$400(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothDevice;
    .registers 1

    .line 14
    iget-object p0, p0, Lcom/kannova/app/AirHid;->host:Landroid/bluetooth/BluetoothDevice;

    return-object p0
.end method

.method static synthetic access$500(Lcom/kannova/app/AirHid;)V
    .registers 1

    .line 14
    invoke-direct {p0}, Lcom/kannova/app/AirHid;->ready()V

    return-void
.end method

.method static synthetic access$600(Lcom/kannova/app/AirHid;)Lcom/kannova/app/AirHidReport;
    .registers 1

    .line 14
    iget-object p0, p0, Lcom/kannova/app/AirHid;->reports:Lcom/kannova/app/AirHidReport;

    return-object p0
.end method

.method private begin(Landroid/bluetooth/BluetoothDevice;)V
    .registers 5

    .line 58
    iget-boolean v0, p0, Lcom/kannova/app/AirHid;->closed:Z

    if-eqz v0, :cond_5

    goto :goto_4e

    .line 59
    :cond_5
    iput-object p1, p0, Lcom/kannova/app/AirHid;->host:Landroid/bluetooth/BluetoothDevice;

    .line 61
    :try_start_7
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/kannova/app/AirHid;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "Connecting Bluetooth mouse"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "Keep Kannova open. Bluetooth keyboards or mice paired to this phone may pause."

    .line 62
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "Cancel"

    new-instance v1, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda11;-><init>(Lcom/kannova/app/AirHid;)V

    .line 63
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda12;-><init>(Lcom/kannova/app/AirHid;)V

    .line 64
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/kannova/app/AirHid;->dialog:Landroid/app/AlertDialog;

    .line 65
    iget-object p1, p0, Lcom/kannova/app/AirHid;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/kannova/app/AirHid;->timeout:Ljava/lang/Runnable;

    const-wide/16 v1, 0x3a98

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 66
    iget-object p1, p0, Lcom/kannova/app/AirHid;->adapter:Landroid/bluetooth/BluetoothAdapter;

    iget-object v0, p0, Lcom/kannova/app/AirHid;->a:Lcom/kannova/app/MainActivity;

    const/16 v1, 0x13

    invoke-virtual {p1, v0, p0, v1}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z

    move-result p1

    if-nez p1, :cond_4e

    .line 67
    const-string p1, "This phone does not offer Bluetooth mouse mode."

    invoke-direct {p0, p1}, Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V
    :try_end_4e
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_4e} :catch_4f

    :cond_4e
    :goto_4e
    return-void

    .line 68
    :catch_4f
    const-string p1, "Bluetooth access unavailable."

    invoke-direct {p0, p1}, Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V

    return-void
.end method

.method private command(Ljava/lang/String;)V
    .registers 8

    .line 138
    iget-boolean v0, p0, Lcom/kannova/app/AirHid;->closed:Z

    if-nez v0, :cond_e8

    iget-boolean v0, p0, Lcom/kannova/app/AirHid;->connected:Z

    if-eqz v0, :cond_e8

    if-eqz p1, :cond_e8

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x200

    if-le v0, v1, :cond_14

    goto/16 :goto_e8

    .line 140
    :cond_14
    :try_start_14
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 141
    const-string p1, "op"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    sparse-switch v1, :sswitch_data_ea

    goto :goto_7a

    :sswitch_2a
    const-string v1, "click"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7a

    move p1, v2

    goto :goto_7b

    :sswitch_34
    const-string v1, "move"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7a

    move p1, v4

    goto :goto_7b

    :sswitch_3e
    const-string v1, "hide"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7a

    const/4 p1, 0x6

    goto :goto_7b

    :sswitch_48
    const-string v1, "down"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7a

    const/4 p1, 0x4

    goto :goto_7b

    :sswitch_52
    const-string v1, "up"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7a

    const/4 p1, 0x5

    goto :goto_7b

    :sswitch_5c
    const-string v1, "scroll"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7a

    move p1, v3

    goto :goto_7b

    :sswitch_66
    const-string v1, "center"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7a

    const/4 p1, 0x7

    goto :goto_7b

    :sswitch_70
    const-string v1, "rightclick"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7a

    const/4 p1, 0x3

    goto :goto_7b

    :cond_7a
    :goto_7a
    const/4 p1, -0x1

    :goto_7b
    packed-switch p1, :pswitch_data_10c

    goto :goto_e8

    .line 148
    :pswitch_7f
    iget-object p1, p0, Lcom/kannova/app/AirHid;->reports:Lcom/kannova/app/AirHidReport;

    invoke-virtual {p1}, Lcom/kannova/app/AirHidReport;->reset()[B

    move-result-object p1

    invoke-direct {p0, p1, v4}, Lcom/kannova/app/AirHid;->send([BZ)V

    return-void

    .line 147
    :pswitch_89
    iget-object p1, p0, Lcom/kannova/app/AirHid;->reports:Lcom/kannova/app/AirHidReport;

    invoke-virtual {p1, v4}, Lcom/kannova/app/AirHidReport;->press(I)[B

    move-result-object p1

    invoke-direct {p0, p1, v4}, Lcom/kannova/app/AirHid;->send([BZ)V

    return-void

    .line 146
    :pswitch_93
    iget-object p1, p0, Lcom/kannova/app/AirHid;->reports:Lcom/kannova/app/AirHidReport;

    invoke-virtual {p1, v3}, Lcom/kannova/app/AirHidReport;->press(I)[B

    move-result-object p1

    invoke-direct {p0, p1, v4}, Lcom/kannova/app/AirHid;->send([BZ)V

    return-void

    .line 145
    :pswitch_9d
    iget-object p1, p0, Lcom/kannova/app/AirHid;->reports:Lcom/kannova/app/AirHidReport;

    invoke-virtual {p1, v2}, Lcom/kannova/app/AirHidReport;->press(I)[B

    move-result-object p1

    invoke-direct {p0, p1, v4}, Lcom/kannova/app/AirHid;->send([BZ)V

    iget-object p1, p0, Lcom/kannova/app/AirHid;->reports:Lcom/kannova/app/AirHidReport;

    invoke-virtual {p1, v4}, Lcom/kannova/app/AirHidReport;->press(I)[B

    move-result-object p1

    invoke-direct {p0, p1, v4}, Lcom/kannova/app/AirHid;->send([BZ)V

    return-void

    .line 144
    :pswitch_b0
    iget-object p1, p0, Lcom/kannova/app/AirHid;->reports:Lcom/kannova/app/AirHidReport;

    invoke-virtual {p1, v3}, Lcom/kannova/app/AirHidReport;->press(I)[B

    move-result-object p1

    invoke-direct {p0, p1, v4}, Lcom/kannova/app/AirHid;->send([BZ)V

    iget-object p1, p0, Lcom/kannova/app/AirHid;->reports:Lcom/kannova/app/AirHidReport;

    invoke-virtual {p1, v4}, Lcom/kannova/app/AirHidReport;->press(I)[B

    move-result-object p1

    invoke-direct {p0, p1, v4}, Lcom/kannova/app/AirHid;->send([BZ)V

    return-void

    .line 143
    :pswitch_c3
    iget-object p1, p0, Lcom/kannova/app/AirHid;->reports:Lcom/kannova/app/AirHidReport;

    const-string v1, "amount"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/kannova/app/AirHidReport;->scroll(D)[B

    move-result-object p1

    invoke-direct {p0, p1, v3}, Lcom/kannova/app/AirHid;->send([BZ)V

    return-void

    .line 142
    :pswitch_d3
    iget-object p1, p0, Lcom/kannova/app/AirHid;->reports:Lcom/kannova/app/AirHidReport;

    const-string v1, "x"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    const-string v4, "y"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-virtual {p1, v1, v2, v4, v5}, Lcom/kannova/app/AirHidReport;->move(DD)[B

    move-result-object p1

    invoke-direct {p0, p1, v3}, Lcom/kannova/app/AirHid;->send([BZ)V
    :try_end_e8
    .catch Lorg/json/JSONException; {:try_start_14 .. :try_end_e8} :catch_e8

    :catch_e8
    :cond_e8
    :goto_e8
    return-void

    nop

    :sswitch_data_ea
    .sparse-switch
        -0x52810b14 -> :sswitch_70
        -0x514d33ab -> :sswitch_66
        -0x361a1933 -> :sswitch_5c
        0xe9b -> :sswitch_52
        0x2f24a2 -> :sswitch_48
        0x30dd42 -> :sswitch_3e
        0x333bd1 -> :sswitch_34
        0x5a5c588 -> :sswitch_2a
    .end sparse-switch

    :pswitch_data_10c
    .packed-switch 0x0
        :pswitch_d3
        :pswitch_c3
        :pswitch_b0
        :pswitch_9d
        :pswitch_93
        :pswitch_89
        :pswitch_7f
        :pswitch_7f
    .end packed-switch
.end method

.method private fail(Ljava/lang/String;)V
    .registers 3

    .line 163
    iget-boolean v0, p0, Lcom/kannova/app/AirHid;->closed:Z

    if-eqz v0, :cond_5

    return-void

    .line 164
    :cond_5
    iget-object v0, p0, Lcom/kannova/app/AirHid;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/kannova/app/AirHid;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/kannova/app/AirHid;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 165
    :cond_1a
    invoke-virtual {p0}, Lcom/kannova/app/AirHid;->close()V

    return-void
.end method

.method static synthetic lambda$new$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 19
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "Kannova-HID"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v0
.end method

.method private ready()V
    .registers 4

    .line 131
    iget-boolean v0, p0, Lcom/kannova/app/AirHid;->closed:Z

    if-nez v0, :cond_2d

    iget-boolean v0, p0, Lcom/kannova/app/AirHid;->connected:Z

    if-eqz v0, :cond_9

    goto :goto_2d

    .line 132
    :cond_9
    iget-object v0, p0, Lcom/kannova/app/AirHid;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/AirHid;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 133
    iget-object v0, p0, Lcom/kannova/app/AirHid;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_17
    const/4 v0, 0x1

    .line 134
    iput-boolean v0, p0, Lcom/kannova/app/AirHid;->connected:Z

    .line 135
    iget-object v0, p0, Lcom/kannova/app/AirHid;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->airControl()Lcom/kannova/app/AirControl;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/AirHid;)V

    new-instance v2, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/AirHid;)V

    invoke-virtual {v0, v1, v2}, Lcom/kannova/app/AirControl;->openBluetooth(Ljava/util/function/Consumer;Ljava/lang/Runnable;)V

    :cond_2d
    :goto_2d
    return-void
.end method

.method private releaseProxy(ILandroid/bluetooth/BluetoothProfile;)V
    .registers 4

    .line 168
    :try_start_0
    iget-object v0, p0, Lcom/kannova/app/AirHid;->adapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0, p1, p2}, Landroid/bluetooth/BluetoothAdapter;->closeProfileProxy(ILandroid/bluetooth/BluetoothProfile;)V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_5} :catch_5

    :catch_5
    return-void
.end method

.method private send([BZ)V
    .registers 4

    .line 153
    iget-boolean v0, p0, Lcom/kannova/app/AirHid;->closed:Z

    if-nez v0, :cond_26

    if-eqz p1, :cond_26

    if-eqz p2, :cond_16

    iget-object p2, p0, Lcom/kannova/app/AirHid;->sender:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {p2}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/BlockingQueue;->size()I

    move-result p2

    const/4 v0, 0x2

    if-lt p2, v0, :cond_16

    goto :goto_26

    .line 155
    :cond_16
    :try_start_16
    iget-object p2, p0, Lcom/kannova/app/AirHid;->sender:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v0, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda10;-><init>(Lcom/kannova/app/AirHid;[B)V

    invoke-virtual {p2, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_20
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_16 .. :try_end_20} :catch_21

    return-void

    .line 159
    :catch_21
    const-string p1, "Bluetooth connection too slow."

    invoke-direct {p0, p1}, Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V

    :cond_26
    :goto_26
    return-void
.end method


# virtual methods
.method close()V
    .registers 4

    .line 171
    iget-boolean v0, p0, Lcom/kannova/app/AirHid;->closed:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 172
    iput-boolean v0, p0, Lcom/kannova/app/AirHid;->closed:Z

    .line 173
    iget-object v0, p0, Lcom/kannova/app/AirHid;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 174
    iget-object v0, p0, Lcom/kannova/app/AirHid;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/kannova/app/AirHid;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 175
    :cond_1d
    iput-object v1, p0, Lcom/kannova/app/AirHid;->dialog:Landroid/app/AlertDialog;

    .line 176
    iget-boolean v0, p0, Lcom/kannova/app/AirHid;->connected:Z

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/kannova/app/AirHid;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->airControl()Lcom/kannova/app/AirControl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/kannova/app/AirHid;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->airControl()Lcom/kannova/app/AirControl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->close()V

    .line 177
    :cond_38
    iget-object v0, p0, Lcom/kannova/app/AirHid;->sender:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->clear()V

    .line 178
    iget-object v0, p0, Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;

    if-eqz v0, :cond_55

    .line 179
    iget-object v0, p0, Lcom/kannova/app/AirHid;->reports:Lcom/kannova/app/AirHidReport;

    invoke-virtual {v0}, Lcom/kannova/app/AirHidReport;->reset()[B

    move-result-object v0

    .line 180
    iget-object v1, p0, Lcom/kannova/app/AirHid;->sender:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v2, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/AirHid;[B)V

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 189
    :cond_55
    iget-object v0, p0, Lcom/kannova/app/AirHid;->sender:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    return-void
.end method

.method synthetic lambda$begin$5$com-kannova-app-AirHid(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 63
    invoke-virtual {p0}, Lcom/kannova/app/AirHid;->close()V

    return-void
.end method

.method synthetic lambda$begin$6$com-kannova-app-AirHid(Landroid/content/DialogInterface;)V
    .registers 2

    .line 64
    invoke-virtual {p0}, Lcom/kannova/app/AirHid;->close()V

    return-void
.end method

.method synthetic lambda$close$9$com-kannova-app-AirHid([B)V
    .registers 5

    .line 181
    iget-boolean v0, p0, Lcom/kannova/app/AirHid;->connected:Z

    if-eqz v0, :cond_c

    :try_start_4
    iget-object v0, p0, Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;

    iget-object v1, p0, Lcom/kannova/app/AirHid;->host:Landroid/bluetooth/BluetoothDevice;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1}, Landroid/bluetooth/BluetoothHidDevice;->sendReport(Landroid/bluetooth/BluetoothDevice;I[B)Z
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_c} :catch_c

    .line 182
    :catch_c
    :cond_c
    iget-boolean p1, p0, Lcom/kannova/app/AirHid;->requested:Z

    if-eqz p1, :cond_1c

    .line 183
    :try_start_10
    iget-object p1, p0, Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;

    iget-object v0, p0, Lcom/kannova/app/AirHid;->host:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {p1, v0}, Landroid/bluetooth/BluetoothHidDevice;->disconnect(Landroid/bluetooth/BluetoothDevice;)Z
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_17} :catch_17

    .line 184
    :catch_17
    :try_start_17
    iget-object p1, p0, Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothHidDevice;->unregisterApp()Z
    :try_end_1c
    .catch Ljava/lang/RuntimeException; {:try_start_17 .. :try_end_1c} :catch_1c

    :catch_1c
    :cond_1c
    const/16 p1, 0x13

    .line 186
    iget-object v0, p0, Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;

    invoke-direct {p0, p1, v0}, Lcom/kannova/app/AirHid;->releaseProxy(ILandroid/bluetooth/BluetoothProfile;)V

    return-void
.end method

.method synthetic lambda$new$1$com-kannova-app-AirHid()V
    .registers 2

    .line 24
    const-string v0, "Could not connect. Check Bluetooth mouse support on both devices."

    invoke-direct {p0, v0}, Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$send$7$com-kannova-app-AirHid()V
    .registers 2

    .line 157
    const-string v0, "Bluetooth mouse connection lost."

    invoke-direct {p0, v0}, Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$send$8$com-kannova-app-AirHid([B)V
    .registers 5

    .line 156
    :try_start_0
    iget-object v0, p0, Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;

    iget-object v1, p0, Lcom/kannova/app/AirHid;->host:Landroid/bluetooth/BluetoothDevice;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1}, Landroid/bluetooth/BluetoothHidDevice;->sendReport(Landroid/bluetooth/BluetoothDevice;I[B)Z

    move-result p1
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_9} :catch_c

    if-eqz p1, :cond_c

    return-void

    .line 157
    :catch_c
    :cond_c
    iget-object p1, p0, Lcom/kannova/app/AirHid;->main:Landroid/os/Handler;

    new-instance v0, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/AirHid;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$start$2$com-kannova-app-AirHid(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 51
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    invoke-direct {p0, p1}, Lcom/kannova/app/AirHid;->begin(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method synthetic lambda$start$3$com-kannova-app-AirHid(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 52
    invoke-virtual {p0}, Lcom/kannova/app/AirHid;->close()V

    return-void
.end method

.method synthetic lambda$start$4$com-kannova-app-AirHid(Landroid/content/DialogInterface;)V
    .registers 2

    .line 53
    invoke-virtual {p0}, Lcom/kannova/app/AirHid;->close()V

    return-void
.end method

.method public onServiceConnected(ILandroid/bluetooth/BluetoothProfile;)V
    .registers 9

    .line 72
    iget-boolean v0, p0, Lcom/kannova/app/AirHid;->closed:Z

    if-nez v0, :cond_49

    const/16 v0, 0x13

    if-ne p1, v0, :cond_49

    iget-object v0, p0, Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;

    if-eqz v0, :cond_d

    goto :goto_49

    .line 76
    :cond_d
    check-cast p2, Landroid/bluetooth/BluetoothHidDevice;

    iput-object p2, p0, Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;

    .line 78
    :try_start_11
    new-instance v0, Landroid/bluetooth/BluetoothHidDeviceAppSdpSettings;

    const-string v1, "Kannova Mouse"

    const-string v2, "Foreground pointer"

    const-string v3, "Kannova"

    sget-object v5, Lcom/kannova/app/AirHidReport;->DESCRIPTOR:[B

    const/16 v4, -0x80

    invoke-direct/range {v0 .. v5}, Landroid/bluetooth/BluetoothHidDeviceAppSdpSettings;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;B[B)V

    move-object v1, v0

    .line 81
    iget-object v0, p0, Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;

    iget-object p1, p0, Lcom/kannova/app/AirHid;->main:Landroid/os/Handler;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda4;

    invoke-direct {v4, p1}, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda4;-><init>(Landroid/os/Handler;)V

    new-instance v5, Lcom/kannova/app/AirHid$Callbacks;

    const/4 p1, 0x0

    invoke-direct {v5, p0, p1}, Lcom/kannova/app/AirHid$Callbacks;-><init>(Lcom/kannova/app/AirHid;Lcom/kannova/app/AirHid$1;)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/bluetooth/BluetoothHidDevice;->registerApp(Landroid/bluetooth/BluetoothHidDeviceAppSdpSettings;Landroid/bluetooth/BluetoothHidDeviceAppQosSettings;Landroid/bluetooth/BluetoothHidDeviceAppQosSettings;Ljava/util/concurrent/Executor;Landroid/bluetooth/BluetoothHidDevice$Callback;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/kannova/app/AirHid;->requested:Z

    if-nez p1, :cond_50

    .line 82
    const-string p1, "Bluetooth mouse mode is unavailable or busy."

    invoke-direct {p0, p1}, Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V
    :try_end_42
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_42} :catch_43

    return-void

    .line 83
    :catch_43
    const-string p1, "Bluetooth mouse mode unavailable."

    invoke-direct {p0, p1}, Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V

    return-void

    .line 73
    :cond_49
    :goto_49
    iget-object v0, p0, Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;

    if-eq p2, v0, :cond_50

    invoke-direct {p0, p1, p2}, Lcom/kannova/app/AirHid;->releaseProxy(ILandroid/bluetooth/BluetoothProfile;)V

    :cond_50
    return-void
.end method

.method public onServiceDisconnected(I)V
    .registers 3

    const/16 v0, 0x13

    if-ne p1, v0, :cond_9

    .line 86
    const-string p1, "Bluetooth mouse service disconnected."

    invoke-direct {p0, p1}, Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method start()V
    .registers 11

    .line 30
    iget-boolean v0, p0, Lcom/kannova/app/AirHid;->closed:Z

    if-nez v0, :cond_d3

    iget-object v0, p0, Lcom/kannova/app/AirHid;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_d3

    iget-object v0, p0, Lcom/kannova/app/AirHid;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_16

    goto/16 :goto_d3

    .line 32
    :cond_16
    :try_start_16
    iget-object v0, p0, Lcom/kannova/app/AirHid;->a:Lcom/kannova/app/MainActivity;

    const-class v1, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothManager;

    if-nez v0, :cond_24

    const/4 v0, 0x0

    goto :goto_28

    .line 33
    :cond_24
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    :goto_28
    iput-object v0, p0, Lcom/kannova/app/AirHid;->adapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_c8

    .line 34
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_34

    goto/16 :goto_c8

    .line 38
    :cond_34
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/kannova/app/AirHid;->adapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 39
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4b

    .line 40
    const-string v0, "Pair your computer in Android Bluetooth settings first."

    invoke-direct {p0, v0}, Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V

    return-void

    .line 43
    :cond_4b
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    move v4, v3

    :goto_53
    if-ge v4, v1, :cond_97

    .line 45
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/bluetooth/BluetoothDevice;

    .line 46
    invoke-virtual {v5}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v5

    .line 47
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v6, :cond_6d

    const-string v6, "Paired device"

    goto :goto_75

    :cond_6d
    const-string v8, "[\\p{Cntrl}\\p{Cf}]"

    const-string v9, ""

    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_75
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "  \u00b7  "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x5

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_53

    .line 50
    :cond_97
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/kannova/app/AirHid;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v1, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "Choose a paired computer"

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, v0}, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda7;-><init>(Lcom/kannova/app/AirHid;Ljava/util/List;)V

    .line 51
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    new-instance v2, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0}, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda8;-><init>(Lcom/kannova/app/AirHid;)V

    .line 52
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda9;-><init>(Lcom/kannova/app/AirHid;)V

    .line 53
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/kannova/app/AirHid;->dialog:Landroid/app/AlertDialog;

    return-void

    .line 35
    :cond_c8
    :goto_c8
    const-string v0, "Bluetooth unavailable. Enable Bluetooth and pair your computer first."

    invoke-direct {p0, v0}, Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V
    :try_end_cd
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_cd} :catch_ce

    return-void

    .line 54
    :catch_ce
    const-string v0, "Bluetooth access unavailable."

    invoke-direct {p0, v0}, Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V

    :cond_d3
    :goto_d3
    return-void
.end method
