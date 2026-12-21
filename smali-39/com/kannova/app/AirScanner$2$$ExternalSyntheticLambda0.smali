.class public final synthetic Lcom/kannova/app/AirScanner$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirScanner$2;

.field public final synthetic f$1:Landroid/hardware/camera2/CameraDevice;

.field public final synthetic f$2:Landroid/view/Surface;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirScanner$2;Landroid/hardware/camera2/CameraDevice;Landroid/view/Surface;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirScanner$2$$ExternalSyntheticLambda0;->f$0:Lcom/kannova/app/AirScanner$2;

    iput-object p2, p0, Lcom/kannova/app/AirScanner$2$$ExternalSyntheticLambda0;->f$1:Landroid/hardware/camera2/CameraDevice;

    iput-object p3, p0, Lcom/kannova/app/AirScanner$2$$ExternalSyntheticLambda0;->f$2:Landroid/view/Surface;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirScanner$2$$ExternalSyntheticLambda0;->f$0:Lcom/kannova/app/AirScanner$2;

    iget-object v1, p0, Lcom/kannova/app/AirScanner$2$$ExternalSyntheticLambda0;->f$1:Landroid/hardware/camera2/CameraDevice;

    iget-object v2, p0, Lcom/kannova/app/AirScanner$2$$ExternalSyntheticLambda0;->f$2:Landroid/view/Surface;

    invoke-virtual {v0, v1, v2}, Lcom/kannova/app/AirScanner$2;->lambda$onOpened$0$com-kannova-app-AirScanner$2(Landroid/hardware/camera2/CameraDevice;Landroid/view/Surface;)V

    return-void
.end method
