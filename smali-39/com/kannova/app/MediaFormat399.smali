.class final Lcom/kannova/app/MediaFormat399;
.super Ljava/lang/Object;
.source "MediaFormat399.java"


# static fields
.field private static final EXT:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 15

    .line 13
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 14
    const-string v13, "wav:wav"

    const-string v14, "flac:flac"

    const-string v1, "mp4:mp4"

    const-string v2, "m4v:mp4"

    const-string v3, "m4a:mp4"

    const-string v4, "mov:mp4"

    const-string v5, "3gp:mp4"

    const-string v6, "webm:webm"

    const-string v7, "mkv:webm"

    const-string v8, "ogv:ogg"

    const-string v9, "ogg:ogg"

    const-string v10, "oga:ogg"

    const-string v11, "mp3:mp3"

    const-string v12, "aac:aac"

    filled-new-array/range {v1 .. v14}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_27
    const/16 v4, 0xe

    if-lt v3, v4, :cond_32

    .line 17
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/kannova/app/MediaFormat399;->EXT:Ljava/util/Map;

    .line 18
    return-void

    .line 14
    :cond_32
    aget-object v4, v1, v3

    .line 15
    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    aget-object v5, v4, v2

    const/4 v6, 0x1

    aget-object v4, v4, v6

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    add-int/lit8 v3, v3, 0x1

    goto :goto_27
.end method

.method constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static completeDisplay(IJJ)J
    .registers 7

    .line 85
    const/16 v0, 0x8

    if-ne p0, v0, :cond_f

    const-wide/16 v0, 0x0

    cmp-long p0, p1, v0

    if-nez p0, :cond_f

    cmp-long p0, p3, v0

    if-lez p0, :cond_f

    move-wide p1, p3

    :cond_f
    return-wide p1
.end method

