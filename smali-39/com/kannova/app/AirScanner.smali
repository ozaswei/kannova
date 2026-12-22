.class final Lcom/kannova/app/AirScanner;
.super Ljava/lang/Object;
.source "AirScanner.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field private final activity:Landroid/app/Activity;

.field private continuousFocus:Z

.field private final decoder:Lcom/kannova/app/AirScannerFrame;

.field private device:Landroid/hardware/camera2/CameraDevice;

.field private dialog:Landroid/app/Dialog;

.field private instruction:Landroid/widget/TextView;

.field private final main:Landroid/os/Handler;

.field private nextFrame:J

.field private opening:Z

.field private preview:Landroid/view/SurfaceView;

.field private reader:Landroid/media/ImageReader;

.field private final result:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile stopped:Z

.field private final thread:Landroid/os/HandlerThread;

.field private final timeout:Ljava/lang/Runnable;

.field private worker:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$1M-68fKXiuNk9HEnlTRZM0Ios5o(Lcom/kannova/app/AirScanner;)V
    .registers 1

    invoke-direct {p0}, Lcom/kannova/app/AirScanner;->show()V

    return-void
.end method

.method public static synthetic $r8$lambda$crd4c2zqLAW8D9enmkenz1UrX4M(Lcom/kannova/app/AirScanner;Landroid/media/ImageReader;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/kannova/app/AirScanner;->read(Landroid/media/ImageReader;)V

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;Ljava/util/function/Consumer;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/kannova/app/AirScanner;->main:Landroid/os/Handler;

    .line 25
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "Kannova QR"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/kannova/app/AirScanner;->thread:Landroid/os/HandlerThread;

    .line 26
    new-instance v0, Lcom/kannova/app/AirScannerFrame;

    invoke-direct {v0}, Lcom/kannova/app/AirScannerFrame;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/AirScanner;->decoder:Lcom/kannova/app/AirScannerFrame;

    .line 27
    new-instance v0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda9;-><init>(Lcom/kannova/app/AirScanner;)V

    iput-object v0, p0, Lcom/kannova/app/AirScanner;->timeout:Ljava/lang/Runnable;

    .line 47
    iput-object p1, p0, Lcom/kannova/app/AirScanner;->activity:Landroid/app/Activity;

    .line 48
    iput-object p2, p0, Lcom/kannova/app/AirScanner;->result:Ljava/util/function/Consumer;

    return-void
.end method

.method static synthetic access$000(Lcom/kannova/app/AirScanner;)Z
    .registers 1

    .line 21
    iget-boolean p0, p0, Lcom/kannova/app/AirScanner;->opening:Z

    return p0
.end method

.method static synthetic access$002(Lcom/kannova/app/AirScanner;Z)Z
    .registers 2

    .line 21
    iput-boolean p1, p0, Lcom/kannova/app/AirScanner;->opening:Z

    return p1
.end method

.method static synthetic access$100(Lcom/kannova/app/AirScanner;)Z
    .registers 1

    .line 21
    iget-boolean p0, p0, Lcom/kannova/app/AirScanner;->stopped:Z

    return p0
.end method

.method static synthetic access$200(Lcom/kannova/app/AirScanner;)Landroid/os/Handler;
    .registers 1

    .line 21
    iget-object p0, p0, Lcom/kannova/app/AirScanner;->worker:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/kannova/app/AirScanner;)Landroid/os/Handler;
    .registers 1

    .line 21
    iget-object p0, p0, Lcom/kannova/app/AirScanner;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lcom/kannova/app/AirScanner;Landroid/view/SurfaceHolder;)V
    .registers 2

    .line 21
    invoke-direct {p0, p1}, Lcom/kannova/app/AirScanner;->selectCamera(Landroid/view/SurfaceHolder;)V

    return-void
.end method

