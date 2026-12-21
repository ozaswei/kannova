.class Lcom/kannova/app/AirDiscovery$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/net/nsd/NsdManager$ResolveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/AirDiscovery$2;->onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kannova/app/AirDiscovery$2;

.field private final synthetic val$lan:Lcom/kannova/app/AirLinkProtocol$Lan;

.field private final synthetic val$saved:Lcom/kannova/app/AirLinkProtocol$Ticket;


# direct methods
.method constructor <init>(Lcom/kannova/app/AirDiscovery$2;Lcom/kannova/app/AirLinkProtocol$Lan;Lcom/kannova/app/AirLinkProtocol$Ticket;)V
    .registers 4

    iput-object p1, p0, Lcom/kannova/app/AirDiscovery$2$1;->this$1:Lcom/kannova/app/AirDiscovery$2;

    iput-object p2, p0, Lcom/kannova/app/AirDiscovery$2$1;->val$lan:Lcom/kannova/app/AirLinkProtocol$Lan;

    iput-object p3, p0, Lcom/kannova/app/AirDiscovery$2$1;->val$saved:Lcom/kannova/app/AirLinkProtocol$Ticket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResolveFailed(Landroid/net/nsd/NsdServiceInfo;I)V
    .registers 3

    iget-object p1, p0, Lcom/kannova/app/AirDiscovery$2$1;->this$1:Lcom/kannova/app/AirDiscovery$2;

    # getter for: Lcom/kannova/app/AirDiscovery$2;->this$0:Lcom/kannova/app/AirDiscovery;
    invoke-static {p1}, Lcom/kannova/app/AirDiscovery$2;->access$0(Lcom/kannova/app/AirDiscovery$2;)Lcom/kannova/app/AirDiscovery;

    move-result-object p1

    # getter for: Lcom/kannova/app/AirDiscovery;->resolving:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {p1}, Lcom/kannova/app/AirDiscovery;->access$3(Lcom/kannova/app/AirDiscovery;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public onServiceResolved(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 6

    iget-object v0, p0, Lcom/kannova/app/AirDiscovery$2$1;->this$1:Lcom/kannova/app/AirDiscovery$2;

    # getter for: Lcom/kannova/app/AirDiscovery$2;->this$0:Lcom/kannova/app/AirDiscovery;
    invoke-static {v0}, Lcom/kannova/app/AirDiscovery$2;->access$0(Lcom/kannova/app/AirDiscovery$2;)Lcom/kannova/app/AirDiscovery;

    move-result-object v0

    # getter for: Lcom/kannova/app/AirDiscovery;->closed:Z
    invoke-static {v0}, Lcom/kannova/app/AirDiscovery;->access$0(Lcom/kannova/app/AirDiscovery;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHost()Ljava/net/InetAddress;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/AirDiscovery$2$1;->val$lan:Lcom/kannova/app/AirLinkProtocol$Lan;

    invoke-virtual {v1, v0}, Lcom/kannova/app/AirLinkProtocol$Lan;->allows(Ljava/net/InetAddress;)Z

    move-result v1

    if-eqz v1, :cond_55

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v1

    const/16 v2, 0x400

    if-lt v1, v2, :cond_55

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v1

    const v2, 0xffff

    if-gt v1, v2, :cond_55

    new-instance v1, Lcom/kannova/app/AirLinkProtocol$Ticket;

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result p1

    iget-object v2, p0, Lcom/kannova/app/AirDiscovery$2$1;->val$saved:Lcom/kannova/app/AirLinkProtocol$Ticket;

    iget-object v2, v2, Lcom/kannova/app/AirLinkProtocol$Ticket;->pin:[B

    iget-object v3, p0, Lcom/kannova/app/AirDiscovery$2$1;->val$saved:Lcom/kannova/app/AirLinkProtocol$Ticket;

    iget-object v3, v3, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    invoke-direct {v1, v0, p1, v2, v3}, Lcom/kannova/app/AirLinkProtocol$Ticket;-><init>(Ljava/net/InetAddress;I[B[B)V

    const/4 p1, 0x1

    iput-boolean p1, v1, Lcom/kannova/app/AirLinkProtocol$Ticket;->fromDiscovery:Z

    iget-object p1, p0, Lcom/kannova/app/AirDiscovery$2$1;->this$1:Lcom/kannova/app/AirDiscovery$2;

    # getter for: Lcom/kannova/app/AirDiscovery$2;->this$0:Lcom/kannova/app/AirDiscovery;
    invoke-static {p1}, Lcom/kannova/app/AirDiscovery$2;->access$0(Lcom/kannova/app/AirDiscovery$2;)Lcom/kannova/app/AirDiscovery;

    move-result-object p1

    invoke-static {p1, v1}, Lcom/kannova/app/AirDiscovery;->access$5(Lcom/kannova/app/AirDiscovery;Lcom/kannova/app/AirLinkProtocol$Ticket;)V

    iget-object p1, p0, Lcom/kannova/app/AirDiscovery$2$1;->this$1:Lcom/kannova/app/AirDiscovery$2;

    # getter for: Lcom/kannova/app/AirDiscovery$2;->this$0:Lcom/kannova/app/AirDiscovery;
    invoke-static {p1}, Lcom/kannova/app/AirDiscovery$2;->access$0(Lcom/kannova/app/AirDiscovery$2;)Lcom/kannova/app/AirDiscovery;

    move-result-object p1

    # getter for: Lcom/kannova/app/AirDiscovery;->done:Ljava/util/concurrent/CountDownLatch;
    invoke-static {p1}, Lcom/kannova/app/AirDiscovery;->access$2(Lcom/kannova/app/AirDiscovery;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    goto :goto_63

    :cond_55
    iget-object p1, p0, Lcom/kannova/app/AirDiscovery$2$1;->this$1:Lcom/kannova/app/AirDiscovery$2;

    # getter for: Lcom/kannova/app/AirDiscovery$2;->this$0:Lcom/kannova/app/AirDiscovery;
    invoke-static {p1}, Lcom/kannova/app/AirDiscovery$2;->access$0(Lcom/kannova/app/AirDiscovery$2;)Lcom/kannova/app/AirDiscovery;

    move-result-object p1

    # getter for: Lcom/kannova/app/AirDiscovery;->resolving:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {p1}, Lcom/kannova/app/AirDiscovery;->access$3(Lcom/kannova/app/AirDiscovery;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :goto_63
    return-void
.end method
