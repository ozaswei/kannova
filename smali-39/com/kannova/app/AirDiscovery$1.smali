.class Lcom/kannova/app/AirDiscovery$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/net/nsd/NsdManager$RegistrationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/AirDiscovery;->advertise(I[B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/AirDiscovery;


# direct methods
.method constructor <init>(Lcom/kannova/app/AirDiscovery;)V
    .registers 2

    iput-object p1, p0, Lcom/kannova/app/AirDiscovery$1;->this$0:Lcom/kannova/app/AirDiscovery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRegistrationFailed(Landroid/net/nsd/NsdServiceInfo;I)V
    .registers 3

    return-void
.end method

.method public onServiceRegistered(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 2

    iget-object p1, p0, Lcom/kannova/app/AirDiscovery$1;->this$0:Lcom/kannova/app/AirDiscovery;

    # getter for: Lcom/kannova/app/AirDiscovery;->closed:Z
    invoke-static {p1}, Lcom/kannova/app/AirDiscovery;->access$0(Lcom/kannova/app/AirDiscovery;)Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/kannova/app/AirDiscovery$1;->this$0:Lcom/kannova/app/AirDiscovery;

    # invokes: Lcom/kannova/app/AirDiscovery;->unregister(Landroid/net/nsd/NsdManager$RegistrationListener;)V
    invoke-static {p1, p0}, Lcom/kannova/app/AirDiscovery;->access$1(Lcom/kannova/app/AirDiscovery;Landroid/net/nsd/NsdManager$RegistrationListener;)V

    :cond_d
    return-void
.end method

.method public onServiceUnregistered(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 2

    return-void
.end method

.method public onUnregistrationFailed(Landroid/net/nsd/NsdServiceInfo;I)V
    .registers 3

    return-void
.end method
