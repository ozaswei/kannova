.class final Lcom/kannova/app/MediaPolicy;
.super Ljava/lang/Object;
.source "MediaPolicy.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static directMedia(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3
    invoke-static {p0}, Lcom/kannova/app/MediaPolicy;->https(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0,:k399_no
    invoke-static {p0}, Lcom/kannova/app/MediaPolicy;->restricted(Ljava/lang/String;)Z
    move-result v0
    if-nez v0,:k399_no
    invoke-static {p0,p1}, Lcom/kannova/app/MediaFormat399;->directCompatible(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    return v0
    :k399_no
    const/4 v0,0x0
    return v0
.end method

.method static filename(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 29
    const-string v0, ""

    const-string v1, "_"

    if-nez p0, :cond_7

    goto :goto_13

    :cond_7
    const-string v2, "[^A-Za-z0-9._-]"

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "^\\.+"

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 30
    :goto_13
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1b

    const-string v0, "download"

    :cond_1b
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v2, 0x6e

    if-le p0, v2, :cond_47

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    const/16 v3, 0x5a

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x13

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_47
    return-object v0
.end method

.method static googleLogin(Ljava/lang/String;)Z
    .registers 2

    .line 13
    invoke-static {p0}, Lcom/kannova/app/MediaPolicy;->https(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-static {p0}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "accounts.google.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method static https(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    .line 7
    :try_start_1
    invoke-static {p0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v1

    const-string v2, "https"

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_27

    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_27

    invoke-virtual {v1}, Ljava/net/URI;->getRawUserInfo()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_27

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_21} :catch_27

    const/16 v1, 0x3e80

    if-gt p0, v1, :cond_27

    const/4 p0, 0x1

    return p0

    :catch_27
    :cond_27
    return v0
.end method

.method static restricted(Ljava/lang/String;)Z
    .registers 14

    .line 16
    invoke-static {p0}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    invoke-static {p0}, Lcom/kannova/app/MediaFormat399;->stripTrailingDot(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0

    .line 17
    const-string v11, "spotify.com"

    const-string v12, "scdn.co"

    const-string v0, "youtube.com"

    const-string v1, "youtu.be"

    const-string v2, "youtube-nocookie.com"

    const-string v3, "googlevideo.com"

    const-string v4, "netflix.com"

    const-string v5, "nflxvideo.net"

    const-string v6, "disneyplus.com"

    const-string v7, "primevideo.com"

    const-string v8, "amazonvideo.com"

    const-string v9, "hulu.com"

    const-string v10, "max.com"

    filled-new-array/range {v0 .. v12}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_24
    const/16 v3, 0xd

    if-ge v2, v3, :cond_35

    aget-object v3, v0, v2

    invoke-static {p0, v3}, Lcom/kannova/app/FilterRules;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_32

    const/4 p0, 0x1

    return p0

    :cond_32
    add-int/lit8 v2, v2, 0x1

    goto :goto_24

    :cond_35
    return v1
.end method

.method static youtube(Ljava/lang/String;)Z
    .registers 2

    .line 10
    invoke-static {p0}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 11
    invoke-static {p0}, Lcom/kannova/app/PlaybackPolicy;->isYoutube(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_15

    const-string p0, "youtu.be"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_13

    goto :goto_15

    :cond_13
    const/4 p0, 0x0

    return p0

    :cond_15
    :goto_15
    const/4 p0, 0x1

    return p0
.end method

.method static youtubePlayback(Ljava/lang/String;)Z
    .registers 3

    .line 14
    invoke-static {p0}, Lcom/kannova/app/MediaPolicy;->https(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-static {p0}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "youtu.be"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    invoke-static {p0}, Lcom/kannova/app/PlaybackPolicy;->isYoutubePlayer(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1a

    :cond_18
    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method
