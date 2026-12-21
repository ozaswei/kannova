.class final Lcom/kannova/app/MediaUi399;
.super Ljava/lang/Object;
.source "MediaUi399.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static attach(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;)V
    .registers 3

    .line 14
    new-instance v0, Lcom/kannova/app/MediaUi399$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/kannova/app/MediaUi399$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;)V

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 26
    new-instance v0, Lcom/kannova/app/MediaUi399$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/kannova/app/MediaUi399$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;)V

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 34
    new-instance v0, Lcom/kannova/app/MediaUi399$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/kannova/app/MediaUi399$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;)V

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 35
    return-void
.end method

.method static hide(Lcom/kannova/app/MainActivity;)V
    .registers 3

    .line 79
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->pointer:Lcom/kannova/app/MainActivity$Pointer;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->pointer:Lcom/kannova/app/MainActivity$Pointer;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity$Pointer;->setVisibility(I)V

    .line 80
    :cond_a
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 81
    :cond_15
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->mediaControls:Landroid/widget/MediaController;

    if-eqz v0, :cond_1e

    iget-object p0, p0, Lcom/kannova/app/MainActivity;->mediaControls:Landroid/widget/MediaController;

    invoke-virtual {p0}, Landroid/widget/MediaController;->hide()V

    .line 82
    :cond_1e
    return-void
.end method

