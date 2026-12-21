.class final Lcom/kannova/app/NovaMotion;
.super Ljava/lang/Object;
.source "NovaMotion.java"


# static fields
.field static final DURATION_MS:J = 0x708L

.field static final FINAL_ANGLE:F = 420.0f


# direct methods
.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static angle(F)F
    .registers 3

    const/high16 v0, 0x433e0000    # 190.0f

    sub-float/2addr p0, v0

    const v0, 0x44bcc000    # 1510.0f

    div-float/2addr p0, v0

    .line 11
    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->clamp(F)F

    move-result p0

    const v0, 0x3f428f5c    # 0.76f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_17

    const v0, 0x3f6147ae    # 0.88f

    div-float/2addr p0, v0

    goto :goto_22

    :cond_17
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p0, v0, p0

    mul-float/2addr p0, p0

    const v1, 0x3ed844d0    # 0.4224f

    div-float/2addr p0, v1

    sub-float p0, v0, p0

    :goto_22
    const/high16 v0, 0x43d20000    # 420.0f

    .line 14
    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->clamp(F)F

    move-result p0

    mul-float/2addr p0, v0

    return p0
.end method

.method static clamp(F)F
    .registers 2

    const/high16 v0, 0x3f800000    # 1.0f

    .line 7
    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static compositionScale(F)F
    .registers 4

    const/high16 v0, 0x442b0000    # 684.0f

    cmpg-float v1, p0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    if-gtz v1, :cond_e

    div-float/2addr p0, v0

    .line 22
    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->smooth(F)F

    move-result p0

    goto :goto_19

    :cond_e
    sub-float/2addr p0, v0

    const v0, 0x448b8000    # 1116.0f

    div-float/2addr p0, v0

    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->smooth(F)F

    move-result p0

    sub-float p0, v2, p0

    :goto_19
    const v0, 0x3e4ccccd    # 0.2f

    mul-float/2addr p0, v0

    add-float/2addr p0, v2

    return p0
.end method

.method static ease(F)F
    .registers 3

    .line 8
    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->clamp(F)F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p0, v0, p0

    mul-float v1, p0, p0

    mul-float/2addr v1, p0

    sub-float/2addr v0, v1

    return v0
.end method

.method static orbitRadius(F)F
    .registers 2

    const/high16 v0, 0x43660000    # 230.0f

    div-float/2addr p0, v0

    .line 9
    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->ease(F)F

    move-result p0

    return p0
.end method

.method static planetX(F)F
    .registers 3

    .line 17
    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->angle(F)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->orbitRadius(F)F

    move-result p0

    mul-float/2addr v0, p0

    return v0
.end method

.method static planetY(F)F
    .registers 3

    .line 18
    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->angle(F)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float v0, v0

    neg-float v0, v0

    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->orbitRadius(F)F

    move-result p0

    mul-float/2addr v0, p0

    return v0
.end method

.method static smooth(F)F
    .registers 3

    .line 20
    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->clamp(F)F

    move-result p0

    mul-float v0, p0, p0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p0, v1

    const/high16 v1, 0x40400000    # 3.0f

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    return v0
.end method

.method static sparkIntensity(F)F
    .registers 3

    const/high16 v0, 0x442b0000    # 684.0f

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_c

    div-float/2addr p0, v0

    .line 34
    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->smooth(F)F

    move-result p0

    return p0

    :cond_c
    sub-float/2addr p0, v0

    const v0, 0x448b8000    # 1116.0f

    div-float/2addr p0, v0

    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->smooth(F)F

    move-result p0

    const v0, 0x3f428f5c    # 0.76f

    mul-float/2addr p0, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p0

    return v0
.end method

.method static sparkScale(F)F
    .registers 3

    const/high16 v0, 0x442b0000    # 684.0f

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_13

    div-float/2addr p0, v0

    .line 37
    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->smooth(F)F

    move-result p0

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p0, v0

    const v0, 0x3e19999a    # 0.15f

    add-float/2addr p0, v0

    return p0

    :cond_13
    sub-float/2addr p0, v0

    const v0, 0x448b8000    # 1116.0f

    div-float/2addr p0, v0

    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->smooth(F)F

    move-result p0

    const v0, 0x3f933333    # 1.15f

    mul-float/2addr p0, v0

    const v0, 0x4009999a    # 2.15f

    sub-float/2addr v0, p0

    return v0
.end method

.method static starScale(F)F
    .registers 3

    const/high16 v0, 0x442f0000    # 700.0f

    cmpg-float v1, p0, v0

    if-gez v1, :cond_14

    div-float/2addr p0, v0

    .line 19
    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->ease(F)F

    move-result p0

    const v0, 0x3f88f5c3    # 1.07f

    mul-float/2addr p0, v0

    const v0, 0x3d8f5c29    # 0.07f

    add-float/2addr p0, v0

    return p0

    :cond_14
    sub-float/2addr p0, v0

    const v0, 0x443b8000    # 750.0f

    div-float/2addr p0, v0

    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->ease(F)F

    move-result p0

    const v0, 0x3e0f5c29    # 0.14f

    mul-float/2addr p0, v0

    const v0, 0x3f91eb85    # 1.14f

    sub-float/2addr v0, p0

    return v0
.end method

.method static sweep(F)F
    .registers 2

    const/high16 v0, 0x43b40000    # 360.0f

    .line 16
    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->angle(F)F

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method static trailFade(F)F
    .registers 7

    .line 26
    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->angle(F)F

    move-result v0

    const/high16 v1, 0x43b40000    # 360.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Lcom/kannova/app/NovaMotion;->clamp(F)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v2, v0, v1

    if-ltz v2, :cond_13

    const/4 p0, 0x0

    return p0

    :cond_13
    float-to-double v2, v0

    const-wide v4, 0x3ff7333333333333L    # 1.45

    .line 27
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    double-to-float v0, v2

    sub-float/2addr v1, v0

    const/high16 v0, 0x433e0000    # 190.0f

    sub-float/2addr p0, v0

    const/high16 v0, 0x43200000    # 160.0f

    div-float/2addr p0, v0

    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->smooth(F)F

    move-result p0

    mul-float/2addr v1, p0

    return v1
.end method

.method static trailWidth(F)F
    .registers 5

    .line 30
    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->angle(F)F

    move-result p0

    const/high16 v0, 0x43b40000    # 360.0f

    div-float/2addr p0, v0

    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->clamp(F)F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-ltz v1, :cond_13

    const/4 p0, 0x0

    return p0

    :cond_13
    sub-float/2addr v0, p0

    float-to-double v0, v0

    const-wide v2, 0x3feb333333333333L    # 0.85

    .line 31
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float p0, v0

    const v0, 0x3d6147ae    # 0.055f

    mul-float/2addr p0, v0

    const v0, 0x3c03126f    # 0.008f

    add-float/2addr p0, v0

    return p0
.end method

.method static wordOpacity(F)F
    .registers 2

    const/high16 v0, 0x439b0000    # 310.0f

    sub-float/2addr p0, v0

    const v0, 0x443b8000    # 750.0f

    div-float/2addr p0, v0

    .line 39
    invoke-static {p0}, Lcom/kannova/app/NovaMotion;->ease(F)F

    move-result p0

    return p0
.end method