.method static synthetic access$500(Lcom/kannova/app/AirScanner;)V
    .registers 1

    .line 21
    invoke-direct {p0}, Lcom/kannova/app/AirScanner;->fail()V

    return-void
.end method

.method static synthetic access$600(Lcom/kannova/app/AirScanner;Landroid/hardware/camera2/CameraDevice;Landroid/view/Surface;)V
    .registers 3

    .line 21
    invoke-direct {p0, p1, p2}, Lcom/kannova/app/AirScanner;->configure(Landroid/hardware/camera2/CameraDevice;Landroid/view/Surface;)V

    return-void
.end method

.method static synthetic access$700(Lcom/kannova/app/AirScanner;)Z
    .registers 1

    .line 21
    iget-boolean p0, p0, Lcom/kannova/app/AirScanner;->continuousFocus:Z

    return p0
.end method

.method private configure(Landroid/hardware/camera2/CameraDevice;Landroid/view/Surface;)V
    .registers 6

    .line 187
    iget-boolean v0, p0, Lcom/kannova/app/AirScanner;->stopped:Z

    if-eqz v0, :cond_8

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    return-void

    .line 188
    :cond_8
    iput-object p1, p0, Lcom/kannova/app/AirScanner;->device:Landroid/hardware/camera2/CameraDevice;

    .line 190
    :try_start_a
    iget-object v0, p0, Lcom/kannova/app/AirScanner;->reader:Landroid/media/ImageReader;

    invoke-virtual {v0}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v0

    const/4 v1, 0x2

    .line 191
    new-array v1, v1, [Landroid/view/Surface;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const/4 v2, 0x1

    aput-object v0, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/AirScanner$3;

    invoke-direct {v2, p0, p1, p2, v0}, Lcom/kannova/app/AirScanner$3;-><init>(Lcom/kannova/app/AirScanner;Landroid/hardware/camera2/CameraDevice;Landroid/view/Surface;Landroid/view/Surface;)V

    iget-object p2, p0, Lcom/kannova/app/AirScanner;->worker:Landroid/os/Handler;

    invoke-virtual {p1, v1, v2, p2}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V
    :try_end_27
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_a .. :try_end_27} :catch_28
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_27} :catch_28

    return-void

    .line 205
    :catch_28
    invoke-direct {p0}, Lcom/kannova/app/AirScanner;->fail()V

    return-void
.end method

