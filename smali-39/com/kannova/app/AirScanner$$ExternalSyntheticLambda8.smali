.class public final synthetic Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirScanner;

.field public final synthetic f$1:Landroid/hardware/camera2/CameraManager;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/view/SurfaceHolder;

.field public final synthetic f$4:Landroid/util/Size;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirScanner;Landroid/hardware/camera2/CameraManager;Ljava/lang/String;Landroid/view/SurfaceHolder;Landroid/util/Size;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda8;->f$0:Lcom/kannova/app/AirScanner;

    iput-object p2, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda8;->f$1:Landroid/hardware/camera2/CameraManager;

    iput-object p3, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda8;->f$3:Landroid/view/SurfaceHolder;

    iput-object p5, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda8;->f$4:Landroid/util/Size;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda8;->f$0:Lcom/kannova/app/AirScanner;

    iget-object v1, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda8;->f$1:Landroid/hardware/camera2/CameraManager;

    iget-object v2, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda8;->f$3:Landroid/view/SurfaceHolder;

    iget-object v4, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda8;->f$4:Landroid/util/Size;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/kannova/app/AirScanner;->lambda$selectCamera$4$com-kannova-app-AirScanner(Landroid/hardware/camera2/CameraManager;Ljava/lang/String;Landroid/view/SurfaceHolder;Landroid/util/Size;)V

    return-void
.end method
