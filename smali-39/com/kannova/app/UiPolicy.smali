.class final Lcom/kannova/app/UiPolicy;
.super Ljava/lang/Object;
.source "UiPolicy.java"


# static fields
.field static final MAX_BOOKMARKS:I = 0x32

.field static final MAX_HISTORY:I = 0x50

.field static final MAX_TABS:I = 0x8


# direct methods
.method constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bookmarkKey(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 48
    invoke-static {p0}, Lcom/kannova/app/UiPolicy;->validUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ""

    if-nez p0, :cond_9

    return-object v0

    .line 49
    :cond_9
    invoke-static {p0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p0

    .line 50
    invoke-virtual {p0}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_19

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1b

    :cond_19
    const-string v1, "/"

    .line 51
    :cond_1b
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/net/URI;->getPort()I

    move-result v3

    if-ltz v3, :cond_51

    invoke-virtual {p0}, Ljava/net/URI;->getPort()I

    move-result v3

    const/16 v4, 0x1bb

    if-ne v3, v4, :cond_3e

    goto :goto_51

    :cond_3e
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/net/URI;->getPort()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_52

    :cond_51
    :goto_51
    move-object v3, v0

    :goto_52
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    invoke-virtual {p0}, Ljava/net/URI;->getRawQuery()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_60

    move-object v1, v0

    goto :goto_72

    :cond_60
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "?"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/net/URI;->getRawQuery()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_72
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/net/URI;->getRawFragment()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_7c

    goto :goto_8e

    :cond_7c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/net/URI;->getRawFragment()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_8e
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static brightnessPercent(I)I
    .registers 2

    const/16 v0, 0x64

    .line 32
    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, 0xa

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static cellsInRow(III)I
    .registers 3

    mul-int/2addr p2, p1

    sub-int/2addr p0, p2

    .line 40
    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static columns(IZ)I
    .registers 3

    if-eqz p1, :cond_8

    const/16 v0, 0x334

    if-lt p0, v0, :cond_8

    const/4 p0, 0x5

    return p0

    :cond_8
    if-eqz p1, :cond_10

    const/16 p1, 0x29e

    if-lt p0, p1, :cond_10

    const/4 p0, 0x4

    return p0

    :cond_10
    const/16 p1, 0x230

    if-lt p0, p1, :cond_16

    const/4 p0, 0x3

    return p0

    :cond_16
    const/16 p1, 0x10e

    if-lt p0, p1, :cond_1c

    const/4 p0, 0x2

    return p0

    :cond_1c
    const/4 p0, 0x1

    return p0
.end method

.method static compactHeader(I)Z
    .registers 2

    const/16 v0, 0x19a

    if-ge p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method static displayAddress(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 26
    invoke-static {p0}, Lcom/kannova/app/UiPolicy;->validUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_a

    .line 27
    invoke-static {p1}, Lcom/kannova/app/UiPolicy;->validUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_a
    if-nez p0, :cond_e

    .line 28
    const-string p0, ""

    :cond_e
    return-object p0
.end method

.method static inlineStartPage(I)Z
    .registers 2

    const/16 v0, 0x23a

    if-lt p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method static legacyBrightnessAuto(I)Z
    .registers 2

    const/16 v0, 0x64

    if-ne p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method static panelWidth(IZ)I
    .registers 4

    if-eqz p1, :cond_c

    int-to-float v0, p0

    const v1, 0x3d4ccccd    # 0.05f

    mul-float/2addr v0, v1

    .line 16
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_e

    :cond_c
    const/16 v0, 0xc

    :goto_e
    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr p0, v0

    if-eqz p1, :cond_16

    const/16 p1, 0x44c

    goto :goto_18

    :cond_16
    const/16 p1, 0x3e8

    .line 17
    :goto_18
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static rows(II)I
    .registers 4

    const/4 v0, 0x0

    .line 39
    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/2addr p0, v1

    sub-int/2addr p0, v0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    div-int/2addr p0, p1

    return p0
.end method

.method static sameBookmark(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 54
    invoke-static {p0}, Lcom/kannova/app/UiPolicy;->bookmarkKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    invoke-static {p1}, Lcom/kannova/app/UiPolicy;->bookmarkKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method static scrollHeight(IZZ)I
    .registers 5

    if-eqz p1, :cond_e

    int-to-float v0, p0

    const v1, 0x3dcccccd    # 0.1f

    mul-float/2addr v0, v1

    .line 22
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/lit8 v0, v0, 0x48

    goto :goto_10

    :cond_e
    const/16 v0, 0xa5

    :goto_10
    sub-int/2addr p0, v0

    if-eqz p2, :cond_16

    const/16 p2, 0x2a

    goto :goto_17

    :cond_16
    const/4 p2, 0x0

    :goto_17
    sub-int/2addr p0, p2

    if-eqz p1, :cond_1d

    const/16 p1, 0x28a

    goto :goto_1f

    :cond_1d
    const/16 p1, 0x2bc

    .line 23
    :goto_1f
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 p1, 0x40

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static startupPage(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .registers 3

    .line 36
    invoke-static {p0}, Lcom/kannova/app/UiPolicy;->validUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcom/kannova/app/UiPolicy;->validUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_d

    if-eqz p1, :cond_d

    return-object p1

    :cond_d
    return-object p0
.end method

.method static validUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 43
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x3e80

    if-le v1, v2, :cond_17

    goto :goto_4a

    .line 44
    :cond_17
    const-string v1, "://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2d

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 45
    :cond_2d
    :try_start_2d
    invoke-static {p0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v1

    const-string v2, "https"

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4a

    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4a

    invoke-virtual {v1}, Ljava/net/URI;->getRawUserInfo()Ljava/lang/String;

    move-result-object v1
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_47} :catch_4a

    if-nez v1, :cond_4a

    return-object p0

    :catch_4a
    :cond_4a
    :goto_4a
    return-object v0
.end method

.method static windowBrightness(ZI)F
    .registers 2

    if-eqz p0, :cond_5

    const/high16 p0, -0x40800000    # -1.0f

    return p0

    .line 34
    :cond_5
    invoke-static {p1}, Lcom/kannova/app/UiPolicy;->brightnessPercent(I)I

    move-result p0

    int-to-float p0, p0

    const/high16 p1, 0x42c80000    # 100.0f

    div-float/2addr p0, p1

    return p0
.end method
