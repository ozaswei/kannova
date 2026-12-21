.class final Lcom/kannova/app/VoiceControl399$AndroidRequest;
.super Ljava/lang/Object;
.source "VoiceControl399.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/VoiceControl399;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "AndroidRequest"
.end annotation


# instance fields
.field final callback:Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;

.field final code:I

.field final document:Lcom/kannova/app/VoicePolicy399$Document;

.field final expiry:Ljava/lang/Runnable;

.field final focusDeadline:J

.field final focusRetry:Ljava/lang/Runnable;

.field final once:Lcom/kannova/app/VoicePolicy399$Once;

.field final permissions:[Ljava/lang/String;

.field requested:Z

.field final synthetic this$0:Lcom/kannova/app/VoiceControl399;


# direct methods
.method constructor <init>(Lcom/kannova/app/VoiceControl399;ILcom/kannova/app/VoicePolicy399$Document;[Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;)V
    .registers 10

    .line 123
    iput-object p1, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    new-instance p1, Lcom/kannova/app/VoicePolicy399$Once;

    invoke-direct {p1}, Lcom/kannova/app/VoicePolicy399$Once;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->once:Lcom/kannova/app/VoicePolicy399$Once;

    .line 120
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0xbb8

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->focusDeadline:J

    .line 121
    new-instance p1, Lcom/kannova/app/VoiceControl399$AndroidRequest$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/kannova/app/VoiceControl399$AndroidRequest$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/VoiceControl399$AndroidRequest;)V

    iput-object p1, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->focusRetry:Ljava/lang/Runnable;

    new-instance p1, Lcom/kannova/app/VoiceControl399$AndroidRequest$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/kannova/app/VoiceControl399$AndroidRequest$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/VoiceControl399$AndroidRequest;)V

    iput-object p1, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->expiry:Ljava/lang/Runnable;

    .line 123
    iput p2, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->code:I

    iput-object p3, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->document:Lcom/kannova/app/VoicePolicy399$Document;

    iput-object p4, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->permissions:[Ljava/lang/String;

    iput-object p5, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->callback:Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;

    return-void
.end method


# virtual methods
.method finish(Z)V
    .registers 4

    .line 131
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->once:Lcom/kannova/app/VoicePolicy399$Once;

    invoke-virtual {v0}, Lcom/kannova/app/VoicePolicy399$Once;->take()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$2(Lcom/kannova/app/VoiceControl399;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->focusRetry:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$2(Lcom/kannova/app/VoiceControl399;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->expiry:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->android:Lcom/kannova/app/VoiceControl399$AndroidRequest;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$3(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/VoiceControl399$AndroidRequest;

    move-result-object v0

    if-ne v0, p0, :cond_2d

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/kannova/app/VoiceControl399;->access$4(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoiceControl399$AndroidRequest;)V

    :cond_2d
    if-eqz p1, :cond_39

    iget-boolean p1, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->requested:Z

    if-eqz p1, :cond_39

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->callback:Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;

    invoke-interface {p1}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;->grant()V

    goto :goto_3e

    :cond_39
    iget-object p1, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->callback:Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;

    invoke-interface {p1}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;->reject()V

    :goto_3e
    return-void
.end method

.method synthetic lambda$1$com-kannova-app-VoiceControl399$AndroidRequest()V
    .registers 2

    .line 121
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/kannova/app/VoiceControl399$AndroidRequest;->finish(Z)V

    return-void
.end method

.method startWhenFocused()V
    .registers 7

    .line 125
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->once:Lcom/kannova/app/VoicePolicy399$Once;

    invoke-virtual {v0}, Lcom/kannova/app/VoicePolicy399$Once;->pending()Z

    move-result v0

    if-eqz v0, :cond_65

    iget-boolean v0, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->requested:Z

    if-eqz v0, :cond_d

    goto :goto_65

    .line 126
    :cond_d
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->document:Lcom/kannova/app/VoicePolicy399$Document;

    # invokes: Lcom/kannova/app/VoiceControl399;->current(Lcom/kannova/app/VoicePolicy399$Document;)Z
    invoke-static {v0, v1}, Lcom/kannova/app/VoiceControl399;->access$0(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoicePolicy399$Document;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_61

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->focusDeadline:J

    cmp-long v0, v2, v4

    if-ltz v0, :cond_23

    goto :goto_61

    .line 127
    :cond_23
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$1(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/MainActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->hasWindowFocus()Z

    move-result v0

    if-nez v0, :cond_3d

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$2(Lcom/kannova/app/VoiceControl399;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->focusRetry:Ljava/lang/Runnable;

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 128
    :cond_3d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->requested:Z

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$2(Lcom/kannova/app/VoiceControl399;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->expiry:Ljava/lang/Runnable;

    const-wide/32 v3, 0xea60

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 129
    :try_start_4e
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$1(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/MainActivity;

    move-result-object v0

    iget-object v2, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->permissions:[Ljava/lang/String;

    iget v3, p0, Lcom/kannova/app/VoiceControl399$AndroidRequest;->code:I

    invoke-virtual {v0, v2, v3}, Lcom/kannova/app/MainActivity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_5b
    .catch Ljava/lang/RuntimeException; {:try_start_4e .. :try_end_5b} :catch_5c

    goto :goto_60

    :catch_5c
    move-exception v0

    invoke-virtual {p0, v1}, Lcom/kannova/app/VoiceControl399$AndroidRequest;->finish(Z)V

    .line 130
    :goto_60
    return-void

    .line 126
    :cond_61
    :goto_61
    invoke-virtual {p0, v1}, Lcom/kannova/app/VoiceControl399$AndroidRequest;->finish(Z)V

    return-void

    .line 125
    :cond_65
    :goto_65
    return-void
.end method
