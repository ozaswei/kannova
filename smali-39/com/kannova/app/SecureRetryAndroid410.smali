.class final Lcom/kannova/app/SecureRetryAndroid410;
.super Ljava/lang/Object;
.source "SecureRetryAndroid410.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/SecureRetryAndroid410$Api29;
    }
.end annotation


# static fields
.field private static final resolving:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 48
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/kannova/app/SecureRetryAndroid410;->resolving:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$0(Landroid/net/ConnectivityManager;Landroid/net/Network;)Z
    .registers 2

    .line 43
    invoke-static {p0, p1}, Lcom/kannova/app/SecureRetryAndroid410;->sameRoute(Landroid/net/ConnectivityManager;Landroid/net/Network;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$1(Landroid/net/Network;Ljava/lang/String;)[Ljava/net/InetAddress;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 53
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0, p1}, Landroid/net/Network;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object p0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_b

    sget-object p1, Lcom/kannova/app/SecureRetryAndroid410;->resolving:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-object p0

    :catchall_b
    move-exception p0

    sget-object p1, Lcom/kannova/app/SecureRetryAndroid410;->resolving:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw p0
.end method

.method static legacyResolve(Landroid/net/Network;Ljava/lang/String;)[Ljava/net/InetAddress;
    .registers 8

    .line 50
    sget-object v0, Lcom/kannova/app/SecureRetryAndroid410;->resolving:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    const/4 v3, 0x0

    if-nez v0, :cond_c

    return-object v3

    .line 52
    :cond_c
    :try_start_c
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v4, Lcom/kannova/app/SecureRetryAndroid410$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, p1}, Lcom/kannova/app/SecureRetryAndroid410$$ExternalSyntheticLambda1;-><init>(Landroid/net/Network;Ljava/lang/String;)V

    invoke-direct {v0, v4}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 55
    new-instance p0, Ljava/lang/Thread;

    const-string p1, "Kannova DNS check"

    invoke-direct {p0, v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 56
    invoke-virtual {p0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 57
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V
    :try_end_23
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_23} :catch_39

    .line 58
    :try_start_23
    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x4

    invoke-virtual {v0, v4, v5, p0}, Ljava/util/concurrent/FutureTask;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/net/InetAddress;
    :try_end_2d
    .catch Ljava/lang/InterruptedException; {:try_start_23 .. :try_end_2d} :catch_30
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_2d} :catch_2e
    .catch Ljava/lang/RuntimeException; {:try_start_23 .. :try_end_2d} :catch_39

    return-object p0

    .line 60
    :catch_2e
    move-exception p0

    return-object v3

    .line 59
    :catch_30
    move-exception p0

    :try_start_31
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V
    :try_end_38
    .catch Ljava/lang/RuntimeException; {:try_start_31 .. :try_end_38} :catch_39

    return-object v3

    .line 61
    :catch_39
    move-exception p0

    sget-object p0, Lcom/kannova/app/SecureRetryAndroid410;->resolving:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-object v3
.end method

.method static probe(Landroid/content/Context;Ljava/lang/String;)I
    .registers 7

    .line 27
    invoke-static {p1}, Lcom/kannova/app/SecureRetry410;->candidate(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v0

    .line 28
    const/4 v1, 0x4

    if-nez v0, :cond_8

    return v1

    .line 32
    :cond_8
    :try_start_8
    const-class v2, Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    .line 33
    if-nez p0, :cond_13

    return v1

    .line 34
    :cond_13
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v2

    .line 35
    invoke-static {p0, v2}, Lcom/kannova/app/SecureRetryAndroid410;->sameRoute(Landroid/net/ConnectivityManager;Landroid/net/Network;)Z

    move-result v3

    const/4 v4, 0x3

    if-eqz v3, :cond_5d

    invoke-static {v0}, Lcom/kannova/app/SecureRetry410;->directRoute(Ljava/net/URI;)Z

    move-result v1
    :try_end_22
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_22} :catch_5e

    if-nez v1, :cond_25

    goto :goto_5d

    .line 37
    :cond_25
    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/kannova/app/SecureRetry410;->numericIPv4(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1

    .line 38
    if-eqz v1, :cond_36

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/net/InetAddress;

    const/4 v3, 0x0

    aput-object v1, v0, v3

    goto :goto_49

    .line 39
    :cond_36
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v0

    if-lt v1, v3, :cond_45

    invoke-static {v2, v0}, Lcom/kannova/app/SecureRetryAndroid410$Api29;->resolve(Landroid/net/Network;Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v0

    goto :goto_49

    :cond_45
    invoke-static {v2, v0}, Lcom/kannova/app/SecureRetryAndroid410;->legacyResolve(Landroid/net/Network;Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v0

    .line 38
    :goto_49
    nop

    .line 40
    invoke-static {p0, v2}, Lcom/kannova/app/SecureRetryAndroid410;->sameRoute(Landroid/net/ConnectivityManager;Landroid/net/Network;)Z

    move-result v1

    if-nez v1, :cond_51

    return v4

    .line 41
    :cond_51
    nop

    .line 42
    nop

    .line 43
    new-instance v1, Lcom/kannova/app/SecureRetryAndroid410$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v2}, Lcom/kannova/app/SecureRetryAndroid410$$ExternalSyntheticLambda0;-><init>(Landroid/net/ConnectivityManager;Landroid/net/Network;)V

    invoke-static {p1, v0, v1}, Lcom/kannova/app/SecureRetry410;->probeAnswers(Ljava/lang/String;[Ljava/net/InetAddress;Lcom/kannova/app/SecureRetry410$Route;)I

    move-result p0

    return p0

    .line 35
    :cond_5d
    :goto_5d
    return v4

    .line 36
    :catch_5e
    move-exception p0

    return v1
.end method

.method private static sameRoute(Landroid/net/ConnectivityManager;Landroid/net/Network;)Z
    .registers 4

    .line 23
    const/4 v0, 0x0

    if-eqz p1, :cond_17

    :try_start_3
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_17

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getDefaultProxy()Landroid/net/ProxyInfo;

    move-result-object p0
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_11} :catch_15

    if-nez p0, :cond_17

    const/4 p0, 0x1

    return p0

    .line 24
    :catch_15
    move-exception p0

    return v0

    .line 23
    :cond_17
    return v0
.end method