.method private fail()V
    .registers 3

    .line 229
    iget-object v0, p0, Lcom/kannova/app/AirScanner;->main:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/AirScanner;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private finish(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 235
    iget-boolean v0, p0, Lcom/kannova/app/AirScanner;->stopped:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 236
    iput-boolean v0, p0, Lcom/kannova/app/AirScanner;->stopped:Z

    .line 237
    iget-object v1, p0, Lcom/kannova/app/AirScanner;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/kannova/app/AirScanner;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 238
    iget-object v1, p0, Lcom/kannova/app/AirScanner;->worker:Landroid/os/Handler;

    if-eqz v1, :cond_1b

    new-instance v2, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/AirScanner;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 248
    :cond_1b
    iget-object v1, p0, Lcom/kannova/app/AirScanner;->dialog:Landroid/app/Dialog;

    if-eqz v1, :cond_2a

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_2a

    iget-object v1, p0, Lcom/kannova/app/AirScanner;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    :cond_2a
    if-eqz p2, :cond_45

    .line 249
    iget-object v1, p0, Lcom/kannova/app/AirScanner;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_45

    iget-object v1, p0, Lcom/kannova/app/AirScanner;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_45

    .line 250
    iget-object v1, p0, Lcom/kannova/app/AirScanner;->activity:Landroid/app/Activity;

    invoke-static {v1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 251
    :cond_45
    iget-object p2, p0, Lcom/kannova/app/AirScanner;->result:Ljava/util/function/Consumer;

    invoke-interface {p2, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private fit(Landroid/view/View;Landroid/util/Size;I)V
    .registers 7

    .line 156
    iget-boolean v0, p0, Lcom/kannova/app/AirScanner;->stopped:Z

    if-nez v0, :cond_6a

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_6a

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    if-ge v0, v1, :cond_12

    goto :goto_6a

    .line 157
    :cond_12
    invoke-virtual {p1}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_1b

    move v0, v2

    goto :goto_25

    :cond_1b
    invoke-virtual {p1}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    mul-int/lit8 v0, v0, 0x5a

    :goto_25
    add-int/2addr p3, v0

    .line 158
    rem-int/lit16 p3, p3, 0xb4

    if-eqz p3, :cond_2b

    goto :goto_2c

    :cond_2b
    move v1, v2

    :goto_2c
    if-eqz v1, :cond_33

    .line 159
    invoke-virtual {p2}, Landroid/util/Size;->getHeight()I

    move-result p3

    goto :goto_37

    :cond_33
    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result p3

    :goto_37
    if-eqz v1, :cond_3e

    .line 160
    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result p2

    goto :goto_42

    :cond_3e
    invoke-virtual {p2}, Landroid/util/Size;->getHeight()I

    move-result p2

    .line 161
    :goto_42
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    int-to-float p3, p3

    div-float/2addr v0, p3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    int-to-float p2, p2

    div-float/2addr p1, p2

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 162
    iget-object v0, p0, Lcom/kannova/app/AirScanner;->preview:Landroid/view/SurfaceView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    mul-float/2addr p3, p1

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    mul-float/2addr p1, p2

    .line 163
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/16 p2, 0x11

    invoke-direct {v1, p3, p1, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 162
    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_6a
    :goto_6a
    return-void
.end method

.method private open(Landroid/hardware/camera2/CameraManager;Ljava/lang/String;Landroid/view/Surface;Landroid/util/Size;)V
    .registers 8

    .line 168
    iget-boolean v0, p0, Lcom/kannova/app/AirScanner;->stopped:Z

    if-eqz v0, :cond_5

    return-void

    .line 170
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/kannova/app/AirScanner;->activity:Landroid/app/Activity;

    const-string v1, "android.permission.CAMERA"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_3c

    .line 171
    invoke-virtual {p3}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_3c

    .line 172
    :cond_16
    invoke-virtual {p4}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {p4}, Landroid/util/Size;->getHeight()I

    move-result p4

    const/16 v1, 0x23

    const/4 v2, 0x2

    invoke-static {v0, p4, v1, v2}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object p4

    iput-object p4, p0, Lcom/kannova/app/AirScanner;->reader:Landroid/media/ImageReader;

    .line 173
    new-instance v0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/AirScanner;)V

    iget-object v1, p0, Lcom/kannova/app/AirScanner;->worker:Landroid/os/Handler;

    invoke-virtual {p4, v0, v1}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    .line 175
    new-instance p4, Lcom/kannova/app/AirScanner$2;

    invoke-direct {p4, p0, p3}, Lcom/kannova/app/AirScanner$2;-><init>(Lcom/kannova/app/AirScanner;Landroid/view/Surface;)V

    iget-object p3, p0, Lcom/kannova/app/AirScanner;->main:Landroid/os/Handler;

    invoke-virtual {p1, p2, p4, p3}, Landroid/hardware/camera2/CameraManager;->openCamera(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;Landroid/os/Handler;)V

    return-void

    .line 171
    :cond_3c
    :goto_3c
    invoke-direct {p0}, Lcom/kannova/app/AirScanner;->fail()V
    :try_end_3f
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_5 .. :try_end_3f} :catch_40
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_3f} :catch_40

    return-void

    .line 182
    :catch_40
    invoke-direct {p0}, Lcom/kannova/app/AirScanner;->fail()V

    return-void
.end method

.method private read(Landroid/media/ImageReader;)V
    .registers 11

    .line 209
    iget-boolean v0, p0, Lcom/kannova/app/AirScanner;->stopped:Z

    if-eqz v0, :cond_5

    goto :goto_6a

    .line 210
    :cond_5
    :try_start_5
    invoke-virtual {p1}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object p1
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_9} :catch_79

    .line 211
    :try_start_9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    if-eqz p1, :cond_67

    .line 212
    iget-wide v2, p0, Lcom/kannova/app/AirScanner;->nextFrame:J

    cmp-long v2, v0, v2

    if-gez v2, :cond_16

    goto :goto_67

    :cond_16
    const-wide/16 v2, 0x78

    add-long/2addr v2, v0

    .line 213
    iput-wide v2, p0, Lcom/kannova/app/AirScanner;->nextFrame:J

    .line 214
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    .line 215
    iget-object v3, p0, Lcom/kannova/app/AirScanner;->decoder:Lcom/kannova/app/AirScannerFrame;

    invoke-virtual {v2}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {p1}, Landroid/media/Image;->getWidth()I

    move-result v5

    invoke-virtual {p1}, Landroid/media/Image;->getHeight()I

    move-result v6

    .line 216
    invoke-virtual {v2}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v7

    invoke-virtual {v2}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v8

    .line 215
    invoke-virtual/range {v3 .. v8}, Lcom/kannova/app/AirScannerFrame;->decode(Ljava/nio/ByteBuffer;IIII)Ljava/lang/String;

    move-result-object v2
    :try_end_3c
    .catchall {:try_start_9 .. :try_end_3c} :catchall_6b

    if-nez v2, :cond_44

    if-eqz p1, :cond_6a

    .line 225
    :goto_40
    :try_start_40
    invoke-virtual {p1}, Landroid/media/Image;->close()V
    :try_end_43
    .catch Ljava/lang/RuntimeException; {:try_start_40 .. :try_end_43} :catch_79

    return-void

    .line 218
    :cond_44
    :try_start_44
    invoke-static {v2}, Lcom/kannova/app/AirLink;->valid(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_55

    iget-object v0, p0, Lcom/kannova/app/AirScanner;->main:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, v2}, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/AirScanner;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_64

    :cond_55
    const-wide/16 v2, 0x258

    add-long/2addr v0, v2

    .line 220
    iput-wide v0, p0, Lcom/kannova/app/AirScanner;->nextFrame:J

    .line 221
    iget-object v0, p0, Lcom/kannova/app/AirScanner;->main:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda5;-><init>(Lcom/kannova/app/AirScanner;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_64
    .catchall {:try_start_44 .. :try_end_64} :catchall_6b

    :goto_64
    if-eqz p1, :cond_6a

    goto :goto_40

    :cond_67
    :goto_67
    if-eqz p1, :cond_6a

    goto :goto_40

    :cond_6a
    :goto_6a
    return-void

    :catchall_6b
    move-exception v0

    move-object v1, v0

    if-eqz p1, :cond_78

    .line 210
    :try_start_6f
    invoke-virtual {p1}, Landroid/media/Image;->close()V
    :try_end_72
    .catchall {:try_start_6f .. :try_end_72} :catchall_73

    goto :goto_78

    :catchall_73
    move-exception v0

    move-object p1, v0

    :try_start_75
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_78
    :goto_78
    throw v1
    :try_end_79
    .catch Ljava/lang/RuntimeException; {:try_start_75 .. :try_end_79} :catch_79

    .line 225
    :catch_79
    invoke-direct {p0}, Lcom/kannova/app/AirScanner;->fail()V

    return-void
.end method

.method static scan(Landroid/app/Activity;Ljava/util/function/Consumer;)Lcom/kannova/app/AirScanner;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/kannova/app/AirScanner;"
        }
    .end annotation

    .line 41
    new-instance v0, Lcom/kannova/app/AirScanner;

    invoke-direct {v0, p0, p1}, Lcom/kannova/app/AirScanner;-><init>(Landroid/app/Activity;Ljava/util/function/Consumer;)V

    .line 42
    iget-object p0, v0, Lcom/kannova/app/AirScanner;->main:Landroid/os/Handler;

    new-instance p1, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda0;

    invoke-direct {p1, v0}, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/AirScanner;)V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-object v0
