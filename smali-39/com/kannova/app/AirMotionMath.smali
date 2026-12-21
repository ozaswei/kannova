.class final Lcom/kannova/app/AirMotionMath;
.super Ljava/lang/Object;
.source "AirMotionMath.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/AirMotionMath$Capture;
    }
.end annotation


# static fields
.field static final DEFAULT_X:F = 1.3974581f

.field static final DEFAULT_Y:F = 2.2036839f


# instance fields
.field private confidence:F

.field dx:F

.field dy:F

.field gainX:F

.field gainY:F

.field private last:J

.field private lastMove:J

.field private moving:Z

.field private pathSpeed:F

.field private pitch:F

.field sensitivity:F

.field stabilize:Z

.field private tailX:F

.field private tailY:F

.field private travelX:F

.field private travelY:F

.field private vx:F

.field private vy:F

.field private yaw:F


# direct methods
.method constructor <init>()V
    .registers 2

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    const v0, 0x3fb2dfe8

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->gainX:F

    const v0, 0x400d0928

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->gainY:F

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->sensitivity:F

    .line 8
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/AirMotionMath;->stabilize:Z

    return-void
.end method

.method static calibration([[F)[F
    .registers 10

    .line 109
    nop

    .line 110
    const/4 v0, 0x0

    const/4 v1, 0x1

    move v2, v0

    move v3, v1

    :goto_5
    const/4 v4, 0x5

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-ge v3, v4, :cond_5a

    .line 111
    aget-object v4, p0, v3

    aget v4, v4, v6

    aget-object v7, p0, v6

    aget v7, v7, v6

    sub-float/2addr v4, v7

    invoke-static {v4}, Lcom/kannova/app/AirMotionMath;->wrap(F)F

    move-result v4

    const/4 v7, -0x1

    if-eq v3, v1, :cond_20

    const/4 v8, 0x4

    if-ne v3, v8, :cond_1e

    goto :goto_20

    :cond_1e
    move v8, v1

    goto :goto_21

    :cond_20
    :goto_20
    move v8, v7

    :goto_21
    int-to-float v8, v8

    mul-float/2addr v4, v8

    .line 112
    aget-object v8, p0, v3

    aget v8, v8, v1

    aget-object v6, p0, v6

    aget v6, v6, v1

    sub-float/2addr v8, v6

    invoke-static {v8}, Lcom/kannova/app/AirMotionMath;->wrap(F)F

    move-result v6

    if-gt v3, v5, :cond_33

    goto :goto_34

    :cond_33
    move v7, v1

    :goto_34
    int-to-float v5, v7

    mul-float/2addr v6, v5

    .line 113
    const v5, 0x3d4ccccd    # 0.05f

    cmpl-float v5, v4, v5

    if-ltz v5, :cond_58

    const v5, 0x3f8ccccd    # 1.1f

    cmpg-float v5, v4, v5

    if-gtz v5, :cond_58

    const v5, 0x3d0f5c29    # 0.035f

    cmpl-float v5, v6, v5

    if-ltz v5, :cond_58

    const v5, 0x3f666666    # 0.9f

    cmpg-float v5, v6, v5

    if-lez v5, :cond_53

    goto :goto_58

    .line 114
    :cond_53
    add-float/2addr v0, v4

    add-float/2addr v2, v6

    .line 110
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 113
    :cond_58
    :goto_58
    const/4 p0, 0x0

    return-object p0

    .line 116
    :cond_5a
    const/high16 p0, 0x40000000    # 2.0f

    div-float v0, p0, v0

    const v3, 0x3f0ccccd    # 0.55f

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v0, v3, v4}, Lcom/kannova/app/AirMotionMath;->clamp(FFF)F

    move-result v0

    div-float/2addr p0, v2

    const/high16 v2, 0x3f400000    # 0.75f

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v2, v3}, Lcom/kannova/app/AirMotionMath;->clamp(FFF)F

    move-result p0

    new-array v2, v5, [F

    aput v0, v2, v6

    aput p0, v2, v1

    return-object v2
.end method

.method static clamp(FFF)F
    .registers 3

    .line 16
    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static pose([F[F)Z
    .registers 8

    .line 26
    const/4 v0, 0x6

    aget v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3f6e147b    # 0.93f

    cmpg-float v0, v0, v1

    const/4 v1, 0x0

    if-ltz v0, :cond_10

    return v1

    .line 27
    :cond_10
    const/4 v0, 0x3

    aget v0, p0, v0

    neg-float v0, v0

    float-to-double v2, v0

    aget v0, p0, v1

    float-to-double v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    double-to-float v0, v2

    const/4 v2, 0x7

    aget v2, p0, v2

    float-to-double v2, v2

    const/16 v4, 0x8

    aget p0, p0, v4

    float-to-double v4, p0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    neg-double v2, v2

    double-to-float p0, v2

    .line 28
    invoke-static {v0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-nez v2, :cond_39

    goto :goto_3f

    .line 29
    :cond_39
    aput v0, p1, v1

    .line 30
    const/4 v0, 0x1

    aput p0, p1, v0

    .line 31
    return v0

    .line 28
    :cond_3f
    :goto_3f
    return v1
.end method

.method static wrap(F)F
    .registers 8

    .line 20
    float-to-double v0, p0

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    cmpl-double v2, v0, v2

    const-wide v3, 0x401921fb54442d18L    # 6.283185307179586

    if-lez v2, :cond_12

    sub-double/2addr v0, v3

    double-to-float p0, v0

    return p0

    .line 21
    :cond_12
    const-wide v5, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    cmpg-double v2, v0, v5

    if-gez v2, :cond_1e

    add-double/2addr v0, v3

    double-to-float p0, v0

    return p0

    .line 22
    :cond_1e
    return p0
.end method


# virtual methods
.method reset()V
    .registers 3

    .line 35
    const/4 v0, 0x0

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->travelY:F

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->travelX:F

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->tailY:F

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->tailX:F

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->confidence:F

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->pathSpeed:F

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->vy:F

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->vx:F

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->dy:F

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->dx:F

    .line 36
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/kannova/app/AirMotionMath;->lastMove:J

    iput-wide v0, p0, Lcom/kannova/app/AirMotionMath;->last:J

    .line 37
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/AirMotionMath;->moving:Z

    .line 38
    return-void
.end method

.method sample(JFF)Z
    .registers 16

    .line 41
    const/4 v0, 0x0

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->dy:F

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->dx:F

    .line 42
    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    const/4 v4, 0x0

    if-lez v3, :cond_1d9

    invoke-static {p3}, Ljava/lang/Float;->isFinite(F)Z

    move-result v3

    if-eqz v3, :cond_1d9

    invoke-static {p4}, Ljava/lang/Float;->isFinite(F)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_1d9

    .line 46
    :cond_1a
    iget-wide v5, p0, Lcom/kannova/app/AirMotionMath;->last:J

    cmp-long v3, p1, v5

    if-gtz v3, :cond_21

    return v4

    .line 47
    :cond_21
    iget v3, p0, Lcom/kannova/app/AirMotionMath;->yaw:F

    sub-float v3, p3, v3

    invoke-static {v3}, Lcom/kannova/app/AirMotionMath;->wrap(F)F

    move-result v3

    iget v5, p0, Lcom/kannova/app/AirMotionMath;->pitch:F

    sub-float v5, p4, v5

    invoke-static {v5}, Lcom/kannova/app/AirMotionMath;->wrap(F)F

    move-result v5

    .line 48
    iget-wide v6, p0, Lcom/kannova/app/AirMotionMath;->last:J

    sub-long v6, p1, v6

    .line 49
    iput p3, p0, Lcom/kannova/app/AirMotionMath;->yaw:F

    .line 50
    iput p4, p0, Lcom/kannova/app/AirMotionMath;->pitch:F

    .line 51
    iget-wide p3, p0, Lcom/kannova/app/AirMotionMath;->last:J

    cmp-long p3, p3, v1

    if-eqz p3, :cond_1d3

    const-wide/32 p3, 0x8f0d180

    cmp-long p3, v6, p3

    if-gtz p3, :cond_1d3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    const p4, 0x3ecccccd    # 0.4f

    cmpl-float p3, p3, p4

    if-gtz p3, :cond_1d3

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result p3

    cmpl-float p3, p3, p4

    if-lez p3, :cond_5b

    goto/16 :goto_1d3

    .line 56
    :cond_5b
    iput-wide p1, p0, Lcom/kannova/app/AirMotionMath;->last:J

    .line 57
    long-to-float p3, v6

    const p4, 0x3089705f    # 1.0E-9f

    mul-float/2addr p3, p4

    .line 61
    const p4, 0x3d83126f    # 0.064f

    add-float/2addr p4, p3

    div-float p4, p3, p4

    .line 62
    iget v1, p0, Lcom/kannova/app/AirMotionMath;->vx:F

    div-float v2, v3, p3

    iget v6, p0, Lcom/kannova/app/AirMotionMath;->vx:F

    sub-float/2addr v2, v6

    mul-float/2addr v2, p4

    add-float/2addr v1, v2

    iput v1, p0, Lcom/kannova/app/AirMotionMath;->vx:F

    .line 63
    iget v1, p0, Lcom/kannova/app/AirMotionMath;->vy:F

    div-float v2, v5, p3

    iget v6, p0, Lcom/kannova/app/AirMotionMath;->vy:F

    sub-float/2addr v2, v6

    mul-float/2addr v2, p4

    add-float/2addr v1, v2

    iput v1, p0, Lcom/kannova/app/AirMotionMath;->vy:F

    .line 64
    iget v1, p0, Lcom/kannova/app/AirMotionMath;->vx:F

    iget v2, p0, Lcom/kannova/app/AirMotionMath;->vx:F

    mul-float/2addr v1, v2

    iget v2, p0, Lcom/kannova/app/AirMotionMath;->vy:F

    iget v6, p0, Lcom/kannova/app/AirMotionMath;->vy:F

    mul-float/2addr v2, v6

    add-float/2addr v1, v2

    .line 65
    iget v2, p0, Lcom/kannova/app/AirMotionMath;->pathSpeed:F

    mul-float v6, v3, v3

    mul-float v7, v5, v5

    add-float/2addr v6, v7

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v6, v6

    div-float/2addr v6, p3

    iget v7, p0, Lcom/kannova/app/AirMotionMath;->pathSpeed:F

    sub-float/2addr v6, v7

    mul-float/2addr v6, p4

    add-float/2addr v2, v6

    iput v2, p0, Lcom/kannova/app/AirMotionMath;->pathSpeed:F

    .line 66
    iget p4, p0, Lcom/kannova/app/AirMotionMath;->pathSpeed:F

    iget v2, p0, Lcom/kannova/app/AirMotionMath;->pathSpeed:F

    mul-float/2addr p4, v2

    const v2, 0x37a7c5ac    # 2.0E-5f

    add-float/2addr p4, v2

    div-float p4, v1, p4

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p4, v0, v2}, Lcom/kannova/app/AirMotionMath;->clamp(FFF)F

    move-result p4

    .line 67
    const v6, 0x3e4ccccd    # 0.2f

    sub-float/2addr p4, v6

    const/high16 v6, 0x3fc00000    # 1.5f

    mul-float/2addr p4, v6

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v6, v1

    add-float/2addr p4, v6

    invoke-static {p4, v0, v2}, Lcom/kannova/app/AirMotionMath;->clamp(FFF)F

    move-result p4

    .line 68
    iget v6, p0, Lcom/kannova/app/AirMotionMath;->confidence:F

    iget v7, p0, Lcom/kannova/app/AirMotionMath;->confidence:F

    sub-float/2addr p4, v7

    mul-float/2addr p4, p3

    const v7, 0x3d75c28f    # 0.06f

    add-float/2addr v7, p3

    div-float/2addr p4, v7

    add-float/2addr v6, p4

    iput v6, p0, Lcom/kannova/app/AirMotionMath;->confidence:F

    .line 69
    iget p4, p0, Lcom/kannova/app/AirMotionMath;->confidence:F

    const/high16 v6, 0x41000000    # 8.0f

    mul-float/2addr v6, v1

    add-float/2addr p4, v6

    invoke-static {p4, v0, v2}, Lcom/kannova/app/AirMotionMath;->clamp(FFF)F

    move-result p4

    .line 70
    const/high16 v6, 0x431b0000    # 155.0f

    mul-float/2addr v6, p4

    const/high16 v7, 0x40a00000    # 5.0f

    add-float/2addr v6, v7

    mul-float/2addr v1, v6

    add-float/2addr v1, v2

    div-float v1, v2, v1

    .line 71
    iget-boolean v6, p0, Lcom/kannova/app/AirMotionMath;->stabilize:Z

    if-eqz v6, :cond_f2

    const v6, 0x3d2c0831    # 0.042f

    mul-float/2addr v6, p4

    const v7, 0x3d8f5c29    # 0.07f

    sub-float/2addr v7, v6

    mul-float/2addr v7, v1

    const v6, 0x3b83126f    # 0.004f

    add-float/2addr v7, v6

    goto :goto_f5

    :cond_f2
    const v7, 0x3b03126f    # 0.002f

    .line 72
    :goto_f5
    add-float/2addr v7, p3

    iget-boolean v6, p0, Lcom/kannova/app/AirMotionMath;->stabilize:Z

    const/high16 v8, 0x43160000    # 150.0f

    const v9, 0x3d1ba5e3    # 0.038f

    if-eqz v6, :cond_109

    iget v6, p0, Lcom/kannova/app/AirMotionMath;->vx:F

    iget v10, p0, Lcom/kannova/app/AirMotionMath;->vx:F

    mul-float/2addr v6, v10

    mul-float/2addr v6, v8

    add-float/2addr v6, v2

    div-float v6, v9, v6

    goto :goto_10a

    :cond_109
    move v6, v0

    :goto_10a
    add-float/2addr v6, v7

    div-float v6, p3, v6

    .line 73
    iget-boolean v10, p0, Lcom/kannova/app/AirMotionMath;->stabilize:Z

    if-eqz v10, :cond_11a

    iget v0, p0, Lcom/kannova/app/AirMotionMath;->vy:F

    iget v10, p0, Lcom/kannova/app/AirMotionMath;->vy:F

    mul-float/2addr v0, v10

    mul-float/2addr v0, v8

    add-float/2addr v0, v2

    div-float v0, v9, v0

    :cond_11a
    add-float/2addr v7, v0

    div-float v0, p3, v7

    .line 74
    iget v7, p0, Lcom/kannova/app/AirMotionMath;->tailX:F

    add-float/2addr v7, v3

    iput v7, p0, Lcom/kannova/app/AirMotionMath;->tailX:F

    .line 75
    iget v3, p0, Lcom/kannova/app/AirMotionMath;->tailY:F

    add-float/2addr v3, v5

    iput v3, p0, Lcom/kannova/app/AirMotionMath;->tailY:F

    .line 76
    iget v3, p0, Lcom/kannova/app/AirMotionMath;->tailX:F

    mul-float/2addr v3, v6

    iget v5, p0, Lcom/kannova/app/AirMotionMath;->tailY:F

    mul-float/2addr v5, v0

    .line 77
    iget v0, p0, Lcom/kannova/app/AirMotionMath;->tailX:F

    sub-float/2addr v0, v3

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->tailX:F

    .line 78
    iget v0, p0, Lcom/kannova/app/AirMotionMath;->tailY:F

    sub-float/2addr v0, v5

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->tailY:F

    .line 82
    iget-wide v6, p0, Lcom/kannova/app/AirMotionMath;->lastMove:J

    sub-long v6, p1, v6

    const-wide/32 v8, 0x6dac2c0

    cmp-long v0, v6, v8

    if-lez v0, :cond_144

    iput-boolean v4, p0, Lcom/kannova/app/AirMotionMath;->moving:Z

    .line 83
    :cond_144
    iget-boolean v0, p0, Lcom/kannova/app/AirMotionMath;->moving:Z

    if-nez v0, :cond_157

    .line 84
    const v0, 0x3ed70a3d    # 0.42f

    add-float/2addr p3, v0

    div-float/2addr v0, p3

    .line 85
    iget p3, p0, Lcom/kannova/app/AirMotionMath;->travelX:F

    mul-float/2addr p3, v0

    iput p3, p0, Lcom/kannova/app/AirMotionMath;->travelX:F

    .line 86
    iget p3, p0, Lcom/kannova/app/AirMotionMath;->travelY:F

    mul-float/2addr p3, v0

    iput p3, p0, Lcom/kannova/app/AirMotionMath;->travelY:F

    .line 88
    :cond_157
    iget p3, p0, Lcom/kannova/app/AirMotionMath;->travelX:F

    add-float/2addr p3, v3

    iput p3, p0, Lcom/kannova/app/AirMotionMath;->travelX:F

    .line 89
    iget p3, p0, Lcom/kannova/app/AirMotionMath;->travelY:F

    add-float/2addr p3, v5

    iput p3, p0, Lcom/kannova/app/AirMotionMath;->travelY:F

    .line 90
    iget p3, p0, Lcom/kannova/app/AirMotionMath;->travelX:F

    iget v0, p0, Lcom/kannova/app/AirMotionMath;->travelX:F

    mul-float/2addr p3, v0

    iget v0, p0, Lcom/kannova/app/AirMotionMath;->travelY:F

    iget v3, p0, Lcom/kannova/app/AirMotionMath;->travelY:F

    mul-float/2addr v0, v3

    add-float/2addr p3, v0

    .line 91
    iget-boolean v0, p0, Lcom/kannova/app/AirMotionMath;->stabilize:Z

    if-eqz v0, :cond_182

    iget-boolean v0, p0, Lcom/kannova/app/AirMotionMath;->moving:Z

    const v3, 0x3b621965    # 0.00345f

    if-eqz v0, :cond_17b

    const v0, 0x3b75c28f    # 0.00375f

    goto :goto_17e

    :cond_17b
    const v0, 0x3ba0902e    # 0.0049f

    :goto_17e
    mul-float/2addr p4, v3

    sub-float/2addr v0, p4

    mul-float/2addr v0, v1

    goto :goto_18d

    :cond_182
    iget-boolean p4, p0, Lcom/kannova/app/AirMotionMath;->moving:Z

    if-eqz p4, :cond_18a

    const v0, 0x38fba882    # 1.2E-4f

    goto :goto_18d

    :cond_18a
    const v0, 0x39f12c28    # 4.6E-4f

    .line 92
    :goto_18d
    const p4, 0x38d1b717    # 1.0E-4f

    add-float/2addr p4, v0

    .line 93
    mul-float/2addr p4, p4

    cmpg-float p4, p3, p4

    if-gtz p4, :cond_197

    return v4

    .line 96
    :cond_197
    float-to-double p3, p3

    invoke-static {p3, p4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p3

    double-to-float p3, p3

    div-float/2addr v0, p3

    sub-float/2addr v2, v0

    .line 97
    iget p3, p0, Lcom/kannova/app/AirMotionMath;->travelX:F

    mul-float/2addr p3, v2

    iget p4, p0, Lcom/kannova/app/AirMotionMath;->travelY:F

    mul-float/2addr p4, v2

    .line 98
    iget v0, p0, Lcom/kannova/app/AirMotionMath;->travelX:F

    sub-float/2addr v0, p3

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->travelX:F

    .line 99
    iget v0, p0, Lcom/kannova/app/AirMotionMath;->travelY:F

    sub-float/2addr v0, p4

    iput v0, p0, Lcom/kannova/app/AirMotionMath;->travelY:F

    .line 100
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/AirMotionMath;->moving:Z

    .line 101
    iput-wide p1, p0, Lcom/kannova/app/AirMotionMath;->lastMove:J

    .line 102
    iget p1, p0, Lcom/kannova/app/AirMotionMath;->gainX:F

    mul-float/2addr p3, p1

    iget p1, p0, Lcom/kannova/app/AirMotionMath;->sensitivity:F

    mul-float/2addr p3, p1

    const p1, -0x4170a3d7    # -0.28f

    const p2, 0x3e8f5c29    # 0.28f

    invoke-static {p3, p1, p2}, Lcom/kannova/app/AirMotionMath;->clamp(FFF)F

    move-result p3

    iput p3, p0, Lcom/kannova/app/AirMotionMath;->dx:F

    .line 103
    iget p3, p0, Lcom/kannova/app/AirMotionMath;->gainY:F

    mul-float/2addr p4, p3

    iget p3, p0, Lcom/kannova/app/AirMotionMath;->sensitivity:F

    mul-float/2addr p4, p3

    invoke-static {p4, p1, p2}, Lcom/kannova/app/AirMotionMath;->clamp(FFF)F

    move-result p1

    iput p1, p0, Lcom/kannova/app/AirMotionMath;->dy:F

    .line 104
    return v0

    .line 52
    :cond_1d3
    :goto_1d3
    invoke-virtual {p0}, Lcom/kannova/app/AirMotionMath;->reset()V

    .line 53
    iput-wide p1, p0, Lcom/kannova/app/AirMotionMath;->last:J

    .line 54
    return v4

    .line 43
    :cond_1d9
    :goto_1d9
    invoke-virtual {p0}, Lcom/kannova/app/AirMotionMath;->reset()V

    .line 44
    return v4
.end method
