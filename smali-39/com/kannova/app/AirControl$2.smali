.class Lcom/kannova/app/AirControl$2;
.super Ljava/lang/Object;
.source "AirControl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/AirControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/AirControl;


# direct methods
.method constructor <init>(Lcom/kannova/app/AirControl;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 299
    iput-object p1, p0, Lcom/kannova/app/AirControl$2;->this$0:Lcom/kannova/app/AirControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 301
    iget-object v0, p0, Lcom/kannova/app/AirControl$2;->this$0:Lcom/kannova/app/AirControl;

    iget-boolean v0, v0, Lcom/kannova/app/AirControl;->connected:Z

    if-eqz v0, :cond_3e

    iget-object v0, p0, Lcom/kannova/app/AirControl$2;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->paused:Z
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$200(Lcom/kannova/app/AirControl;)Z

    move-result v0

    if-nez v0, :cond_3e

    iget-object v0, p0, Lcom/kannova/app/AirControl$2;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->direction:I
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$600(Lcom/kannova/app/AirControl;)I

    move-result v0

    if-nez v0, :cond_17

    goto :goto_3e

    .line 302
    :cond_17
    iget-object v0, p0, Lcom/kannova/app/AirControl$2;->this$0:Lcom/kannova/app/AirControl;

    iget v1, v0, Lcom/kannova/app/AirControl;->step:I

    iget-object v2, p0, Lcom/kannova/app/AirControl$2;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->direction:I
    invoke-static {v2}, Lcom/kannova/app/AirControl;->access$600(Lcom/kannova/app/AirControl;)I

    move-result v2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-object v5, p0, Lcom/kannova/app/AirControl$2;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->started:J
    invoke-static {v5}, Lcom/kannova/app/AirControl;->access$700(Lcom/kannova/app/AirControl;)J

    move-result-wide v5

    sub-long/2addr v3, v5

    invoke-static {v1, v2, v3, v4}, Lcom/kannova/app/AirPanelPolicy;->scroll(IIJ)D

    move-result-wide v1

    # invokes: Lcom/kannova/app/AirControl;->scroll(D)V
    invoke-static {v0, v1, v2}, Lcom/kannova/app/AirControl;->access$800(Lcom/kannova/app/AirControl;D)V

    .line 303
    iget-object v0, p0, Lcom/kannova/app/AirControl$2;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->main:Landroid/os/Handler;
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$500(Lcom/kannova/app/AirControl;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x54

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3e
    :goto_3e
    return-void
.end method