.end method

.method private selectCamera(Landroid/view/SurfaceHolder;)V
    .registers 24

    move-object/from16 v1, p0

    .line 105
    iget-boolean v0, v1, Lcom/kannova/app/AirScanner;->stopped:Z

    if-eqz v0, :cond_7

    return-void

    .line 107
    :cond_7
    :try_start_7
    iget-object v0, v1, Lcom/kannova/app/AirScanner;->activity:Landroid/app/Activity;

    const-class v2, Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/hardware/camera2/CameraManager;

    .line 111
    invoke-virtual {v5}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_1b
    const/4 v10, 0x1

    if-ge v6, v2, :cond_c7

    aget-object v11, v0, v6

    .line 112
    invoke-virtual {v5, v11}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v12

    .line 113
    sget-object v13, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v12, v13}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/hardware/camera2/params/StreamConfigurationMap;

    if-nez v13, :cond_36

    :cond_2e
    :goto_2e
    move-object/from16 v18, v0

    move/from16 v19, v2

    move-object/from16 v21, v5

    goto/16 :goto_bd

    :cond_36
    const/16 v14, 0x23

    .line 115
    invoke-virtual {v13, v14}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object v14

    .line 116
    const-class v15, Landroid/view/SurfaceHolder;

    invoke-virtual {v13, v15}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(Ljava/lang/Class;)[Landroid/util/Size;

    move-result-object v13

    if-eqz v14, :cond_2e

    if-nez v13, :cond_47

    goto :goto_2e

    .line 118
    :cond_47
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 119
    invoke-virtual {v12, v3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v15, v3}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v7, :cond_5a

    if-nez v3, :cond_5a

    goto :goto_2e

    .line 123
    :cond_5a
    array-length v15, v14

    const v16, 0x7fffffff

    move/from16 v4, v16

    const/4 v10, 0x0

    const/16 v17, 0x0

    :goto_63
    if-ge v10, v15, :cond_a7

    move-object/from16 v18, v0

    aget-object v0, v14, v10

    move/from16 v19, v2

    .line 124
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v2

    move/from16 v20, v3

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v3

    move-object/from16 v21, v5

    const/16 v5, 0x500

    if-gt v2, v5, :cond_9c

    const/16 v5, 0x3c0

    if-gt v3, v5, :cond_9c

    .line 125
    invoke-static {v13}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8a

    goto :goto_9c

    :cond_8a
    add-int/lit16 v2, v2, -0x320

    .line 126
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    add-int/lit16 v3, v3, -0x258

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    add-int/2addr v2, v3

    if-ge v2, v4, :cond_9c

    move-object/from16 v17, v0

    move v4, v2

    :cond_9c
    :goto_9c
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, v18

    move/from16 v2, v19

    move/from16 v3, v20

    move-object/from16 v5, v21

    goto :goto_63

    :cond_a7
    move-object/from16 v18, v0

    move/from16 v19, v2

    move/from16 v20, v3

    move-object/from16 v21, v5

    if-nez v17, :cond_b2

    goto :goto_bd

    :cond_b2
    if-eqz v20, :cond_b9

    move-object v6, v11

    move-object v9, v12

    move-object/from16 v3, v17

    goto :goto_cb

    :cond_b9
    move-object v7, v11

    move-object v9, v12

    move-object/from16 v8, v17

    :goto_bd
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v0, v18

    move/from16 v2, v19

    move-object/from16 v5, v21

    goto/16 :goto_1b

    :cond_c7
    move-object/from16 v21, v5

    move-object v6, v7

    move-object v3, v8

    :goto_cb
    if-nez v6, :cond_d1

    .line 135
    invoke-direct {v1}, Lcom/kannova/app/AirScanner;->fail()V

    return-void

    .line 136
    :cond_d1
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AF_AVAILABLE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v9, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    if-eqz v0, :cond_ec

    .line 137
    array-length v2, v0

    const/4 v4, 0x0

    :goto_dd
    if-ge v4, v2, :cond_ec

    aget v5, v0, v4

    const/4 v7, 0x4

    if-ne v5, v7, :cond_e8

    const/4 v5, 0x1

    .line 138
    iput-boolean v5, v1, Lcom/kannova/app/AirScanner;->continuousFocus:Z

    goto :goto_e9

    :cond_e8
    const/4 v5, 0x1

    :goto_e9
    add-int/lit8 v4, v4, 0x1

    goto :goto_dd

    .line 139
    :cond_ec
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_ORIENTATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v9, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_f8

    const/4 v4, 0x0

    goto :goto_fd

    .line 140
    :cond_f8
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v4, v0

    .line 143
    :goto_fd
    iget-object v7, v1, Lcom/kannova/app/AirScanner;->main:Landroid/os/Handler;

    new-instance v0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda2;

    move-object/from16 v2, p1

    move-object/from16 v5, v21

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/AirScanner;Landroid/view/SurfaceHolder;Landroid/util/Size;ILandroid/hardware/camera2/CameraManager;Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_10b
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_7 .. :try_end_10b} :catch_10c
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_10b} :catch_10c

    return-void

    .line 151
    :catch_10c
    invoke-direct/range {p0 .. p0}, Lcom/kannova/app/AirScanner;->fail()V

    return-void
