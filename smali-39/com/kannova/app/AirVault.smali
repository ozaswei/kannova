.class final Lcom/kannova/app/AirVault;
.super Ljava/lang/Object;


# static fields
.field private static final ALIAS:Ljava/lang/String; = "com.kannova.app.air.saved.v1"

.field private static final PHONE:Ljava/lang/String; = "savedTv"

.field private static final PHONE_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final TV:Ljava/lang/String; = "phoneDigest"

.field private static final TV_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;


# instance fields
.field private pendingPhone:Ljava/lang/String;

.field private final phoneEpoch:J

.field private final prefs:Landroid/content/SharedPreferences;

.field private priorPhone:Ljava/lang/String;

.field private final tvEpoch:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/kannova/app/AirVault;->TV_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/kannova/app/AirVault;->PHONE_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/kannova/app/AirVault;->TV_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/kannova/app/AirVault;->tvEpoch:J

    sget-object v0, Lcom/kannova/app/AirVault;->PHONE_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/kannova/app/AirVault;->phoneEpoch:J

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "kannova_air_private"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/kannova/app/AirVault;->prefs:Landroid/content/SharedPreferences;

    return-void
.end method

.method private save(ZLjava/lang/String;)Z
    .registers 9

    const-class v0, Lcom/kannova/app/AirVault;

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p1, :cond_13

    :try_start_6
    iget-wide v2, p0, Lcom/kannova/app/AirVault;->tvEpoch:J

    sget-object v4, Lcom/kannova/app/AirVault;->TV_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-eqz v2, :cond_21

    goto :goto_1f

    :cond_13
    iget-wide v2, p0, Lcom/kannova/app/AirVault;->phoneEpoch:J

    sget-object v4, Lcom/kannova/app/AirVault;->PHONE_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-eqz v2, :cond_21

    :goto_1f
    monitor-exit v0

    return v1

    :cond_21
    if-eqz p1, :cond_26

    const-string v2, "phoneDigest"

    goto :goto_28

    :cond_26
    const-string v2, "savedTv"

    :goto_28
    iget-object v3, p0, Lcom/kannova/app/AirVault;->prefs:Landroid/content/SharedPreferences;

    const/4 v4, 0x0

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/kannova/app/AirVault;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v2, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v4

    if-nez v4, :cond_4e

    iget-object p1, p0, Lcom/kannova/app/AirVault;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return v1

    :cond_4e
    if-nez p1, :cond_54

    iput-object v3, p0, Lcom/kannova/app/AirVault;->priorPhone:Ljava/lang/String;

    iput-object p2, p0, Lcom/kannova/app/AirVault;->pendingPhone:Ljava/lang/String;

    :cond_54
    monitor-exit v0

    const/4 p1, 0x1

    return p1

    :catchall_57
    move-exception p1

    monitor-exit v0
    :try_end_59
    .catchall {:try_start_6 .. :try_end_59} :catchall_57

    throw p1
.end method

