.class final Lcom/kannova/app/VoiceSpeakerProbe399;
.super Ljava/lang/Object;
.source "VoiceSpeakerProbe399.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/VoiceSpeakerProbe399$Result;
    }
.end annotation


# static fields
.field private static active:Lcom/kannova/app/VoiceSpeakerProbe399;


# instance fields
.field private final a:Lcom/kannova/app/MainActivity;

.field private final cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final owner:Lcom/kannova/app/VoiceControl399;

.field private final result:Lcom/kannova/app/VoiceSpeakerProbe399$Result;

.field private final ui:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$geULBFxOE07FFuDtq1agLdyu9YQ(Lcom/kannova/app/VoiceSpeakerProbe399;)V
    .registers 1

    invoke-direct {p0}, Lcom/kannova/app/VoiceSpeakerProbe399;->run()V

    return-void
.end method

.method private constructor <init>(Lcom/kannova/app/MainActivity;Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoiceSpeakerProbe399$Result;)V
    .registers 6

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->ui:Landroid/os/Handler;

    .line 13
    iput-object p1, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->a:Lcom/kannova/app/MainActivity;

    iput-object p2, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->owner:Lcom/kannova/app/VoiceControl399;

    iput-object p3, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->result:Lcom/kannova/app/VoiceSpeakerProbe399$Result;

    return-void
.end method

.method static busy()Z
    .registers 1

    .line 14
    sget-object v0, Lcom/kannova/app/VoiceSpeakerProbe399;->active:Lcom/kannova/app/VoiceSpeakerProbe399;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method static cancel(Lcom/kannova/app/VoiceControl399;)V
    .registers 2

    .line 22
    sget-object v0, Lcom/kannova/app/VoiceSpeakerProbe399;->active:Lcom/kannova/app/VoiceSpeakerProbe399;

    if-eqz v0, :cond_12

    sget-object v0, Lcom/kannova/app/VoiceSpeakerProbe399;->active:Lcom/kannova/app/VoiceSpeakerProbe399;

    iget-object v0, v0, Lcom/kannova/app/VoiceSpeakerProbe399;->owner:Lcom/kannova/app/VoiceControl399;

    if-ne v0, p0, :cond_12

    sget-object p0, Lcom/kannova/app/VoiceSpeakerProbe399;->active:Lcom/kannova/app/VoiceSpeakerProbe399;

    iget-object p0, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_12
    return-void
.end method

.method static idleOutput(Lcom/kannova/app/MainActivity;)Z
    .registers 3

    .line 15
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/media/AudioManager;

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    if-eqz p0, :cond_13

    invoke-virtual {p0}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result p0
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_f} :catch_14

    if-nez p0, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    return v0

    :catch_14
    move-exception p0

    return v0
.end method