.end method

.method private show()V
    .registers 8

    .line 52
    iget-boolean v0, p0, Lcom/kannova/app/AirScanner;->stopped:Z

    if-eqz v0, :cond_5

    return-void

    .line 53
    :cond_5
    iget-object v0, p0, Lcom/kannova/app/AirScanner;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_11f

    iget-object v0, p0, Lcom/kannova/app/AirScanner;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_17

    goto/16 :goto_11f

    .line 54
    :cond_17
    iget-object v0, p0, Lcom/kannova/app/AirScanner;->activity:Landroid/app/Activity;

    const-string v1, "android.permission.CAMERA"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_28

    const/4 v0, 0x0

    .line 55
    const-string v1, "Allow camera access to scan the pairing code."

    invoke-direct {p0, v0, v1}, Lcom/kannova/app/AirScanner;->finish(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 58
    :cond_28
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/kannova/app/AirScanner;->activity:Landroid/app/Activity;

    const v2, 0x103022e

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/kannova/app/AirScanner;->dialog:Landroid/app/Dialog;

    .line 59
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x2080

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 61
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/kannova/app/AirScanner;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 62
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 63
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v1, -0xe8ebe2

    .line 64
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 65
    iget-object v1, p0, Lcom/kannova/app/AirScanner;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 66
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 67
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/kannova/app/AirScanner;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/kannova/app/AirScanner;->instruction:Landroid/widget/TextView;

    .line 68
    const-string v3, "Scan the QR code shown in Air Remote on the receiving device."

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    iget-object v2, p0, Lcom/kannova/app/AirScanner;->instruction:Landroid/widget/TextView;

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 70
    iget-object v2, p0, Lcom/kannova/app/AirScanner;->instruction:Landroid/widget/TextView;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v4, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 71
    iget-object v1, p0, Lcom/kannova/app/AirScanner;->instruction:Landroid/widget/TextView;

    const v2, -0xc1201

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 72
    iget-object v1, p0, Lcom/kannova/app/AirScanner;->instruction:Landroid/widget/TextView;

    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 73
    iget-object v1, p0, Lcom/kannova/app/AirScanner;->instruction:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x1

    invoke-direct {v2, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/kannova/app/AirScanner;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 75
    new-instance v2, Landroid/view/SurfaceView;

    iget-object v5, p0, Lcom/kannova/app/AirScanner;->activity:Landroid/app/Activity;

    invoke-direct {v2, v5}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/kannova/app/AirScanner;->preview:Landroid/view/SurfaceView;

    .line 76
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v6, v6, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v6, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    new-instance v1, Landroid/widget/Button;

    iget-object v2, p0, Lcom/kannova/app/AirScanner;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 79
    const-string v2, "Cancel"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const v2, -0x1a2701

    .line 80
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 81
    new-instance v2, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0}, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda10;-><init>(Lcom/kannova/app/AirScanner;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 83
    iget-object v1, p0, Lcom/kannova/app/AirScanner;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 84
    iget-object v0, p0, Lcom/kannova/app/AirScanner;->dialog:Landroid/app/Dialog;

    new-instance v1, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda11;-><init>(Lcom/kannova/app/AirScanner;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 85
    iget-object v0, p0, Lcom/kannova/app/AirScanner;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 86
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/AirScanner;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/kannova/app/AirScanner;->worker:Landroid/os/Handler;

    .line 87
    iget-object v0, p0, Lcom/kannova/app/AirScanner;->preview:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/AirScanner$1;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirScanner$1;-><init>(Lcom/kannova/app/AirScanner;)V

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 99
    iget-object v0, p0, Lcom/kannova/app/AirScanner;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/AirScanner;->timeout:Ljava/lang/Runnable;

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 100
    :try_start_115
    iget-object v0, p0, Lcom/kannova/app/AirScanner;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    :try_end_11a
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_115 .. :try_end_11a} :catch_11b

    return-void

    .line 101
    :catch_11b
    invoke-virtual {p0}, Lcom/kannova/app/AirScanner;->close()V

    return-void

    .line 53
    :cond_11f
    :goto_11f
    invoke-virtual {p0}, Lcom/kannova/app/AirScanner;->close()V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2

    const/4 v0, 0x0

    .line 232
    invoke-direct {p0, v0, v0}, Lcom/kannova/app/AirScanner;->finish(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$fail$8$com-kannova-app-AirScanner()V
    .registers 3

    .line 0
    const/4 v0, 0x0

    .line 229
    const-string v1, "Camera unavailable. Try again or use the pairing link."

    invoke-direct {p0, v0, v1}, Lcom/kannova/app/AirScanner;->finish(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$finish$9$com-kannova-app-AirScanner()V
    .registers 3

    .line 241
    :try_start_0
    iget-object v0, p0, Lcom/kannova/app/AirScanner;->device:Landroid/hardware/camera2/CameraDevice;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraDevice;->close()V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_19

    .line 243
    :cond_7
    iget-object v0, p0, Lcom/kannova/app/AirScanner;->reader:Landroid/media/ImageReader;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V

    .line 244
    :cond_e
    iget-object v0, p0, Lcom/kannova/app/AirScanner;->decoder:Lcom/kannova/app/AirScannerFrame;

    invoke-virtual {v0}, Lcom/kannova/app/AirScannerFrame;->clear()V

    .line 245
    iget-object v0, p0, Lcom/kannova/app/AirScanner;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    return-void

    :catchall_19
    move-exception v0

    .line 243
    iget-object v1, p0, Lcom/kannova/app/AirScanner;->reader:Landroid/media/ImageReader;

    if-eqz v1, :cond_21

    invoke-virtual {v1}, Landroid/media/ImageReader;->close()V

    .line 244
    :cond_21
    iget-object v1, p0, Lcom/kannova/app/AirScanner;->decoder:Lcom/kannova/app/AirScannerFrame;

    invoke-virtual {v1}, Lcom/kannova/app/AirScannerFrame;->clear()V

    .line 245
    iget-object v1, p0, Lcom/kannova/app/AirScanner;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 246
    throw v0
.end method

.method synthetic lambda$new$0$com-kannova-app-AirScanner()V
    .registers 3

    .line 0
    const/4 v0, 0x0

    .line 27
    const-string v1, "Scan timed out. Ask the receiver for a fresh code."

    invoke-direct {p0, v0, v1}, Lcom/kannova/app/AirScanner;->finish(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$read$6$com-kannova-app-AirScanner(Ljava/lang/String;)V
    .registers 3

    .line 0
    const/4 v0, 0x0

    .line 218
    invoke-direct {p0, p1, v0}, Lcom/kannova/app/AirScanner;->finish(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$read$7$com-kannova-app-AirScanner()V
    .registers 3

    .line 222
    iget-boolean v0, p0, Lcom/kannova/app/AirScanner;->stopped:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/kannova/app/AirScanner;->instruction:Landroid/widget/TextView;

    const-string v1, "Use a current Air Remote QR code from the receiving device."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_b
    return-void
.end method

.method synthetic lambda$selectCamera$3$com-kannova-app-AirScanner(Landroid/util/Size;ILandroid/view/View;IIIIIIII)V
    .registers 12

    .line 147
    invoke-direct {p0, p3, p1, p2}, Lcom/kannova/app/AirScanner;->fit(Landroid/view/View;Landroid/util/Size;I)V

    return-void
.end method

.method synthetic lambda$selectCamera$4$com-kannova-app-AirScanner(Landroid/hardware/camera2/CameraManager;Ljava/lang/String;Landroid/view/SurfaceHolder;Landroid/util/Size;)V
    .registers 5

    .line 149
    invoke-interface {p3}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/kannova/app/AirScanner;->open(Landroid/hardware/camera2/CameraManager;Ljava/lang/String;Landroid/view/Surface;Landroid/util/Size;)V

    return-void
.end method

.method synthetic lambda$selectCamera$5$com-kannova-app-AirScanner(Landroid/view/SurfaceHolder;Landroid/util/Size;ILandroid/hardware/camera2/CameraManager;Ljava/lang/String;)V
    .registers 12

    .line 144
    iget-boolean v0, p0, Lcom/kannova/app/AirScanner;->stopped:Z

    if-nez v0, :cond_3d

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_3d

    .line 145
    :cond_f
    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {p2}, Landroid/util/Size;->getHeight()I

    move-result v1

    invoke-interface {p1, v0, v1}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    .line 146
    iget-object v0, p0, Lcom/kannova/app/AirScanner;->preview:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 147
    new-instance v1, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p2, p3}, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda7;-><init>(Lcom/kannova/app/AirScanner;Landroid/util/Size;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 148
    invoke-direct {p0, v0, p2, p3}, Lcom/kannova/app/AirScanner;->fit(Landroid/view/View;Landroid/util/Size;I)V

    .line 149
    iget-object p3, p0, Lcom/kannova/app/AirScanner;->worker:Landroid/os/Handler;

    new-instance v0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda8;

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v2, p4

    move-object v3, p5

    invoke-direct/range {v0 .. v5}, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda8;-><init>(Lcom/kannova/app/AirScanner;Landroid/hardware/camera2/CameraManager;Ljava/lang/String;Landroid/view/SurfaceHolder;Landroid/util/Size;)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 144
    :cond_3d
    :goto_3d
    invoke-virtual {p0}, Lcom/kannova/app/AirScanner;->close()V

    return-void
.end method

.method synthetic lambda$show$1$com-kannova-app-AirScanner(Landroid/view/View;)V
    .registers 2

    .line 81
    invoke-virtual {p0}, Lcom/kannova/app/AirScanner;->close()V

    return-void
.end method

.method synthetic lambda$show$2$com-kannova-app-AirScanner(Landroid/content/DialogInterface;)V
    .registers 2

    .line 84
    invoke-virtual {p0}, Lcom/kannova/app/AirScanner;->close()V

    return-void
.end method
