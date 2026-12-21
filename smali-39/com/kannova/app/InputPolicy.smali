.class final Lcom/kannova/app/InputPolicy;
.super Ljava/lang/Object;
.source "InputPolicy.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fraction(DF)F
    .registers 7

    .line 10
    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_13

    neg-float v0, p2

    float-to-double v0, v0

    float-to-double v2, p2

    invoke-static {v2, v3, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    double-to-float p0, p0

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method static key(I)Z
    .registers 2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_32

    const/16 v0, 0x13

    if-lt p0, v0, :cond_b

    const/16 v0, 0x17

    if-le p0, v0, :cond_32

    :cond_b
    const/16 v0, 0x42

    if-eq p0, v0, :cond_32

    const/16 v0, 0x43

    if-eq p0, v0, :cond_32

    const/16 v0, 0x55

    if-eq p0, v0, :cond_32

    const/16 v0, 0x57

    if-eq p0, v0, :cond_32

    const/16 v0, 0x58

    if-eq p0, v0, :cond_32

    const/16 v0, 0x59

    if-eq p0, v0, :cond_32

    const/16 v0, 0x5a

    if-eq p0, v0, :cond_32

    const/16 v0, 0x7e

    if-eq p0, v0, :cond_32

    const/16 v0, 0x7f

    if-ne p0, v0, :cond_30

    goto :goto_32

    :cond_30
    const/4 p0, 0x0

    return p0

    :cond_32
    :goto_32
    const/4 p0, 0x1

    return p0
.end method

.method static position(FFI)F
    .registers 5

    add-int/lit8 v0, p2, -0x2

    const/4 v1, 0x1

    .line 13
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    int-to-float p2, p2

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method static webDensity(IF)F
    .registers 4

    if-lez p0, :cond_1e

    .line 6
    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_e

    goto :goto_1e

    :cond_e
    const/high16 v0, 0x3f400000    # 0.75f

    mul-float/2addr v0, p1

    int-to-float p0, p0

    const/high16 v1, 0x44a00000    # 1280.0f

    div-float/2addr p0, v1

    .line 7
    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0

    :cond_1e
    :goto_1e
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method
