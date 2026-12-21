.class public final synthetic Lcom/kannova/app/AirScanner$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirScanner$1;

.field public final synthetic f$1:Landroid/view/SurfaceHolder;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirScanner$1;Landroid/view/SurfaceHolder;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirScanner$1$$ExternalSyntheticLambda0;->f$0:Lcom/kannova/app/AirScanner$1;

    iput-object p2, p0, Lcom/kannova/app/AirScanner$1$$ExternalSyntheticLambda0;->f$1:Landroid/view/SurfaceHolder;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirScanner$1$$ExternalSyntheticLambda0;->f$0:Lcom/kannova/app/AirScanner$1;

    iget-object v1, p0, Lcom/kannova/app/AirScanner$1$$ExternalSyntheticLambda0;->f$1:Landroid/view/SurfaceHolder;

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirScanner$1;->lambda$surfaceCreated$0$com-kannova-app-AirScanner$1(Landroid/view/SurfaceHolder;)V

    return-void
.end method
