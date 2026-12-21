.class final Lcom/kannova/app/VoiceMicProbe399;
.super Ljava/lang/Object;
.source "VoiceMicProbe399.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/VoiceMicProbe399$Result;
    }
.end annotation


# static fields
.field private static active:Lcom/kannova/app/VoiceMicProbe399;


# instance fields
.field private final activity:Lcom/kannova/app/MainActivity;

.field private final cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final owner:Lcom/kannova/app/VoiceControl399;

.field private final result:Lcom/kannova/app/VoiceMicProbe399$Result;

.field private final ui:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$Pv8jtWJxxQ4NkHOcPR0oYIjgqmk(Lcom/kannova/app/VoiceMicProbe399;)V
    .registers 1

    invoke-direct {p0}, Lcom/kannova/app/VoiceMicProbe399;->run()V

    return-void
.end method

.method private constructor <init>(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/MainActivity;Lcom/kannova/app/VoiceMicProbe399$Result;)V
    .registers 6

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/kannova/app/VoiceMicProbe399;->ui:Landroid/os/Handler;

    .line 21
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/VoiceMicProbe399;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 23
    iput-object p1, p0, Lcom/kannova/app/VoiceMicProbe399;->owner:Lcom/kannova/app/VoiceControl399;

    iput-object p2, p0, Lcom/kannova/app/VoiceMicProbe399;->activity:Lcom/kannova/app/MainActivity;

    iput-object p3, p0, Lcom/kannova/app/VoiceMicProbe399;->result:Lcom/kannova/app/VoiceMicProbe399$Result;

    .line 24
    return-void
.end method

.method static busy()Z
    .registers 1

    .line 25
    sget-object v0, Lcom/kannova/app/VoiceMicProbe399;->active:Lcom/kannova/app/VoiceMicProbe399;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method static cancel(Lcom/kannova/app/VoiceControl399;)V
    .registers 2

    .line 38
    sget-object v0, Lcom/kannova/app/VoiceMicProbe399;->active:Lcom/kannova/app/VoiceMicProbe399;

    if-eqz v0, :cond_12

    sget-object v0, Lcom/kannova/app/VoiceMicProbe399;->active:Lcom/kannova/app/VoiceMicProbe399;

    iget-object v0, v0, Lcom/kannova/app/VoiceMicProbe399;->owner:Lcom/kannova/app/VoiceControl399;

    if-ne v0, p0, :cond_12

    sget-object p0, Lcom/kannova/app/VoiceMicProbe399;->active:Lcom/kannova/app/VoiceMicProbe399;

    iget-object p0, p0, Lcom/kannova/app/VoiceMicProbe399;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_12
    return-void
.end method

.method static idleHardware(Lcom/kannova/app/MainActivity;)Z
    .registers 3

    .line 27
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/media/AudioManager;

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    if-eqz p0, :cond_17

    invoke-virtual {p0}, Landroid/media/AudioManager;->getActiveRecordingConfigurations()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0
    :try_end_13
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_13} :catch_18

    if-eqz p0, :cond_17

    const/4 p0, 0x1

    return p0

    :cond_17
    return v0

    .line 28
    :catch_18
    move-exception p0

    return v0
.end method

