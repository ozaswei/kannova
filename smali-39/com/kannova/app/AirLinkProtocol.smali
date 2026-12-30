.class abstract Lcom/kannova/app/AirLinkProtocol;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/AirLinkProtocol$Identity;,
        Lcom/kannova/app/AirLinkProtocol$Lan;,
        Lcom/kannova/app/AirLinkProtocol$Listener;,
        Lcom/kannova/app/AirLinkProtocol$Ticket;
    }
.end annotation


# static fields
.field private static final APPROVAL_MS:I = 0x7530

.field private static final DENY:I = 0x0

.field private static final EXPIRED:Ljava/lang/String; = "Pairing expired. Open Air Remote on the receiver again."

.field static final HTTPS_PREFIX:Ljava/lang/String; = ""

.field private static final MAGIC:I = 0x4b415201

.field static final MAX_BYTES:I = 0x2000

.field private static final ONCE:I = 0x1

.field private static final PAIR:I = 0x4b415202

.field static final PREFERRED_PORT:I = 0xa5b1

.field static final PREFIX:Ljava/lang/String; = "kannova-edition://pair#"

.field private static final QR_MS:I = 0x1d4c0

.field private static final RANDOM:Ljava/security/SecureRandom;

.field private static final RESUME:I = 0x4b415203

.field private static final SAVE:I = 0x2

.field private static final TICKET_BYTES:I = 0x47


# instance fields
.field private volatile accepting:Ljava/net/ServerSocket;

.field private volatile awaiting:Z

.field private final callbacks:Ljava/util/concurrent/Executor;

.field volatile micIdentity417:Ljava/lang/String;
.field volatile micName417:Ljava/lang/String;
.field temporaryVoice417:Ljava/lang/String;
.field private volatile connected:Z

.field private final decision:Ljava/util/concurrent/ArrayBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ArrayBlockingQueue<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final listener:Lcom/kannova/app/AirLinkProtocol$Listener;

.field private final outbound:Ljava/util/concurrent/ArrayBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ArrayBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field private volatile peer:Ljava/net/Socket;

.field private volatile silent:Z

.field private final slots:Ljava/util/concurrent/Semaphore;

.field private final started:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private volatile writer:Ljava/lang/Thread;


# direct methods
.method public static synthetic $r8$lambda$jyfTVzxf5nOz0-V0_o6UJmcX7g0(Lcom/kannova/app/AirLinkProtocol;)V
    .registers 1

    invoke-direct {p0}, Lcom/kannova/app/AirLinkProtocol;->release()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lcom/kannova/app/AirLinkProtocol;->RANDOM:Ljava/security/SecureRandom;

    return-void
.end method

