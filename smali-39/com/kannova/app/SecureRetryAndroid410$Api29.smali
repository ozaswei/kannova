.class final Lcom/kannova/app/SecureRetryAndroid410$Api29;
.super Ljava/lang/Object;
.source "SecureRetryAndroid410.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/SecureRetryAndroid410;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Api29"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static resolve(Landroid/net/Network;Ljava/lang/String;)[Ljava/net/InetAddress;
    .registers 13

    .line 66
    new-instance v7, Landroid/os/CancellationSignal;

    invoke-direct {v7}, Landroid/os/CancellationSignal;-><init>()V

    .line 67
    new-instance v8, Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x1

    invoke-direct {v8, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 68
    new-instance v9, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v9}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    .line 70
    const/4 v10, 0x0

    :try_start_11
    invoke-static {}, Landroid/net/DnsResolver;->getInstance()Landroid/net/DnsResolver;

    move-result-object v0

    .line 71
    new-instance v4, Lcom/kannova/app/SecureRetryAndroid410$Api29$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lcom/kannova/app/SecureRetryAndroid410$Api29$$ExternalSyntheticLambda0;-><init>()V

    .line 72
    new-instance v6, Lcom/kannova/app/SecureRetryAndroid410$Api29$1;

    invoke-direct {v6, v9, v8}, Lcom/kannova/app/SecureRetryAndroid410$Api29$1;-><init>(Ljava/util/concurrent/atomic/AtomicReference;Ljava/util/concurrent/CountDownLatch;)V

    .line 70
    const/4 v3, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v5, v7

    invoke-virtual/range {v0 .. v6}, Landroid/net/DnsResolver;->query(Landroid/net/Network;Ljava/lang/String;ILjava/util/concurrent/Executor;Landroid/os/CancellationSignal;Landroid/net/DnsResolver$Callback;)V

    .line 79
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v0, 0xfa0

    invoke-virtual {v8, v0, v1, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0
    :try_end_2e
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_2e} :catch_45
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_2e} :catch_40
    .catchall {:try_start_11 .. :try_end_2e} :catchall_3e

    if-nez p0, :cond_34

    .line 83
    invoke-virtual {v7}, Landroid/os/CancellationSignal;->cancel()V

    .line 79
    return-object v10

    .line 80
    :cond_34
    :try_start_34
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/net/InetAddress;
    :try_end_3a
    .catch Ljava/lang/InterruptedException; {:try_start_34 .. :try_end_3a} :catch_45
    .catch Ljava/lang/RuntimeException; {:try_start_34 .. :try_end_3a} :catch_40
    .catchall {:try_start_34 .. :try_end_3a} :catchall_3e

    .line 83
    invoke-virtual {v7}, Landroid/os/CancellationSignal;->cancel()V

    .line 80
    return-object p0

    .line 83
    :catchall_3e
    move-exception p0

    goto :goto_51

    .line 82
    :catch_40
    move-exception p0

    .line 83
    invoke-virtual {v7}, Landroid/os/CancellationSignal;->cancel()V

    .line 82
    return-object v10

    .line 81
    :catch_45
    move-exception p0

    :try_start_46
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V
    :try_end_4d
    .catchall {:try_start_46 .. :try_end_4d} :catchall_3e

    .line 83
    invoke-virtual {v7}, Landroid/os/CancellationSignal;->cancel()V

    .line 81
    return-object v10

    .line 83
    :goto_51
    invoke-virtual {v7}, Landroid/os/CancellationSignal;->cancel()V

    throw p0
.end method