.method private run()V
    .registers 18

    .line 40
    move-object/from16 v1, p0

    const/16 v0, 0x140

    new-array v2, v0, [S

    .line 41
    const-string v3, "Microphone test unavailable."

    .line 42
    new-instance v4, Lcom/kannova/app/VoiceProbeMeter399;

    invoke-direct {v4}, Lcom/kannova/app/VoiceProbeMeter399;-><init>()V

    .line 44
    const/4 v5, 0x1

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v8, 0x0

    :try_start_11
    iget-object v9, v1, Lcom/kannova/app/VoiceMicProbe399;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v9

    if-nez v9, :cond_a3

    .line 45
    const/16 v9, 0x10

    const/4 v10, 0x2

    const/16 v11, 0x3e80

    invoke-static {v11, v9, v10}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v9

    .line 46
    if-lez v9, :cond_a1

    const/high16 v10, 0x10000

    if-le v9, v10, :cond_2a

    goto/16 :goto_a1

    .line 48
    :cond_2a
    new-instance v10, Landroid/media/AudioRecord;

    const/16 v11, 0x1900

    invoke-static {v11, v9}, Ljava/lang/Math;->max(II)I

    move-result v16

    const/4 v12, 0x1

    const/16 v13, 0x3e80

    const/16 v14, 0x10

    const/4 v15, 0x2

    move-object v11, v10

    invoke-direct/range {v11 .. v16}, Landroid/media/AudioRecord;-><init>(IIIII)V
    :try_end_3c
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_3c} :catch_e8
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_3c} :catch_c4
    .catchall {:try_start_11 .. :try_end_3c} :catchall_c1

    .line 49
    :try_start_3c
    iget-object v8, v1, Lcom/kannova/app/VoiceMicProbe399;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v8

    if-nez v8, :cond_92

    invoke-virtual {v10}, Landroid/media/AudioRecord;->getState()I

    move-result v8

    if-ne v8, v5, :cond_92

    .line 50
    invoke-virtual {v10}, Landroid/media/AudioRecord;->startRecording()V

    .line 51
    invoke-virtual {v10}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v8

    if-ne v8, v6, :cond_8e

    .line 52
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    const-wide/16 v11, 0x708

    add-long/2addr v8, v11

    .line 53
    nop

    .line 54
    nop

    :goto_5c
    iget-object v11, v1, Lcom/kannova/app/VoiceMicProbe399;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v11}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v11

    if-nez v11, :cond_81

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    cmp-long v11, v11, v8

    if-ltz v11, :cond_6d

    goto :goto_81

    .line 55
    :cond_6d
    invoke-virtual {v10, v2, v7, v0, v5}, Landroid/media/AudioRecord;->read([SIII)I

    move-result v11

    .line 56
    if-gez v11, :cond_75

    move v0, v5

    goto :goto_82

    .line 57
    :cond_75
    invoke-virtual {v4, v2, v11}, Lcom/kannova/app/VoiceProbeMeter399;->add([SI)V

    .line 58
    invoke-static {v2, v7}, Ljava/util/Arrays;->fill([SS)V

    .line 59
    const-wide/16 v11, 0x14

    invoke-static {v11, v12}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_5c

    .line 61
    :cond_81
    :goto_81
    move v0, v7

    :goto_82
    if-eqz v0, :cond_87

    const-string v0, "Android microphone read failed."

    goto :goto_8b

    :cond_87
    invoke-virtual {v4}, Lcom/kannova/app/VoiceProbeMeter399;->report()Ljava/lang/String;

    move-result-object v0

    :goto_8b
    move-object v3, v0

    .line 62
    move-object v8, v10

    goto :goto_a3

    :cond_8e
    const-string v3, "Android did not start the microphone."

    .line 63
    move-object v8, v10

    goto :goto_a3

    :cond_92
    const-string v3, "Android microphone initialization did not complete."
    :try_end_94
    .catch Ljava/lang/InterruptedException; {:try_start_3c .. :try_end_94} :catch_9e
    .catch Ljava/lang/RuntimeException; {:try_start_3c .. :try_end_94} :catch_9b
    .catchall {:try_start_3c .. :try_end_94} :catchall_96

    .line 66
    move-object v8, v10

    goto :goto_a3

    .line 68
    :catchall_96
    move-exception v0

    move-object v4, v0

    move-object v8, v10

    goto/16 :goto_114

    .line 67
    :catch_9b
    move-exception v0

    move-object v8, v10

    goto :goto_c5

    .line 66
    :catch_9e
    move-exception v0

    move-object v8, v10

    goto :goto_e9

    .line 46
    :cond_a1
    :goto_a1
    :try_start_a1
    const-string v3, "No compatible microphone input format reported by Android."
    :try_end_a3
    .catch Ljava/lang/InterruptedException; {:try_start_a1 .. :try_end_a3} :catch_e8
    .catch Ljava/lang/RuntimeException; {:try_start_a1 .. :try_end_a3} :catch_c4
    .catchall {:try_start_a1 .. :try_end_a3} :catchall_c1

    .line 69
    :cond_a3
    :goto_a3
    invoke-static {v2, v7}, Ljava/util/Arrays;->fill([SS)V

    .line 70
    if-eqz v8, :cond_b8

    .line 71
    :try_start_a8
    invoke-virtual {v8}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v0

    if-ne v0, v6, :cond_b3

    invoke-virtual {v8}, Landroid/media/AudioRecord;->stop()V
    :try_end_b1
    .catch Ljava/lang/RuntimeException; {:try_start_a8 .. :try_end_b1} :catch_b2

    goto :goto_b3

    :catch_b2
    move-exception v0

    .line 72
    :cond_b3
    :goto_b3
    :try_start_b3
    invoke-virtual {v8}, Landroid/media/AudioRecord;->release()V
    :try_end_b6
    .catch Ljava/lang/RuntimeException; {:try_start_b3 .. :try_end_b6} :catch_b7

    goto :goto_b8

    :catch_b7
    move-exception v0

    .line 74
    :cond_b8
    :goto_b8
    nop

    .line 75
    iget-object v0, v1, Lcom/kannova/app/VoiceMicProbe399;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/kannova/app/VoiceMicProbe399$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, v3}, Lcom/kannova/app/VoiceMicProbe399$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/VoiceMicProbe399;Ljava/lang/String;)V

    goto :goto_e4

    .line 68
    :catchall_c1
    move-exception v0

    move-object v4, v0

    goto :goto_114

    .line 67
    :catch_c4
    move-exception v0

    :goto_c5
    :try_start_c5
    const-string v3, "Android microphone unavailable. Check permission and whether another app is recording."
    :try_end_c7
    .catchall {:try_start_c5 .. :try_end_c7} :catchall_c1

    .line 69
    invoke-static {v2, v7}, Ljava/util/Arrays;->fill([SS)V

    .line 70
    if-eqz v8, :cond_dc

    .line 71
    :try_start_cc
    invoke-virtual {v8}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v0

    if-ne v0, v6, :cond_d7

    invoke-virtual {v8}, Landroid/media/AudioRecord;->stop()V
    :try_end_d5
    .catch Ljava/lang/RuntimeException; {:try_start_cc .. :try_end_d5} :catch_d6

    goto :goto_d7

    :catch_d6
    move-exception v0

    .line 72
    :cond_d7
    :goto_d7
    :try_start_d7
    invoke-virtual {v8}, Landroid/media/AudioRecord;->release()V
    :try_end_da
    .catch Ljava/lang/RuntimeException; {:try_start_d7 .. :try_end_da} :catch_db

    goto :goto_dc

    :catch_db
    move-exception v0

    .line 74
    :cond_dc
    :goto_dc
    nop

    .line 75
    iget-object v0, v1, Lcom/kannova/app/VoiceMicProbe399;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/kannova/app/VoiceMicProbe399$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, v3}, Lcom/kannova/app/VoiceMicProbe399$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/VoiceMicProbe399;Ljava/lang/String;)V

    :goto_e4
    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_113

    .line 66
    :catch_e8
    move-exception v0

    :goto_e9
    :try_start_e9
    iget-object v0, v1, Lcom/kannova/app/VoiceMicProbe399;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_f5
    .catchall {:try_start_e9 .. :try_end_f5} :catchall_c1

    .line 69
    invoke-static {v2, v7}, Ljava/util/Arrays;->fill([SS)V

    .line 70
    if-eqz v8, :cond_10a

    .line 71
    :try_start_fa
    invoke-virtual {v8}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v0

    if-ne v0, v6, :cond_105

    invoke-virtual {v8}, Landroid/media/AudioRecord;->stop()V
    :try_end_103
    .catch Ljava/lang/RuntimeException; {:try_start_fa .. :try_end_103} :catch_104

    goto :goto_105

    :catch_104
    move-exception v0

    .line 72
    :cond_105
    :goto_105
    :try_start_105
    invoke-virtual {v8}, Landroid/media/AudioRecord;->release()V
    :try_end_108
    .catch Ljava/lang/RuntimeException; {:try_start_105 .. :try_end_108} :catch_109

    goto :goto_10a

    :catch_109
    move-exception v0

    .line 74
    :cond_10a
    :goto_10a
    nop

    .line 75
    iget-object v0, v1, Lcom/kannova/app/VoiceMicProbe399;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/kannova/app/VoiceMicProbe399$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, v3}, Lcom/kannova/app/VoiceMicProbe399$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/VoiceMicProbe399;Ljava/lang/String;)V

    goto :goto_e4

    .line 80
    :goto_113
    return-void

    .line 69
    :goto_114
    invoke-static {v2, v7}, Ljava/util/Arrays;->fill([SS)V

    .line 70
    if-eqz v8, :cond_129

    .line 71
    :try_start_119
    invoke-virtual {v8}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v0

    if-ne v0, v6, :cond_124

    invoke-virtual {v8}, Landroid/media/AudioRecord;->stop()V
    :try_end_122
    .catch Ljava/lang/RuntimeException; {:try_start_119 .. :try_end_122} :catch_123

    goto :goto_124

    :catch_123
    move-exception v0

    .line 72
    :cond_124
    :goto_124
    :try_start_124
    invoke-virtual {v8}, Landroid/media/AudioRecord;->release()V
    :try_end_127
    .catch Ljava/lang/RuntimeException; {:try_start_124 .. :try_end_127} :catch_128

    goto :goto_129

    :catch_128
    move-exception v0

    .line 74
    :cond_129
    :goto_129
    nop

    .line 75
    iget-object v0, v1, Lcom/kannova/app/VoiceMicProbe399;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/kannova/app/VoiceMicProbe399$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, v3}, Lcom/kannova/app/VoiceMicProbe399$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/VoiceMicProbe399;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 79
    throw v4