.method static synthetic lambda$0(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;Landroid/media/MediaPlayer;)V
    .registers 5

    .line 15
    invoke-static {p0, p1}, Lcom/kannova/app/MediaUi399;->owned(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 16
    :cond_7
    iput-object p2, p0, Lcom/kannova/app/MainActivity;->nativeMedia:Landroid/media/MediaPlayer;

    .line 18
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->activityResumed399:Z

    if-nez v0, :cond_18

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_18

    .line 20
    :cond_14
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/kannova/app/MainActivity;->resumingNative:Z

    goto :goto_1f

    .line 19
    :cond_18
    :goto_18
    invoke-virtual {p1}, Landroid/widget/VideoView;->start()V

    invoke-virtual {p1}, Landroid/widget/VideoView;->requestFocus()Z

    .line 20
    nop

    .line 21
    :goto_1f
    invoke-virtual {p2}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result p1

    invoke-virtual {p2}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result p2

    .line 22
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->mediaControls:Landroid/widget/MediaController;

    .line 23
    if-gtz p1, :cond_37

    if-eqz v0, :cond_37

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isInPictureInPictureMode()Z

    move-result v1

    if-nez v1, :cond_37

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/MediaController;->show(I)V

    .line 24
    :cond_37
    if-gtz p1, :cond_3c

    const-string p1, "Offline audio playback"

    goto :goto_55

    :cond_3c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Native playback \u00b7 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u00d7 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_55
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 25
    return-void
.end method

.method static synthetic lambda$1(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;Landroid/media/MediaPlayer;II)Z
    .registers 5

    .line 27
    invoke-static {p0, p1}, Lcom/kannova/app/MediaUi399;->owned(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;)Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 28
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->closeVideo()V

    .line 29
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Media error "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " / "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 30
    const-string p2, ". The stream may need a website session, a different codec or a supported player. No protected stream is bypassed."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 29
    const-string p2, "Native playback failed"

    invoke-virtual {p0, p2, p1}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    :cond_2d
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$2(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;Landroid/media/MediaPlayer;)V
    .registers 3

    .line 34
    invoke-static {p0, p1}, Lcom/kannova/app/MediaUi399;->owned(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;)Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->closeVideo()V

    :cond_9
    return-void
.end method

.method static mode(Lcom/kannova/app/MainActivity;Z)V
    .registers 2

    .line 84
    if-eqz p1, :cond_6

    invoke-static {p0}, Lcom/kannova/app/MediaUi399;->hide(Lcom/kannova/app/MainActivity;)V

    return-void

    .line 85
    :cond_6
    invoke-static {p0}, Lcom/kannova/app/MediaUi399;->restore(Lcom/kannova/app/MainActivity;)V

    .line 86
    iget-boolean p1, p0, Lcom/kannova/app/MainActivity;->activityResumed399:Z

    if-eqz p1, :cond_13

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->immersive()V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyAwake()V

    .line 87
    :cond_13
    return-void
.end method

.method static owned(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;)Z
    .registers 3

    .line 37
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-ne v0, p1, :cond_12

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_12

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result p0

    if-nez p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method static pip(Lcom/kannova/app/MainActivity;)V
    .registers 10

    .line 47
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isInPictureInPictureMode()Z

    move-result v0

    if-nez v0, :cond_f3

    iget v0, p0, Lcom/kannova/app/MainActivity;->pipPointer399:I

    if-gez v0, :cond_f3

    iget v0, p0, Lcom/kannova/app/MainActivity;->pipEdge399:I

    if-ltz v0, :cond_10

    goto/16 :goto_f3

    .line 48
    :cond_10
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->closeAll()V

    .line 49
    :cond_19
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.software.picture_in_picture"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 50
    const-string v0, "Picture-in-picture unsupported by this device."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 52
    :cond_2b
    nop

    .line 53
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_4b

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeMedia:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_4b

    .line 54
    :try_start_36
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeMedia:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v0
    :try_end_3c
    .catch Ljava/lang/IllegalStateException; {:try_start_36 .. :try_end_3c} :catch_47

    int-to-long v3, v0

    :try_start_3d
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeMedia:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v0
    :try_end_43
    .catch Ljava/lang/IllegalStateException; {:try_start_3d .. :try_end_43} :catch_45

    int-to-long v5, v0

    goto :goto_64

    :catch_45
    move-exception v0

    goto :goto_49

    :catch_47
    move-exception v0

    .line 55
    move-wide v3, v1

    :goto_49
    move-wide v5, v1

    goto :goto_64

    :cond_4b
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-eqz v0, :cond_62

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_62

    .line 56
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->mediaElement:Lorg/mozilla/geckoview/MediaSession$ElementMetadata;

    .line 57
    if-eqz v0, :cond_62

    iget v3, v0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->videoTrackCount:I

    if-lez v3, :cond_62

    iget-wide v3, v0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->width:J

    iget-wide v5, v0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->height:J

    goto :goto_64

    .line 61
    :cond_62
    move-wide v3, v1

    move-wide v5, v3

    :goto_64
    cmp-long v0, v3, v1

    if-lez v0, :cond_ed

    cmp-long v0, v5, v1

    if-lez v0, :cond_ed

    const-wide/32 v0, 0x7fffffff

    cmp-long v2, v3, v0

    if-gtz v2, :cond_ed

    cmp-long v0, v5, v0

    if-lez v0, :cond_79

    goto/16 :goto_ed

    .line 64
    :cond_79
    long-to-double v0, v3

    long-to-double v7, v5

    div-double/2addr v0, v7

    .line 65
    const-wide v7, 0x40031eb851eb851fL    # 2.39

    cmpl-double v2, v0, v7

    if-gtz v2, :cond_e7

    const-wide v7, 0x3fdac73ae9819b50L

    cmpg-double v0, v0, v7

    if-gez v0, :cond_8f

    goto :goto_e7

    .line 67
    :cond_8f
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->pointer:Lcom/kannova/app/MainActivity$Pointer;

    const/4 v1, -0x1

    if-nez v0, :cond_96

    move v0, v1

    goto :goto_9c

    :cond_96
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->pointer:Lcom/kannova/app/MainActivity$Pointer;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity$Pointer;->getVisibility()I

    move-result v0

    :goto_9c
    iput v0, p0, Lcom/kannova/app/MainActivity;->pipPointer399:I

    .line 68
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    if-nez v0, :cond_a3

    goto :goto_a9

    :cond_a3
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    :goto_a9
    iput v1, p0, Lcom/kannova/app/MainActivity;->pipEdge399:I

    .line 69
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->mediaControls:Landroid/widget/MediaController;

    const/4 v1, 0x0

    if-eqz v0, :cond_ba

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->mediaControls:Landroid/widget/MediaController;

    invoke-virtual {v0}, Landroid/widget/MediaController;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_ba

    const/4 v0, 0x1

    goto :goto_bb

    :cond_ba
    move v0, v1

    :goto_bb
    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->pipControls399:Z

    .line 70
    invoke-static {p0}, Lcom/kannova/app/MediaUi399;->hide(Lcom/kannova/app/MainActivity;)V

    .line 71
    nop

    .line 73
    :try_start_c1
    new-instance v0, Landroid/app/PictureInPictureParams$Builder;

    invoke-direct {v0}, Landroid/app/PictureInPictureParams$Builder;-><init>()V

    .line 74
    new-instance v2, Landroid/util/Rational;

    long-to-int v3, v3

    long-to-int v4, v5

    invoke-direct {v2, v3, v4}, Landroid/util/Rational;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/app/PictureInPictureParams$Builder;->setAspectRatio(Landroid/util/Rational;)Landroid/app/PictureInPictureParams$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/PictureInPictureParams$Builder;->build()Landroid/app/PictureInPictureParams;

    move-result-object v0

    .line 73
    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->enterPictureInPictureMode(Landroid/app/PictureInPictureParams;)Z

    move-result v1
    :try_end_d9
    .catch Ljava/lang/RuntimeException; {:try_start_c1 .. :try_end_d9} :catch_da

    goto :goto_db

    .line 75
    :catch_da
    move-exception v0

    :goto_db
    nop

    .line 76
    if-nez v1, :cond_e6

    invoke-static {p0}, Lcom/kannova/app/MediaUi399;->restore(Lcom/kannova/app/MainActivity;)V

    const-string v0, "Picture-in-picture unavailable."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 77
    :cond_e6
    return-void

    .line 65
    :cond_e7
    :goto_e7
    const-string v0, "Picture-in-picture unavailable for this video aspect ratio."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 62
    :cond_ed
    :goto_ed
    const-string v0, "Enter full-screen playback of a ready video first."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 47
    :cond_f3
    :goto_f3
    return-void
.end method

.method static restore(Lcom/kannova/app/MainActivity;)V
    .registers 4

    .line 94
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->pointer:Lcom/kannova/app/MainActivity$Pointer;

    if-eqz v0, :cond_f

    iget v0, p0, Lcom/kannova/app/MainActivity;->pipPointer399:I

    if-ltz v0, :cond_f

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->pointer:Lcom/kannova/app/MainActivity$Pointer;

    iget v1, p0, Lcom/kannova/app/MainActivity;->pipPointer399:I

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity$Pointer;->setVisibility(I)V

    .line 95
    :cond_f
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_2c

    iget v0, p0, Lcom/kannova/app/MainActivity;->pipEdge399:I

    if-ltz v0, :cond_2c

    .line 98
    iget v0, p0, Lcom/kannova/app/MainActivity;->pipEdge399:I

    .line 99
    iget-boolean v2, p0, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    if-nez v2, :cond_27

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v2, :cond_27

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v2, :cond_27

    move v0, v1

    .line 100
    :cond_27
    iget-object v2, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 102
    :cond_2c
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->pipControls399:Z

    if-eqz v0, :cond_47

    .line 103
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->mediaControls:Landroid/widget/MediaController;

    if-eqz v0, :cond_45

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v0, :cond_39

    goto :goto_45

    .line 104
    :cond_39
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->activityResumed399:Z

    if-eqz v0, :cond_47

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->mediaControls:Landroid/widget/MediaController;

    invoke-virtual {v0}, Landroid/widget/MediaController;->show()V

    iput-boolean v1, p0, Lcom/kannova/app/MainActivity;->pipControls399:Z

    goto :goto_47

    .line 103
    :cond_45
    :goto_45
    iput-boolean v1, p0, Lcom/kannova/app/MainActivity;->pipControls399:Z

    .line 108
    :cond_47
    :goto_47
    const/4 v0, -0x1

    iput v0, p0, Lcom/kannova/app/MainActivity;->pipPointer399:I

    iput v0, p0, Lcom/kannova/app/MainActivity;->pipEdge399:I

    .line 109
    return-void
.end method

.method static resumed(Lcom/kannova/app/MainActivity;)V
    .registers 2

    .line 89
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 90
    :cond_7
    invoke-static {p0}, Lcom/kannova/app/MediaUi399;->restore(Lcom/kannova/app/MainActivity;)V

    .line 91
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyAwake()V

    .line 92
    return-void
.end method

.method static start(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;)V
    .registers 3

    .line 40
    invoke-static {p0, p1}, Lcom/kannova/app/MediaUi399;->owned(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 43
    :cond_7
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->activityResumed399:Z

    if-nez v0, :cond_16

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_16

    .line 44
    :cond_12
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/kannova/app/MainActivity;->resumingNative:Z

    goto :goto_19

    .line 43
    :cond_16
    :goto_16
    invoke-virtual {p1}, Landroid/widget/VideoView;->start()V

    .line 45
    :goto_19
    return-void
.end method
