.class Lcom/kannova/app/AirLinkProtocol$Lan;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/AirLinkProtocol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Lan"
.end annotation


# instance fields
.field final address:Ljava/net/InetAddress;

.field final prefix:I

.field final sockets:Ljavax/net/SocketFactory;


# direct methods
.method constructor <init>(Ljava/net/InetAddress;ILjavax/net/SocketFactory;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirLinkProtocol$Lan;->address:Ljava/net/InetAddress;

    iput p2, p0, Lcom/kannova/app/AirLinkProtocol$Lan;->prefix:I

    iput-object p3, p0, Lcom/kannova/app/AirLinkProtocol$Lan;->sockets:Ljavax/net/SocketFactory;

    return-void
.end method


# virtual methods
.method allows(Ljava/net/InetAddress;)Z
    .registers 4

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol$Lan;->address:Ljava/net/InetAddress;

    iget v1, p0, Lcom/kannova/app/AirLinkProtocol$Lan;->prefix:I

    invoke-static {v0, v1, p1}, Lcom/kannova/app/AirLinkProtocol;->sameLan(Ljava/net/InetAddress;ILjava/net/InetAddress;)Z

    move-result p1

    return p1
.end method
