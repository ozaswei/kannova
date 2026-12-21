.class final Lcom/kannova/app/PlaybackPolicy;
.super Ljava/lang/Object;
.source "PlaybackPolicy.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static essentialYoutubeResource(Ljava/lang/String;)Z
    .registers 2

    .line 10
    const-string v0, "youtube.com"

    invoke-static {p0, v0}, Lcom/kannova/app/FilterRules;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_23

    const-string v0, "youtube-nocookie.com"

    invoke-static {p0, v0}, Lcom/kannova/app/FilterRules;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_23

    const-string v0, "googlevideo.com"

    invoke-static {p0, v0}, Lcom/kannova/app/FilterRules;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_23

    const-string v0, "ytimg.com"

    invoke-static {p0, v0}, Lcom/kannova/app/FilterRules;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_21

    goto :goto_23

    :cond_21
    const/4 p0, 0x0

    return p0

    :cond_23
    :goto_23
    const/4 p0, 0x1

    return p0
.end method

.method static isYoutube(Ljava/lang/String;)Z
    .registers 3

    .line 5
    invoke-static {p0}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "youtube.com"

    invoke-static {v0, v1}, Lcom/kannova/app/FilterRules;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-static {p0}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "youtube-nocookie.com"

    invoke-static {p0, v0}, Lcom/kannova/app/FilterRules;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    return p0

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    return p0
.end method

.method static isYoutubePlayer(Ljava/lang/String;)Z
    .registers 4

    .line 7
    invoke-static {p0}, Lcom/kannova/app/PlaybackPolicy;->isYoutube(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    const/4 v0, 0x1

    .line 8
    :try_start_9
    invoke-static {p0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_4c

    const-string v2, "/watch"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4b

    const-string v2, "/shorts"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4b

    const-string v2, "/shorts/"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4b

    const-string v2, "/live/"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4b

    const-string v2, "/embed/"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4b

    const-string v2, "/clip/"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4b

    const-string v2, "/tv"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_49} :catch_4d

    if-eqz p0, :cond_4c

    :cond_4b
    return v0

    :cond_4c
    return v1

    :catch_4d
    return v0
.end method
