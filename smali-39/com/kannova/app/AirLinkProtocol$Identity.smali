.class final Lcom/kannova/app/AirLinkProtocol$Identity;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/AirLinkProtocol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Identity"
.end annotation


# instance fields
.field final context:Ljavax/net/ssl/SSLContext;

.field final pin:[B


# direct methods
.method constructor <init>(Ljavax/net/ssl/KeyManager;Ljava/security/cert/X509Certificate;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "TLS"

    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    iput-object v0, p0, Lcom/kannova/app/AirLinkProtocol$Identity;->context:Ljavax/net/ssl/SSLContext;

    filled-new-array {p1}, [Ljavax/net/ssl/KeyManager;

    move-result-object p1

    const/4 v1, 0x0

    # getter for: Lcom/kannova/app/AirLinkProtocol;->RANDOM:Ljava/security/SecureRandom;
    invoke-static {}, Lcom/kannova/app/AirLinkProtocol;->access$0()Ljava/security/SecureRandom;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    invoke-static {p2}, Lcom/kannova/app/AirLinkProtocol;->fingerprint(Ljava/security/cert/X509Certificate;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/kannova/app/AirLinkProtocol$Identity;->pin:[B

    return-void
.end method
