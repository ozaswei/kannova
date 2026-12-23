.class final Lcom/kannova/app/SecureRetry410;
.super Ljava/lang/Object;
.source "SecureRetry410.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/SecureRetry410$Route;
    }
.end annotation


# static fields
.field static final ACCEPTED:I = 0x1

.field static final PROXY_OR_UNKNOWN:I = 0x3

.field static final REJECTED:I = 0x2

.field static final UNAVAILABLE:I = 0x4


# direct methods
.method constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static candidate(Ljava/lang/String;)Ljava/net/URI;
    .registers 6

    .line 27
    const-string v0, "."

    const/4 v1, 0x0

    if-eqz p0, :cond_5b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x2000

    if-le v2, v3, :cond_e

    goto :goto_5b

    .line 29
    :cond_e
    :try_start_e
    new-instance v2, Ljava/net/URI;

    invoke-direct {v2, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 30
    invoke-virtual {v2}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p0

    .line 31
    const-string v3, "https"

    invoke-virtual {v2}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_58

    invoke-virtual {v2}, Ljava/net/URI;->getRawUserInfo()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_58

    .line 32
    if-eqz p0, :cond_58

    const-string v3, "[A-Za-z0-9.-]{1,253}"

    invoke-virtual {p0, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_58

    .line 33
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_58

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_58

    .line 34
    invoke-virtual {v2}, Ljava/net/URI;->getPort()I

    move-result p0

    const/4 v0, -0x1

    if-eq p0, v0, :cond_57

    invoke-virtual {v2}, Ljava/net/URI;->getPort()I

    move-result p0

    const/4 v0, 0x1

    if-lt p0, v0, :cond_56

    invoke-virtual {v2}, Ljava/net/URI;->getPort()I

    move-result p0
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_51} :catch_59

    const v0, 0xffff

    if-le p0, v0, :cond_57

    :cond_56
    goto :goto_58

    .line 35
    :cond_57
    return-object v2

    .line 34
    :cond_58
    :goto_58
    return-object v1

    .line 36
    :catch_59
    move-exception p0

    return-object v1

    .line 27
    :cond_5b
    :goto_5b
    return-object v1
.end method

.method static directRoute(Ljava/net/URI;)Z
    .registers 4

    .line 73
    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Ljava/net/ProxySelector;->getDefault()Ljava/net/ProxySelector;

    move-result-object v1

    .line 74
    if-nez v1, :cond_8

    return v0

    .line 77
    :cond_8
    invoke-virtual {v1, p0}, Ljava/net/ProxySelector;->select(Ljava/net/URI;)Ljava/util/List;

    move-result-object p0

    .line 78
    if-eqz p0, :cond_2a

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2a

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2a

    .line 79
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/net/Proxy;

    invoke-virtual {p0}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object p0

    sget-object v1, Ljava/net/Proxy$Type;->DIRECT:Ljava/net/Proxy$Type;
    :try_end_27
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_27} :catch_2b

    if-ne p0, v1, :cond_2a

    .line 78
    return v2

    :cond_2a
    return v0

    .line 80
    :catch_2b
    move-exception p0

    return v0
.end method

