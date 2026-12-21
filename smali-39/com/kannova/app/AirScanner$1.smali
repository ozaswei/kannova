.class Lcom/kannova/app/AirScanner$1;
.super Ljava/lang/Object;
.source "AirScanner.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/AirScanner;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/AirScanner;


# direct methods
.method constructor <init>(Lcom/kannova/app/AirScanner;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 87
    iput-object p1, p0, Lcom/kannova/app/AirScanner$1;->this$0:Lcom/kannova/app/AirScanner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$surfaceCreated$0$com-kannova-app-AirScanner$1(Landroid/view/SurfaceHolder;)V
    .registers 3

    .line 91
    iget-object v0, p0, Lcom/kannova/app/AirScanner$1;->this$0:Lcom/kannova/app/AirScanner;

    # invokes: Lcom/kannova/app/AirScanner;->selectCamera(Landroid/view/SurfaceHolder;)V
    invoke-static {v0, p1}, Lcom/kannova/app/AirScanner;->access$400(Lcom/kannova/app/AirScanner;Landroid/view/SurfaceHolder;)V

    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 5

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 4

    .line 89
    iget-object v0, p0, Lcom/kannova/app/AirScanner$1;->this$0:Lcom/kannova/app/AirScanner;

    # getter for: Lcom/kannova/app/AirScanner;->opening:Z
    invoke-static {v0}, Lcom/kannova/app/AirScanner;->access$000(Lcom/kannova/app/AirScanner;)Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/kannova/app/AirScanner$1;->this$0:Lcom/kannova/app/AirScanner;

    # getter for: Lcom/kannova/app/AirScanner;->stopped:Z
    invoke-static {v0}, Lcom/kannova/app/AirScanner;->access$100(Lcom/kannova/app/AirScanner;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_25

    .line 90
    :cond_11
    iget-object v0, p0, Lcom/kannova/app/AirScanner$1;->this$0:Lcom/kannova/app/AirScanner;

    const/4 v1, 0x1

    # setter for: Lcom/kannova/app/AirScanner;->opening:Z
    invoke-static {v0, v1}, Lcom/kannova/app/AirScanner;->access$002(Lcom/kannova/app/AirScanner;Z)Z

    .line 91
    iget-object v0, p0, Lcom/kannova/app/AirScanner$1;->this$0:Lcom/kannova/app/AirScanner;

    # getter for: Lcom/kannova/app/AirScanner;->worker:Landroid/os/Handler;
    invoke-static {v0}, Lcom/kannova/app/AirScanner;->access$200(Lcom/kannova/app/AirScanner;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/AirScanner$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/AirScanner$1$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/AirScanner$1;Landroid/view/SurfaceHolder;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_25
    :goto_25
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .registers 4

    .line 96
    iget-object p1, p0, Lcom/kannova/app/AirScanner$1;->this$0:Lcom/kannova/app/AirScanner;

    # getter for: Lcom/kannova/app/AirScanner;->main:Landroid/os/Handler;
    invoke-static {p1}, Lcom/kannova/app/AirScanner;->access$300(Lcom/kannova/app/AirScanner;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/kannova/app/AirScanner$1;->this$0:Lcom/kannova/app/AirScanner;

    new-instance v1, Lcom/kannova/app/AirScanner$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/kannova/app/AirScanner$1$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/AirScanner;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
