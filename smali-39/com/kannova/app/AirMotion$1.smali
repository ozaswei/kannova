.class Lcom/kannova/app/AirMotion$1;
.super Ljava/lang/Object;
.source "AirMotion.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/AirMotion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/AirMotion;


# direct methods
.method constructor <init>(Lcom/kannova/app/AirMotion;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 79
    iput-object p1, p0, Lcom/kannova/app/AirMotion$1;->this$0:Lcom/kannova/app/AirMotion;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 81
    iget-object v0, p0, Lcom/kannova/app/AirMotion$1;->this$0:Lcom/kannova/app/AirMotion;

    # getter for: Lcom/kannova/app/AirMotion;->active:Z
    invoke-static {v0}, Lcom/kannova/app/AirMotion;->access$000(Lcom/kannova/app/AirMotion;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 82
    :cond_9
    iget-object v0, p0, Lcom/kannova/app/AirMotion$1;->this$0:Lcom/kannova/app/AirMotion;

    # getter for: Lcom/kannova/app/AirMotion;->lastIntent:J
    invoke-static {v0}, Lcom/kannova/app/AirMotion;->access$100(Lcom/kannova/app/AirMotion;)J

    move-result-wide v0

    iget-object v2, p0, Lcom/kannova/app/AirMotion$1;->this$0:Lcom/kannova/app/AirMotion;

    # getter for: Lcom/kannova/app/AirMotion;->dialog:Landroid/app/AlertDialog;
    invoke-static {v2}, Lcom/kannova/app/AirMotion;->access$200(Lcom/kannova/app/AirMotion;)Landroid/app/AlertDialog;

    move-result-object v2

    if-eqz v2, :cond_1b

    const-wide/32 v2, 0xea60

    goto :goto_21

    :cond_1b
    iget-object v2, p0, Lcom/kannova/app/AirMotion$1;->this$0:Lcom/kannova/app/AirMotion;

    # getter for: Lcom/kannova/app/AirMotion;->timeout:J
    invoke-static {v2}, Lcom/kannova/app/AirMotion;->access$300(Lcom/kannova/app/AirMotion;)J

    move-result-wide v2

    :goto_21
    add-long/2addr v0, v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 83
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_33

    iget-object v0, p0, Lcom/kannova/app/AirMotion$1;->this$0:Lcom/kannova/app/AirMotion;

    invoke-virtual {v0}, Lcom/kannova/app/AirMotion;->disable()V

    goto :goto_3c

    .line 84
    :cond_33
    iget-object v2, p0, Lcom/kannova/app/AirMotion$1;->this$0:Lcom/kannova/app/AirMotion;

    # getter for: Lcom/kannova/app/AirMotion;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lcom/kannova/app/AirMotion;->access$400(Lcom/kannova/app/AirMotion;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 85
    :goto_3c
    return-void
.end method