.method constructor <init>(Lcom/kannova/app/AirLinkProtocol$Listener;Ljava/util/concurrent/Executor;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->started:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/16 v1, 0x30

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    iput-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->slots:Ljava/util/concurrent/Semaphore;

    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->decision:Ljava/util/concurrent/ArrayBlockingQueue;

    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->outbound:Ljava/util/concurrent/ArrayBlockingQueue;

    iput-object p1, p0, Lcom/kannova/app/AirLinkProtocol;->listener:Lcom/kannova/app/AirLinkProtocol$Listener;

    iput-object p2, p0, Lcom/kannova/app/AirLinkProtocol;->callbacks:Ljava/util/concurrent/Executor;

    return-void
.end method

.method static synthetic access$0()Ljava/security/SecureRandom;
    .registers 1

    sget-object v0, Lcom/kannova/app/AirLinkProtocol;->RANDOM:Ljava/security/SecureRandom;

    return-object v0
.end method

.method static synthetic access$1(Lcom/kannova/app/AirLinkProtocol;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/kannova/app/AirLinkProtocol;->disconnect(Ljava/lang/String;)V

    return-void
.end method

.method private authenticate(Ljava/io/DataInputStream;I[B)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const v0, 0x4b415202    # 1.2669442E7f

    const v1, 0x4b415203    # 1.2669443E7f

    const/4 v2, 0x0

    if-eq p2, v0, :cond_11

    const v0, 0x4b415201    # 1.2669441E7f

    if-eq p2, v0, :cond_11

    if-eq p2, v1, :cond_11

    return-object v2

    :cond_11
    if-nez p3, :cond_16

    if-eq p2, v1, :cond_16

    return-object v2

    :cond_16
    const/16 v0, 0x20

    new-array v0, v0, [B

    invoke-virtual {p1, v0}, Ljava/io/DataInputStream;->readFully([B)V

    const/4 v3, 0x0

    :try_start_1e
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v4

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v5

    const/16 v6, 0x3e8

    if-lt v4, v6, :cond_7f

    const/16 v6, 0x270f

    if-gt v4, v6, :cond_7f

    const/16 v6, 0x28

    if-le v5, v6, :cond_33

    goto :goto_7f

    :cond_33
    new-array v5, v5, [B

    invoke-virtual {p1, v5}, Ljava/io/DataInputStream;->readFully([B)V

    if-ne p2, v1, :cond_4e

    invoke-virtual {p0}, Lcom/kannova/app/AirLinkProtocol;->trusted()[B

    move-result-object p1

    if-eqz p1, :cond_4a

    invoke-static {v0}, Lcom/kannova/app/AirLinkProtocol;->hash([B)[B

    move-result-object p3

    invoke-static {p1, p3}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result p1
    :try_end_48
    .catchall {:try_start_1e .. :try_end_48} :catchall_83

    if-nez p1, :cond_58

    :cond_4a
    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([BB)V

    return-object v2

    :cond_4e
    :try_start_4e
    invoke-static {p3, v0}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result p1
    :try_end_52
    .catchall {:try_start_4e .. :try_end_52} :catchall_83

    if-nez p1, :cond_58

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([BB)V

    return-object v2

    :cond_58
    :try_start_58
    new-instance p1, Ljava/lang/String;

    sget-object p3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {p1, v5, p3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {p1}, Lcom/kannova/app/AirLinkProtocol;->safeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/kannova/app/AirLinkProtocol;->micName417:Ljava/lang/String;
    if-ne p2, v1, :cond_66
    invoke-direct {p0, v0}, Lcom/kannova/app/AirLinkProtocol;->micPair417([B)V
    goto :goto_7b

    :cond_66
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, " \u2022 "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_7b
    .catchall {:try_start_58 .. :try_end_7b} :catchall_83

    :goto_7b
    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([BB)V

    return-object p1

    :cond_7f
    :goto_7f
    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([BB)V

    return-object v2

    :catchall_83
    move-exception p1

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([BB)V

    throw p1
.end method

.method private static closeQuietly(Ljava/io/Closeable;)V
    .registers 1

    if-eqz p0, :cond_5

    :try_start_2
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_5} :catch_5

    :catch_5
    :cond_5
    return-void
.end method

.method private connect(Lcom/kannova/app/AirLinkProtocol$Lan;Lcom/kannova/app/AirLinkProtocol$Ticket;Z)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iget-object v0, p2, Lcom/kannova/app/AirLinkProtocol$Ticket;->pin:[B

    invoke-static {v0}, Lcom/kannova/app/AirLinkProtocol;->pinnedClient([B)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    iget v1, p2, Lcom/kannova/app/AirLinkProtocol$Ticket;->port:I

    iget-object v2, p1, Lcom/kannova/app/AirLinkProtocol$Lan;->sockets:Ljavax/net/SocketFactory;

    invoke-virtual {v2}, Ljavax/net/SocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object v2

    iput-object v2, p0, Lcom/kannova/app/AirLinkProtocol;->peer:Ljava/net/Socket;

    :try_start_10
    iget-object v3, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3
    :try_end_16
    .catchall {:try_start_10 .. :try_end_16} :catchall_174

    if-eqz v3, :cond_1c

    invoke-static {v2}, Lcom/kannova/app/AirLinkProtocol;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :cond_1c
    const/16 v3, 0x1770

    :try_start_1e
    new-instance v4, Ljava/net/InetSocketAddress;

    iget-object v5, p2, Lcom/kannova/app/AirLinkProtocol$Ticket;->address:Ljava/net/InetAddress;

    invoke-direct {v4, v5, v1}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v2, v4, v3}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    :try_end_28
    .catch Ljava/net/ConnectException; {:try_start_1e .. :try_end_28} :catch_2b
    .catch Ljava/net/SocketTimeoutException; {:try_start_1e .. :try_end_28} :catch_29
    .catchall {:try_start_1e .. :try_end_28} :catchall_174

    goto :goto_69

    :catch_29
    move-exception v4

    goto :goto_2c

    :catch_2b
    move-exception v4

    :goto_2c
    :try_start_2c
    invoke-static {v2}, Lcom/kannova/app/AirLinkProtocol;->closeQuietly(Ljava/io/Closeable;)V

    if-eqz p3, :cond_173

    iget-boolean v5, p2, Lcom/kannova/app/AirLinkProtocol$Ticket;->fromDiscovery:Z

    if-nez v5, :cond_173

    const v5, 0xa5b1

    if-eq v1, v5, :cond_173

    iget-object v1, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_173

    iget-object v1, p2, Lcom/kannova/app/AirLinkProtocol$Ticket;->address:Ljava/net/InetAddress;

    invoke-virtual {p1, v1}, Lcom/kannova/app/AirLinkProtocol$Lan;->allows(Ljava/net/InetAddress;)Z

    move-result v1

    if-eqz v1, :cond_173

    iget-object p1, p1, Lcom/kannova/app/AirLinkProtocol$Lan;->sockets:Ljavax/net/SocketFactory;

    invoke-virtual {p1}, Ljavax/net/SocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object v2

    iput-object v2, p0, Lcom/kannova/app/AirLinkProtocol;->peer:Ljava/net/Socket;

    iget-object p1, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1
    :try_end_58
    .catchall {:try_start_2c .. :try_end_58} :catchall_174

    if-eqz p1, :cond_5e

    invoke-static {v2}, Lcom/kannova/app/AirLinkProtocol;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :cond_5e
    :try_start_5e
    new-instance p1, Ljava/net/InetSocketAddress;

    iget-object v1, p2, Lcom/kannova/app/AirLinkProtocol$Ticket;->address:Ljava/net/InetAddress;

    invoke-direct {p1, v1, v5}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v2, p1, v3}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    :try_end_68
    .catchall {:try_start_5e .. :try_end_68} :catchall_174

    move v1, v5

    :goto_69
    const/4 p1, 0x0

    :try_start_6a
    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    iget-object v3, p2, Lcom/kannova/app/AirLinkProtocol$Ticket;->address:Ljava/net/InetAddress;

    invoke-virtual {v3}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v0, v2, v3, v1, v4}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/SSLSocket;
    :try_end_7b
    .catchall {:try_start_6a .. :try_end_7b} :catchall_168

    const/16 v1, 0x1b58

    :try_start_7d
    invoke-static {v0, v1}, Lcom/kannova/app/AirLinkProtocol;->handshake(Ljavax/net/ssl/SSLSocket;I)V

    new-instance v1, Ljava/io/DataInputStream;

    new-instance v3, Ljava/io/BufferedInputStream;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    new-instance v3, Ljava/io/DataOutputStream;

    new-instance v5, Ljava/io/BufferedOutputStream;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v3, v5}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    sget-object v5, Lcom/kannova/app/AirLinkProtocol;->RANDOM:Ljava/security/SecureRandom;

    const/16 v6, 0x2328

    invoke-virtual {v5, v6}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v5

    add-int/lit16 v5, v5, 0x3e8

    invoke-virtual {p0}, Lcom/kannova/app/AirLinkProtocol;->model()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/kannova/app/AirLinkProtocol;->safeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    if-eqz p3, :cond_ba

    const v7, 0x4b415203    # 1.2669443E7f

    goto :goto_bd

    :cond_ba
    const v7, 0x4b415202    # 1.2669442E7f

    :goto_bd
    invoke-virtual {v3, v7}, Ljava/io/DataOutputStream;->writeInt(I)V

    iget-object v7, p2, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    if-eqz p3, :ticket417
    invoke-direct {p0, v7}, Lcom/kannova/app/AirLinkProtocol;->micPair417([B)V
    :ticket417
    invoke-virtual {v3, v7}, Ljava/io/DataOutputStream;->write([B)V

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeShort(I)V

    array-length v7, v6

    invoke-virtual {v3, v7}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-virtual {v3, v6}, Ljava/io/DataOutputStream;->write([B)V

    invoke-virtual {v3}, Ljava/io/DataOutputStream;->flush()V

    iget-object v6, p2, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    const/4 v7, 0x0

    invoke-static {v6, v7}, Ljava/util/Arrays;->fill([BB)V

    if-nez p3, :cond_e2

    new-instance v6, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0, v5}, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/AirLinkProtocol;I)V

    invoke-direct {p0, v6}, Lcom/kannova/app/AirLinkProtocol;->post(Ljava/lang/Runnable;)V

    :cond_e2
    const v5, 0x88b8

    invoke-virtual {v0, v5}, Ljavax/net/ssl/SSLSocket;->setSoTimeout(I)V

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_145

    if-nez p3, :cond_145

    iget-object p3, p2, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    invoke-virtual {v1, p3}, Ljava/io/DataInputStream;->readFully([B)V

    iget-object p3, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p3
    :try_end_fc
    .catchall {:try_start_7d .. :try_end_fc} :catchall_161

    if-eqz p3, :cond_107

    if-eqz v0, :cond_103

    :try_start_100
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_103
    .catchall {:try_start_100 .. :try_end_103} :catchall_168

    :cond_103
    invoke-static {v2}, Lcom/kannova/app/AirLinkProtocol;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :cond_107
    :try_start_107
    invoke-virtual {p0, p2}, Lcom/kannova/app/AirLinkProtocol;->rememberTv(Lcom/kannova/app/AirLinkProtocol$Ticket;)Z

    move-result p3

    iget-object p2, p2, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    if-eqz p3, :unsaved417
    invoke-direct {p0, p2}, Lcom/kannova/app/AirLinkProtocol;->micPair417([B)V
    :unsaved417
    invoke-static {p2, v7}, Ljava/util/Arrays;->fill([BB)V
    :try_end_110
    .catchall {:try_start_107 .. :try_end_110} :catchall_161

    if-eqz p3, :cond_113

    goto :goto_114

    :cond_113
    move v6, v7

    :goto_114
    :try_start_114
    invoke-virtual {v3, v6}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-virtual {v3}, Ljava/io/DataOutputStream;->flush()V

    if-nez p3, :cond_12f

    const-string p2, "Could not save receiver. Scan a new code."

    invoke-direct {p0, p2}, Lcom/kannova/app/AirLinkProtocol;->disconnect(Ljava/lang/String;)V
    :try_end_121
    .catchall {:try_start_114 .. :try_end_121} :catchall_13e

    if-eqz p3, :cond_126

    :try_start_123
    invoke-virtual {p0}, Lcom/kannova/app/AirLinkProtocol;->rollbackTv()V
    :try_end_126
    .catchall {:try_start_123 .. :try_end_126} :catchall_161

    :cond_126
    if-eqz v0, :cond_12b

    :try_start_128
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_12b
    .catchall {:try_start_128 .. :try_end_12b} :catchall_168

    :cond_12b
    invoke-static {v2}, Lcom/kannova/app/AirLinkProtocol;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :cond_12f
    :try_start_12f
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v5
    :try_end_133
    .catchall {:try_start_12f .. :try_end_133} :catchall_13e

    if-ne v5, v4, :cond_136

    move v7, v4

    :cond_136
    if-eqz p3, :cond_145

    if-nez v7, :cond_145

    :try_start_13a
    invoke-virtual {p0}, Lcom/kannova/app/AirLinkProtocol;->rollbackTv()V

    goto :goto_145

    :catchall_13e
    move-exception p1

    if-eqz p3, :cond_144

    invoke-virtual {p0}, Lcom/kannova/app/AirLinkProtocol;->rollbackTv()V

    :cond_144
    throw p1

    :cond_145
    :goto_145
    if-eq v5, v4, :cond_155

    const-string p2, "The receiver did not approve pairing."

    invoke-direct {p0, p2}, Lcom/kannova/app/AirLinkProtocol;->disconnect(Ljava/lang/String;)V
    :try_end_14c
    .catchall {:try_start_13a .. :try_end_14c} :catchall_161

    if-eqz v0, :cond_151

    :try_start_14e
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_151
    .catchall {:try_start_14e .. :try_end_151} :catchall_168

    :cond_151
    invoke-static {v2}, Lcom/kannova/app/AirLinkProtocol;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :cond_155
    :try_start_155
    invoke-direct {p0, v0, v1, v3}, Lcom/kannova/app/AirLinkProtocol;->exchange(Ljavax/net/ssl/SSLSocket;Ljava/io/DataInputStream;Ljava/io/DataOutputStream;)V
    :try_end_158
    .catchall {:try_start_155 .. :try_end_158} :catchall_161

    if-eqz v0, :cond_15d

    :try_start_15a
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_15d
    .catchall {:try_start_15a .. :try_end_15d} :catchall_168

    :cond_15d
    invoke-static {v2}, Lcom/kannova/app/AirLinkProtocol;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :catchall_161
    move-exception p1

    if-eqz v0, :cond_167

    :try_start_164
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->close()V

    :cond_167
    throw p1
    :try_end_168
    .catchall {:try_start_164 .. :try_end_168} :catchall_168

    :catchall_168
    move-exception p2

    if-eqz p1, :cond_171

    if-eq p1, p2, :cond_172

    :try_start_16d
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_172

    :cond_171
    move-object p1, p2

    :cond_172
    :goto_172
    throw p1

    :cond_173
    throw v4
    :try_end_174
    .catchall {:try_start_16d .. :try_end_174} :catchall_174

    :catchall_174
    move-exception p1

    invoke-static {v2}, Lcom/kannova/app/AirLinkProtocol;->closeQuietly(Ljava/io/Closeable;)V

    throw p1
.end method

.method private disconnect(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    iput-boolean v2, p0, Lcom/kannova/app/AirLinkProtocol;->connected:Z

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->decision:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->outbound:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    iget-boolean v0, p0, Lcom/kannova/app/AirLinkProtocol;->silent:Z

    if-nez v0, :cond_29

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->callbacks:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/AirLinkProtocol;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_29
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/AirLinkProtocol;)V

    const-string v1, "Kannova-AirClose"

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private exchange(Ljavax/net/ssl/SSLSocket;Ljava/io/DataInputStream;Ljava/io/DataOutputStream;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    const v0, 0x15f90

    invoke-virtual {p1, v0}, Ljavax/net/ssl/SSLSocket;->setSoTimeout(I)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/kannova/app/AirLinkProtocol;->connected:Z

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p3}, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda7;-><init>(Lcom/kannova/app/AirLinkProtocol;Ljava/io/DataOutputStream;)V

    const-string p3, "Kannova-AirSend"

    invoke-direct {v0, v1, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->writer:Ljava/lang/Thread;

    iget-object p3, p0, Lcom/kannova/app/AirLinkProtocol;->writer:Ljava/lang/Thread;

    invoke-virtual {p3}, Ljava/lang/Thread;->start()V

    iget-object p3, p0, Lcom/kannova/app/AirLinkProtocol;->listener:Lcom/kannova/app/AirLinkProtocol$Listener;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda8;

    invoke-direct {v0, p3}, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda8;-><init>(Lcom/kannova/app/AirLinkProtocol$Listener;)V

    invoke-direct {p0, v0}, Lcom/kannova/app/AirLinkProtocol;->post(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/kannova/app/AirLinkProtocol;->now()J

    move-result-wide v0

    const/4 p3, 0x0

    move v2, p3

    :cond_38
    :goto_38
    iget-object v3, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_41

    goto :goto_9e

    :cond_41
    invoke-static {p2}, Lcom/kannova/app/AirLinkProtocol;->readFrame(Ljava/io/DataInputStream;)Ljava/lang/String;

    move-result-object v3

    add-int/2addr v2, p1

    const/16 v4, 0x40

    if-lt v2, v4, :cond_5e

    invoke-virtual {p0}, Lcom/kannova/app/AirLinkProtocol;->now()J

    move-result-wide v4

    sub-long/2addr v4, v0

    const-wide/16 v0, 0xc8

    cmp-long v2, v4, v0

    if-gez v2, :cond_59

    sub-long/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    :cond_59
    invoke-virtual {p0}, Lcom/kannova/app/AirLinkProtocol;->now()J

    move-result-wide v0

    move v2, p3

    :cond_5e
    if-nez v3, :cond_61

    goto :goto_38

    :cond_61
    const-string v4, "{\"op\":\"voice399\",\"kind\":\"pcm\""
    invoke-virtual {v3,v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4,:voice399_accept
    iget-object v4,p0,Lcom/kannova/app/AirLinkProtocol;->slots:Ljava/util/concurrent/Semaphore;
    invoke-virtual {v4},Ljava/util/concurrent/Semaphore;->availablePermits()I
    move-result v4
    const/16 v5,0x2e
    if-le v4,v5,:cond_38
    :voice399_accept
    invoke-static {v3}, Lcom/kannova/app/AirLinkProtocol;->move(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_71

    iget-object v4, p0, Lcom/kannova/app/AirLinkProtocol;->slots:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v4}, Ljava/util/concurrent/Semaphore;->availablePermits()I

    move-result v4

    const/16 v5, 0x2c

    if-le v4, v5, :cond_38

    :cond_71
    invoke-static {v3}, Lcom/kannova/app/AirLinkProtocol;->scroll(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_82

    iget-object v4, p0, Lcom/kannova/app/AirLinkProtocol;->slots:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v4}, Ljava/util/concurrent/Semaphore;->availablePermits()I

    move-result v4

    const/16 v5, 0xc

    if-gt v4, v5, :cond_82

    goto :goto_38

    :cond_82
    iget-object v4, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-nez v4, :cond_96

    iget-object v4, p0, Lcom/kannova/app/AirLinkProtocol;->slots:Ljava/util/concurrent/Semaphore;

    const-wide/16 v5, 0x1

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v4, v5, v6, v7}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v4

    if-eqz v4, :cond_82

    :cond_96
    iget-object v4, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-eqz v4, :cond_9f

    :goto_9e
    return-void

    :cond_9f
    iget-object v4, p0, Lcom/kannova/app/AirLinkProtocol;->callbacks:Ljava/util/concurrent/Executor;

    new-instance v5, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda9;

    invoke-direct {v5, p0, v3}, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda9;-><init>(Lcom/kannova/app/AirLinkProtocol;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_38
.end method

.method static fingerprint(Ljava/security/cert/X509Certificate;)[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object p0

    invoke-interface {p0}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    return-object p0
.end method

.method private static handshake(Ljavax/net/ssl/SSLSocket;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Ljavax/net/ssl/SSLSocket;->setSoTimeout(I)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljavax/net/ssl/SSLSocket;->setTcpNoDelay(Z)V

    invoke-virtual {p0, p1}, Ljavax/net/ssl/SSLSocket;->setKeepAlive(Z)V

    invoke-virtual {p0}, Ljavax/net/ssl/SSLSocket;->getSupportedProtocols()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v1, "TLSv1.3"

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "TLSv1.2"

    const/4 v3, 0x0

    if-eqz v0, :cond_25

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    aput-object v1, v0, v3

    aput-object v2, v0, p1

    goto :goto_29

    :cond_25
    new-array v0, p1, [Ljava/lang/String;

    aput-object v2, v0, v3

    :goto_29
    invoke-virtual {p0, v0}, Ljavax/net/ssl/SSLSocket;->setEnabledProtocols([Ljava/lang/String;)V

    invoke-virtual {p0}, Ljavax/net/ssl/SSLSocket;->startHandshake()V

    return-void
.end method

.method private micPair417([B)V
    .registers 4
    invoke-static {p1}, Lcom/kannova/app/AirLinkProtocol;->hash([B)[B
    move-result-object v0
    invoke-static {v0}, Lcom/kannova/app/AirLinkProtocol;->hash([B)[B
    move-result-object v0
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->micIdentity417:Ljava/lang/String;
    return-void
.end method

.method static hash([B)[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    return-object p0
.end method

.method private static move(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "{\"op\":\"move\""

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static pinnedClient([B)Ljavax/net/ssl/SSLContext;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    new-instance v0, Lcom/kannova/app/AirLinkProtocol$1;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirLinkProtocol$1;-><init>([B)V

    const-string p0, "TLS"

    invoke-static {p0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object p0

    const/4 v1, 0x1

    new-array v1, v1, [Ljavax/net/ssl/TrustManager;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    sget-object v0, Lcom/kannova/app/AirLinkProtocol;->RANDOM:Ljava/security/SecureRandom;

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1, v0}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    return-object p0
.end method

.method private post(Ljava/lang/Runnable;)V
    .registers 4

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->callbacks:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/AirLinkProtocol;Ljava/lang/Runnable;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static readFrame(Ljava/io/DataInputStream;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    const/16 v1, 0x2000

    if-gt v0, v1, :cond_24

    new-array v0, v0, [B

    invoke-virtual {p0, v0}, Ljava/io/DataInputStream;->readFully([B)V

    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object p0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_24
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Oversized command"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private receive(Lcom/kannova/app/AirLinkProtocol$Lan;Z)V
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirLinkProtocol;->serverIdentity()Lcom/kannova/app/AirLinkProtocol$Identity;

    move-result-object v0

    iget-object v3, v1, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_11

    return-void

    :cond_11
    const/16 v3, 0x20

    if-eqz p2, :cond_17

    const/4 v5, 0x0

    goto :goto_19

    :cond_17
    new-array v5, v3, [B

    :goto_19
    if-eqz v5, :cond_20

    sget-object v6, Lcom/kannova/app/AirLinkProtocol;->RANDOM:Ljava/security/SecureRandom;

    invoke-virtual {v6, v5}, Ljava/security/SecureRandom;->nextBytes([B)V

    :cond_20
    const/4 v6, 0x1

    if-eqz p2, :cond_25

    const/4 v7, 0x0

    goto :goto_2c

    :cond_25
    new-instance v7, Ljava/util/Timer;

    const-string v8, "Kannova-PairExpiry"

    invoke-direct {v7, v8, v6}, Ljava/util/Timer;-><init>(Ljava/lang/String;Z)V

    :goto_2c
    new-instance v8, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v8, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    const/4 v9, 0x0

    :try_start_32
    iget-object v10, v0, Lcom/kannova/app/AirLinkProtocol$Identity;->context:Ljavax/net/ssl/SSLContext;

    invoke-virtual {v10}, Ljavax/net/ssl/SSLContext;->getServerSocketFactory()Ljavax/net/ssl/SSLServerSocketFactory;

    move-result-object v10

    invoke-virtual {v10}, Ljavax/net/ssl/SSLServerSocketFactory;->createServerSocket()Ljava/net/ServerSocket;

    move-result-object v10
    :try_end_3c
    .catchall {:try_start_32 .. :try_end_3c} :catchall_356

    :try_start_3c
    iput-object v10, v1, Lcom/kannova/app/AirLinkProtocol;->accepting:Ljava/net/ServerSocket;

    iget-object v11, v1, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v11}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v11
    :try_end_44
    .catchall {:try_start_3c .. :try_end_44} :catchall_34a

    if-eqz v11, :cond_5d

    if-eqz v10, :cond_52

    :try_start_48
    invoke-virtual {v10}, Ljava/net/ServerSocket;->close()V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_4c

    goto :goto_52

    :catchall_4c
    move-exception v0

    move-object/from16 v16, v7

    :goto_4f
    const/4 v4, 0x0

    goto/16 :goto_35b

    :cond_52
    :goto_52
    if-eqz v7, :cond_57

    invoke-virtual {v7}, Ljava/util/Timer;->cancel()V

    :cond_57
    if-eqz v5, :cond_5c

    invoke-static {v5, v9}, Ljava/util/Arrays;->fill([BB)V

    :cond_5c
    return-void

    :cond_5d
    :try_start_5d
    invoke-virtual {v10, v6}, Ljava/net/ServerSocket;->setReuseAddress(Z)V
    :try_end_60
    .catchall {:try_start_5d .. :try_end_60} :catchall_34a

    const/4 v11, 0x2

    :try_start_61
    new-instance v12, Ljava/net/InetSocketAddress;

    iget-object v13, v2, Lcom/kannova/app/AirLinkProtocol$Lan;->address:Ljava/net/InetAddress;

    const v14, 0xa5b1

    invoke-direct {v12, v13, v14}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v10, v12, v11}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;I)V
    :try_end_6e
    .catch Ljava/net/BindException; {:try_start_61 .. :try_end_6e} :catch_75
    .catchall {:try_start_61 .. :try_end_6e} :catchall_6f

    goto :goto_7f

    :catchall_6f
    move-exception v0

    move-object v4, v0

    move-object/from16 v16, v7

    goto/16 :goto_34e

    :catch_75
    :try_start_75
    new-instance v12, Ljava/net/InetSocketAddress;

    iget-object v13, v2, Lcom/kannova/app/AirLinkProtocol$Lan;->address:Ljava/net/InetAddress;

    invoke-direct {v12, v13, v9}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v10, v12, v11}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;I)V

    :goto_7f
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirLinkProtocol;->trusted()[B

    move-result-object v12
    :try_end_83
    .catchall {:try_start_75 .. :try_end_83} :catchall_34a

    if-eqz p2, :cond_97

    if-nez v12, :cond_97

    if-eqz v10, :cond_8c

    :try_start_89
    invoke-virtual {v10}, Ljava/net/ServerSocket;->close()V
    :try_end_8c
    .catchall {:try_start_89 .. :try_end_8c} :catchall_4c

    :cond_8c
    if-eqz v7, :cond_91

    invoke-virtual {v7}, Ljava/util/Timer;->cancel()V

    :cond_91
    if-eqz v5, :cond_96

    invoke-static {v5, v9}, Ljava/util/Arrays;->fill([BB)V

    :cond_96
    return-void

    :cond_97
    if-eqz v12, :cond_a0

    :try_start_99
    invoke-virtual {v10}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v13

    invoke-virtual {v1, v13, v12}, Lcom/kannova/app/AirLinkProtocol;->advertise(I[B)V
    :try_end_a0
    .catchall {:try_start_99 .. :try_end_a0} :catchall_6f

    :cond_a0
    const-wide/32 v12, 0x1d4c0

    if-eqz p2, :cond_ab

    const-wide v14, 0x7fffffffffffffffL

    goto :goto_b0

    :cond_ab
    :try_start_ab
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirLinkProtocol;->now()J

    move-result-wide v14
    :try_end_af
    .catchall {:try_start_ab .. :try_end_af} :catchall_34a

    add-long/2addr v14, v12

    :goto_b0
    if-nez p2, :cond_d3

    :try_start_b2
    new-instance v3, Lcom/kannova/app/AirLinkProtocol$Ticket;

    iget-object v4, v2, Lcom/kannova/app/AirLinkProtocol$Lan;->address:Ljava/net/InetAddress;

    invoke-virtual {v10}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v11

    iget-object v0, v0, Lcom/kannova/app/AirLinkProtocol$Identity;->pin:[B

    invoke-direct {v3, v4, v11, v0, v5}, Lcom/kannova/app/AirLinkProtocol$Ticket;-><init>(Ljava/net/InetAddress;I[B[B)V

    invoke-virtual {v3}, Lcom/kannova/app/AirLinkProtocol$Ticket;->uri()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lcom/kannova/app/AirLinkProtocol$2;

    invoke-direct {v3, v1, v8}, Lcom/kannova/app/AirLinkProtocol$2;-><init>(Lcom/kannova/app/AirLinkProtocol;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    invoke-virtual {v7, v3, v12, v13}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    new-instance v3, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda3;

    invoke-direct {v3, v1, v0}, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/AirLinkProtocol;Ljava/lang/String;)V

    invoke-direct {v1, v3}, Lcom/kannova/app/AirLinkProtocol;->post(Ljava/lang/Runnable;)V
    :try_end_d3
    .catchall {:try_start_b2 .. :try_end_d3} :catchall_6f

    :cond_d3
    :goto_d3
    :try_start_d3
    iget-object v0, v1, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_323

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirLinkProtocol;->now()J

    move-result-wide v3
    :try_end_df
    .catchall {:try_start_d3 .. :try_end_df} :catchall_34a

    cmp-long v0, v3, v14

    if-ltz v0, :cond_e5

    goto/16 :goto_323

    :cond_e5
    if-eqz p2, :cond_ec

    :try_start_e7
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirLinkProtocol;->ambientPollMillis()I

    move-result v0
    :try_end_eb
    .catchall {:try_start_e7 .. :try_end_eb} :catchall_6f

    goto :goto_f9

    :cond_ec
    :try_start_ec
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirLinkProtocol;->now()J

    move-result-wide v3

    sub-long v3, v14, v3

    const-wide/16 v11, 0x1

    invoke-static {v11, v12, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    long-to-int v0, v3

    :goto_f9
    invoke-virtual {v10, v0}, Ljava/net/ServerSocket;->setSoTimeout(I)V
    :try_end_fc
    .catchall {:try_start_ec .. :try_end_fc} :catchall_34a

    :try_start_fc
    invoke-virtual {v10}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljavax/net/ssl/SSLSocket;
    :try_end_103
    .catchall {:try_start_fc .. :try_end_103} :catchall_2ca

    :try_start_103
    iput-object v3, v1, Lcom/kannova/app/AirLinkProtocol;->peer:Ljava/net/Socket;

    iget-object v0, v1, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2a7

    invoke-virtual {v3}, Ljavax/net/ssl/SSLSocket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/kannova/app/AirLinkProtocol$Lan;->allows(Ljava/net/InetAddress;)Z

    move-result v0
    :try_end_115
    .catchall {:try_start_103 .. :try_end_115} :catchall_2bb

    if-nez v0, :cond_119

    goto/16 :goto_2a7

    :cond_119
    const/16 v0, 0x1194

    :try_start_11b
    invoke-static {v3, v0}, Lcom/kannova/app/AirLinkProtocol;->handshake(Ljavax/net/ssl/SSLSocket;I)V

    new-instance v0, Ljava/io/DataInputStream;

    new-instance v4, Ljava/io/BufferedInputStream;

    invoke-virtual {v3}, Ljavax/net/ssl/SSLSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v11

    invoke-direct {v4, v11}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v4}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    invoke-direct {v1, v0, v4, v5}, Lcom/kannova/app/AirLinkProtocol;->authenticate(Ljava/io/DataInputStream;I[B)Ljava/lang/String;

    move-result-object v11
    :try_end_134
    .catch Ljava/io/IOException; {:try_start_11b .. :try_end_134} :catch_299
    .catchall {:try_start_11b .. :try_end_134} :catchall_2bb

    if-eqz v11, :cond_28d

    :try_start_136
    iget-object v12, v1, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v12}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v12

    if-eqz v12, :cond_140

    goto/16 :goto_28d

    :cond_140
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirLinkProtocol;->now()J

    move-result-wide v12

    cmp-long v12, v12, v14

    if-gez v12, :cond_27e

    invoke-virtual {v8, v6, v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v12
    :try_end_14c
    .catchall {:try_start_136 .. :try_end_14c} :catchall_2bb

    if-nez v12, :cond_150

    goto/16 :goto_27e

    :cond_150
    if-eqz v7, :cond_15f

    :try_start_152
    invoke-virtual {v7}, Ljava/util/Timer;->cancel()V
    :try_end_155
    .catchall {:try_start_152 .. :try_end_155} :catchall_156

    goto :goto_15f

    :catchall_156
    move-exception v0

    move-object v4, v0

    move-object/from16 v16, v7

    const/4 v7, 0x2

    const/16 v11, 0x20

    goto/16 :goto_2c2

    :cond_15f
    :goto_15f
    :try_start_15f
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirLinkProtocol;->stopDiscovery()V

    invoke-virtual {v10}, Ljava/net/ServerSocket;->close()V
    :try_end_165
    .catchall {:try_start_15f .. :try_end_165} :catchall_2bb

    if-eqz v5, :cond_16a

    :try_start_167
    invoke-static {v5, v9}, Ljava/util/Arrays;->fill([BB)V

    :cond_16a
    const v12, 0x4b415203    # 1.2669443E7f

    if-ne v4, v12, :cond_17a

    new-instance v4, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda4;

    invoke-direct {v4, v1, v11}, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/AirLinkProtocol;Ljava/lang/String;)V

    invoke-direct {v1, v4}, Lcom/kannova/app/AirLinkProtocol;->post(Ljava/lang/Runnable;)V
    :try_end_177
    .catchall {:try_start_167 .. :try_end_177} :catchall_156

    move-object/from16 v16, v7

    goto :goto_1a5

    :cond_17a
    :try_start_17a
    iput-boolean v6, v1, Lcom/kannova/app/AirLinkProtocol;->awaiting:Z

    new-instance v12, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda5;

    invoke-direct {v12, v1, v4, v11}, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda5;-><init>(Lcom/kannova/app/AirLinkProtocol;ILjava/lang/String;)V

    invoke-direct {v1, v12}, Lcom/kannova/app/AirLinkProtocol;->post(Ljava/lang/Runnable;)V

    iget-object v11, v1, Lcom/kannova/app/AirLinkProtocol;->decision:Ljava/util/concurrent/ArrayBlockingQueue;

    sget-object v12, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    :try_end_188
    .catchall {:try_start_17a .. :try_end_188} :catchall_2bb

    move-object/from16 v16, v7

    const-wide/16 v6, 0x7530

    :try_start_18c
    invoke-virtual {v11, v6, v7, v12}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    iput-boolean v9, v1, Lcom/kannova/app/AirLinkProtocol;->awaiting:Z

    if-nez v6, :cond_198

    move v6, v9

    goto :goto_19c

    :cond_198
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    :goto_19c
    const v7, 0x4b415201    # 1.2669441E7f

    if-ne v4, v7, :cond_1a5

    const/4 v4, 0x2

    if-ne v6, v4, :cond_1a5

    const/4 v6, 0x1

    :cond_1a5
    :goto_1a5
    iget-object v4, v1, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4
    :try_end_1ab
    .catchall {:try_start_18c .. :try_end_1ab} :catchall_27c

    if-eqz v4, :cond_1cd

    if-eqz v3, :cond_1ba

    :try_start_1af
    invoke-virtual {v3}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_1b2
    .catchall {:try_start_1af .. :try_end_1b2} :catchall_1b3

    goto :goto_1ba

    :catchall_1b3
    move-exception v0

    const/4 v4, 0x0

    const/4 v7, 0x2

    const/16 v11, 0x20

    goto/16 :goto_2d1

    :cond_1ba
    :goto_1ba
    const/4 v2, 0x0

    :try_start_1bb
    iput-object v2, v1, Lcom/kannova/app/AirLinkProtocol;->peer:Ljava/net/Socket;
    :try_end_1bd
    .catchall {:try_start_1bb .. :try_end_1bd} :catchall_348

    if-eqz v10, :cond_1c2

    :try_start_1bf
    invoke-virtual {v10}, Ljava/net/ServerSocket;->close()V
    :try_end_1c2
    .catchall {:try_start_1bf .. :try_end_1c2} :catchall_311

    :cond_1c2
    if-eqz v16, :cond_1c7

    invoke-virtual/range {v16 .. v16}, Ljava/util/Timer;->cancel()V

    :cond_1c7
    if-eqz v5, :cond_1cc

    invoke-static {v5, v9}, Ljava/util/Arrays;->fill([BB)V

    :cond_1cc
    return-void

    :cond_1cd
    :try_start_1cd
    new-instance v4, Ljava/io/DataOutputStream;

    new-instance v7, Ljava/io/BufferedOutputStream;

    invoke-virtual {v3}, Ljavax/net/ssl/SSLSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v11

    invoke-direct {v7, v11}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v4, v7}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1db
    .catchall {:try_start_1cd .. :try_end_1db} :catchall_27c

    const/4 v7, 0x2

    if-ne v6, v7, :cond_238

    const/16 v11, 0x20

    :try_start_1e0
    new-array v6, v11, [B

    sget-object v12, Lcom/kannova/app/AirLinkProtocol;->RANDOM:Ljava/security/SecureRandom;

    invoke-virtual {v12, v6}, Ljava/security/SecureRandom;->nextBytes([B)V
    :try_end_1e7
    .catchall {:try_start_1e0 .. :try_end_1e7} :catchall_27a

    :try_start_1e7
    invoke-virtual {v4, v7}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-virtual {v4, v6}, Ljava/io/DataOutputStream;->write([B)V

    invoke-virtual {v4}, Ljava/io/DataOutputStream;->flush()V

    const/16 v12, 0x2ee0

    invoke-virtual {v3, v12}, Ljavax/net/ssl/SSLSocket;->setSoTimeout(I)V

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v12

    if-ne v12, v7, :cond_213

    iget-object v12, v1, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v12}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v12

    if-nez v12, :cond_213

    invoke-static {v6}, Lcom/kannova/app/AirLinkProtocol;->hash([B)[B

    move-result-object v12

    invoke-virtual {v1, v12}, Lcom/kannova/app/AirLinkProtocol;->rememberPhone([B)Z

    move-result v12
    :try_end_20b
    .catchall {:try_start_1e7 .. :try_end_20b} :catchall_233

    if-nez v12, :cond_20e

    goto :goto_213

    :cond_20e
    :try_start_20e
    invoke-direct {v1, v6}, Lcom/kannova/app/AirLinkProtocol;->micPair417([B)V
    invoke-static {v6, v9}, Ljava/util/Arrays;->fill([BB)V
    :try_end_211
    .catchall {:try_start_20e .. :try_end_211} :catchall_27a

    const/4 v6, 0x1

    goto :goto_23a

    :cond_213
    :goto_213
    :try_start_213
    const-string v0, "Could not save pairing. Please scan a new code."

    invoke-direct {v1, v0}, Lcom/kannova/app/AirLinkProtocol;->disconnect(Ljava/lang/String;)V
    :try_end_218
    .catchall {:try_start_213 .. :try_end_218} :catchall_233

    :try_start_218
    invoke-static {v6, v9}, Ljava/util/Arrays;->fill([BB)V
    :try_end_21b
    .catchall {:try_start_218 .. :try_end_21b} :catchall_27a

    if-eqz v3, :cond_220

    :try_start_21d
    invoke-virtual {v3}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_220
    .catchall {:try_start_21d .. :try_end_220} :catchall_2b2

    :cond_220
    const/4 v2, 0x0

    :try_start_221
    iput-object v2, v1, Lcom/kannova/app/AirLinkProtocol;->peer:Ljava/net/Socket;
    :try_end_223
    .catchall {:try_start_221 .. :try_end_223} :catchall_348

    if-eqz v10, :cond_228

    :try_start_225
    invoke-virtual {v10}, Ljava/net/ServerSocket;->close()V
    :try_end_228
    .catchall {:try_start_225 .. :try_end_228} :catchall_311

    :cond_228
    if-eqz v16, :cond_22d

    invoke-virtual/range {v16 .. v16}, Ljava/util/Timer;->cancel()V

    :cond_22d
    if-eqz v5, :cond_232

    invoke-static {v5, v9}, Ljava/util/Arrays;->fill([BB)V

    :cond_232
    return-void

    :catchall_233
    move-exception v0

    :try_start_234
    invoke-static {v6, v9}, Ljava/util/Arrays;->fill([BB)V

    throw v0

    :cond_238
    const/16 v11, 0x20

    :goto_23a
    invoke-virtual {v4, v6}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-virtual {v4}, Ljava/io/DataOutputStream;->flush()V

    if-nez v6, :cond_25f

    const-string v0, "Pairing declined or timed out."

    invoke-direct {v1, v0}, Lcom/kannova/app/AirLinkProtocol;->disconnect(Ljava/lang/String;)V
    :try_end_247
    .catchall {:try_start_234 .. :try_end_247} :catchall_27a

    if-eqz v3, :cond_24c

    :try_start_249
    invoke-virtual {v3}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_24c
    .catchall {:try_start_249 .. :try_end_24c} :catchall_2b2

    :cond_24c
    const/4 v2, 0x0

    :try_start_24d
    iput-object v2, v1, Lcom/kannova/app/AirLinkProtocol;->peer:Ljava/net/Socket;
    :try_end_24f
    .catchall {:try_start_24d .. :try_end_24f} :catchall_348

    if-eqz v10, :cond_254

    :try_start_251
    invoke-virtual {v10}, Ljava/net/ServerSocket;->close()V
    :try_end_254
    .catchall {:try_start_251 .. :try_end_254} :catchall_311

    :cond_254
    if-eqz v16, :cond_259

    invoke-virtual/range {v16 .. v16}, Ljava/util/Timer;->cancel()V

    :cond_259
    if-eqz v5, :cond_25e

    invoke-static {v5, v9}, Ljava/util/Arrays;->fill([BB)V

    :cond_25e
    return-void

    :cond_25f
    :try_start_25f
    invoke-direct {v1, v3, v0, v4}, Lcom/kannova/app/AirLinkProtocol;->exchange(Ljavax/net/ssl/SSLSocket;Ljava/io/DataInputStream;Ljava/io/DataOutputStream;)V
    :try_end_262
    .catchall {:try_start_25f .. :try_end_262} :catchall_27a

    if-eqz v3, :cond_267

    :try_start_264
    invoke-virtual {v3}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_267
    .catchall {:try_start_264 .. :try_end_267} :catchall_2b2

    :cond_267
    const/4 v2, 0x0

    :try_start_268
    iput-object v2, v1, Lcom/kannova/app/AirLinkProtocol;->peer:Ljava/net/Socket;
    :try_end_26a
    .catchall {:try_start_268 .. :try_end_26a} :catchall_348

    if-eqz v10, :cond_26f

    :try_start_26c
    invoke-virtual {v10}, Ljava/net/ServerSocket;->close()V
    :try_end_26f
    .catchall {:try_start_26c .. :try_end_26f} :catchall_311

    :cond_26f
    if-eqz v16, :cond_274

    invoke-virtual/range {v16 .. v16}, Ljava/util/Timer;->cancel()V

    :cond_274
    if-eqz v5, :cond_279

    invoke-static {v5, v9}, Ljava/util/Arrays;->fill([BB)V

    :cond_279
    return-void

    :catchall_27a
    move-exception v0

    goto :goto_2c1

    :catchall_27c
    move-exception v0

    goto :goto_2be

    :cond_27e
    :goto_27e
    move-object/from16 v16, v7

    const/4 v7, 0x2

    const/16 v11, 0x20

    if-eqz v3, :cond_288

    :try_start_285
    invoke-virtual {v3}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_288
    .catchall {:try_start_285 .. :try_end_288} :catchall_2b2

    :cond_288
    const/4 v2, 0x0

    :try_start_289
    iput-object v2, v1, Lcom/kannova/app/AirLinkProtocol;->peer:Ljava/net/Socket;
    :try_end_28b
    .catchall {:try_start_289 .. :try_end_28b} :catchall_348

    goto/16 :goto_325

    :cond_28d
    :goto_28d
    move-object/from16 v16, v7

    const/4 v7, 0x2

    const/16 v11, 0x20

    if-eqz v3, :cond_297

    :try_start_294
    invoke-virtual {v3}, Ljavax/net/ssl/SSLSocket;->close()V

    :cond_297
    const/4 v3, 0x0

    goto :goto_2a4

    :catch_299
    move-object/from16 v16, v7

    const/4 v7, 0x2

    const/16 v11, 0x20

    if-eqz v3, :cond_2a3

    invoke-virtual {v3}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_2a3
    .catchall {:try_start_294 .. :try_end_2a3} :catchall_2b2

    :cond_2a3
    const/4 v3, 0x0

    :goto_2a4
    :try_start_2a4
    iput-object v3, v1, Lcom/kannova/app/AirLinkProtocol;->peer:Ljava/net/Socket;
    :try_end_2a6
    .catchall {:try_start_2a4 .. :try_end_2a6} :catchall_348

    goto :goto_2b6

    :cond_2a7
    :goto_2a7
    move-object/from16 v16, v7

    const/4 v7, 0x2

    const/16 v11, 0x20

    if-eqz v3, :cond_2b4

    :try_start_2ae
    invoke-virtual {v3}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_2b1
    .catchall {:try_start_2ae .. :try_end_2b1} :catchall_2b2

    goto :goto_2b4

    :catchall_2b2
    move-exception v0

    goto :goto_2d0

    :cond_2b4
    :goto_2b4
    const/4 v3, 0x0

    goto :goto_2a4

    :goto_2b6
    move-object/from16 v7, v16

    const/4 v6, 0x1

    goto/16 :goto_d3

    :catchall_2bb
    move-exception v0

    move-object/from16 v16, v7

    :goto_2be
    const/4 v7, 0x2

    const/16 v11, 0x20

    :goto_2c1
    move-object v4, v0

    :goto_2c2
    if-eqz v3, :cond_2c7

    :try_start_2c4
    invoke-virtual {v3}, Ljavax/net/ssl/SSLSocket;->close()V

    :cond_2c7
    throw v4
    :try_end_2c8
    .catchall {:try_start_2c4 .. :try_end_2c8} :catchall_2c8

    :catchall_2c8
    move-exception v0

    goto :goto_2d1

    :catchall_2ca
    move-exception v0

    move-object/from16 v16, v7

    const/4 v7, 0x2

    const/16 v11, 0x20

    :goto_2d0
    const/4 v4, 0x0

    :goto_2d1
    if-eqz v4, :cond_2d9

    if-eq v4, v0, :cond_2da

    :try_start_2d5
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2da

    :cond_2d9
    move-object v4, v0

    :cond_2da
    :goto_2da
    throw v4
    :try_end_2db
    .catch Ljava/net/SocketTimeoutException; {:try_start_2d5 .. :try_end_2db} :catch_2de
    .catchall {:try_start_2d5 .. :try_end_2db} :catchall_2db

    :catchall_2db
    move-exception v0

    const/4 v2, 0x0

    goto :goto_320

    :catch_2de
    move-exception v0

    if-eqz p2, :cond_31f

    :try_start_2e1
    invoke-virtual {v10}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v3

    if-nez v3, :cond_31f

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirLinkProtocol;->localNetwork()Lcom/kannova/app/AirLinkProtocol$Lan;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirLinkProtocol;->trusted()[B

    move-result-object v3

    if-eqz v3, :cond_308

    if-eqz v0, :cond_308

    iget-object v3, v2, Lcom/kannova/app/AirLinkProtocol$Lan;->address:Ljava/net/InetAddress;

    iget-object v4, v0, Lcom/kannova/app/AirLinkProtocol$Lan;->address:Ljava/net/InetAddress;

    invoke-virtual {v3, v4}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_308

    iget v3, v2, Lcom/kannova/app/AirLinkProtocol$Lan;->prefix:I

    iget v0, v0, Lcom/kannova/app/AirLinkProtocol$Lan;->prefix:I
    :try_end_301
    .catchall {:try_start_2e1 .. :try_end_301} :catchall_2db

    if-eq v3, v0, :cond_304

    goto :goto_308

    :cond_304
    const/4 v3, 0x0

    :try_start_305
    iput-object v3, v1, Lcom/kannova/app/AirLinkProtocol;->peer:Ljava/net/Socket;

    goto :goto_2b6

    :cond_308
    :goto_308
    const/4 v2, 0x0

    iput-object v2, v1, Lcom/kannova/app/AirLinkProtocol;->peer:Ljava/net/Socket;
    :try_end_30b
    .catchall {:try_start_305 .. :try_end_30b} :catchall_348

    if-eqz v10, :cond_314

    :try_start_30d
    invoke-virtual {v10}, Ljava/net/ServerSocket;->close()V
    :try_end_310
    .catchall {:try_start_30d .. :try_end_310} :catchall_311

    goto :goto_314

    :catchall_311
    move-exception v0

    goto/16 :goto_4f

    :cond_314
    :goto_314
    if-eqz v16, :cond_319

    invoke-virtual/range {v16 .. v16}, Ljava/util/Timer;->cancel()V

    :cond_319
    if-eqz v5, :cond_31e

    invoke-static {v5, v9}, Ljava/util/Arrays;->fill([BB)V

    :cond_31e
    return-void

    :cond_31f
    :try_start_31f
    throw v0
    :try_end_320
    .catchall {:try_start_31f .. :try_end_320} :catchall_2db

    :goto_320
    :try_start_320
    iput-object v2, v1, Lcom/kannova/app/AirLinkProtocol;->peer:Ljava/net/Socket;

    throw v0

    :cond_323
    :goto_323
    move-object/from16 v16, v7

    :goto_325
    const/4 v2, 0x0

    iget-object v0, v1, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_335

    if-nez p2, :cond_335

    const-string v0, "Pairing expired. Open Air Remote on the receiver again."

    invoke-direct {v1, v0}, Lcom/kannova/app/AirLinkProtocol;->disconnect(Ljava/lang/String;)V
    :try_end_335
    .catchall {:try_start_320 .. :try_end_335} :catchall_348

    :cond_335
    if-eqz v10, :cond_33d

    :try_start_337
    invoke-virtual {v10}, Ljava/net/ServerSocket;->close()V
    :try_end_33a
    .catchall {:try_start_337 .. :try_end_33a} :catchall_33b

    goto :goto_33d

    :catchall_33b
    move-exception v0

    goto :goto_35a

    :cond_33d
    :goto_33d
    if-eqz v16, :cond_342

    invoke-virtual/range {v16 .. v16}, Ljava/util/Timer;->cancel()V

    :cond_342
    if-eqz v5, :cond_347

    invoke-static {v5, v9}, Ljava/util/Arrays;->fill([BB)V

    :cond_347
    return-void

    :catchall_348
    move-exception v0

    goto :goto_34d

    :catchall_34a
    move-exception v0

    move-object/from16 v16, v7

    :goto_34d
    move-object v4, v0

    :goto_34e
    if-eqz v10, :cond_353

    :try_start_350
    invoke-virtual {v10}, Ljava/net/ServerSocket;->close()V

    :cond_353
    throw v4
    :try_end_354
    .catchall {:try_start_350 .. :try_end_354} :catchall_354

    :catchall_354
    move-exception v0

    goto :goto_35b

    :catchall_356
    move-exception v0

    move-object/from16 v16, v7

    const/4 v2, 0x0

    :goto_35a
    move-object v4, v2

    :goto_35b
    if-eqz v4, :cond_363

    if-eq v4, v0, :cond_364

    :try_start_35f
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_364

    :cond_363
    move-object v4, v0

    :cond_364
    :goto_364
    throw v4
    :try_end_365
    .catchall {:try_start_35f .. :try_end_365} :catchall_365

    :catchall_365
    move-exception v0

    if-eqz v16, :cond_36b

    invoke-virtual/range {v16 .. v16}, Ljava/util/Timer;->cancel()V

    :cond_36b
    if-eqz v5, :cond_370

    invoke-static {v5, v9}, Ljava/util/Arrays;->fill([BB)V

    :cond_370
    throw v0
.end method

.method private release()V
    .registers 2

    invoke-virtual {p0}, Lcom/kannova/app/AirLinkProtocol;->stopDiscovery()V

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->writer:Ljava/lang/Thread;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_a
    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->accepting:Ljava/net/ServerSocket;

    invoke-static {v0}, Lcom/kannova/app/AirLinkProtocol;->closeQuietly(Ljava/io/Closeable;)V

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->peer:Ljava/net/Socket;

    invoke-static {v0}, Lcom/kannova/app/AirLinkProtocol;->closeQuietly(Ljava/io/Closeable;)V

    return-void
.end method

.method static safeName(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "Phone"

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    const/16 v1, 0x28

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v1, "[^a-zA-Z0-9 ._()-]"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_27

    goto :goto_28

    :cond_27
    move-object v0, p0

    :goto_28
    return-object v0
.end method

.method static sameLan(Ljava/net/InetAddress;ILjava/net/InetAddress;)Z
    .registers 7

    instance-of v0, p0, Ljava/net/Inet4Address;

    if-eqz v0, :cond_4d

    instance-of v0, p2, Ljava/net/Inet4Address;

    if-eqz v0, :cond_4d

    invoke-virtual {p0}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v0

    if-eqz v0, :cond_4d

    invoke-virtual {p2}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v0

    if-eqz v0, :cond_4d

    invoke-virtual {p0, p2}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4d

    const/4 v0, 0x1

    if-lt p1, v0, :cond_4d

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_4d

    rsub-int/lit8 v2, p1, 0x20

    const/4 v3, -0x1

    shl-int v2, v3, v2

    invoke-virtual {p0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    invoke-virtual {p2}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p2

    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p2

    and-int/2addr p0, v2

    and-int v3, p2, v2

    if-ne p0, v3, :cond_4d

    if-eq p1, v1, :cond_4c

    not-int p0, v2

    and-int p1, p2, p0

    if-eqz p1, :cond_4d

    if-eq p1, p0, :cond_4d

    :cond_4c
    return v0

    :cond_4d
    const/4 p0, 0x0

    return p0
.end method

.method private static scroll(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "{\"op\":\"scroll\""

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private start(ZLcom/kannova/app/AirLinkProtocol$Ticket;ZZ)V
    .registers 13

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_28

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->started:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_28

    :cond_13
    new-instance v0, Ljava/lang/Thread;

    new-instance v7, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda10;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p2

    move v4, p1

    move v5, p4

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda10;-><init>(Lcom/kannova/app/AirLinkProtocol;Lcom/kannova/app/AirLinkProtocol$Ticket;ZZZ)V

    const-string p1, "Kannova-AirLink"

    invoke-direct {v0, v7, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_28
    :goto_28
    return-void
.end method

.method static valid(Ljava/lang/String;)Z
    .registers 1

    invoke-static {p0}, Lcom/kannova/app/AirLinkProtocol$Ticket;->parse(Ljava/lang/String;)Lcom/kannova/app/AirLinkProtocol$Ticket;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method abstract advertise(I[B)V
.end method

.method ambientPollMillis()I
    .registers 2

    const/16 v0, 0x3a98

    return v0
.end method

.method approve(Z)V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/AirLinkProtocol;->approve(ZZ)V

    return-void
.end method

.method approve(ZZ)V
    .registers 4

    iget-boolean v0, p0, Lcom/kannova/app/AirLinkProtocol;->awaiting:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1e

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->decision:Ljava/util/concurrent/ArrayBlockingQueue;

    if-nez p1, :cond_12

    const/4 p1, 0x0

    goto :goto_17

    :cond_12
    if-eqz p2, :cond_16

    const/4 p1, 0x2

    goto :goto_17

    :cond_16
    const/4 p1, 0x1

    :goto_17
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    :cond_1e
    return-void
.end method

.method public close()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/AirLinkProtocol;->silent:Z

    const-string v0, ""

    invoke-direct {p0, v0}, Lcom/kannova/app/AirLinkProtocol;->disconnect(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->accepting:Ljava/net/ServerSocket;

    invoke-static {v0}, Lcom/kannova/app/AirLinkProtocol;->closeQuietly(Ljava/io/Closeable;)V

    return-void
.end method

.method host()V
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {p0, v2, v0, v1, v1}, Lcom/kannova/app/AirLinkProtocol;->start(ZLcom/kannova/app/AirLinkProtocol$Ticket;ZZ)V

    return-void
.end method

.method hostTrusted()V
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {p0, v2, v0, v1, v2}, Lcom/kannova/app/AirLinkProtocol;->start(ZLcom/kannova/app/AirLinkProtocol$Ticket;ZZ)V

    return-void
.end method

.method join(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    invoke-static {p1}, Lcom/kannova/app/AirLinkProtocol$Ticket;->parse(Ljava/lang/String;)Lcom/kannova/app/AirLinkProtocol$Ticket;

    move-result-object p1

    invoke-direct {p0, v0, p1, v0, v0}, Lcom/kannova/app/AirLinkProtocol;->start(ZLcom/kannova/app/AirLinkProtocol$Ticket;ZZ)V

    return-void
.end method

.method synthetic lambda$0$com-kannova-app-AirLinkProtocol(Ljava/lang/Runnable;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_b
    return-void
.end method

.method synthetic lambda$1$com-kannova-app-AirLinkProtocol(Lcom/kannova/app/AirLinkProtocol$Ticket;ZZZ)V
    .registers 9

    .line 0
    const-string v0, "Air Remote disconnected. Reconnect to your saved device."

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p0}, Lcom/kannova/app/AirLinkProtocol;->localNetwork()Lcom/kannova/app/AirLinkProtocol$Lan;

    move-result-object v2

    if-nez v2, :cond_19

    const-string p2, "Use local Wi-Fi or Ethernet on both devices. VPN connections are unsupported."
    :try_end_b
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_b} :catch_83
    .catch Ljavax/net/ssl/SSLException; {:try_start_3 .. :try_end_b} :catch_73
    .catch Ljava/security/GeneralSecurityException; {:try_start_3 .. :try_end_b} :catch_73
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_b} :catch_62
    .catchall {:try_start_3 .. :try_end_b} :catchall_60

    if-eqz p1, :cond_12

    iget-object p1, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    invoke-static {p1, v1}, Ljava/util/Arrays;->fill([BB)V

    :cond_12
    :goto_12
    invoke-direct {p0, p2}, Lcom/kannova/app/AirLinkProtocol;->disconnect(Ljava/lang/String;)V

    :goto_15
    invoke-direct {p0}, Lcom/kannova/app/AirLinkProtocol;->release()V

    return-void

    :cond_19
    :try_start_19
    iget-object v3, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3
    :try_end_1f
    .catch Ljava/net/SocketTimeoutException; {:try_start_19 .. :try_end_1f} :catch_83
    .catch Ljavax/net/ssl/SSLException; {:try_start_19 .. :try_end_1f} :catch_73
    .catch Ljava/security/GeneralSecurityException; {:try_start_19 .. :try_end_1f} :catch_73
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_1f} :catch_62
    .catchall {:try_start_19 .. :try_end_1f} :catchall_60

    if-eqz v3, :cond_2c

    if-eqz p1, :cond_28

    iget-object p1, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    invoke-static {p1, v1}, Ljava/util/Arrays;->fill([BB)V

    :cond_28
    invoke-direct {p0, v0}, Lcom/kannova/app/AirLinkProtocol;->disconnect(Ljava/lang/String;)V

    goto :goto_15

    :cond_2c
    if-eqz p2, :cond_32

    :try_start_2e
    invoke-direct {p0, v2, p3}, Lcom/kannova/app/AirLinkProtocol;->receive(Lcom/kannova/app/AirLinkProtocol$Lan;Z)V

    goto :goto_4e

    :cond_32
    if-eqz p4, :cond_38

    invoke-virtual {p0, v2}, Lcom/kannova/app/AirLinkProtocol;->restore(Lcom/kannova/app/AirLinkProtocol$Lan;)Lcom/kannova/app/AirLinkProtocol$Ticket;

    move-result-object p1

    :cond_38
    if-eqz p1, :cond_56

    iget-object p2, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->address:Ljava/net/InetAddress;

    invoke-virtual {v2, p2}, Lcom/kannova/app/AirLinkProtocol$Lan;->allows(Ljava/net/InetAddress;)Z

    move-result p2

    if-nez p2, :cond_43

    goto :goto_56

    :cond_43
    iget-object p2, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-nez p2, :cond_4e

    invoke-direct {p0, v2, p1, p4}, Lcom/kannova/app/AirLinkProtocol;->connect(Lcom/kannova/app/AirLinkProtocol$Lan;Lcom/kannova/app/AirLinkProtocol$Ticket;Z)V
    :try_end_4e
    .catch Ljava/net/SocketTimeoutException; {:try_start_2e .. :try_end_4e} :catch_83
    .catch Ljavax/net/ssl/SSLException; {:try_start_2e .. :try_end_4e} :catch_73
    .catch Ljava/security/GeneralSecurityException; {:try_start_2e .. :try_end_4e} :catch_73
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_4e} :catch_62
    .catchall {:try_start_2e .. :try_end_4e} :catchall_60

    :cond_4e
    :goto_4e
    if-eqz p1, :cond_6f

    iget-object p1, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    invoke-static {p1, v1}, Ljava/util/Arrays;->fill([BB)V

    goto :goto_6f

    :cond_56
    :goto_56
    :try_start_56
    const-string p2, "Open Kannova on the receiver and use the same local network, or scan a new code."
    :try_end_58
    .catch Ljava/net/SocketTimeoutException; {:try_start_56 .. :try_end_58} :catch_83
    .catch Ljavax/net/ssl/SSLException; {:try_start_56 .. :try_end_58} :catch_73
    .catch Ljava/security/GeneralSecurityException; {:try_start_56 .. :try_end_58} :catch_73
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_58} :catch_62
    .catchall {:try_start_56 .. :try_end_58} :catchall_60

    if-eqz p1, :cond_12

    iget-object p1, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    invoke-static {p1, v1}, Ljava/util/Arrays;->fill([BB)V

    goto :goto_12

    :catchall_60
    move-exception p2

    goto :goto_95

    :catch_62
    :try_start_62
    iget-boolean p2, p0, Lcom/kannova/app/AirLinkProtocol;->connected:Z

    if-nez p2, :cond_68

    const-string v0, "Connection unavailable. Open Kannova on the receiver, or scan a new code."
    :try_end_68
    .catchall {:try_start_62 .. :try_end_68} :catchall_60

    :cond_68
    if-eqz p1, :cond_6f

    iget-object p1, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    invoke-static {p1, v1}, Ljava/util/Arrays;->fill([BB)V

    :cond_6f
    :goto_6f
    invoke-direct {p0, v0}, Lcom/kannova/app/AirLinkProtocol;->disconnect(Ljava/lang/String;)V

    goto :goto_7f

    :catch_73
    :try_start_73
    const-string p2, "Could not verify the secure connection. Check device clocks and scan a new code."
    :try_end_75
    .catchall {:try_start_73 .. :try_end_75} :catchall_60

    if-eqz p1, :cond_7c

    iget-object p1, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    invoke-static {p1, v1}, Ljava/util/Arrays;->fill([BB)V

    :cond_7c
    :goto_7c
    invoke-direct {p0, p2}, Lcom/kannova/app/AirLinkProtocol;->disconnect(Ljava/lang/String;)V

    :goto_7f
    invoke-direct {p0}, Lcom/kannova/app/AirLinkProtocol;->release()V

    goto :goto_94

    :catch_83
    :try_start_83
    iget-boolean p2, p0, Lcom/kannova/app/AirLinkProtocol;->connected:Z

    if-eqz p2, :cond_8a

    const-string p2, "Connection lost."

    goto :goto_8c

    :cond_8a
    const-string p2, "Pairing timed out. Open Air Remote on the receiver."
    :try_end_8c
    .catchall {:try_start_83 .. :try_end_8c} :catchall_60

    :goto_8c
    if-eqz p1, :cond_7c

    iget-object p1, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    invoke-static {p1, v1}, Ljava/util/Arrays;->fill([BB)V

    goto :goto_7c

    :goto_94
    return-void

    :goto_95
    if-eqz p1, :cond_9c

    iget-object p1, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    invoke-static {p1, v1}, Ljava/util/Arrays;->fill([BB)V

    :cond_9c
    invoke-direct {p0, v0}, Lcom/kannova/app/AirLinkProtocol;->disconnect(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/kannova/app/AirLinkProtocol;->release()V

    throw p2
.end method

.method synthetic lambda$2$com-kannova-app-AirLinkProtocol(Ljava/lang/String;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->listener:Lcom/kannova/app/AirLinkProtocol$Listener;

    invoke-interface {v0, p1}, Lcom/kannova/app/AirLinkProtocol$Listener;->onCode(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$3$com-kannova-app-AirLinkProtocol(Ljava/lang/String;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->listener:Lcom/kannova/app/AirLinkProtocol$Listener;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Saved \u2022 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/kannova/app/AirLinkProtocol$Listener;->onRequest(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$4$com-kannova-app-AirLinkProtocol(ILjava/lang/String;)V
    .registers 6

    .line 0
    iget-boolean v0, p0, Lcom/kannova/app/AirLinkProtocol;->awaiting:Z

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->listener:Lcom/kannova/app/AirLinkProtocol$Listener;

    new-instance v1, Ljava/lang/StringBuilder;

    const v2, 0x4b415201    # 1.2669441E7f

    if-ne p1, v2, :cond_10

    const-string p1, "Legacy \u2022 "

    goto :goto_12

    :cond_10
    const-string p1, "New \u2022 "

    :goto_12
    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/kannova/app/AirLinkProtocol$Listener;->onRequest(Ljava/lang/String;)V

    :cond_1f
    return-void
.end method

.method synthetic lambda$5$com-kannova-app-AirLinkProtocol(I)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->listener:Lcom/kannova/app/AirLinkProtocol$Listener;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/kannova/app/AirLinkProtocol$Listener;->onVerify(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$6$com-kannova-app-AirLinkProtocol(Ljava/io/DataOutputStream;)V
    .registers 6

    .line 0
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_2b

    :cond_9
    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->outbound:Ljava/util/concurrent/ArrayBlockingQueue;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x8

    invoke-virtual {v0, v2, v3, v1}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_19

    const/4 v1, 0x0

    goto :goto_1a

    :cond_19
    array-length v1, v0

    :goto_1a
    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeShort(I)V

    if-eqz v0, :cond_22

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->write([B)V

    :cond_22
    invoke-virtual {p1}, Ljava/io/DataOutputStream;->flush()V
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_25} :catch_26
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_25} :catch_26

    goto :goto_0

    :catch_26
    const-string p1, "Air Remote connection lost."

    invoke-direct {p0, p1}, Lcom/kannova/app/AirLinkProtocol;->disconnect(Ljava/lang/String;)V

    :goto_2b
    return-void
.end method

.method synthetic lambda$8$com-kannova-app-AirLinkProtocol(Ljava/lang/String;)V
    .registers 3

    .line 0
    :try_start_0
    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->listener:Lcom/kannova/app/AirLinkProtocol$Listener;

    invoke-interface {v0, p1}, Lcom/kannova/app/AirLinkProtocol$Listener;->onMessage(Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_13

    :cond_d
    iget-object p1, p0, Lcom/kannova/app/AirLinkProtocol;->slots:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    return-void

    :catchall_13
    move-exception p1

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->slots:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    throw p1
.end method

.method synthetic lambda$9$com-kannova-app-AirLinkProtocol(Ljava/lang/String;)V
    .registers 3

    .line 0
    iget-boolean v0, p0, Lcom/kannova/app/AirLinkProtocol;->silent:Z

    if-nez v0, :cond_9

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->listener:Lcom/kannova/app/AirLinkProtocol$Listener;

    invoke-interface {v0, p1}, Lcom/kannova/app/AirLinkProtocol$Listener;->onClosed(Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method abstract localNetwork()Lcom/kannova/app/AirLinkProtocol$Lan;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method abstract model()Ljava/lang/String;
.end method

.method abstract now()J
.end method

.method reconnect()V
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {p0, v2, v0, v1, v2}, Lcom/kannova/app/AirLinkProtocol;->start(ZLcom/kannova/app/AirLinkProtocol$Ticket;ZZ)V

    return-void
.end method

.method abstract rememberPhone([B)Z
.end method

.method abstract rememberTv(Lcom/kannova/app/AirLinkProtocol$Ticket;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method abstract restore(Lcom/kannova/app/AirLinkProtocol$Lan;)Lcom/kannova/app/AirLinkProtocol$Ticket;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method abstract rollbackTv()V
.end method

.method send(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/AirLinkProtocol;->send(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method send(Ljava/lang/String;Z)Z
    .registers 7

    iget-boolean v0, p0, Lcom/kannova/app/AirLinkProtocol;->connected:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_66

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_66

    if-eqz p1, :cond_66

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_66

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x2000

    if-le v0, v2, :cond_1e

    goto :goto_66

    :cond_1e
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    array-length v3, v0

    if-le v3, v2, :cond_28

    return v1

    :cond_28
    iget-object v2, p0, Lcom/kannova/app/AirLinkProtocol;->outbound:Ljava/util/concurrent/ArrayBlockingQueue;

    monitor-enter v2

    :try_start_2b
    iget-boolean v3, p0, Lcom/kannova/app/AirLinkProtocol;->connected:Z

    if-eqz v3, :cond_61

    iget-object v3, p0, Lcom/kannova/app/AirLinkProtocol;->stopped:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_38

    goto :goto_61

    :cond_38
    if-eqz p2, :cond_4d

    iget-object v3, p0, Lcom/kannova/app/AirLinkProtocol;->outbound:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v3}, Ljava/util/concurrent/ArrayBlockingQueue;->size()I

    move-result v3

    const-string p2, "{\"op\":\"voice399\""
    invoke-virtual {p1,p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p2
    if-eqz p2,:voice399_normal
    const/4 p1,0x1
    goto :goto_49
    :voice399_normal
    invoke-static {p1}, Lcom/kannova/app/AirLinkProtocol;->move(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_48

    const/4 p1, 0x2

    goto :goto_49

    :cond_48
    const/4 p1, 0x4

    :goto_49
    if-lt v3, p1, :cond_4d

    monitor-exit v2

    return v1

    :cond_4d
    iget-object p1, p0, Lcom/kannova/app/AirLinkProtocol;->outbound:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_58

    monitor-exit v2

    const/4 p1, 0x1

    return p1

    :cond_58
    monitor-exit v2
    :try_end_59
    .catchall {:try_start_2b .. :try_end_59} :catchall_63

    if-nez p2, :cond_60

    const-string p1, "Network too slow. Please reconnect."

    invoke-direct {p0, p1}, Lcom/kannova/app/AirLinkProtocol;->disconnect(Ljava/lang/String;)V

    :cond_60
    return v1

    :cond_61
    :goto_61
    :try_start_61
    monitor-exit v2

    return v1

    :catchall_63
    move-exception p1

    monitor-exit v2
    :try_end_65
    .catchall {:try_start_61 .. :try_end_65} :catchall_63

    throw p1

    :cond_66
    :goto_66
    return v1
.end method

.method abstract serverIdentity()Lcom/kannova/app/AirLinkProtocol$Identity;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method abstract stopDiscovery()V
.end method

.method abstract trusted()[B
.end method
