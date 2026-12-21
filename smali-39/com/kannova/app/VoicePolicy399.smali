.class final Lcom/kannova/app/VoicePolicy399;
.super Ljava/lang/Object;
.source "VoicePolicy399.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/VoicePolicy399$Document;,
        Lcom/kannova/app/VoicePolicy399$Generation;,
        Lcom/kannova/app/VoicePolicy399$Once;,
        Lcom/kannova/app/VoicePolicy399$RequestIds;,
        Lcom/kannova/app/VoicePolicy399$RouteLease;
    }
.end annotation


# static fields
.field static final CAMERA:Ljava/lang/String; = "android.permission.CAMERA"

.field static final CONFIRM_MS:J = 0x7530L

.field static final FIRST_REQUEST:I = 0x4000

.field static final LAST_REQUEST:I = 0x7fff

.field static final MAX_SOURCES:I = 0x20

.field static final POLL_MS:J = 0x1f4L

.field static final PRECALL_MS:J = 0xea60L

.field static final RECORD_AUDIO:Ljava/lang/String; = "android.permission.RECORD_AUDIO"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static discordCallDocument(Ljava/lang/String;)Z
    .registers 3

    .line 28
    const-string v0, "https://discord.com:443"

    invoke-static {p0}, Lcom/kannova/app/VoicePolicy399;->secureOrigin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    return v1

    .line 30
    :cond_e
    :try_start_e
    new-instance v0, Ljava/net/URI;

    invoke-direct {v0, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    move-result-object p0

    .line 31
    if-eqz p0, :cond_23

    const-string v0, "/channels/(?:@me|[0-9]+)(?:/[0-9]+)?/?"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_1f} :catch_24

    if-eqz p0, :cond_23

    const/4 p0, 0x1

    return p0

    :cond_23
    return v1

    .line 32
    :catch_24
    move-exception p0

    return v1
.end method

.method static grantedResult([Ljava/lang/String;[Ljava/lang/String;[I)Z
    .registers 7

    .line 36
    const/4 v0, 0x0

    if-eqz p0, :cond_34

    if-eqz p1, :cond_34

    if-eqz p2, :cond_34

    array-length v1, p0

    if-eqz v1, :cond_34

    array-length v1, p0

    array-length v2, p1

    if-ne v1, v2, :cond_34

    array-length v1, p1

    array-length v2, p2

    if-eq v1, v2, :cond_13

    goto :goto_34

    .line 37
    :cond_13
    move v1, v0

    :goto_14
    array-length v2, p0

    if-lt v1, v2, :cond_19

    .line 38
    const/4 p0, 0x1

    return p0

    .line 37
    :cond_19
    aget-object v2, p0, v1

    invoke-static {v2}, Lcom/kannova/app/VoicePolicy399;->permitted(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_33

    aget-object v2, p0, v1

    aget-object v3, p1, v1

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    aget v2, p2, v1

    if-eqz v2, :cond_30

    goto :goto_33

    :cond_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    :cond_33
    :goto_33
    return v0

    .line 36
    :cond_34
    :goto_34
    return v0
.end method

.method static permitted(Ljava/lang/String;)Z
    .registers 2

    .line 34
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "android.permission.CAMERA"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    const/4 p0, 0x0

    return p0

    :cond_12
    const/4 p0, 0x1

    return p0
.end method

.method static safeLabel(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .registers 9

    .line 41
    const-string v0, " "

    if-nez p0, :cond_1a

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 42
    :cond_1a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 43
    const/4 v2, 0x0

    :goto_20
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_4d

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/16 v4, 0x50

    if-lt v3, v4, :cond_2f

    goto :goto_4d

    .line 44
    :cond_2f
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 45
    invoke-static {v3}, Ljava/lang/Character;->isISOControl(C)Z

    move-result v4

    if-nez v4, :cond_4a

    invoke-static {v3}, Ljava/lang/Character;->getType(C)I

    move-result v4

    const/16 v5, 0x10

    if-eq v4, v5, :cond_4a

    invoke-static {v3}, Ljava/lang/Character;->isSurrogate(C)Z

    move-result v4

    if-nez v4, :cond_4a

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 43
    :cond_4a
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    .line 47
    :cond_4d
    :goto_4d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6d

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    goto :goto_88

    :cond_6d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u2014 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    :goto_88
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static sameOrigin(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 24
    invoke-static {p0}, Lcom/kannova/app/VoicePolicy399;->secureOrigin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_12

    invoke-static {p1}, Lcom/kannova/app/VoicePolicy399;->secureOrigin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method static secureOrigin(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 14
    const/4 v0, 0x0

    if-eqz p0, :cond_6a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x4000

    if-le v1, v2, :cond_c

    goto :goto_6a

    .line 16
    :cond_c
    :try_start_c
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 17
    const-string p0, "https"

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_67

    invoke-virtual {v1}, Ljava/net/URI;->isOpaque()Z

    move-result p0

    if-nez p0, :cond_67

    invoke-virtual {v1}, Ljava/net/URI;->getRawUserInfo()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2a

    goto :goto_67

    .line 18
    :cond_2a
    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1}, Ljava/net/URI;->getPort()I

    move-result v1

    .line 19
    if-eqz p0, :cond_66

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_66

    if-eqz v1, :cond_66

    const v2, 0xffff

    if-le v1, v2, :cond_42

    goto :goto_66

    .line 20
    :cond_42
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ":"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-gez v1, :cond_5d

    const/16 v1, 0x1bb

    :cond_5d
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_65} :catch_68

    return-object p0

    .line 19
    :cond_66
    :goto_66
    return-object v0

    .line 17
    :cond_67
    :goto_67
    return-object v0

    .line 21
    :catch_68
    move-exception p0

    return-object v0

    .line 14
    :cond_6a
    :goto_6a
    return-object v0
.end method
