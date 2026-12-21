.class final Lcom/kannova/app/AirMotionMath$Capture;
.super Ljava/lang/Object;
.source "AirMotionMath.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/AirMotionMath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Capture"
.end annotation


# instance fields
.field private index:I

.field private size:I

.field private final times:[J

.field private final xs:[F

.field private final ys:[F


# direct methods
.method constructor <init>()V
    .registers 3

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    const/16 v0, 0x40

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/kannova/app/AirMotionMath$Capture;->xs:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/kannova/app/AirMotionMath$Capture;->ys:[F

    .line 124
    new-array v0, v0, [J

    iput-object v0, p0, Lcom/kannova/app/AirMotionMath$Capture;->times:[J

    return-void
.end method


# virtual methods
.method add(JFF)V
    .registers 7

    .line 128
    iget-object v0, p0, Lcom/kannova/app/AirMotionMath$Capture;->xs:[F

    iget v1, p0, Lcom/kannova/app/AirMotionMath$Capture;->index:I

    aput p3, v0, v1

    iget-object p3, p0, Lcom/kannova/app/AirMotionMath$Capture;->ys:[F

    iget v0, p0, Lcom/kannova/app/AirMotionMath$Capture;->index:I

    aput p4, p3, v0

    iget-object p3, p0, Lcom/kannova/app/AirMotionMath$Capture;->times:[J

    iget p4, p0, Lcom/kannova/app/AirMotionMath$Capture;->index:I

    aput-wide p1, p3, p4

    .line 129
    iget p1, p0, Lcom/kannova/app/AirMotionMath$Capture;->index:I

    add-int/lit8 p1, p1, 0x1

    iget-object p2, p0, Lcom/kannova/app/AirMotionMath$Capture;->times:[J

    array-length p2, p2

    rem-int/2addr p1, p2

    iput p1, p0, Lcom/kannova/app/AirMotionMath$Capture;->index:I

    .line 130
    iget p1, p0, Lcom/kannova/app/AirMotionMath$Capture;->size:I

    add-int/lit8 p1, p1, 0x1

    iget-object p2, p0, Lcom/kannova/app/AirMotionMath$Capture;->times:[J

    array-length p2, p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/kannova/app/AirMotionMath$Capture;->size:I

    .line 131
    return-void
.end method

.method clear()V
    .registers 2

    .line 126
    const/4 v0, 0x0

    iput v0, p0, Lcom/kannova/app/AirMotionMath$Capture;->index:I

    iput v0, p0, Lcom/kannova/app/AirMotionMath$Capture;->size:I

    return-void
.end method

.method read(J[F)Z
    .registers 22

    .line 133
    move-object/from16 v0, p0

    .line 134
    nop

    .line 135
    nop

    .line 136
    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    move v10, v1

    move v11, v10

    move v5, v2

    move-wide v6, v3

    move-wide v8, v6

    move v3, v5

    move v4, v3

    :goto_f
    iget v12, v0, Lcom/kannova/app/AirMotionMath$Capture;->size:I

    const/4 v13, 0x1

    if-ge v10, v12, :cond_6f

    .line 137
    iget v12, v0, Lcom/kannova/app/AirMotionMath$Capture;->index:I

    iget-object v14, v0, Lcom/kannova/app/AirMotionMath$Capture;->times:[J

    array-length v14, v14

    add-int/2addr v12, v14

    sub-int/2addr v12, v13

    sub-int/2addr v12, v10

    iget-object v14, v0, Lcom/kannova/app/AirMotionMath$Capture;->times:[J

    array-length v14, v14

    rem-int/2addr v12, v14

    .line 138
    iget-object v14, v0, Lcom/kannova/app/AirMotionMath$Capture;->times:[J

    aget-wide v15, v14, v12

    sub-long v14, p1, v15

    .line 139
    const-wide/32 v16, 0x3dfd240

    cmp-long v16, v14, v16

    if-gez v16, :cond_2e

    goto :goto_6c

    .line 140
    :cond_2e
    const-wide/32 v16, 0x10fcc140

    cmp-long v14, v14, v16

    if-lez v14, :cond_36

    goto :goto_6f

    .line 141
    :cond_36
    if-nez v11, :cond_44

    .line 142
    iget-object v2, v0, Lcom/kannova/app/AirMotionMath$Capture;->xs:[F

    aget v2, v2, v12

    iget-object v4, v0, Lcom/kannova/app/AirMotionMath$Capture;->ys:[F

    aget v4, v4, v12

    iget-object v6, v0, Lcom/kannova/app/AirMotionMath$Capture;->times:[J

    aget-wide v8, v6, v12

    .line 144
    :cond_44
    iget-object v6, v0, Lcom/kannova/app/AirMotionMath$Capture;->xs:[F

    aget v6, v6, v12

    sub-float/2addr v6, v2

    invoke-static {v6}, Lcom/kannova/app/AirMotionMath;->wrap(F)F

    move-result v6

    iget-object v7, v0, Lcom/kannova/app/AirMotionMath$Capture;->ys:[F

    aget v7, v7, v12

    sub-float/2addr v7, v4

    invoke-static {v7}, Lcom/kannova/app/AirMotionMath;->wrap(F)F

    move-result v7

    .line 145
    mul-float v13, v6, v6

    mul-float v14, v7, v7

    add-float/2addr v13, v14

    const v14, 0x396bedfa    # 2.25E-4f

    cmpl-float v13, v13, v14

    if-lez v13, :cond_63

    return v1

    .line 146
    :cond_63
    add-float/2addr v3, v6

    add-float/2addr v5, v7

    add-int/lit8 v11, v11, 0x1

    iget-object v6, v0, Lcom/kannova/app/AirMotionMath$Capture;->times:[J

    aget-wide v12, v6, v12

    move-wide v6, v12

    .line 136
    :goto_6c
    add-int/lit8 v10, v10, 0x1

    goto :goto_f

    .line 148
    :cond_6f
    :goto_6f
    const/4 v10, 0x3

    if-lt v11, v10, :cond_a8

    sub-long v6, v8, v6

    const-wide/32 v14, 0x47868c0

    cmp-long v6, v6, v14

    if-ltz v6, :cond_a8

    sub-long v6, p1, v8

    const-wide/32 v8, 0xa21fe80

    cmp-long v6, v6, v8

    if-lez v6, :cond_85

    goto :goto_a8

    .line 149
    :cond_85
    int-to-float v6, v11

    div-float/2addr v3, v6

    add-float/2addr v2, v3

    invoke-static {v2}, Lcom/kannova/app/AirMotionMath;->wrap(F)F

    move-result v2

    aput v2, p3, v1

    .line 150
    div-float/2addr v5, v6

    add-float/2addr v4, v5

    invoke-static {v4}, Lcom/kannova/app/AirMotionMath;->wrap(F)F

    move-result v2

    aput v2, p3, v13

    .line 151
    aget v2, p3, v1

    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-eqz v2, :cond_a7

    aget v2, p3, v13

    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-eqz v2, :cond_a7

    move v1, v13

    :cond_a7
    return v1

    .line 148
    :cond_a8
    :goto_a8
    return v1
.end method
