.class final Lcom/kannova/app/GracefulClose399$Request;
.super Ljava/lang/Object;
.source "GracefulClose399.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/GracefulClose399;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Request"
.end annotation


# instance fields
.field final a:Lcom/kannova/app/MainActivity;

.field cancelSent:Z

.field finishRequested:Z

.field final start:J

.field final task:I


# direct methods
.method constructor <init>(Lcom/kannova/app/MainActivity;I)V
    .registers 5

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/kannova/app/GracefulClose399$Request;->start:J

    .line 57
    iput-object p1, p0, Lcom/kannova/app/GracefulClose399$Request;->a:Lcom/kannova/app/MainActivity;

    iput p2, p0, Lcom/kannova/app/GracefulClose399$Request;->task:I

    return-void
.end method


# virtual methods
.method poll()V
    .registers 7

    .line 59
    # getter for: Lcom/kannova/app/GracefulClose399;->closing:Ljava/util/Map;
    invoke-static {}, Lcom/kannova/app/GracefulClose399;->access$0()Ljava/util/Map;

    move-result-object v0

    iget v1, p0, Lcom/kannova/app/GracefulClose399$Request;->task:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_11

    return-void

    .line 60
    :cond_11
    iget-object v0, p0, Lcom/kannova/app/GracefulClose399$Request;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_e3

    iget-object v0, p0, Lcom/kannova/app/GracefulClose399$Request;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_23

    goto/16 :goto_e3

    .line 63
    :cond_23
    iget v0, p0, Lcom/kannova/app/GracefulClose399$Request;->task:I

    invoke-static {v0}, Lcom/kannova/app/GracefulClose399;->busy(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_ad

    .line 64
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/kannova/app/GracefulClose399$Request;->start:J

    sub-long/2addr v2, v4

    .line 65
    const-wide/32 v4, 0x1d4c0

    cmp-long v0, v2, v4

    if-ltz v0, :cond_82

    iget-boolean v0, p0, Lcom/kannova/app/GracefulClose399$Request;->cancelSent:Z

    if-nez v0, :cond_82

    .line 66
    iput-boolean v1, p0, Lcom/kannova/app/GracefulClose399$Request;->cancelSent:Z

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    # getter for: Lcom/kannova/app/GracefulClose399;->live:Ljava/util/Map;
    invoke-static {}, Lcom/kannova/app/GracefulClose399;->access$1()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_51
    :goto_51
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_58

    goto :goto_82

    :cond_58
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 68
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget v5, p0, Lcom/kannova/app/GracefulClose399$Request;->task:I

    if-ne v4, v5, :cond_51

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/kannova/app/MainActivity;

    invoke-static {v4}, Lcom/kannova/app/Upstream399;->busy(Lcom/kannova/app/MainActivity;)Z

    move-result v4

    if-eqz v4, :cond_51

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kannova/app/MainActivity;

    invoke-static {v1}, Lcom/kannova/app/Upstream399;->cancelPending(Lcom/kannova/app/MainActivity;)V

    goto :goto_51

    .line 70
    :cond_82
    :goto_82
    const-wide/32 v0, 0x249f0

    cmp-long v0, v2, v0

    if-ltz v0, :cond_9e

    .line 71
    # getter for: Lcom/kannova/app/GracefulClose399;->closing:Ljava/util/Map;
    invoke-static {}, Lcom/kannova/app/GracefulClose399;->access$0()Ljava/util/Map;

    move-result-object v0

    iget v1, p0, Lcom/kannova/app/GracefulClose399$Request;->task:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    iget-object v0, p0, Lcom/kannova/app/GracefulClose399$Request;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Extension operation has not confirmed cancellation. Try Close app again after it finishes."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 73
    return-void

    .line 75
    :cond_9e
    # getter for: Lcom/kannova/app/GracefulClose399;->main:Landroid/os/Handler;
    invoke-static {}, Lcom/kannova/app/GracefulClose399;->access$2()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/GracefulClose399$Request$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/kannova/app/GracefulClose399$Request$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/GracefulClose399$Request;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 76
    return-void

    .line 78
    :cond_ad
    iput-boolean v1, p0, Lcom/kannova/app/GracefulClose399$Request;->finishRequested:Z

    .line 79
    const-string v0, "KannovaClose"

    const-string v1, "Explicit close: wait for Activity cleanup"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    :try_start_b6
    iget-object v0, p0, Lcom/kannova/app/GracefulClose399$Request;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isTaskRoot()Z

    move-result v0

    if-eqz v0, :cond_c4

    iget-object v0, p0, Lcom/kannova/app/GracefulClose399$Request;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->finishAndRemoveTask()V

    goto :goto_e2

    .line 82
    :cond_c4
    iget-object v0, p0, Lcom/kannova/app/GracefulClose399$Request;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->finishAffinity()V
    :try_end_c9
    .catch Ljava/lang/RuntimeException; {:try_start_b6 .. :try_end_c9} :catch_ca

    .line 83
    goto :goto_e2

    :catch_ca
    move-exception v0

    .line 84
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/GracefulClose399$Request;->finishRequested:Z

    .line 85
    # getter for: Lcom/kannova/app/GracefulClose399;->closing:Ljava/util/Map;
    invoke-static {}, Lcom/kannova/app/GracefulClose399;->access$0()Ljava/util/Map;

    move-result-object v0

    iget v1, p0, Lcom/kannova/app/GracefulClose399$Request;->task:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    iget-object v0, p0, Lcom/kannova/app/GracefulClose399$Request;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Unable to close this task."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 88
    :goto_e2
    return-void

    .line 61
    :cond_e3
    :goto_e3
    # getter for: Lcom/kannova/app/GracefulClose399;->closing:Ljava/util/Map;
    invoke-static {}, Lcom/kannova/app/GracefulClose399;->access$0()Ljava/util/Map;

    move-result-object v0

    iget v1, p0, Lcom/kannova/app/GracefulClose399$Request;->task:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
