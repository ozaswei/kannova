.class final Lcom/kannova/app/AirLink;
.super Lcom/kannova/app/AirLinkProtocol;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/AirLink$TvKey;
    }
.end annotation


# static fields
.field private static final ALIAS:Ljava/lang/String; = "com.kannova.app.air.v1"


# instance fields
.field private final discovery:Lcom/kannova/app/AirDiscovery;

.field private final networks:Landroid/net/ConnectivityManager;

.field private final vault:Lcom/kannova/app/AirVault;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/kannova/app/AirLinkProtocol$Listener;)V
    .registers 5

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/kannova/app/AirLink$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/kannova/app/AirLink$$ExternalSyntheticLambda0;-><init>(Landroid/os/Handler;)V

    invoke-direct {p0, p2, v1}, Lcom/kannova/app/AirLinkProtocol;-><init>(Lcom/kannova/app/AirLinkProtocol$Listener;Ljava/util/concurrent/Executor;)V

    new-instance p2, Lcom/kannova/app/AirVault;

    invoke-direct {p2, p1}, Lcom/kannova/app/AirVault;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/kannova/app/AirLink;->vault:Lcom/kannova/app/AirVault;

    new-instance p2, Lcom/kannova/app/AirDiscovery;

    invoke-direct {p2, p1}, Lcom/kannova/app/AirDiscovery;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/kannova/app/AirLink;->discovery:Lcom/kannova/app/AirDiscovery;

    const-class p2, Landroid/net/ConnectivityManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    iput-object p1, p0, Lcom/kannova/app/AirLink;->networks:Landroid/net/ConnectivityManager;

    return-void
.end method

.method static forget(Landroid/content/Context;Z)V
    .registers 3

    new-instance v0, Lcom/kannova/app/AirVault;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirVault;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Lcom/kannova/app/AirVault;->forget(Z)V

    return-void
.end method

.method static hasTrusted(Landroid/content/Context;Z)Z
    .registers 3

    new-instance v0, Lcom/kannova/app/AirVault;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirVault;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Lcom/kannova/app/AirVault;->has(Z)Z

    move-result p0

    return p0
.end method


