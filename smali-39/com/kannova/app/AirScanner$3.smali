.class Lcom/kannova/app/AirScanner$3;
.super Landroid/hardware/camera2/CameraCaptureSession$StateCallback;
.source "AirScanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/AirScanner;->configure(Landroid/hardware/camera2/CameraDevice;Landroid/view/Surface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/AirScanner;

.field final synthetic val$camera:Landroid/hardware/camera2/CameraDevice;

.field final synthetic val$images:Landroid/view/Surface;

.field final synthetic val$surface:Landroid/view/Surface;


# direct methods
.method constructor <init>(Lcom/kannova/app/AirScanner;Landroid/hardware/camera2/CameraDevice;Landroid/view/Surface;Landroid/view/Surface;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 191
    iput-object p1, p0, Lcom/kannova/app/AirScanner$3;->this$0:Lcom/kannova/app/AirScanner;

    iput-object p2, p0, Lcom/kannova/app/AirScanner$3;->val$camera:Landroid/hardware/camera2/CameraDevice;

    iput-object p3, p0, Lcom/kannova/app/AirScanner$3;->val$surface:Landroid/view/Surface;

    iput-object p4, p0, Lcom/kannova/app/AirScanner$3;->val$images:Landroid/view/Surface;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 2

    .line 203
    iget-object p1, p0, Lcom/kannova/app/AirScanner$3;->this$0:Lcom/kannova/app/AirScanner;

    # invokes: Lcom/kannova/app/AirScanner;->fail()V
    invoke-static {p1}, Lcom/kannova/app/AirScanner;->access$500(Lcom/kannova/app/AirScanner;)V

    return-void
.end method

.method public onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 5

    .line 193
    iget-object v0, p0, Lcom/kannova/app/AirScanner$3;->this$0:Lcom/kannova/app/AirScanner;

    # getter for: Lcom/kannova/app/AirScanner;->stopped:Z
    invoke-static {v0}, Lcom/kannova/app/AirScanner;->access$100(Lcom/kannova/app/AirScanner;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    return-void

    .line 195
    :cond_c
    :try_start_c
    iget-object v0, p0, Lcom/kannova/app/AirScanner$3;->val$camera:Landroid/hardware/camera2/CameraDevice;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v0

    .line 196
    iget-object v1, p0, Lcom/kannova/app/AirScanner$3;->val$surface:Landroid/view/Surface;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    .line 197
    iget-object v1, p0, Lcom/kannova/app/AirScanner$3;->val$images:Landroid/view/Surface;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    .line 198
    iget-object v1, p0, Lcom/kannova/app/AirScanner$3;->this$0:Lcom/kannova/app/AirScanner;

    # getter for: Lcom/kannova/app/AirScanner;->continuousFocus:Z
    invoke-static {v1}, Lcom/kannova/app/AirScanner;->access$700(Lcom/kannova/app/AirScanner;)Z

    move-result v1

    if-eqz v1, :cond_2f

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x4

    .line 199
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 198
    invoke-virtual {v0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 200
    :cond_2f
    invoke-virtual {v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/AirScanner$3;->this$0:Lcom/kannova/app/AirScanner;

    # getter for: Lcom/kannova/app/AirScanner;->worker:Landroid/os/Handler;
    invoke-static {v1}, Lcom/kannova/app/AirScanner;->access$200(Lcom/kannova/app/AirScanner;)Landroid/os/Handler;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_3d
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_c .. :try_end_3d} :catch_3e
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_3d} :catch_3e

    return-void

    .line 201
    :catch_3e
    iget-object p1, p0, Lcom/kannova/app/AirScanner$3;->this$0:Lcom/kannova/app/AirScanner;

    # invokes: Lcom/kannova/app/AirScanner;->fail()V
    invoke-static {p1}, Lcom/kannova/app/AirScanner;->access$500(Lcom/kannova/app/AirScanner;)V

    return-void
.end method
