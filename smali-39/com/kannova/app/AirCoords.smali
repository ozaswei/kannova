.class final Lcom/kannova/app/AirCoords;
.super Ljava/lang/Object;
.source "AirCoords.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static local(FII)F
    .registers 5

    .line 6
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-gt p2, v0, :cond_5

    return v1

    .line 7
    :cond_5
    if-lez p1, :cond_23

    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_23

    cmpg-float v0, p0, v1

    if-gez v0, :cond_12

    goto :goto_23

    .line 8
    :cond_12
    int-to-float p2, p2

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v0, p2, v0

    int-to-float p1, p1

    div-float/2addr p0, p1

    mul-float/2addr p0, p2

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0

    .line 7
    :cond_23
    :goto_23
    int-to-float p0, p2

    const/high16 p1, 0x3f000000    # 0.5f

    mul-float/2addr p0, p1

    return p0
.end method
