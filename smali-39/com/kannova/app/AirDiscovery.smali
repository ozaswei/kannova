.class final Lcom/kannova/app/AirDiscovery;
.super Ljava/lang/Object;


# static fields
.field private static final SERVICE:Ljava/lang/String; = "_kannova._tcp."


# instance fields
.field private volatile advertisement:Landroid/net/nsd/NsdManager$RegistrationListener;

.field private volatile closed:Z

.field private volatile discovery:Landroid/net/nsd/NsdManager$DiscoveryListener;

.field private final done:Ljava/util/concurrent/CountDownLatch;

.field private final nsd:Landroid/net/nsd/NsdManager;

.field private volatile resolved:Lcom/kannova/app/AirLinkProtocol$Ticket;

.field private final resolving:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/kannova/app/AirDiscovery;->done:Ljava/util/concurrent/CountDownLatch;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/AirDiscovery;->resolving:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-class v0, Landroid/net/nsd/NsdManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/nsd/NsdManager;

    iput-object p1, p0, Lcom/kannova/app/AirDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    return-void
.end method

.method static synthetic access$0(Lcom/kannova/app/AirDiscovery;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/kannova/app/AirDiscovery;->closed:Z

    return p0
.end method

.method static synthetic access$1(Lcom/kannova/app/AirDiscovery;Landroid/net/nsd/NsdManager$RegistrationListener;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/kannova/app/AirDiscovery;->unregister(Landroid/net/nsd/NsdManager$RegistrationListener;)V

    return-void
.end method

.method static synthetic access$2(Lcom/kannova/app/AirDiscovery;)Ljava/util/concurrent/CountDownLatch;
    .registers 1

    iget-object p0, p0, Lcom/kannova/app/AirDiscovery;->done:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static synthetic access$3(Lcom/kannova/app/AirDiscovery;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    iget-object p0, p0, Lcom/kannova/app/AirDiscovery;->resolving:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$4(Lcom/kannova/app/AirDiscovery;)Landroid/net/nsd/NsdManager;
    .registers 1

    iget-object p0, p0, Lcom/kannova/app/AirDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    return-object p0
.end method

.method static synthetic access$5(Lcom/kannova/app/AirDiscovery;Lcom/kannova/app/AirLinkProtocol$Ticket;)V
    .registers 2

    iput-object p1, p0, Lcom/kannova/app/AirDiscovery;->resolved:Lcom/kannova/app/AirLinkProtocol$Ticket;

    return-void
.end method

.method private static tag([B)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Kannova-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Base64;->getUrlEncoder()Ljava/util/Base64$Encoder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Base64$Encoder;->withoutPadding()Ljava/util/Base64$Encoder;

    move-result-object v1

    invoke-static {p0}, Lcom/kannova/app/AirLinkProtocol;->hash([B)[B

    move-result-object p0

    const/16 v2, 0xc

    invoke-static {p0, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private unregister(Landroid/net/nsd/NsdManager$RegistrationListener;)V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lcom/kannova/app/AirDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    invoke-virtual {v0, p1}, Landroid/net/nsd/NsdManager;->unregisterService(Landroid/net/nsd/NsdManager$RegistrationListener;)V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_5} :catch_5

    :catch_5
    return-void
.end method


# virtual methods
.method declared-synchronized advertise(I[B)V
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/kannova/app/AirDiscovery;->closed:Z

    if-nez v0, :cond_33

    iget-object v0, p0, Lcom/kannova/app/AirDiscovery;->nsd:Landroid/net/nsd/NsdManager;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_35

    if-nez v0, :cond_a

    goto :goto_33

    :cond_a
    :try_start_a
    new-instance v0, Landroid/net/nsd/NsdServiceInfo;

    invoke-direct {v0}, Landroid/net/nsd/NsdServiceInfo;-><init>()V

    invoke-static {p2}, Lcom/kannova/app/AirDiscovery;->tag([B)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/net/nsd/NsdServiceInfo;->setServiceName(Ljava/lang/String;)V

    const-string p2, "_kannova._tcp."

    invoke-virtual {v0, p2}, Landroid/net/nsd/NsdServiceInfo;->setServiceType(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/net/nsd/NsdServiceInfo;->setPort(I)V

    new-instance p1, Lcom/kannova/app/AirDiscovery$1;

    invoke-direct {p1, p0}, Lcom/kannova/app/AirDiscovery$1;-><init>(Lcom/kannova/app/AirDiscovery;)V

    iput-object p1, p0, Lcom/kannova/app/AirDiscovery;->advertisement:Landroid/net/nsd/NsdManager$RegistrationListener;

    iget-object p1, p0, Lcom/kannova/app/AirDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    iget-object p2, p0, Lcom/kannova/app/AirDiscovery;->advertisement:Landroid/net/nsd/NsdManager$RegistrationListener;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1, p2}, Landroid/net/nsd/NsdManager;->registerService(Landroid/net/nsd/NsdServiceInfo;ILandroid/net/nsd/NsdManager$RegistrationListener;)V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_2d} :catch_2e
    .catchall {:try_start_a .. :try_end_2d} :catchall_35

    goto :goto_31

    :catch_2e
    const/4 p1, 0x0

    :try_start_2f
    iput-object p1, p0, Lcom/kannova/app/AirDiscovery;->advertisement:Landroid/net/nsd/NsdManager$RegistrationListener;
    :try_end_31
    .catchall {:try_start_2f .. :try_end_31} :catchall_35

    :goto_31
    monitor-exit p0

    return-void

    :cond_33
    :goto_33
    monitor-exit p0

    return-void

    :catchall_35
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized close()V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/kannova/app/AirDiscovery;->closed:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_25

    if-eqz v0, :cond_7

    monitor-exit p0

    return-void

    :cond_7
    const/4 v0, 0x1

    :try_start_8
    iput-boolean v0, p0, Lcom/kannova/app/AirDiscovery;->closed:Z

    iget-object v0, p0, Lcom/kannova/app/AirDiscovery;->done:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    iget-object v0, p0, Lcom/kannova/app/AirDiscovery;->advertisement:Landroid/net/nsd/NsdManager$RegistrationListener;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/kannova/app/AirDiscovery;->advertisement:Landroid/net/nsd/NsdManager$RegistrationListener;

    invoke-direct {p0, v0}, Lcom/kannova/app/AirDiscovery;->unregister(Landroid/net/nsd/NsdManager$RegistrationListener;)V

    :cond_18
    iget-object v0, p0, Lcom/kannova/app/AirDiscovery;->discovery:Landroid/net/nsd/NsdManager$DiscoveryListener;
    :try_end_1a
    .catchall {:try_start_8 .. :try_end_1a} :catchall_25

    if-eqz v0, :cond_23

    :try_start_1c
    iget-object v0, p0, Lcom/kannova/app/AirDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    iget-object v1, p0, Lcom/kannova/app/AirDiscovery;->discovery:Landroid/net/nsd/NsdManager$DiscoveryListener;

    invoke-virtual {v0, v1}, Landroid/net/nsd/NsdManager;->stopServiceDiscovery(Landroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_23
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_23} :catch_23
    .catchall {:try_start_1c .. :try_end_23} :catchall_25

    :catch_23
    :cond_23
    monitor-exit p0

    return-void

    :catchall_25
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method locate(Lcom/kannova/app/AirLinkProtocol$Lan;Lcom/kannova/app/AirLinkProtocol$Ticket;)Lcom/kannova/app/AirLinkProtocol$Ticket;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iget-object v0, p0, Lcom/kannova/app/AirDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_3e

    iget-object v0, p2, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    invoke-static {v0}, Lcom/kannova/app/AirLinkProtocol;->hash([B)[B

    move-result-object v0

    invoke-static {v0}, Lcom/kannova/app/AirDiscovery;->tag([B)Ljava/lang/String;

    move-result-object v0

    monitor-enter p0

    :try_start_10
    iget-boolean v2, p0, Lcom/kannova/app/AirDiscovery;->closed:Z

    if-eqz v2, :cond_16

    monitor-exit p0

    return-object v1

    :cond_16
    new-instance v2, Lcom/kannova/app/AirDiscovery$2;

    invoke-direct {v2, p0, v0, p1, p2}, Lcom/kannova/app/AirDiscovery$2;-><init>(Lcom/kannova/app/AirDiscovery;Ljava/lang/String;Lcom/kannova/app/AirLinkProtocol$Lan;Lcom/kannova/app/AirLinkProtocol$Ticket;)V

    iput-object v2, p0, Lcom/kannova/app/AirDiscovery;->discovery:Landroid/net/nsd/NsdManager$DiscoveryListener;
    :try_end_1d
    .catchall {:try_start_10 .. :try_end_1d} :catchall_3b

    :try_start_1d
    iget-object v0, p0, Lcom/kannova/app/AirDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    const-string v2, "_kannova._tcp."

    iget-object v3, p0, Lcom/kannova/app/AirDiscovery;->discovery:Landroid/net/nsd/NsdManager$DiscoveryListener;

    const/4 v4, 0x1

    invoke-virtual {v0, v2, v4, v3}, Landroid/net/nsd/NsdManager;->discoverServices(Ljava/lang/String;ILandroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_27
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_27} :catch_28
    .catchall {:try_start_1d .. :try_end_27} :catchall_3b

    goto :goto_2d

    :catch_28
    :try_start_28
    iget-object v0, p0, Lcom/kannova/app/AirDiscovery;->done:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :goto_2d
    monitor-exit p0
    :try_end_2e
    .catchall {:try_start_28 .. :try_end_2e} :catchall_3b

    iget-object v0, p0, Lcom/kannova/app/AirDiscovery;->done:Ljava/util/concurrent/CountDownLatch;

    const-wide/16 v2, 0x1068

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v2, v3, v4}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    invoke-virtual {p0}, Lcom/kannova/app/AirDiscovery;->close()V

    goto :goto_3e

    :catchall_3b
    move-exception p1

    :try_start_3c
    monitor-exit p0
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_3b

    throw p1

    :cond_3e
    :goto_3e
    iget-object v0, p0, Lcom/kannova/app/AirDiscovery;->resolved:Lcom/kannova/app/AirLinkProtocol$Ticket;

    if-eqz v0, :cond_45

    iget-object p2, p0, Lcom/kannova/app/AirDiscovery;->resolved:Lcom/kannova/app/AirLinkProtocol$Ticket;

    goto :goto_4f

    :cond_45
    iget-object v0, p2, Lcom/kannova/app/AirLinkProtocol$Ticket;->address:Ljava/net/InetAddress;

    invoke-virtual {p1, v0}, Lcom/kannova/app/AirLinkProtocol$Lan;->allows(Ljava/net/InetAddress;)Z

    move-result p1

    if-eqz p1, :cond_4e

    goto :goto_4f

    :cond_4e
    move-object p2, v1

    :goto_4f
    return-object p2
.end method