# virtual methods
.method advertise(I[B)V
    .registers 4

    iget-object v0, p0, Lcom/kannova/app/AirLink;->discovery:Lcom/kannova/app/AirDiscovery;

    invoke-virtual {v0, p1, p2}, Lcom/kannova/app/AirDiscovery;->advertise(I[B)V

    return-void
.end method

.method approve(ZZ)V
    .registers 3

    invoke-super {p0, p1, p2}, Lcom/kannova/app/AirLinkProtocol;->approve(ZZ)V

    return-void
.end method

.method hostTrusted()V
    .registers 1

    invoke-super {p0}, Lcom/kannova/app/AirLinkProtocol;->hostTrusted()V

    return-void
.end method

.method localNetwork()Lcom/kannova/app/AirLinkProtocol$Lan;
    .registers 7

    iget-object v0, p0, Lcom/kannova/app/AirLink;->networks:Landroid/net/ConnectivityManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_62

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    if-eqz v0, :cond_62

    iget-object v2, p0, Lcom/kannova/app/AirLink;->networks:Landroid/net/ConnectivityManager;

    invoke-virtual {v2, v0}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v2

    if-eqz v2, :cond_62

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v3

    if-eqz v3, :cond_1b

    goto :goto_62

    :cond_1b
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v3

    if-nez v3, :cond_29

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v2

    if-eqz v2, :cond_31

    :cond_29
    iget-object v2, p0, Lcom/kannova/app/AirLink;->networks:Landroid/net/ConnectivityManager;

    invoke-virtual {v2, v0}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v2

    if-nez v2, :cond_32

    :cond_31
    return-object v1

    :cond_32
    invoke-virtual {v2}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_41

    return-object v1

    :cond_41
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/LinkAddress;

    invoke-virtual {v3}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    instance-of v5, v4, Ljava/net/Inet4Address;

    if-eqz v5, :cond_3a

    invoke-virtual {v4}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v5

    if-eqz v5, :cond_3a

    new-instance v1, Lcom/kannova/app/AirLinkProtocol$Lan;

    invoke-virtual {v3}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result v2

    invoke-virtual {v0}, Landroid/net/Network;->getSocketFactory()Ljavax/net/SocketFactory;

    move-result-object v0

    invoke-direct {v1, v4, v2, v0}, Lcom/kannova/app/AirLinkProtocol$Lan;-><init>(Ljava/net/InetAddress;ILjavax/net/SocketFactory;)V

    :cond_62
    :goto_62
    return-object v1
.end method

.method model()Ljava/lang/String;
    .registers 2

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    return-object v0
.end method

.method now()J
    .registers 3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method reconnect()V
    .registers 1

    invoke-super {p0}, Lcom/kannova/app/AirLinkProtocol;->reconnect()V

    return-void
.end method

.method rememberPhone([B)Z
    .registers 3

    iget-object v0, p0, Lcom/kannova/app/AirLink;->vault:Lcom/kannova/app/AirVault;

    invoke-virtual {v0, p1}, Lcom/kannova/app/AirVault;->saveTv([B)Z

    move-result p1

    return p1
.end method

.method rememberTv(Lcom/kannova/app/AirLinkProtocol$Ticket;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iget-object v0, p0, Lcom/kannova/app/AirLink;->vault:Lcom/kannova/app/AirVault;

    invoke-virtual {v0, p1}, Lcom/kannova/app/AirVault;->savePhone(Lcom/kannova/app/AirLinkProtocol$Ticket;)Z

    move-result p1

    return p1
.end method

.method restore(Lcom/kannova/app/AirLinkProtocol$Lan;)Lcom/kannova/app/AirLinkProtocol$Ticket;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iget-object v0, p0, Lcom/kannova/app/AirLink;->vault:Lcom/kannova/app/AirVault;

    invoke-virtual {v0}, Lcom/kannova/app/AirVault;->loadPhone()Lcom/kannova/app/AirLinkProtocol$Ticket;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return-object p1

    :cond_a
    iget-object v1, p0, Lcom/kannova/app/AirLink;->discovery:Lcom/kannova/app/AirDiscovery;

    invoke-virtual {v1, p1, v0}, Lcom/kannova/app/AirDiscovery;->locate(Lcom/kannova/app/AirLinkProtocol$Lan;Lcom/kannova/app/AirLinkProtocol$Ticket;)Lcom/kannova/app/AirLinkProtocol$Ticket;

    move-result-object p1

    return-object p1
.end method

.method rollbackTv()V
    .registers 2

    iget-object v0, p0, Lcom/kannova/app/AirLink;->vault:Lcom/kannova/app/AirVault;

    invoke-virtual {v0}, Lcom/kannova/app/AirVault;->rollbackPhone()V

    return-void
.end method

.method serverIdentity()Lcom/kannova/app/AirLinkProtocol$Identity;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/kannova/app/AirLink;

    monitor-enter v0

    :try_start_3
    const-string v1, "AndroidKeyStore"

    invoke-static {v1}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    const-string v3, "com.kannova.app.air.v1"

    invoke-virtual {v1, v3}, Ljava/security/KeyStore;->getCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    move-result-object v3

    check-cast v3, Ljava/security/cert/X509Certificate;

    if-eqz v3, :cond_2b

    invoke-virtual {v3}, Ljava/security/cert/X509Certificate;->getNotAfter()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/32 v7, 0x1d4c0

    add-long/2addr v5, v7

    cmp-long v3, v3, v5

    if-gez v3, :cond_90

    :cond_2b
    const-string v3, "EC"

    const-string v4, "AndroidKeyStore"

    invoke-static {v3, v4}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    move-result-object v3

    new-instance v4, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const-string v5, "com.kannova.app.air.v1"

    const/16 v6, 0xc

    invoke-direct {v4, v5, v6}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    new-instance v5, Ljava/security/spec/ECGenParameterSpec;

    const-string v6, "secp256r1"

    invoke-direct {v5, v6}, Ljava/security/spec/ECGenParameterSpec;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setAlgorithmParameterSpec(Ljava/security/spec/AlgorithmParameterSpec;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v4

    const-string v5, "NONE"

    const-string v6, "SHA-256"

    const-string v7, "SHA-384"

    const-string v8, "SHA-512"

    filled-new-array {v5, v6, v7, v8}, [Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setDigests([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v4

    new-instance v5, Ljavax/security/auth/x500/X500Principal;

    const-string v6, "CN=Kannova Air Remote"

    invoke-direct {v5, v6}, Ljavax/security/auth/x500/X500Principal;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setCertificateSubject(Ljavax/security/auth/x500/X500Principal;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v4

    new-instance v5, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-wide/32 v8, 0x5265c00

    sub-long/2addr v6, v8

    invoke-direct {v5, v6, v7}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v4, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setCertificateNotBefore(Ljava/util/Date;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v4

    new-instance v5, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-wide v8, 0x496cebb800L

    add-long/2addr v6, v8

    invoke-direct {v5, v6, v7}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v4, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setCertificateNotAfter(Ljava/util/Date;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    invoke-virtual {v3}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    :cond_90
    const-string v3, "com.kannova.app.air.v1"

    invoke-virtual {v1, v3}, Ljava/security/KeyStore;->getCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    move-result-object v3

    check-cast v3, Ljava/security/cert/X509Certificate;

    const-string v4, "com.kannova.app.air.v1"

    invoke-virtual {v1, v4, v2}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object v1

    check-cast v1, Ljava/security/PrivateKey;

    if-eqz v3, :cond_b3

    if-eqz v1, :cond_b3

    invoke-virtual {v3}, Ljava/security/cert/X509Certificate;->checkValidity()V

    new-instance v2, Lcom/kannova/app/AirLinkProtocol$Identity;

    new-instance v4, Lcom/kannova/app/AirLink$TvKey;

    invoke-direct {v4, v1, v3}, Lcom/kannova/app/AirLink$TvKey;-><init>(Ljava/security/PrivateKey;Ljava/security/cert/X509Certificate;)V

    invoke-direct {v2, v4, v3}, Lcom/kannova/app/AirLinkProtocol$Identity;-><init>(Ljavax/net/ssl/KeyManager;Ljava/security/cert/X509Certificate;)V

    monitor-exit v0

    return-object v2

    :cond_b3
    new-instance v1, Ljava/security/KeyStoreException;

    const-string v2, "Air Remote key unavailable"

    invoke-direct {v1, v2}, Ljava/security/KeyStoreException;-><init>(Ljava/lang/String;)V

    throw v1

    :catchall_bb
    move-exception v1

    monitor-exit v0
    :try_end_bd
    .catchall {:try_start_3 .. :try_end_bd} :catchall_bb

    throw v1
.end method

.method stopDiscovery()V
    .registers 2

    iget-object v0, p0, Lcom/kannova/app/AirLink;->discovery:Lcom/kannova/app/AirDiscovery;

    invoke-virtual {v0}, Lcom/kannova/app/AirDiscovery;->close()V

    return-void
.end method

.method trusted()[B
    .registers 2

    iget-object v0, p0, Lcom/kannova/app/AirLink;->vault:Lcom/kannova/app/AirVault;

    invoke-virtual {v0}, Lcom/kannova/app/AirVault;->loadTv()[B

    move-result-object v0

    return-object v0
.end method