.method static directCompatible(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 46
    invoke-static {p1}, Lcom/kannova/app/MediaFormat399;->mime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 47
    const-string v1, "!"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_e

    return v2

    .line 48
    :cond_e
    invoke-static {p0}, Lcom/kannova/app/MediaFormat399;->extension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Lcom/kannova/app/MediaFormat399;->EXT:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {p1}, Lcom/kannova/app/MediaFormat399;->groupForMime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 49
    const-string v3, "m3u8|mpd|ts|m4s|ism|isml"

    invoke-virtual {p0, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_27

    return v2

    .line 50
    :cond_27
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3c

    const-string p0, "application/octet-stream"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3c

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_3c

    return v2

    .line 51
    :cond_3c
    if-eqz v1, :cond_4b

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4b

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4b

    return v2

    .line 52
    :cond_4b
    if-nez v1, :cond_54

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_54

    return v2

    :cond_54
    const/4 p0, 0x1

    return p0
.end method

.method static extension(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 40
    const-string v0, ""

    :try_start_2
    invoke-static {p0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_d

    return-object v0

    .line 41
    :cond_d
    const/16 v1, 0x2e

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-ltz v1, :cond_2b

    const/16 v2, 0x2f

    invoke-virtual {p0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    if-ge v1, v2, :cond_1e

    goto :goto_2b

    .line 42
    :cond_1e
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0
    :try_end_2a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2a} :catch_2e
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2a} :catch_2c

    return-object p0

    .line 41
    :cond_2b
    :goto_2b
    return-object v0

    .line 43
    :catch_2c
    move-exception p0

    goto :goto_2f

    :catch_2e
    move-exception p0

    :goto_2f
    return-object v0
.end method

.method static groupForMime(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 27
    invoke-static {p0}, Lcom/kannova/app/MediaFormat399;->mime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_cc

    :goto_b
    goto/16 :goto_c9

    :sswitch_d
    const-string v0, "video/x-matroska"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b9

    goto :goto_b

    :sswitch_16
    const-string v0, "audio/webm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b9

    goto :goto_b

    :sswitch_1f
    const-string v0, "audio/mpeg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_28

    goto :goto_b

    .line 31
    :cond_28
    const-string p0, "mp3"

    return-object p0

    .line 27
    :sswitch_2b
    const-string v0, "audio/flac"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9f

    goto :goto_b

    :sswitch_34
    const-string v0, "video/ogg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_ac

    goto :goto_b

    :sswitch_3d
    const-string v0, "video/mp4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c6

    goto :goto_b

    :sswitch_46
    const-string v0, "audio/wav"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_88

    goto :goto_b

    :sswitch_4f
    const-string v0, "audio/ogg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_ac

    goto :goto_b

    :sswitch_58
    const-string v0, "audio/mp4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c6

    goto :goto_b

    :sswitch_61
    const-string v0, "audio/aac"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6a

    goto :goto_b

    .line 32
    :cond_6a
    const-string p0, "aac"

    return-object p0

    .line 27
    :sswitch_6d
    const-string v0, "video/x-m4v"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c6

    goto :goto_b

    :sswitch_76
    const-string v0, "video/quicktime"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c6

    goto :goto_b

    :sswitch_7f
    const-string v0, "audio/x-wav"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_88

    goto :goto_b

    .line 33
    :cond_88
    const-string p0, "wav"

    return-object p0

    .line 27
    :sswitch_8b
    const-string v0, "audio/x-m4a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c6

    goto/16 :goto_b

    :sswitch_95
    const-string v0, "audio/x-flac"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9f

    goto/16 :goto_b

    .line 34
    :cond_9f
    const-string p0, "flac"

    return-object p0

    .line 27
    :sswitch_a2
    const-string v0, "application/ogg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_ac

    goto/16 :goto_b

    .line 30
    :cond_ac
    const-string p0, "ogg"

    return-object p0

    .line 27
    :sswitch_af
    const-string v0, "video/webm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b9

    goto/16 :goto_b

    .line 29
    :cond_b9
    const-string p0, "webm"

    return-object p0

    .line 27
    :sswitch_bc
    const-string v0, "video/3gpp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c6

    goto/16 :goto_b

    .line 28
    :cond_c6
    const-string p0, "mp4"

    return-object p0

    .line 35
    :goto_c9
    const-string p0, ""

    return-object p0

    :sswitch_data_cc
    .sparse-switch
        -0x63306f58 -> :sswitch_bc
        -0x63118f53 -> :sswitch_af
        -0x4a6817b0 -> :sswitch_a2
        -0x3c11ec0a -> :sswitch_95
        -0x22f83e74 -> :sswitch_8b
        -0x22f81362 -> :sswitch_7f
        -0x6648a5a -> :sswitch_76
        0xd46a86 -> :sswitch_6d
        0xb26968a -> :sswitch_61
        0xb26c538 -> :sswitch_58
        0xb26cbd6 -> :sswitch_4f
        0xb26e933 -> :sswitch_46
        0x4f62635d -> :sswitch_3d
        0x4f6269fb -> :sswitch_34
        0x59aeaa01 -> :sswitch_2b
        0x59b1e81e -> :sswitch_1f
        0x59b64a32 -> :sswitch_16
        0x79909c15 -> :sswitch_d
    .end sparse-switch
.end method

.method static matches([BILjava/lang/String;)Z
    .registers 7

    .line 75
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, p1

    array-length v1, p0

    const/4 v2, 0x0

    if-le v0, v1, :cond_a

    return v2

    .line 76
    :cond_a
    move v0, v2

    :goto_b
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-lt v0, v1, :cond_13

    .line 77
    const/4 p0, 0x1

    return p0

    .line 76
    :cond_13
    add-int v1, p1, v0

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v1, v3, :cond_20

    return v2

    :cond_20
    add-int/lit8 v0, v0, 0x1

    goto :goto_b
.end method

.method static mime(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 20
    if-eqz p0, :cond_31

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_31

    .line 21
    :cond_d
    const/16 v0, 0x3b

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 22
    if-gez v0, :cond_16

    goto :goto_1b

    :cond_16
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :goto_1b
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 24
    const-string v0, "[a-z0-9!#$&^_.+-]+/[a-z0-9!#$&^_.+-]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2e

    goto :goto_30

    :cond_2e
    const-string p0, "!"

    :goto_30
    return-object p0

    .line 20
    :cond_31
    :goto_31
    const-string p0, ""

    return-object p0
.end method

.method static responseCompatible(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 55
    invoke-static {p2}, Lcom/kannova/app/MediaFormat399;->mime(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p2}, Lcom/kannova/app/MediaFormat399;->groupForMime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 56
    invoke-static {p1}, Lcom/kannova/app/MediaFormat399;->groupForMime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/kannova/app/MediaFormat399;->EXT:Ljava/util/Map;

    invoke-static {p0}, Lcom/kannova/app/MediaFormat399;->extension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 57
    invoke-static {p0, p1}, Lcom/kannova/app/MediaFormat399;->directCompatible(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    const/4 p1, 0x0

    if-eqz p0, :cond_3d

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_25

    goto :goto_3d

    .line 59
    :cond_25
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_31

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3a

    :cond_31
    if-eqz v1, :cond_3b

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3a

    goto :goto_3b

    :cond_3a
    return p1

    :cond_3b
    :goto_3b
    const/4 p0, 0x1

    return p0

    .line 57
    :cond_3d
    :goto_3d
    return p1
.end method

.method static signature(Ljava/lang/String;[BI)Z
    .registers 10

    .line 62
    const/4 v0, 0x0

    if-eqz p1, :cond_eb

    if-ltz p2, :cond_eb

    array-length v1, p1

    if-le p2, v1, :cond_a

    goto/16 :goto_eb

    .line 63
    :cond_a
    invoke-static {p0}, Lcom/kannova/app/MediaFormat399;->groupForMime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/16 v2, 0xc

    const/4 v3, 0x3

    const/4 v4, 0x4

    const/16 v5, 0xff

    const/4 v6, 0x1

    sparse-switch v1, :sswitch_data_ec

    :goto_1c
    goto/16 :goto_ea

    :sswitch_1e
    const-string v1, "webm"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_27

    goto :goto_1c

    .line 65
    :cond_27
    if-lt p2, v4, :cond_47

    aget-byte p0, p1, v0

    and-int/2addr p0, v5

    const/16 p2, 0x1a

    if-ne p0, p2, :cond_47

    aget-byte p0, p1, v6

    and-int/2addr p0, v5

    const/16 p2, 0x45

    if-ne p0, p2, :cond_47

    const/4 p0, 0x2

    aget-byte p0, p1, p0

    and-int/2addr p0, v5

    const/16 p2, 0xdf

    if-ne p0, p2, :cond_47

    aget-byte p0, p1, v3

    and-int/2addr p0, v5

    const/16 p1, 0xa3

    if-ne p0, p1, :cond_47

    return v6

    :cond_47
    return v0

    .line 63
    :sswitch_48
    const-string v1, "flac"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_51

    goto :goto_1c

    .line 68
    :cond_51
    if-lt p2, v4, :cond_5c

    const-string p0, "fLaC"

    invoke-static {p1, v0, p0}, Lcom/kannova/app/MediaFormat399;->matches([BILjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_5c

    return v6

    :cond_5c
    return v0

    .line 63
    :sswitch_5d
    const-string v1, "wav"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_66

    goto :goto_1c

    .line 67
    :cond_66
    if-lt p2, v2, :cond_7b

    const-string p0, "RIFF"

    invoke-static {p1, v0, p0}, Lcom/kannova/app/MediaFormat399;->matches([BILjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_7b

    const/16 p0, 0x8

    const-string p2, "WAVE"

    invoke-static {p1, p0, p2}, Lcom/kannova/app/MediaFormat399;->matches([BILjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_7b

    return v6

    :cond_7b
    return v0

    .line 63
    :sswitch_7c
    const-string v1, "ogg"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_85

    goto :goto_1c

    .line 66
    :cond_85
    if-lt p2, v4, :cond_90

    const-string p0, "OggS"

    invoke-static {p1, v0, p0}, Lcom/kannova/app/MediaFormat399;->matches([BILjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_90

    return v6

    :cond_90
    return v0

    .line 63
    :sswitch_91
    const-string v1, "mp4"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9a

    goto :goto_1c

    .line 64
    :cond_9a
    if-lt p2, v2, :cond_a5

    const-string p0, "ftyp"

    invoke-static {p1, v4, p0}, Lcom/kannova/app/MediaFormat399;->matches([BILjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_a5

    return v6

    :cond_a5
    return v0

    .line 63
    :sswitch_a6
    const-string v1, "mp3"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b0

    goto/16 :goto_1c

    .line 69
    :cond_b0
    if-lt p2, v3, :cond_cd

    const-string p0, "ID3"

    invoke-static {p1, v0, p0}, Lcom/kannova/app/MediaFormat399;->matches([BILjava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_cc

    aget-byte p0, p1, v0

    and-int/2addr p0, v5

    if-ne p0, v5, :cond_cd

    aget-byte p0, p1, v6

    const/16 p2, 0xe0

    and-int/2addr p0, p2

    if-ne p0, p2, :cond_cd

    aget-byte p0, p1, v6

    and-int/lit8 p0, p0, 0x6

    if-eqz p0, :cond_cd

    :cond_cc
    return v6

    :cond_cd
    return v0

    .line 63
    :sswitch_ce
    const-string v1, "aac"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_d8

    goto/16 :goto_1c

    .line 70
    :cond_d8
    const/4 p0, 0x7

    if-lt p2, p0, :cond_e9

    aget-byte p0, p1, v0

    and-int/2addr p0, v5

    if-ne p0, v5, :cond_e9

    aget-byte p0, p1, v6

    and-int/lit16 p0, p0, 0xf6

    const/16 p1, 0xf0

    if-ne p0, p1, :cond_e9

    return v6

    :cond_e9
    return v0

    .line 71
    :goto_ea
    return v0

    .line 62
    :cond_eb
    :goto_eb
    return v0

    :sswitch_data_ec
    .sparse-switch
        0x17843 -> :sswitch_ce
        0x1a6f0 -> :sswitch_a6
        0x1a6f1 -> :sswitch_91
        0x1ad8f -> :sswitch_7c
        0x1caec -> :sswitch_5d
        0x2fff68 -> :sswitch_48
        0x379f99 -> :sswitch_1e
    .end sparse-switch
.end method

.method static stripTrailingDot(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 80
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 81
    :cond_5
    :goto_5
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 82
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 81
    :cond_14
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_5
.end method