.end method

.method static start(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/MainActivity;Lcom/kannova/app/VoiceMicProbe399$Result;)Z
    .registers 5

    .line 31
    sget-object v0, Lcom/kannova/app/VoiceMicProbe399;->active:Lcom/kannova/app/VoiceMicProbe399;

    const/4 v1, 0x0

    if-nez v0, :cond_31

    invoke-static {p1}, Lcom/kannova/app/VoiceMicProbe399;->idleHardware(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_31

    .line 32
    :cond_c
    new-instance v0, Lcom/kannova/app/VoiceMicProbe399;

    invoke-direct {v0, p0, p1, p2}, Lcom/kannova/app/VoiceMicProbe399;-><init>(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/MainActivity;Lcom/kannova/app/VoiceMicProbe399$Result;)V

    .line 33
    sput-object v0, Lcom/kannova/app/VoiceMicProbe399;->active:Lcom/kannova/app/VoiceMicProbe399;

    .line 35
    :try_start_13
    new-instance p0, Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Lcom/kannova/app/VoiceMicProbe399$$ExternalSyntheticLambda0;

    invoke-direct {p1, v0}, Lcom/kannova/app/VoiceMicProbe399$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/VoiceMicProbe399;)V

    const-string p2, "Kannova-mic-check"

    invoke-direct {p0, p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V
    :try_end_29
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_29} :catch_2c
    .catch Ljava/lang/OutOfMemoryError; {:try_start_13 .. :try_end_29} :catch_2a

    return p1

    .line 36
    :catch_2a
    move-exception p0

    goto :goto_2d

    :catch_2c
    move-exception p0

    :goto_2d
    const/4 p0, 0x0

    sput-object p0, Lcom/kannova/app/VoiceMicProbe399;->active:Lcom/kannova/app/VoiceMicProbe399;

    return v1

    .line 31
    :cond_31
    :goto_31
    return v1
.end method


# virtual methods
.method synthetic lambda$1$com-kannova-app-VoiceMicProbe399(Ljava/lang/String;)V
    .registers 3

    .line 76
    sget-object v0, Lcom/kannova/app/VoiceMicProbe399;->active:Lcom/kannova/app/VoiceMicProbe399;

    if-ne v0, p0, :cond_7

    const/4 v0, 0x0

    sput-object v0, Lcom/kannova/app/VoiceMicProbe399;->active:Lcom/kannova/app/VoiceMicProbe399;

    .line 77
    :cond_7
    iget-object v0, p0, Lcom/kannova/app/VoiceMicProbe399;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/kannova/app/VoiceMicProbe399;->activity:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/kannova/app/VoiceMicProbe399;->activity:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/kannova/app/VoiceMicProbe399;->result:Lcom/kannova/app/VoiceMicProbe399$Result;

    invoke-interface {v0, p1}, Lcom/kannova/app/VoiceMicProbe399$Result;->complete(Ljava/lang/String;)V

    .line 78
    :cond_24
    return-void
.end method
