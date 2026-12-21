.class Lcom/kannova/app/AirDiscovery$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/net/nsd/NsdManager$DiscoveryListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/AirDiscovery;->locate(Lcom/kannova/app/AirLinkProtocol$Lan;Lcom/kannova/app/AirLinkProtocol$Ticket;)Lcom/kannova/app/AirLinkProtocol$Ticket;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/AirDiscovery;

.field private final synthetic val$expected:Ljava/lang/String;

.field private final synthetic val$lan:Lcom/kannova/app/AirLinkProtocol$Lan;

.field private final synthetic val$saved:Lcom/kannova/app/AirLinkProtocol$Ticket;


# direct methods
.method constructor <init>(Lcom/kannova/app/AirDiscovery;Ljava/lang/String;Lcom/kannova/app/AirLinkProtocol$Lan;Lcom/kannova/app/AirLinkProtocol$Ticket;)V
    .registers 5

    iput-object p1, p0, Lcom/kannova/app/AirDiscovery$2;->this$0:Lcom/kannova/app/AirDiscovery;

    iput-object p2, p0, Lcom/kannova/app/AirDiscovery$2;->val$expected:Ljava/lang/String;

    iput-object p3, p0, Lcom/kannova/app/AirDiscovery$2;->val$lan:Lcom/kannova/app/AirLinkProtocol$Lan;

    iput-object p4, p0, Lcom/kannova/app/AirDiscovery$2;->val$saved:Lcom/kannova/app/AirLinkProtocol$Ticket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kannova/app/AirDiscovery$2;)Lcom/kannova/app/AirDiscovery;
    .registers 1

    iget-object p0, p0, Lcom/kannova/app/AirDiscovery$2;->this$0:Lcom/kannova/app/AirDiscovery;

    return-object p0
.end method


# virtual methods
.method public onDiscoveryStarted(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public onDiscoveryStopped(Ljava/lang/String;)V
    .registers 2

    iget-object p1, p0, Lcom/kannova/app/AirDiscovery$2;->this$0:Lcom/kannova/app/AirDiscovery;

    # getter for: Lcom/kannova/app/AirDiscovery;->done:Ljava/util/concurrent/CountDownLatch;
    invoke-static {p1}, Lcom/kannova/app/AirDiscovery;->access$2(Lcom/kannova/app/AirDiscovery;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 7

    iget-object v0, p0, Lcom/kannova/app/AirDiscovery$2;->this$0:Lcom/kannova/app/AirDiscovery;

    # getter for: Lcom/kannova/app/AirDiscovery;->closed:Z
    invoke-static {v0}, Lcom/kannova/app/AirDiscovery;->access$0(Lcom/kannova/app/AirDiscovery;)Z

    move-result v0

    if-nez v0, :cond_3f

    iget-object v0, p0, Lcom/kannova/app/AirDiscovery$2;->val$expected:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lcom/kannova/app/AirDiscovery$2;->this$0:Lcom/kannova/app/AirDiscovery;

    # getter for: Lcom/kannova/app/AirDiscovery;->resolving:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {v0}, Lcom/kannova/app/AirDiscovery;->access$3(Lcom/kannova/app/AirDiscovery;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_23

    goto :goto_3f

    :cond_23
    :try_start_23
    iget-object v0, p0, Lcom/kannova/app/AirDiscovery$2;->this$0:Lcom/kannova/app/AirDiscovery;

    # getter for: Lcom/kannova/app/AirDiscovery;->nsd:Landroid/net/nsd/NsdManager;
    invoke-static {v0}, Lcom/kannova/app/AirDiscovery;->access$4(Lcom/kannova/app/AirDiscovery;)Landroid/net/nsd/NsdManager;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/AirDiscovery$2$1;

    iget-object v3, p0, Lcom/kannova/app/AirDiscovery$2;->val$lan:Lcom/kannova/app/AirLinkProtocol$Lan;

    iget-object v4, p0, Lcom/kannova/app/AirDiscovery$2;->val$saved:Lcom/kannova/app/AirLinkProtocol$Ticket;

    invoke-direct {v1, p0, v3, v4}, Lcom/kannova/app/AirDiscovery$2$1;-><init>(Lcom/kannova/app/AirDiscovery$2;Lcom/kannova/app/AirLinkProtocol$Lan;Lcom/kannova/app/AirLinkProtocol$Ticket;)V

    invoke-virtual {v0, p1, v1}, Landroid/net/nsd/NsdManager;->resolveService(Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$ResolveListener;)V
    :try_end_35
    .catch Ljava/lang/RuntimeException; {:try_start_23 .. :try_end_35} :catch_36

    goto :goto_3f

    :catch_36
    iget-object p1, p0, Lcom/kannova/app/AirDiscovery$2;->this$0:Lcom/kannova/app/AirDiscovery;

    # getter for: Lcom/kannova/app/AirDiscovery;->resolving:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {p1}, Lcom/kannova/app/AirDiscovery;->access$3(Lcom/kannova/app/AirDiscovery;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_3f
    :goto_3f
    return-void
.end method

.method public onServiceLost(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 2

    return-void
.end method

.method public onStartDiscoveryFailed(Ljava/lang/String;I)V
    .registers 3

    iget-object p1, p0, Lcom/kannova/app/AirDiscovery$2;->this$0:Lcom/kannova/app/AirDiscovery;

    # getter for: Lcom/kannova/app/AirDiscovery;->done:Ljava/util/concurrent/CountDownLatch;
    invoke-static {p1}, Lcom/kannova/app/AirDiscovery;->access$2(Lcom/kannova/app/AirDiscovery;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onStopDiscoveryFailed(Ljava/lang/String;I)V
    .registers 3

    iget-object p1, p0, Lcom/kannova/app/AirDiscovery$2;->this$0:Lcom/kannova/app/AirDiscovery;

    # getter for: Lcom/kannova/app/AirDiscovery;->done:Ljava/util/concurrent/CountDownLatch;
    invoke-static {p1}, Lcom/kannova/app/AirDiscovery;->access$2(Lcom/kannova/app/AirDiscovery;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
