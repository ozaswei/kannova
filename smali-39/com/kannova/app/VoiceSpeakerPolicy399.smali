.class final Lcom/kannova/app/VoiceSpeakerPolicy399;
.super Ljava/lang/Object;
.source "VoiceSpeakerPolicy399.java"


# static fields
.field static final FRAMES:I = 0x1f40

.field static final MIN_FRAMES:I = 0x640

.field static final PEAK:I = 0xbb8

.field static final RATE:I = 0x3e80


# direct methods
.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static delivered(IIZ)Z
    .registers 5

    .line 14
    const/16 v0, 0x640

    if-lt p0, v0, :cond_e

    const/16 v1, 0x1f40

    if-gt p0, v1, :cond_e

    if-lt p1, v0, :cond_e

    if-eqz p2, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method static report(IILjava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 17
    if-eqz p2, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    invoke-static {p0, p1, v0}, Lcom/kannova/app/VoiceSpeakerPolicy399;->delivered(IIZ)Z

    move-result p0

    if-nez p0, :cond_e

    const-string p0, "Android did not confirm generated audio delivery. Check volume and the connected output device."

    return-object p0

    .line 18
    :cond_e
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Android played "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " generated sample frames via "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ".\n\nDid you hear a short, quiet tone? The output path is confirmed by Android, not physical audibility or Discord compatibility."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static tone()[S
    .registers 9

    .line 7
    const/16 v0, 0x1f40

    new-array v1, v0, [S

    .line 8
    const/4 v2, 0x0

    :goto_5
    if-lt v2, v0, :cond_8

    .line 11
    return-object v1

    .line 9
    :cond_8
    rsub-int v3, v2, 0x1f3f

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-double v3, v3

    const-wide/high16 v5, 0x4074000000000000L    # 320.0

    div-double/2addr v3, v5

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    .line 10
    const-wide v5, 0x40a7700000000000L    # 3000.0

    mul-double/2addr v3, v5

    const-wide v5, 0x40a59933fc6a96c1L    # 2764.601535159018

    int-to-double v7, v2

    mul-double/2addr v7, v5

    const-wide v5, 0x40cf400000000000L    # 16000.0

    div-double/2addr v7, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    mul-double/2addr v3, v5

    double-to-int v3, v3

    int-to-short v3, v3

    aput-short v3, v1, v2

    .line 8
    add-int/lit8 v2, v2, 0x1

    goto :goto_5
.end method
