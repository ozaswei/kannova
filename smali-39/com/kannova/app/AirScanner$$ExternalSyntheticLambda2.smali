.class public final synthetic Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirScanner;

.field public final synthetic f$1:Landroid/view/SurfaceHolder;

.field public final synthetic f$2:Landroid/util/Size;

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/hardware/camera2/CameraManager;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirScanner;Landroid/view/SurfaceHolder;Landroid/util/Size;ILandroid/hardware/camera2/CameraManager;Ljava/lang/String;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda2;->f$0:Lcom/kannova/app/AirScanner;

    iput-object p2, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda2;->f$1:Landroid/view/SurfaceHolder;

    iput-object p3, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda2;->f$2:Landroid/util/Size;

    iput p4, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda2;->f$3:I

    iput-object p5, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda2;->f$4:Landroid/hardware/camera2/CameraManager;

    iput-object p6, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda2;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda2;->f$0:Lcom/kannova/app/AirScanner;

    iget-object v1, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda2;->f$1:Landroid/view/SurfaceHolder;

    iget-object v2, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda2;->f$2:Landroid/util/Size;

    iget v3, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda2;->f$3:I

    iget-object v4, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda2;->f$4:Landroid/hardware/camera2/CameraManager;

    iget-object v5, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda2;->f$5:Ljava/lang/String;

    invoke-virtual/range {v0 .. v5}, Lcom/kannova/app/AirScanner;->lambda$selectCamera$5$com-kannova-app-AirScanner(Landroid/view/SurfaceHolder;Landroid/util/Size;ILandroid/hardware/camera2/CameraManager;Ljava/lang/String;)V

    return-void
.end method
