.class final Lcom/kannova/app/AirPanelPolicy;
.super Ljava/lang/Object;
.source "AirPanelPolicy.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bound(III)I
    .registers 3

    .line 4
    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static buttonHeight(II)I
    .registers 3

    .line 20
    invoke-static {p0, p1}, Lcom/kannova/app/AirPanelPolicy;->landscape(II)Z

    move-result p0

    if-eqz p0, :cond_b

    add-int/lit8 p1, p1, -0x28

    div-int/lit8 p1, p1, 0x4

    goto :goto_f

    :cond_b
    add-int/lit8 p1, p1, -0x34

    div-int/lit8 p1, p1, 0x7

    :goto_f
    const/16 p0, 0x24

    const/16 v0, 0x40

    invoke-static {p1, p0, v0}, Lcom/kannova/app/AirPanelPolicy;->bound(III)I

    move-result p0

    return p0
.end method

.method static gesture(FI)D
    .registers 4

    .line 14
    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-nez v0, :cond_9

    const-wide/16 p0, 0x0

    return-wide p0

    :cond_9
    const/4 v0, 0x2

    const/16 v1, 0xf

    .line 15
    invoke-static {p1, v0, v1}, Lcom/kannova/app/AirPanelPolicy;->bound(III)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p0, p1

    float-to-double p0, p0

    const-wide/high16 v0, 0x401c000000000000L    # 7.0

    div-double/2addr p0, v0

    const-wide v0, 0x3fc3333333333333L    # 0.15

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    const-wide v0, -0x403ccccccccccccdL    # -0.15

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    return-wide p0
.end method

.method static landscape(II)Z
    .registers 3

    const/16 v0, 0x1b0

    if-lt p0, v0, :cond_8

    if-le p0, p1, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method static scroll(IIJ)D
    .registers 10

    const/4 v0, 0x2

    const/16 v1, 0xf

    .line 8
    invoke-static {p0, v0, v1}, Lcom/kannova/app/AirPanelPolicy;->bound(III)I

    move-result p0

    int-to-double v0, p0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p0, p2, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    if-gtz p0, :cond_14

    goto :goto_25

    :cond_14
    long-to-double p2, p2

    const-wide v4, 0x409f400000000000L    # 2000.0

    div-double/2addr p2, v4

    const-wide v4, 0x3fd3333333333333L    # 0.3

    add-double/2addr p2, v4

    .line 9
    invoke-static {v2, v3, p2, p3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    :goto_25
    mul-double/2addr v0, v2

    int-to-double p0, p1

    .line 10
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->copySign(DD)D

    move-result-wide p0

    return-wide p0
.end method