.method private run()V
    .registers 14

    .line 24
    invoke-static {}, Lcom/kannova/app/VoiceSpeakerPolicy399;->tone()[S

    move-result-object v0

    .line 25
    const-string v1, "Android output unavailable. Check the selected audio device."

    .line 27
    const/4 v2, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    :try_start_a
    iget-object v6, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v6

    if-nez v6, :cond_e7

    iget-object v6, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v6}, Lcom/kannova/app/VoiceSpeakerProbe399;->idleOutput(Lcom/kannova/app/MainActivity;)Z

    move-result v6

    if-eqz v6, :cond_e7

    .line 28
    const/4 v6, 0x4

    const/16 v7, 0x3e80

    const/4 v8, 0x2

    invoke-static {v7, v6, v8}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v9

    .line 29
    if-lez v9, :cond_e7

    const/high16 v10, 0x40000

    if-gt v9, v10, :cond_e7

    .line 30
    new-instance v10, Landroid/media/AudioTrack$Builder;

    invoke-direct {v10}, Landroid/media/AudioTrack$Builder;-><init>()V

    new-instance v11, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v11}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 31
    invoke-virtual {v11, v8}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v11

    invoke-virtual {v11, v3}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v11

    invoke-virtual {v11}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v11

    .line 30
    invoke-virtual {v10, v11}, Landroid/media/AudioTrack$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioTrack$Builder;

    move-result-object v10

    .line 32
    new-instance v11, Landroid/media/AudioFormat$Builder;

    invoke-direct {v11}, Landroid/media/AudioFormat$Builder;-><init>()V

    invoke-virtual {v11, v7}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v7

    invoke-virtual {v7, v8}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v7

    .line 33
    invoke-virtual {v7, v6}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v6

    invoke-virtual {v6}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v6

    .line 32
    invoke-virtual {v10, v6}, Landroid/media/AudioTrack$Builder;->setAudioFormat(Landroid/media/AudioFormat;)Landroid/media/AudioTrack$Builder;

    move-result-object v6

    .line 33
    invoke-virtual {v6, v3}, Landroid/media/AudioTrack$Builder;->setTransferMode(I)Landroid/media/AudioTrack$Builder;

    move-result-object v6

    .line 34
    array-length v7, v0

    mul-int/2addr v7, v8

    invoke-static {v7, v9}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/media/AudioTrack$Builder;->setBufferSizeInBytes(I)Landroid/media/AudioTrack$Builder;

    move-result-object v6

    invoke-virtual {v6}, Landroid/media/AudioTrack$Builder;->build()Landroid/media/AudioTrack;

    move-result-object v6
    :try_end_6d
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_6d} :catch_129
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_6d} :catch_106
    .catchall {:try_start_a .. :try_end_6d} :catchall_104

    .line 30
    nop

    .line 35
    :try_start_6e
    iget-object v7, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v7

    if-nez v7, :cond_db

    invoke-virtual {v6}, Landroid/media/AudioTrack;->getState()I

    move-result v7

    if-ne v7, v3, :cond_db

    const v7, 0x3e4ccccd    # 0.2f

    invoke-virtual {v6, v7}, Landroid/media/AudioTrack;->setVolume(F)I

    move-result v7

    if-nez v7, :cond_db

    .line 36
    array-length v7, v0

    invoke-virtual {v6, v0, v4, v7, v3}, Landroid/media/AudioTrack;->write([SIII)I

    move-result v7

    .line 37
    iget-object v8, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v8

    if-nez v8, :cond_db

    const/16 v8, 0x640

    if-lt v7, v8, :cond_db

    .line 38
    invoke-virtual {v6}, Landroid/media/AudioTrack;->play()V

    .line 39
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    const-wide/16 v10, 0x514

    add-long/2addr v8, v10

    .line 40
    move v10, v4

    :goto_a1
    iget-object v11, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v11}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v11

    if-nez v11, :cond_d5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    cmp-long v11, v11, v8

    if-ltz v11, :cond_b2

    goto :goto_d5

    .line 41
    :cond_b2
    invoke-virtual {v6}, Landroid/media/AudioTrack;->getPlaybackHeadPosition()I

    move-result v10

    invoke-virtual {v6}, Landroid/media/AudioTrack;->getRoutedDevice()Landroid/media/AudioDeviceInfo;

    move-result-object v11

    .line 42
    if-eqz v11, :cond_ca

    invoke-virtual {v11}, Landroid/media/AudioDeviceInfo;->isSink()Z

    move-result v12

    if-eqz v12, :cond_ca

    invoke-virtual {v11}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v5

    invoke-static {v5}, Lcom/kannova/app/VoiceControl399;->typeName(I)Ljava/lang/String;

    move-result-object v5

    .line 43
    :cond_ca
    if-lt v10, v7, :cond_cf

    if-eqz v5, :cond_cf

    goto :goto_d5

    .line 44
    :cond_cf
    const-wide/16 v11, 0x19

    invoke-static {v11, v12}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_a1

    .line 46
    :cond_d5
    :goto_d5
    invoke-static {v7, v10, v5}, Lcom/kannova/app/VoiceSpeakerPolicy399;->report(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_d9
    .catch Ljava/lang/InterruptedException; {:try_start_6e .. :try_end_d9} :catch_e4
    .catch Ljava/lang/RuntimeException; {:try_start_6e .. :try_end_d9} :catch_e1
    .catchall {:try_start_6e .. :try_end_d9} :catchall_dd

    .line 51
    move-object v5, v6

    goto :goto_e7

    .line 54
    :cond_db
    move-object v5, v6

    goto :goto_e7

    .line 53
    :catchall_dd
    move-exception v3

    move-object v5, v6

    goto/16 :goto_154

    .line 52
    :catch_e1
    move-exception v3

    move-object v5, v6

    goto :goto_107

    .line 51
    :catch_e4
    move-exception v5

    move-object v5, v6

    goto :goto_12a

    .line 54
    :cond_e7
    :goto_e7
    invoke-static {v0, v4}, Ljava/util/Arrays;->fill([SS)V

    .line 55
    if-eqz v5, :cond_fc

    :try_start_ec
    invoke-virtual {v5}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v0

    if-ne v0, v2, :cond_f7

    invoke-virtual {v5}, Landroid/media/AudioTrack;->stop()V
    :try_end_f5
    .catch Ljava/lang/RuntimeException; {:try_start_ec .. :try_end_f5} :catch_f6

    goto :goto_f7

    :catch_f6
    move-exception v0

    .line 56
    :cond_f7
    :goto_f7
    :try_start_f7
    invoke-virtual {v5}, Landroid/media/AudioTrack;->release()V
    :try_end_fa
    .catch Ljava/lang/RuntimeException; {:try_start_f7 .. :try_end_fa} :catch_fb

    goto :goto_fc

    :catch_fb
    move-exception v0

    .line 57
    :cond_fc
    :goto_fc
    iget-object v0, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/kannova/app/VoiceSpeakerProbe399$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Lcom/kannova/app/VoiceSpeakerProbe399$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/VoiceSpeakerProbe399;Ljava/lang/String;)V

    goto :goto_125

    .line 53
    :catchall_104
    move-exception v3

    goto :goto_154

    .line 52
    :catch_106
    move-exception v3

    :goto_107
    :try_start_107
    const-string v1, "Android output check failed. Check volume and the connected output device."
    :try_end_109
    .catchall {:try_start_107 .. :try_end_109} :catchall_104

    .line 54
    invoke-static {v0, v4}, Ljava/util/Arrays;->fill([SS)V

    .line 55
    if-eqz v5, :cond_11e

    :try_start_10e
    invoke-virtual {v5}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v0

    if-ne v0, v2, :cond_119

    invoke-virtual {v5}, Landroid/media/AudioTrack;->stop()V
    :try_end_117
    .catch Ljava/lang/RuntimeException; {:try_start_10e .. :try_end_117} :catch_118

    goto :goto_119

    :catch_118
    move-exception v0

    .line 56
    :cond_119
    :goto_119
    :try_start_119
    invoke-virtual {v5}, Landroid/media/AudioTrack;->release()V
    :try_end_11c
    .catch Ljava/lang/RuntimeException; {:try_start_119 .. :try_end_11c} :catch_11d

    goto :goto_11e

    :catch_11d
    move-exception v0

    .line 57
    :cond_11e
    :goto_11e
    iget-object v0, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/kannova/app/VoiceSpeakerProbe399$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Lcom/kannova/app/VoiceSpeakerProbe399$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/VoiceSpeakerProbe399;Ljava/lang/String;)V

    :goto_125
    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_153

    .line 51
    :catch_129
    move-exception v6

    :goto_12a
    :try_start_12a
    iget-object v6, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->interrupt()V
    :try_end_136
    .catchall {:try_start_12a .. :try_end_136} :catchall_104

    .line 54
    invoke-static {v0, v4}, Ljava/util/Arrays;->fill([SS)V

    .line 55
    if-eqz v5, :cond_14b

    :try_start_13b
    invoke-virtual {v5}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v0

    if-ne v0, v2, :cond_146

    invoke-virtual {v5}, Landroid/media/AudioTrack;->stop()V
    :try_end_144
    .catch Ljava/lang/RuntimeException; {:try_start_13b .. :try_end_144} :catch_145

    goto :goto_146

    :catch_145
    move-exception v0

    .line 56
    :cond_146
    :goto_146
    :try_start_146
    invoke-virtual {v5}, Landroid/media/AudioTrack;->release()V
    :try_end_149
    .catch Ljava/lang/RuntimeException; {:try_start_146 .. :try_end_149} :catch_14a

    goto :goto_14b

    :catch_14a
    move-exception v0

    .line 57
    :cond_14b
    :goto_14b
    iget-object v0, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/kannova/app/VoiceSpeakerProbe399$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Lcom/kannova/app/VoiceSpeakerProbe399$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/VoiceSpeakerProbe399;Ljava/lang/String;)V

    goto :goto_125

    .line 59
    :goto_153
    return-void

    .line 54
    :goto_154
    invoke-static {v0, v4}, Ljava/util/Arrays;->fill([SS)V

    .line 55
    if-eqz v5, :cond_169

    :try_start_159
    invoke-virtual {v5}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v0

    if-ne v0, v2, :cond_164

    invoke-virtual {v5}, Landroid/media/AudioTrack;->stop()V
    :try_end_162
    .catch Ljava/lang/RuntimeException; {:try_start_159 .. :try_end_162} :catch_163

    goto :goto_164

    :catch_163
    move-exception v0

    .line 56
    :cond_164
    :goto_164
    :try_start_164
    invoke-virtual {v5}, Landroid/media/AudioTrack;->release()V
    :try_end_167
    .catch Ljava/lang/RuntimeException; {:try_start_164 .. :try_end_167} :catch_168

    goto :goto_169

    :catch_168
    move-exception v0

    .line 57
    :cond_169
    :goto_169
    iget-object v0, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/kannova/app/VoiceSpeakerProbe399$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Lcom/kannova/app/VoiceSpeakerProbe399$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/VoiceSpeakerProbe399;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 58
    throw v3
.end method

.method static start(Lcom/kannova/app/MainActivity;Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoiceSpeakerProbe399$Result;)Z
    .registers 5

    .line 17
    sget-object v0, Lcom/kannova/app/VoiceSpeakerProbe399;->active:Lcom/kannova/app/VoiceSpeakerProbe399;

    const/4 v1, 0x0

    if-nez v0, :cond_31

    invoke-static {p0}, Lcom/kannova/app/VoiceSpeakerProbe399;->idleOutput(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_31

    .line 18
    :cond_c
    new-instance v0, Lcom/kannova/app/VoiceSpeakerProbe399;

    invoke-direct {v0, p0, p1, p2}, Lcom/kannova/app/VoiceSpeakerProbe399;-><init>(Lcom/kannova/app/MainActivity;Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoiceSpeakerProbe399$Result;)V

    sput-object v0, Lcom/kannova/app/VoiceSpeakerProbe399;->active:Lcom/kannova/app/VoiceSpeakerProbe399;

    .line 19
    :try_start_13
    new-instance p0, Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Lcom/kannova/app/VoiceSpeakerProbe399$$ExternalSyntheticLambda1;

    invoke-direct {p1, v0}, Lcom/kannova/app/VoiceSpeakerProbe399$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/VoiceSpeakerProbe399;)V

    const-string p2, "Kannova-speaker-check"

    invoke-direct {p0, p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V
    :try_end_29
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_29} :catch_2c
    .catch Ljava/lang/OutOfMemoryError; {:try_start_13 .. :try_end_29} :catch_2a

    return p1

    .line 20
    :catch_2a
    move-exception p0

    goto :goto_2d

    :catch_2c
    move-exception p0

    :goto_2d
    const/4 p0, 0x0

    sput-object p0, Lcom/kannova/app/VoiceSpeakerProbe399;->active:Lcom/kannova/app/VoiceSpeakerProbe399;

    return v1

    .line 17
    :cond_31
    :goto_31
    return v1
.end method


# virtual methods
.method synthetic lambda$1$com-kannova-app-VoiceSpeakerProbe399(Ljava/lang/String;)V
    .registers 3

    .line 57
    sget-object v0, Lcom/kannova/app/VoiceSpeakerProbe399;->active:Lcom/kannova/app/VoiceSpeakerProbe399;

    if-ne v0, p0, :cond_7

    const/4 v0, 0x0

    sput-object v0, Lcom/kannova/app/VoiceSpeakerProbe399;->active:Lcom/kannova/app/VoiceSpeakerProbe399;

    :cond_7
    iget-object v0, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/kannova/app/VoiceSpeakerProbe399;->result:Lcom/kannova/app/VoiceSpeakerProbe399$Result;

    invoke-interface {v0, p1}, Lcom/kannova/app/VoiceSpeakerProbe399$Result;->complete(Ljava/lang/String;)V

    :cond_24
    return-void
.end method