.method static failureHint(Ljava/lang/String;Ljava/security/cert/X509Certificate;J)Ljava/lang/String;
    .registers 8

    .line 44
    invoke-static {p0}, Lcom/kannova/app/SecureRetry410;->candidate(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p0

    .line 45
    if-nez p0, :cond_8

    const/4 p0, 0x0

    goto :goto_c

    :cond_8
    invoke-virtual {p0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p0

    .line 46
    :goto_c
    new-instance v0, Ljava/lang/StringBuilder;

    if-nez p0, :cond_13

    const-string v1, "Site"

    goto :goto_14

    :cond_13
    move-object v1, p0

    :goto_14
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 47
    if-nez p1, :cond_3b

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "certificate validation failed. No certificate details supplied"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 49
    :cond_3b
    :try_start_3b
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getNotBefore()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    cmp-long v1, p2, v1

    if-gez v1, :cond_5b

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "certificate not yet valid. Check device time"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 50
    :cond_5b
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getNotAfter()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    cmp-long p2, p2, v1

    if-lez p2, :cond_7b

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "certificate expired according to device time"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 51
    :cond_7b
    if-eqz p0, :cond_10b

    const-string p2, "[0-9.]+"

    invoke-virtual {p0, p2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_10b

    .line 52
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getSubjectAlternativeNames()Ljava/util/Collection;

    move-result-object p1

    .line 53
    nop

    .line 54
    const/4 p2, 0x0

    if-eqz p1, :cond_f1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move p3, p2

    :cond_92
    :goto_92
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_9b

    move v2, p2

    move p2, p3

    goto :goto_f2

    :cond_9b
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 55
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    if-lt v2, v3, :cond_92

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_92

    .line 56
    const/4 v2, 0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Ljava/lang/String;

    if-nez v3, :cond_c0

    goto :goto_92

    .line 57
    :cond_c0
    nop

    .line 58
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 59
    const/16 v1, 0x2e

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 60
    invoke-virtual {p0, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_ee

    if-lez v1, :cond_ec

    const-string v3, "*."

    invoke-virtual {p3, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_ec

    .line 61
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_ec

    goto :goto_ee

    .line 54
    :cond_ec
    move p3, v2

    goto :goto_92

    .line 62
    :cond_ee
    :goto_ee
    nop

    .line 63
    move p2, v2

    goto :goto_f2

    .line 54
    :cond_f1
    move v2, p2

    .line 66
    :goto_f2
    if-eqz p2, :cond_10b

    if-nez v2, :cond_10b

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "certificate names do not match this address"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_109
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_109} :catch_10a

    return-object p0

    .line 68
    :catch_10a
    move-exception p0

    .line 69
    :cond_10b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "certificate rejected. Check issuer and network"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static fingerprint(Ljava/security/cert/X509Certificate;)Ljava/lang/String;
    .registers 7

    .line 149
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getEncoded()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x5f

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 151
    const-string v1, "0123456789ABCDEF"

    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    .line 152
    array-length v2, p0

    const/4 v3, 0x0

    :goto_1d
    if-lt v3, v2, :cond_24

    .line 153
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 152
    :cond_24
    aget-byte v4, p0, v3

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_31

    const/16 v5, 0x3a

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_31
    and-int/lit16 v4, v4, 0xff

    ushr-int/lit8 v5, v4, 0x4

    aget-char v5, v1, v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    and-int/lit8 v4, v4, 0xf

    aget-char v4, v1, v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_42} :catch_45

    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    .line 154
    :catch_45
    move-exception p0

    const-string p0, "Unavailable"

    return-object p0
.end method

.method static isBadCertificate(II)Z
    .registers 3

    .line 40
    const/4 v0, 0x2

    if-ne p1, v0, :cond_d

    const/16 p1, 0x32

    if-eq p0, p1, :cond_b

    const/16 p1, 0xb3

    if-ne p0, p1, :cond_d

    :cond_b
    const/4 p0, 0x1

    return p0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method

.method static numericIPv4(Ljava/lang/String;)Ljava/net/InetAddress;
    .registers 9

    .line 133
    const/4 v0, 0x0

    if-eqz p0, :cond_46

    const-string v1, "[0-9]{1,3}(\\.[0-9]{1,3}){3}"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c

    goto :goto_46

    .line 134
    :cond_c
    const-string v1, "\\."

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 135
    const/4 v1, 0x4

    new-array v2, v1, [B

    .line 136
    const/4 v3, 0x0

    move v4, v3

    :goto_18
    if-lt v4, v1, :cond_1f

    .line 139
    :try_start_1a
    invoke-static {v2}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object p0

    return-object p0

    .line 137
    :cond_1f
    aget-object v5, p0, v4

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    const/16 v6, 0xff

    if-gt v5, v6, :cond_43

    aget-object v6, p0, v4

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_3d

    aget-object v6, p0, v4

    invoke-virtual {v6, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x30

    if-ne v6, v7, :cond_3d

    goto :goto_43

    .line 138
    :cond_3d
    int-to-byte v5, v5

    aput-byte v5, v2, v4
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_40} :catch_44

    .line 136
    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    .line 137
    :cond_43
    :goto_43
    return-object v0

    .line 139
    :catch_44
    move-exception p0

    return-object v0

    .line 133
    :cond_46
    :goto_46
    return-object v0
.end method

.method static probeAnswers(Ljava/lang/String;[Ljava/net/InetAddress;Lcom/kannova/app/SecureRetry410$Route;)I
    .registers 10

    .line 87
    const/4 v0, 0x4

    if-eqz p1, :cond_61

    array-length v1, p1

    if-eqz v1, :cond_61

    const/4 v1, 0x0

    aget-object v2, p1, v1

    if-nez v2, :cond_c

    goto :goto_61

    .line 88
    :cond_c
    aget-object v1, p1, v1

    .line 89
    const/4 v2, 0x1

    const/4 v3, 0x0

    :goto_10
    array-length v4, p1

    if-lt v2, v4, :cond_14

    goto :goto_2f

    .line 90
    :cond_14
    aget-object v4, p1, v2

    .line 91
    if-eqz v4, :cond_5e

    invoke-virtual {v4, v1}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1f

    goto :goto_5e

    .line 92
    :cond_1f
    if-nez v3, :cond_22

    move-object v3, v4

    .line 93
    :cond_22
    invoke-virtual {v4}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v5

    array-length v5, v5

    invoke-virtual {v1}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v6

    array-length v6, v6

    if-eq v5, v6, :cond_5e

    move-object v3, v4

    .line 95
    :goto_2f
    invoke-interface {p2}, Lcom/kannova/app/SecureRetry410$Route;->current()Z

    move-result p1

    const/4 v2, 0x3

    if-nez p1, :cond_37

    return v2

    .line 96
    :cond_37
    invoke-static {p0, v1}, Lcom/kannova/app/SecureRetry410;->probeResolved(Ljava/lang/String;Ljava/net/InetAddress;)I

    move-result p1

    .line 97
    invoke-interface {p2}, Lcom/kannova/app/SecureRetry410$Route;->current()Z

    move-result v1

    if-nez v1, :cond_42

    return v2

    .line 98
    :cond_42
    if-ne p1, v0, :cond_5d

    if-eqz v3, :cond_5d

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-eqz v0, :cond_51

    goto :goto_5d

    .line 99
    :cond_51
    invoke-static {p0, v3}, Lcom/kannova/app/SecureRetry410;->probeResolved(Ljava/lang/String;Ljava/net/InetAddress;)I

    move-result p0

    .line 100
    invoke-interface {p2}, Lcom/kannova/app/SecureRetry410$Route;->current()Z

    move-result p1

    if-eqz p1, :cond_5c

    move v2, p0

    :cond_5c
    return v2

    .line 98
    :cond_5d
    :goto_5d
    return p1

    .line 89
    :cond_5e
    :goto_5e
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 87
    :cond_61
    :goto_61
    return v0
.end method

.method static probeResolved(Ljava/lang/String;Ljava/net/InetAddress;)I
    .registers 9

    .line 103
    const-string v0, "HTTPS"

    invoke-static {p0}, Lcom/kannova/app/SecureRetry410;->candidate(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p0

    .line 104
    const/4 v1, 0x4

    if-nez p0, :cond_a

    return v1

    .line 105
    :cond_a
    invoke-static {p0}, Lcom/kannova/app/SecureRetry410;->directRoute(Ljava/net/URI;)Z

    move-result v2

    if-nez v2, :cond_12

    const/4 p0, 0x3

    return p0

    .line 106
    :cond_12
    if-nez p1, :cond_15

    return v1

    .line 107
    :cond_15
    invoke-virtual {p0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Ljava/net/URI;->getPort()I

    move-result v3

    if-gez v3, :cond_22

    const/16 p0, 0x1bb

    goto :goto_26

    :cond_22
    invoke-virtual {p0}, Ljava/net/URI;->getPort()I

    move-result p0

    .line 109
    :goto_26
    :try_start_26
    const-string v3, "TLS"

    invoke-static {v3}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v3

    .line 111
    const/4 v4, 0x0

    new-array v4, v4, [Ljavax/net/ssl/KeyManager;

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5, v5}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V
    :try_end_33
    .catch Ljavax/net/ssl/SSLException; {:try_start_26 .. :try_end_33} :catch_a4
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_33} :catch_a2

    .line 112
    :try_start_33
    new-instance v4, Ljava/net/Socket;

    invoke-direct {v4}, Ljava/net/Socket;-><init>()V
    :try_end_38
    .catchall {:try_start_33 .. :try_end_38} :catchall_98

    .line 113
    :try_start_38
    new-instance v6, Ljava/net/InetSocketAddress;

    invoke-direct {v6, p1, p0}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    const/16 p1, 0xbb8

    invoke-virtual {v4, v6, p1}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 114
    invoke-virtual {v4, p1}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_45
    .catchall {:try_start_38 .. :try_end_45} :catchall_92

    .line 115
    :try_start_45
    invoke-virtual {v3}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v3

    const/4 v6, 0x1

    invoke-virtual {v3, v4, v2, p0, v6}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;

    move-result-object p0

    check-cast p0, Ljavax/net/ssl/SSLSocket;
    :try_end_50
    .catchall {:try_start_45 .. :try_end_50} :catchall_88

    .line 116
    :try_start_50
    invoke-virtual {p0, p1}, Ljavax/net/ssl/SSLSocket;->setSoTimeout(I)V

    .line 117
    invoke-virtual {p0}, Ljavax/net/ssl/SSLSocket;->getSSLParameters()Ljavax/net/ssl/SSLParameters;

    move-result-object p1

    .line 118
    invoke-virtual {p1, v0}, Ljavax/net/ssl/SSLParameters;->setEndpointIdentificationAlgorithm(Ljava/lang/String;)V

    .line 119
    invoke-virtual {p0, p1}, Ljavax/net/ssl/SSLSocket;->setSSLParameters(Ljavax/net/ssl/SSLParameters;)V

    .line 121
    invoke-virtual {p0}, Ljavax/net/ssl/SSLSocket;->getSSLParameters()Ljavax/net/ssl/SSLParameters;

    move-result-object p1

    invoke-virtual {p1}, Ljavax/net/ssl/SSLParameters;->getEndpointIdentificationAlgorithm()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_69
    .catchall {:try_start_50 .. :try_end_69} :catchall_80

    if-nez p1, :cond_74

    .line 126
    if-eqz p0, :cond_70

    :try_start_6d
    invoke-virtual {p0}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_70
    .catchall {:try_start_6d .. :try_end_70} :catchall_88

    .line 127
    :cond_70
    :try_start_70
    invoke-virtual {v4}, Ljava/net/Socket;->close()V
    :try_end_73
    .catchall {:try_start_70 .. :try_end_73} :catchall_98

    .line 122
    return v1

    .line 123
    :cond_74
    :try_start_74
    invoke-virtual {p0}, Ljavax/net/ssl/SSLSocket;->startHandshake()V
    :try_end_77
    .catchall {:try_start_74 .. :try_end_77} :catchall_80

    .line 126
    if-eqz p0, :cond_7c

    :try_start_79
    invoke-virtual {p0}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_7c
    .catchall {:try_start_79 .. :try_end_7c} :catchall_88

    .line 127
    :cond_7c
    :try_start_7c
    invoke-virtual {v4}, Ljava/net/Socket;->close()V
    :try_end_7f
    .catchall {:try_start_7c .. :try_end_7f} :catchall_98

    .line 125
    return v6

    :catchall_80
    move-exception p1

    move-object v5, p1

    .line 126
    if-eqz p0, :cond_87

    :try_start_84
    invoke-virtual {p0}, Ljavax/net/ssl/SSLSocket;->close()V

    :cond_87
    throw v5
    :try_end_88
    .catchall {:try_start_84 .. :try_end_88} :catchall_88

    :catchall_88
    move-exception p0

    if-eqz v5, :cond_91

    if-eq v5, p0, :cond_90

    :try_start_8d
    invoke-virtual {v5, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_90
    move-object p0, v5

    :cond_91
    throw p0
    :try_end_92
    .catchall {:try_start_8d .. :try_end_92} :catchall_92

    :catchall_92
    move-exception p0

    move-object v5, p0

    .line 127
    :try_start_94
    invoke-virtual {v4}, Ljava/net/Socket;->close()V

    throw v5
    :try_end_98
    .catchall {:try_start_94 .. :try_end_98} :catchall_98

    :catchall_98
    move-exception p0

    if-eqz v5, :cond_a1

    if-eq v5, p0, :cond_a0

    :try_start_9d
    invoke-virtual {v5, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a0
    move-object p0, v5

    :cond_a1
    throw p0
    :try_end_a2
    .catch Ljavax/net/ssl/SSLException; {:try_start_9d .. :try_end_a2} :catch_a4
    .catch Ljava/lang/Exception; {:try_start_9d .. :try_end_a2} :catch_a2

    .line 129
    :catch_a2
    move-exception p0

    return v1

    .line 128
    :catch_a4
    move-exception p0

    const/4 p0, 0x2

    return p0
.end method

.method static resultMessage(I)Ljava/lang/String;
    .registers 2

    .line 142
    const/4 v0, 0x1

    if-ne p0, v0, :cond_6

    const-string p0, "Android TLS accepted the same address. Retrying with Gecko certificate validation still enabled."

    return-object p0

    .line 143
    :cond_6
    const/4 v0, 0x2

    if-ne p0, v0, :cond_c

    const-string p0, "Android TLS also rejected the secure connection. No retry or exception was applied."

    return-object p0

    .line 144
    :cond_c
    const/4 v0, 0x3

    if-ne p0, v0, :cond_12

    const-string p0, "Proxy route could not be verified for comparison; no direct retry was attempted."

    return-object p0

    .line 145
    :cond_12
    const-string p0, "Android TLS comparison unavailable. Check the network and device time. No security settings changed."

    return-object p0
.end method

.method static safeIssuer(Ljava/security/cert/X509Certificate;)Ljava/lang/String;
    .registers 6

    .line 158
    const-string v0, "Unavailable"

    :try_start_2
    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getIssuerX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p0

    const-string v1, "RFC2253"

    invoke-virtual {p0, v1}, Ljavax/security/auth/x500/X500Principal;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 159
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 160
    const/4 v2, 0x0

    :goto_12
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_39

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/16 v4, 0xdc

    if-lt v3, v4, :cond_21

    goto :goto_39

    .line 161
    :cond_21
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 162
    const/16 v4, 0x20

    if-lt v3, v4, :cond_31

    const/16 v4, 0x7e

    if-gt v3, v4, :cond_31

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_36

    :cond_31
    const/16 v3, 0x3f

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 160
    :goto_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 164
    :cond_39
    :goto_39
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_40

    goto :goto_44

    :cond_40
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_44
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_44} :catch_45

    :goto_44
    return-object v0

    .line 165
    :catch_45
    move-exception p0

    return-object v0
.end method
