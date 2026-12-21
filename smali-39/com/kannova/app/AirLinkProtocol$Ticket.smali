.class final Lcom/kannova/app/AirLinkProtocol$Ticket;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/AirLinkProtocol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Ticket"
.end annotation


# instance fields
.field final address:Ljava/net/InetAddress;

.field fromDiscovery:Z

.field final pin:[B

.field final port:I

.field final token:[B


# direct methods
.method constructor <init>(Ljava/net/InetAddress;I[B[B)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirLinkProtocol$Ticket;->address:Ljava/net/InetAddress;

    iput p2, p0, Lcom/kannova/app/AirLinkProtocol$Ticket;->port:I

    iput-object p3, p0, Lcom/kannova/app/AirLinkProtocol$Ticket;->pin:[B

    iput-object p4, p0, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    return-void
.end method

.method static parse(Ljava/lang/String;)Lcom/kannova/app/AirLinkProtocol$Ticket;
    .registers 7

    if-eqz p0, :cond_7d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x200

    if-gt v0, v1, :cond_7d

    const-string v0, "kannova-edition://pair#"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_14

    const-string v0, ""

    :cond_14
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7d

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7d

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :try_start_28
    invoke-static {}, Ljava/util/Base64;->getUrlDecoder()Ljava/util/Base64$Decoder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object v0

    array-length v1, v0

    const/16 v2, 0x47

    if-ne v1, v2, :cond_7d

    const/4 v1, 0x0

    aget-byte v1, v0, v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_7d

    invoke-static {}, Ljava/util/Base64;->getUrlEncoder()Ljava/util/Base64$Encoder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Base64$Encoder;->withoutPadding()Ljava/util/Base64$Encoder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7d

    const/4 p0, 0x5

    invoke-static {v0, v3, p0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    invoke-static {v1}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v1

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p0

    const v3, 0xffff

    and-int/2addr p0, v3

    invoke-virtual {v1}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v3

    if-eqz v3, :cond_7d

    const/16 v3, 0x400

    if-lt p0, v3, :cond_7d

    new-instance v3, Lcom/kannova/app/AirLinkProtocol$Ticket;

    const/4 v4, 0x7

    const/16 v5, 0x27

    invoke-static {v0, v4, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    invoke-static {v0, v5, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    invoke-direct {v3, v1, p0, v4, v0}, Lcom/kannova/app/AirLinkProtocol$Ticket;-><init>(Ljava/net/InetAddress;I[B[B)V
    :try_end_7c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_28 .. :try_end_7c} :catch_7d
    .catch Ljava/net/UnknownHostException; {:try_start_28 .. :try_end_7c} :catch_7d

    return-object v3

    :catch_7d
    :cond_7d
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method uri()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "kannova-edition://pair#"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Base64;->getUrlEncoder()Ljava/util/Base64$Encoder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Base64$Encoder;->withoutPadding()Ljava/util/Base64$Encoder;

    move-result-object v1

    const/16 v2, 0x47

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v3, p0, Lcom/kannova/app/AirLinkProtocol$Ticket;->address:Ljava/net/InetAddress;

    invoke-virtual {v3}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget v3, p0, Lcom/kannova/app/AirLinkProtocol$Ticket;->port:I

    int-to-short v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v3, p0, Lcom/kannova/app/AirLinkProtocol$Ticket;->pin:[B

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v3, p0, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
