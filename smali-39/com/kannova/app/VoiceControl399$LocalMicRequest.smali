.class final Lcom/kannova/app/VoiceControl399$LocalMicRequest;
.super Ljava/lang/Object;
.source "VoiceControl399.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/VoiceControl399;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "LocalMicRequest"
.end annotation


# instance fields
.field final code:I

.field final deadline:J

.field final document:Lcom/kannova/app/VoicePolicy399$Document;

.field final expire:Ljava/lang/Runnable;

.field final once:Lcom/kannova/app/VoicePolicy399$Once;

.field requested:Z

.field final retry:Ljava/lang/Runnable;

.field final synthetic this$0:Lcom/kannova/app/VoiceControl399;


# direct methods
.method constructor <init>(Lcom/kannova/app/VoiceControl399;ILcom/kannova/app/VoicePolicy399$Document;)V
    .registers 8

    .line 278
    iput-object p1, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 276
    new-instance p1, Lcom/kannova/app/VoicePolicy399$Once;

    invoke-direct {p1}, Lcom/kannova/app/VoicePolicy399$Once;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->once:Lcom/kannova/app/VoicePolicy399$Once;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0xbb8

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->deadline:J

    .line 277
    new-instance p1, Lcom/kannova/app/VoiceControl399$LocalMicRequest$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/kannova/app/VoiceControl399$LocalMicRequest$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/VoiceControl399$LocalMicRequest;)V

    iput-object p1, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->retry:Ljava/lang/Runnable;

    new-instance p1, Lcom/kannova/app/VoiceControl399$LocalMicRequest$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/kannova/app/VoiceControl399$LocalMicRequest$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/VoiceControl399$LocalMicRequest;)V

    iput-object p1, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->expire:Ljava/lang/Runnable;

    .line 278
    iput p2, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->code:I

    iput-object p3, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->document:Lcom/kannova/app/VoicePolicy399$Document;

    return-void
.end method


# virtual methods
.method finish(Z)V
    .registers 4

    .line 290
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->once:Lcom/kannova/app/VoicePolicy399$Once;

    invoke-virtual {v0}, Lcom/kannova/app/VoicePolicy399$Once;->take()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$2(Lcom/kannova/app/VoiceControl399;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->retry:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$2(Lcom/kannova/app/VoiceControl399;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->expire:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 291
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->localMic:Lcom/kannova/app/VoiceControl399$LocalMicRequest;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$10(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/VoiceControl399$LocalMicRequest;

    move-result-object v0

    if-ne v0, p0, :cond_2d

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/kannova/app/VoiceControl399;->access$11(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoiceControl399$LocalMicRequest;)V

    .line 292
    :cond_2d
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->document:Lcom/kannova/app/VoicePolicy399$Document;

    # invokes: Lcom/kannova/app/VoiceControl399;->current(Lcom/kannova/app/VoicePolicy399$Document;)Z
    invoke-static {v0, v1}, Lcom/kannova/app/VoiceControl399;->access$0(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoicePolicy399$Document;)Z

    move-result v0

    if-eqz v0, :cond_47

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$1(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/MainActivity;

    move-result-object v0

    if-eqz p1, :cond_42

    const-string p1, "Microphone permission granted. Reopen Audio tests to run the local check."

    goto :goto_44

    :cond_42
    const-string p1, "Microphone permission was not granted."

    :goto_44
    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 293
    :cond_47
    return-void
.end method

.method synthetic lambda$1$com-kannova-app-VoiceControl399$LocalMicRequest()V
    .registers 2

    .line 277
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->finish(Z)V

    return-void
.end method

.method result([Ljava/lang/String;[I)V
    .registers 5

    .line 287
    iget-boolean v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->requested:Z

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->document:Lcom/kannova/app/VoicePolicy399$Document;

    # invokes: Lcom/kannova/app/VoiceControl399;->current(Lcom/kannova/app/VoicePolicy399$Document;)Z
    invoke-static {v0, v1}, Lcom/kannova/app/VoiceControl399;->access$0(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoicePolicy399$Document;)Z

    move-result v0

    if-eqz v0, :cond_24

    const-string v0, "android.permission.RECORD_AUDIO"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p1, p2}, Lcom/kannova/app/VoicePolicy399;->grantedResult([Ljava/lang/String;[Ljava/lang/String;[I)Z

    move-result p1

    if-eqz p1, :cond_24

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # invokes: Lcom/kannova/app/VoiceControl399;->osGrant(Ljava/lang/String;)Z
    invoke-static {p1, v0}, Lcom/kannova/app/VoiceControl399;->access$8(Lcom/kannova/app/VoiceControl399;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_24

    const/4 p1, 0x1

    goto :goto_25

    :cond_24
    const/4 p1, 0x0

    :goto_25
    invoke-virtual {p0, p1}, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->finish(Z)V

    .line 288
    return-void
.end method

.method startWhenFocused()V
    .registers 7

    .line 280
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->once:Lcom/kannova/app/VoicePolicy399$Once;

    invoke-virtual {v0}, Lcom/kannova/app/VoicePolicy399$Once;->pending()Z

    move-result v0

    if-eqz v0, :cond_69

    iget-boolean v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->requested:Z

    if-eqz v0, :cond_d

    goto :goto_69

    .line 281
    :cond_d
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->document:Lcom/kannova/app/VoicePolicy399$Document;

    # invokes: Lcom/kannova/app/VoiceControl399;->current(Lcom/kannova/app/VoicePolicy399$Document;)Z
    invoke-static {v0, v1}, Lcom/kannova/app/VoiceControl399;->access$0(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoicePolicy399$Document;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_65

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->deadline:J

    cmp-long v0, v2, v4

    if-ltz v0, :cond_23

    goto :goto_65

    .line 282
    :cond_23
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$1(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/MainActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->hasWindowFocus()Z

    move-result v0

    if-nez v0, :cond_3d

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$2(Lcom/kannova/app/VoiceControl399;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->retry:Ljava/lang/Runnable;

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 283
    :cond_3d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->requested:Z

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$2(Lcom/kannova/app/VoiceControl399;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->expire:Ljava/lang/Runnable;

    const-wide/32 v3, 0xea60

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 284
    :try_start_4e
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$1(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/MainActivity;

    move-result-object v0

    const-string v2, "android.permission.RECORD_AUDIO"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->code:I

    invoke-virtual {v0, v2, v3}, Lcom/kannova/app/MainActivity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_5f
    .catch Ljava/lang/RuntimeException; {:try_start_4e .. :try_end_5f} :catch_60

    goto :goto_64

    :catch_60
    move-exception v0

    invoke-virtual {p0, v1}, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->finish(Z)V

    .line 285
    :goto_64
    return-void

    .line 281
    :cond_65
    :goto_65
    invoke-virtual {p0, v1}, Lcom/kannova/app/VoiceControl399$LocalMicRequest;->finish(Z)V

    return-void

    .line 280
    :cond_69
    :goto_69
    return-void
.end method