.method private static declared-synchronized wrappingKey(Z)Ljavax/crypto/SecretKey;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/kannova/app/AirVault;

    monitor-enter v0

    :try_start_3
    const-string v1, "AndroidKeyStore"

    invoke-static {v1}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    const-string v3, "com.kannova.app.air.saved.v1"

    invoke-virtual {v1, v3, v2}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object v1

    check-cast v1, Ljavax/crypto/SecretKey;

    if-nez v1, :cond_51

    if-nez p0, :cond_1a

    goto :goto_51

    :cond_1a
    const-string p0, "AES"

    const-string v1, "AndroidKeyStore"

    invoke-static {p0, v1}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object p0

    new-instance v1, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const-string v2, "com.kannova.app.air.saved.v1"

    const/4 v3, 0x3

    invoke-direct {v1, v2, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    const/16 v2, 0x100

    invoke-virtual {v1, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setKeySize(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v1

    const-string v2, "GCM"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setBlockModes([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v1

    const-string v2, "NoPadding"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setEncryptionPaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljavax/crypto/KeyGenerator;->init(Ljava/security/spec/AlgorithmParameterSpec;)V

    invoke-virtual {p0}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    move-result-object p0
    :try_end_4f
    .catchall {:try_start_3 .. :try_end_4f} :catchall_53

    monitor-exit v0

    return-object p0

    :cond_51
    :goto_51
    monitor-exit v0

    return-object v1

    :catchall_53
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method forget(Z)V
    .registers 4

    const-class v0, Lcom/kannova/app/AirVault;

    monitor-enter v0

    if-eqz p1, :cond_8

    :try_start_5
    sget-object v1, Lcom/kannova/app/AirVault;->TV_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

    goto :goto_a

    :cond_8
    sget-object v1, Lcom/kannova/app/AirVault;->PHONE_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

    :goto_a
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    iget-object v1, p0, Lcom/kannova/app/AirVault;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz p1, :cond_18

    const-string p1, "phoneDigest"

    goto :goto_1a

    :cond_18
    const-string p1, "savedTv"

    :goto_1a
    invoke-interface {v1, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_23
    move-exception p1

    monitor-exit v0
    :try_end_25
    .catchall {:try_start_5 .. :try_end_25} :catchall_23

    throw p1
.end method

.method has(Z)Z
    .registers 3

    iget-object v0, p0, Lcom/kannova/app/AirVault;->prefs:Landroid/content/SharedPreferences;

    if-eqz p1, :cond_7

    const-string p1, "phoneDigest"

    goto :goto_9

    :cond_7
    const-string p1, "savedTv"

    :goto_9
    invoke-interface {v0, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method loadPhone()Lcom/kannova/app/AirLinkProtocol$Ticket;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iget-object v0, p0, Lcom/kannova/app/AirVault;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "savedTv"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_90

    iget-wide v3, p0, Lcom/kannova/app/AirVault;->phoneEpoch:J

    sget-object v1, Lcom/kannova/app/AirVault;->PHONE_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-eqz v3, :cond_19

    goto/16 :goto_90

    :cond_19
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {v3}, Lcom/kannova/app/AirVault;->wrappingKey(Z)Ljavax/crypto/SecretKey;

    move-result-object v4

    if-eqz v4, :cond_90

    array-length v5, v0

    const/16 v6, 0x62

    if-eq v5, v6, :cond_2e

    goto :goto_90

    :cond_2e
    const-string v5, "AES/GCM/NoPadding"

    invoke-static {v5}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v5

    new-instance v6, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v7, 0x80

    const/16 v8, 0xc

    invoke-direct {v6, v7, v0, v3, v8}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[BII)V

    const/4 v7, 0x2

    invoke-virtual {v5, v7, v4, v6}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    array-length v4, v0

    sub-int/2addr v4, v8

    invoke-virtual {v5, v0, v8, v4}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object v0

    const/4 v4, 0x4

    :try_start_48
    invoke-static {v0, v4}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v5

    invoke-static {v5}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v5

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v4

    const v6, 0xffff

    and-int/2addr v4, v6

    invoke-virtual {v5}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v6

    if-eqz v6, :cond_87

    const/16 v6, 0x400

    if-lt v4, v6, :cond_87

    iget-wide v6, p0, Lcom/kannova/app/AirVault;->phoneEpoch:J

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v8

    cmp-long v1, v6, v8

    if-eqz v1, :cond_71

    goto :goto_87

    :cond_71
    new-instance v1, Lcom/kannova/app/AirLinkProtocol$Ticket;

    const/4 v2, 0x6

    const/16 v6, 0x26

    invoke-static {v0, v2, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    const/16 v7, 0x46

    invoke-static {v0, v6, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    invoke-direct {v1, v5, v4, v2, v6}, Lcom/kannova/app/AirLinkProtocol$Ticket;-><init>(Ljava/net/InetAddress;I[B[B)V
    :try_end_83
    .catchall {:try_start_48 .. :try_end_83} :catchall_8b

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([BB)V

    return-object v1

    :cond_87
    :goto_87
    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([BB)V

    return-object v2

    :catchall_8b
    move-exception v1

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([BB)V

    throw v1

    :cond_90
    :goto_90
    return-object v2
.end method

.method loadTv()[B
    .registers 8

    iget-object v0, p0, Lcom/kannova/app/AirVault;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "phoneDigest"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_26

    iget-wide v3, p0, Lcom/kannova/app/AirVault;->tvEpoch:J

    sget-object v1, Lcom/kannova/app/AirVault;->TV_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-eqz v1, :cond_18

    goto :goto_26

    :cond_18
    :try_start_18
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object v0

    array-length v1, v0
    :try_end_21
    .catch Ljava/lang/IllegalArgumentException; {:try_start_18 .. :try_end_21} :catch_26

    const/16 v3, 0x20

    if-ne v1, v3, :cond_26

    move-object v2, v0

    :catch_26
    :cond_26
    :goto_26
    return-object v2
.end method

.method rollbackPhone()V
    .registers 8

    const-class v0, Lcom/kannova/app/AirVault;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/kannova/app/AirVault;->pendingPhone:Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_35

    iget-wide v3, p0, Lcom/kannova/app/AirVault;->phoneEpoch:J

    sget-object v1, Lcom/kannova/app/AirVault;->PHONE_EPOCH:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-nez v1, :cond_35

    iget-object v1, p0, Lcom/kannova/app/AirVault;->pendingPhone:Ljava/lang/String;

    iget-object v3, p0, Lcom/kannova/app/AirVault;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "savedTv"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object v1, p0, Lcom/kannova/app/AirVault;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "savedTv"

    iget-object v4, p0, Lcom/kannova/app/AirVault;->priorPhone:Ljava/lang/String;

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_35
    iput-object v2, p0, Lcom/kannova/app/AirVault;->priorPhone:Ljava/lang/String;

    iput-object v2, p0, Lcom/kannova/app/AirVault;->pendingPhone:Ljava/lang/String;

    monitor-exit v0

    return-void

    :catchall_3b
    move-exception v1

    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_3 .. :try_end_3d} :catchall_3b

    throw v1
.end method

.method savePhone(Lcom/kannova/app/AirLinkProtocol$Ticket;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iget-object v0, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    array-length v0, v0

    const/4 v1, 0x0

    const/16 v2, 0x20

    if-ne v0, v2, :cond_9b

    iget-object v0, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->pin:[B

    array-length v0, v0

    if-ne v0, v2, :cond_9b

    iget-object v0, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->address:Ljava/net/InetAddress;

    invoke-virtual {v0}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v0

    if-eqz v0, :cond_9b

    iget-object v0, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->address:Ljava/net/InetAddress;

    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    array-length v0, v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_9b

    iget v0, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->port:I

    const/16 v2, 0x400

    if-lt v0, v2, :cond_9b

    iget v0, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->port:I

    const v2, 0xffff

    if-le v0, v2, :cond_2d

    goto :goto_9b

    :cond_2d
    const/16 v0, 0x46

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v2, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->address:Ljava/net/InetAddress;

    invoke-virtual {v2}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget v2, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->port:I

    int-to-short v2, v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v2, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->pin:[B

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object p1, p1, Lcom/kannova/app/AirLinkProtocol$Ticket;->token:[B

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    :try_start_54
    const-string v0, "AES/GCM/NoPadding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v2}, Lcom/kannova/app/AirVault;->wrappingKey(Z)Ljavax/crypto/SecretKey;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    invoke-virtual {v0}, Ljavax/crypto/Cipher;->getIV()[B

    move-result-object v2

    array-length v3, v2
    :try_end_67
    .catchall {:try_start_54 .. :try_end_67} :catchall_96

    const/16 v4, 0xc

    if-eq v3, v4, :cond_6f

    invoke-static {p1, v1}, Ljava/util/Arrays;->fill([BB)V

    return v1

    :cond_6f
    :try_start_6f
    invoke-virtual {v0, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v0

    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v3

    array-length v4, v2

    array-length v5, v0

    add-int/2addr v4, v5

    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/kannova/app/AirVault;->save(ZLjava/lang/String;)Z

    move-result v0
    :try_end_92
    .catchall {:try_start_6f .. :try_end_92} :catchall_96

    invoke-static {p1, v1}, Ljava/util/Arrays;->fill([BB)V

    return v0

    :catchall_96
    move-exception v0

    invoke-static {p1, v1}, Ljava/util/Arrays;->fill([BB)V

    throw v0

    :cond_9b
    :goto_9b
    return v1
.end method

.method saveTv([B)Z
    .registers 4

    if-eqz p1, :cond_16

    array-length v0, p1

    const/16 v1, 0x20

    if-eq v0, v1, :cond_8

    goto :goto_16

    :cond_8
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lcom/kannova/app/AirVault;->save(ZLjava/lang/String;)Z

    move-result p1

    return p1

    :cond_16
    :goto_16
    const/4 p1, 0x0

    return p1
.end method
