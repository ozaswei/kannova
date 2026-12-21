.class Lcom/kannova/app/AirScanner$2;
.super Landroid/hardware/camera2/CameraDevice$StateCallback;
.source "AirScanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/AirScanner;->open(Landroid/hardware/camera2/CameraManager;Ljava/lang/String;Landroid/view/Surface;Landroid/util/Size;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/AirScanner;

.field final synthetic val$surface:Landroid/view/Surface;


# direct methods
.method constructor <init>(Lcom/kannova/app/AirScanner;Landroid/view/Surface;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 175
    iput-object p1, p0, Lcom/kannova/app/AirScanner$2;->this$0:Lcom/kannova/app/AirScanner;

    iput-object p2, p0, Lcom/kannova/app/AirScanner$2;->val$surface:Landroid/view/Surface;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraDevice$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onOpened$0$com-kannova-app-AirScanner$2(Landroid/hardware/camera2/CameraDevice;Landroid/view/Surface;)V
    .registers 4

    .line 177
    iget-object v0, p0, Lcom/kannova/app/AirScanner$2;->this$0:Lcom/kannova/app/AirScanner;

    # invokes: Lcom/kannova/app/AirScanner;->configure(Landroid/hardware/camera2/CameraDevice;Landroid/view/Surface;)V
    invoke-static {v0, p1, p2}, Lcom/kannova/app/AirScanner;->access$600(Lcom/kannova/app/AirScanner;Landroid/hardware/camera2/CameraDevice;Landroid/view/Surface;)V

    return-void
.end method

.method public onDisconnected(Landroid/hardware/camera2/CameraDevice;)V
    .registers 2

    .line 179
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    iget-object p1, p0, Lcom/kannova/app/AirScanner$2;->this$0:Lcom/kannova/app/AirScanner;

    # invokes: Lcom/kannova/app/AirScanner;->fail()V
    invoke-static {p1}, Lcom/kannova/app/AirScanner;->access$500(Lcom/kannova/app/AirScanner;)V

    return-void
.end method

.method public onError(Landroid/hardware/camera2/CameraDevice;I)V
    .registers 3

    .line 180
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    iget-object p1, p0, Lcom/kannova/app/AirScanner$2;->this$0:Lcom/kannova/app/AirScanner;

    # invokes: Lcom/kannova/app/AirScanner;->fail()V
    invoke-static {p1}, Lcom/kannova/app/AirScanner;->access$500(Lcom/kannova/app/AirScanner;)V

    return-void
.end method

.method public onOpened(Landroid/hardware/camera2/CameraDevice;)V
    .registers 5

    .line 177
    iget-object v0, p0, Lcom/kannova/app/AirScanner$2;->this$0:Lcom/kannova/app/AirScanner;

    # getter for: Lcom/kannova/app/AirScanner;->stopped:Z
    invoke-static {v0}, Lcom/kannova/app/AirScanner;->access$100(Lcom/kannova/app/AirScanner;)Z

    move-result v0

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/kannova/app/AirScanner$2;->this$0:Lcom/kannova/app/AirScanner;

    # getter for: Lcom/kannova/app/AirScanner;->worker:Landroid/os/Handler;
    invoke-static {v0}, Lcom/kannova/app/AirScanner;->access$200(Lcom/kannova/app/AirScanner;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/AirScanner$2;->val$surface:Landroid/view/Surface;

    new-instance v2, Lcom/kannova/app/AirScanner$2$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, v1}, Lcom/kannova/app/AirScanner$2$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/AirScanner$2;Landroid/hardware/camera2/CameraDevice;Landroid/view/Surface;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_1c

    goto :goto_1d

    :cond_1c
    return-void

    :cond_1d
    :goto_1d
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    return-void
.end method
