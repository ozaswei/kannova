.class final Lcom/kannova/app/SiteStoragePolicy399;
.super Ljava/lang/Object;
.source "SiteStoragePolicy399.java"


# static fields
.field static final ALLOW:I = 0x1

.field static final ASK:I = 0x3

.field static final DENY:I = 0x2


# direct methods
.method constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static canPrompt(IJJZZ)Z
    .registers 8

    .line 49
    const/4 v0, 0x3

    if-ge p0, v0, :cond_16

    if-nez p5, :cond_16

    if-nez p6, :cond_16

    if-eqz p0, :cond_14

    cmp-long p0, p3, p1

    if-ltz p0, :cond_16

    sub-long/2addr p3, p1

    const-wide/16 p0, 0x1f40

    cmp-long p0, p3, p0

    if-ltz p0, :cond_16

    :cond_14
    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method static decision(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZIZ)I
    .registers 7

    .line 41
    invoke-static {p0}, Lcom/kannova/app/SiteStoragePolicy399;->origin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p2}, Lcom/kannova/app/SiteStoragePolicy399;->requestingOrigin(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 42
    const/4 p2, 0x2

    if-eqz p3, :cond_22

    if-nez p4, :cond_22

    if-eqz p0, :cond_22

    if-nez p1, :cond_12

    goto :goto_22

    .line 44
    :cond_12
    const/4 p3, 0x1

    if-eqz p6, :cond_16

    return p3

    .line 46
    :cond_16
    if-ltz p5, :cond_21

    if-gt p5, p3, :cond_21

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_21

    const/4 p2, 0x3

    :cond_21
    return p2

    .line 42
    :cond_22
    :goto_22
    return p2
.end method

.method static origin(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 10
    const/4 v0, 0x0

    if-eqz p0, :cond_81

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x1000

    if-le v1, v2, :cond_d

    goto/16 :goto_81

    .line 12
    :cond_d
    :try_start_d
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 13
    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p0

    .line 14
    const-string v2, "https"

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7e

    if-eqz p0, :cond_7e

    invoke-virtual {v1}, Ljava/net/URI;->getRawUserInfo()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2b

    goto :goto_7e

    .line 15
    :cond_2b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0xfd

    if-gt v2, v3, :cond_7d

    const-string v2, "[A-Za-z0-9.\\-:\\[\\]]+"

    invoke-virtual {p0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3c

    goto :goto_7d

    .line 16
    :cond_3c
    invoke-virtual {v1}, Ljava/net/URI;->getPort()I

    move-result v1

    .line 17
    if-eqz v1, :cond_7c

    const v2, 0xffff

    if-le v1, v2, :cond_48

    goto :goto_7c

    .line 18
    :cond_48
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/4 v2, -0x1

    if-eq v1, v2, :cond_71

    const/16 v2, 0x1bb

    if-ne v1, v2, :cond_61

    goto :goto_71

    :cond_61
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_73

    :cond_71
    :goto_71
    const-string v1, ""

    :goto_73
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_7b
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_7b} :catch_7f

    return-object p0

    .line 17
    :cond_7c
    :goto_7c
    return-object v0

    .line 15
    :cond_7d
    :goto_7d
    return-object v0

    .line 14
    :cond_7e
    :goto_7e
    return-object v0

    .line 19
    :catch_7f
    move-exception p0

    return-object v0

    .line 10
    :cond_81
    :goto_81
    return-object v0
.end method

.method static requestingOrigin(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 24
    const/4 v0, 0x0

    if-eqz p1, :cond_6b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x1000

    if-le v1, v2, :cond_c

    goto :goto_6b

    .line 25
    :cond_c
    const/16 v1, 0x5e

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 26
    if-ltz v1, :cond_28

    .line 27
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 28
    const-string v3, "[A-Za-z0-9_=%,.&()\\-]+"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_23

    return-object v0

    .line 29
    :cond_23
    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 32
    :cond_28
    :try_start_28
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 33
    invoke-virtual {v1}, Ljava/net/URI;->getRawQuery()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_68

    invoke-virtual {v1}, Ljava/net/URI;->getRawFragment()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_68

    .line 34
    invoke-virtual {v1}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_56

    invoke-virtual {v1}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_56

    const-string v2, "/"

    invoke-virtual {v1}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_53} :catch_69

    if-nez v1, :cond_56

    goto :goto_68

    .line 36
    :cond_56
    invoke-static {p0}, Lcom/kannova/app/SiteStoragePolicy399;->origin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcom/kannova/app/SiteStoragePolicy399;->origin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 37
    if-eqz p0, :cond_67

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_67

    move-object v0, p0

    :cond_67
    return-object v0

    .line 34
    :cond_68
    :goto_68
    return-object v0

    .line 35
    :catch_69
    move-exception p0

    return-object v0

    .line 24
    :cond_6b
    :goto_6b
    return-object v0
.end method
