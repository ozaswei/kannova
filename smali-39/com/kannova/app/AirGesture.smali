.class final Lcom/kannova/app/AirGesture;
.super Ljava/lang/Object;
.source "AirGesture.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/AirGesture$Sink;
    }
.end annotation


# static fields
.field private static final DRAG:I = 0x4

.field private static final IGNORE:I = 0x5

.field private static final PENDING:I = 0x0

.field private static final PINCH:I = 0x3

.field private static final POINTER:I = 0x1

.field private static final SCROLL:I = 0x2


# instance fields
.field private active:Z

.field private began:J

.field private count:I

.field private lastX:F

.field private lastY:F

.field private mode:I

.field private final sink:Lcom/kannova/app/AirGesture$Sink;

.field private final slop:F

.field private span0:F

.field private startX:F

.field private startY:F

.field private swipeThreshold:F

.field private tapAllowed:Z

.field private zoomAnchor:F


# direct methods
.method constructor <init>(Lcom/kannova/app/AirGesture$Sink;F)V
    .registers 4

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const/4 v0, 0x0

    iput v0, p0, Lcom/kannova/app/AirGesture;->count:I

    iput v0, p0, Lcom/kannova/app/AirGesture;->mode:I

    .line 21
    iput-object p1, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/kannova/app/AirGesture;->slop:F

    return-void
.end method

.method private static finite(F)Z
    .registers 1

    .line 51
    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result p0

    return p0
.end method


# virtual methods
.method active()Z
    .registers 2

    .line 22
    iget-boolean v0, p0, Lcom/kannova/app/AirGesture;->active:Z

    return v0
.end method

.method add(IFFFJ)V
    .registers 11

    .line 35
    iget-boolean v0, p0, Lcom/kannova/app/AirGesture;->active:Z

    if-eqz v0, :cond_53

    iget v0, p0, Lcom/kannova/app/AirGesture;->count:I

    if-le p1, v0, :cond_53

    iget v0, p0, Lcom/kannova/app/AirGesture;->mode:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_e

    goto :goto_53

    .line 36
    :cond_e
    iget-object v0, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    invoke-interface {v0}, Lcom/kannova/app/AirGesture$Sink;->flush()V

    .line 37
    iget v0, p0, Lcom/kannova/app/AirGesture;->mode:I

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-ne v0, v2, :cond_23

    iget-object p1, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    invoke-interface {p1, v3}, Lcom/kannova/app/AirGesture$Sink;->drag(Z)V

    iput v1, p0, Lcom/kannova/app/AirGesture;->mode:I

    iput-boolean v3, p0, Lcom/kannova/app/AirGesture;->tapAllowed:Z

    return-void

    .line 40
    :cond_23
    iget v0, p0, Lcom/kannova/app/AirGesture;->mode:I

    if-eqz v0, :cond_2c

    iput v1, p0, Lcom/kannova/app/AirGesture;->mode:I

    iput-boolean v3, p0, Lcom/kannova/app/AirGesture;->tapAllowed:Z

    return-void

    .line 41
    :cond_2c
    if-le p1, v2, :cond_33

    iput v1, p0, Lcom/kannova/app/AirGesture;->mode:I

    iput-boolean v3, p0, Lcom/kannova/app/AirGesture;->tapAllowed:Z

    return-void

    .line 42
    :cond_33
    iget-wide v0, p0, Lcom/kannova/app/AirGesture;->began:J

    sub-long/2addr p5, v0

    const-wide/16 v0, 0x12c

    cmp-long p5, p5, v0

    if-lez p5, :cond_3e

    iput-boolean v3, p0, Lcom/kannova/app/AirGesture;->tapAllowed:Z

    .line 43
    :cond_3e
    iput p1, p0, Lcom/kannova/app/AirGesture;->count:I

    .line 44
    iput p2, p0, Lcom/kannova/app/AirGesture;->lastX:F

    iput p2, p0, Lcom/kannova/app/AirGesture;->startX:F

    iput p3, p0, Lcom/kannova/app/AirGesture;->lastY:F

    iput p3, p0, Lcom/kannova/app/AirGesture;->startY:F

    iget p1, p0, Lcom/kannova/app/AirGesture;->slop:F

    invoke-static {p1, p4}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/kannova/app/AirGesture;->zoomAnchor:F

    iput p1, p0, Lcom/kannova/app/AirGesture;->span0:F

    .line 45
    return-void

    .line 35
    :cond_53
    :goto_53
    return-void
.end method

.method begin(FFJF)V
    .registers 8

    .line 29
    invoke-virtual {p0}, Lcom/kannova/app/AirGesture;->cancel()V

    .line 30
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/AirGesture;->active:Z

    iput v0, p0, Lcom/kannova/app/AirGesture;->count:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/kannova/app/AirGesture;->mode:I

    iput-boolean v0, p0, Lcom/kannova/app/AirGesture;->tapAllowed:Z

    iput-wide p3, p0, Lcom/kannova/app/AirGesture;->began:J

    .line 31
    iput p1, p0, Lcom/kannova/app/AirGesture;->lastX:F

    iput p1, p0, Lcom/kannova/app/AirGesture;->startX:F

    iput p2, p0, Lcom/kannova/app/AirGesture;->lastY:F

    iput p2, p0, Lcom/kannova/app/AirGesture;->startY:F

    const/4 p1, 0x0

    iput p1, p0, Lcom/kannova/app/AirGesture;->zoomAnchor:F

    iput p1, p0, Lcom/kannova/app/AirGesture;->span0:F

    .line 32
    iget p1, p0, Lcom/kannova/app/AirGesture;->slop:F

    const/high16 p2, 0x40800000    # 4.0f

    mul-float/2addr p1, p2

    const p2, 0x3df5c28f    # 0.12f

    mul-float/2addr p5, p2

    invoke-static {p1, p5}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/kannova/app/AirGesture;->swipeThreshold:F

    .line 33
    return-void
.end method

.method cancel()V
    .registers 4

    .line 104
    iget-boolean v0, p0, Lcom/kannova/app/AirGesture;->active:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    iget v0, p0, Lcom/kannova/app/AirGesture;->mode:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_f

    iget-object v0, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    invoke-interface {v0, v1}, Lcom/kannova/app/AirGesture$Sink;->drag(Z)V

    .line 105
    :cond_f
    iput-boolean v1, p0, Lcom/kannova/app/AirGesture;->active:Z

    iput v1, p0, Lcom/kannova/app/AirGesture;->count:I

    iput v1, p0, Lcom/kannova/app/AirGesture;->mode:I

    iput-boolean v1, p0, Lcom/kannova/app/AirGesture;->tapAllowed:Z

    .line 106
    return-void
.end method

.method dragging()Z
    .registers 3

    .line 23
    iget v0, p0, Lcom/kannova/app/AirGesture;->mode:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method end(IFFFJ)V
    .registers 13

    .line 82
    iget-boolean v0, p0, Lcom/kannova/app/AirGesture;->active:Z

    if-nez v0, :cond_5

    return-void

    .line 83
    :cond_5
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/kannova/app/AirGesture;->update(IFFF)V

    .line 84
    iget-object p1, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    invoke-interface {p1}, Lcom/kannova/app/AirGesture$Sink;->flush()V

    .line 85
    iget p1, p0, Lcom/kannova/app/AirGesture;->mode:I

    const/4 p4, 0x4

    const/4 v0, 0x0

    if-ne p1, p4, :cond_1a

    iget-object p1, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    invoke-interface {p1, v0}, Lcom/kannova/app/AirGesture$Sink;->drag(Z)V

    goto/16 :goto_d5

    .line 86
    :cond_1a
    iget p1, p0, Lcom/kannova/app/AirGesture;->mode:I

    if-nez p1, :cond_d5

    .line 87
    iget-wide v1, p0, Lcom/kannova/app/AirGesture;->began:J

    sub-long/2addr p5, v1

    .line 88
    iget p1, p0, Lcom/kannova/app/AirGesture;->startX:F

    sub-float/2addr p2, p1

    iget p1, p0, Lcom/kannova/app/AirGesture;->startY:F

    sub-float/2addr p3, p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 89
    iget v2, p0, Lcom/kannova/app/AirGesture;->count:I

    const/4 v3, 0x3

    if-eq v2, v3, :cond_38

    iget v2, p0, Lcom/kannova/app/AirGesture;->count:I

    if-ne v2, p4, :cond_8c

    :cond_38
    const-wide/16 v4, 0x4b0

    cmp-long v2, p5, v4

    if-gtz v2, :cond_8c

    invoke-static {p1, v1}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget v4, p0, Lcom/kannova/app/AirGesture;->swipeThreshold:F

    cmpl-float v2, v2, v4

    if-ltz v2, :cond_8c

    .line 90
    iget p4, p0, Lcom/kannova/app/AirGesture;->count:I

    const/4 p5, 0x0

    const p6, 0x3fa66666    # 1.3f

    if-ne p4, v3, :cond_7a

    .line 91
    mul-float p4, v1, p6

    cmpl-float p4, p1, p4

    if-lez p4, :cond_66

    iget-object p1, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    cmpl-float p2, p2, p5

    if-lez p2, :cond_5f

    const-string p2, "historyBack"

    goto :goto_61

    :cond_5f
    const-string p2, "historyForward"

    :goto_61
    invoke-interface {p1, p2}, Lcom/kannova/app/AirGesture$Sink;->action(Ljava/lang/String;)V

    goto/16 :goto_d5

    .line 92
    :cond_66
    mul-float/2addr p1, p6

    cmpl-float p1, v1, p1

    if-lez p1, :cond_d5

    iget-object p1, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    cmpg-float p2, p3, p5

    if-gez p2, :cond_74

    const-string p2, "menuOpen"

    goto :goto_76

    :cond_74
    const-string p2, "panelDismiss"

    :goto_76
    invoke-interface {p1, p2}, Lcom/kannova/app/AirGesture$Sink;->action(Ljava/lang/String;)V

    goto :goto_8b

    .line 93
    :cond_7a
    mul-float/2addr p1, p6

    cmpl-float p1, v1, p1

    if-lez p1, :cond_8b

    cmpg-float p1, p3, p5

    if-gez p1, :cond_8b

    iget-object p1, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    const-string p2, "tabs"

    invoke-interface {p1, p2}, Lcom/kannova/app/AirGesture$Sink;->action(Ljava/lang/String;)V

    goto :goto_d4

    :cond_8b
    :goto_8b
    goto :goto_d5

    .line 94
    :cond_8c
    iget-boolean p2, p0, Lcom/kannova/app/AirGesture;->tapAllowed:Z

    if-eqz p2, :cond_d4

    iget p2, p0, Lcom/kannova/app/AirGesture;->slop:F

    cmpg-float p1, p1, p2

    if-gez p1, :cond_d4

    iget p1, p0, Lcom/kannova/app/AirGesture;->slop:F

    cmpg-float p1, v1, p1

    if-gez p1, :cond_d4

    const-wide/16 p1, 0x1f4

    cmp-long p1, p5, p1

    if-gtz p1, :cond_d4

    .line 95
    iget p1, p0, Lcom/kannova/app/AirGesture;->count:I

    const/4 p2, 0x1

    if-ne p1, p2, :cond_af

    iget-object p1, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    const-string p2, "click"

    invoke-interface {p1, p2}, Lcom/kannova/app/AirGesture$Sink;->action(Ljava/lang/String;)V

    goto :goto_d5

    .line 96
    :cond_af
    iget p1, p0, Lcom/kannova/app/AirGesture;->count:I

    const/4 p2, 0x2

    if-ne p1, p2, :cond_bc

    iget-object p1, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    const-string p2, "rightclick"

    invoke-interface {p1, p2}, Lcom/kannova/app/AirGesture$Sink;->action(Ljava/lang/String;)V

    goto :goto_d5

    .line 97
    :cond_bc
    iget p1, p0, Lcom/kannova/app/AirGesture;->count:I

    if-ne p1, v3, :cond_c8

    iget-object p1, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    const-string p2, "playpause"

    invoke-interface {p1, p2}, Lcom/kannova/app/AirGesture$Sink;->action(Ljava/lang/String;)V

    goto :goto_d5

    .line 98
    :cond_c8
    iget p1, p0, Lcom/kannova/app/AirGesture;->count:I

    if-ne p1, p4, :cond_d5

    iget-object p1, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    const-string p2, "fullscreen"

    invoke-interface {p1, p2}, Lcom/kannova/app/AirGesture$Sink;->action(Ljava/lang/String;)V

    goto :goto_d5

    .line 94
    :cond_d4
    :goto_d4
    nop

    .line 101
    :cond_d5
    :goto_d5
    iput-boolean v0, p0, Lcom/kannova/app/AirGesture;->active:Z

    iput v0, p0, Lcom/kannova/app/AirGesture;->count:I

    iput v0, p0, Lcom/kannova/app/AirGesture;->mode:I

    iput-boolean v0, p0, Lcom/kannova/app/AirGesture;->tapAllowed:Z

    .line 102
    return-void
.end method

.method fingers()I
    .registers 2

    .line 25
    iget v0, p0, Lcom/kannova/app/AirGesture;->count:I

    return v0
.end method

.method hold()V
    .registers 3

    .line 47
    iget-boolean v0, p0, Lcom/kannova/app/AirGesture;->active:Z

    if-eqz v0, :cond_1d

    iget v0, p0, Lcom/kannova/app/AirGesture;->count:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1d

    iget v0, p0, Lcom/kannova/app/AirGesture;->mode:I

    if-nez v0, :cond_1d

    .line 48
    const/4 v0, 0x4

    iput v0, p0, Lcom/kannova/app/AirGesture;->mode:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/AirGesture;->tapAllowed:Z

    iget-object v0, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    invoke-interface {v0}, Lcom/kannova/app/AirGesture$Sink;->flush()V

    iget-object v0, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    invoke-interface {v0, v1}, Lcom/kannova/app/AirGesture$Sink;->drag(Z)V

    .line 50
    :cond_1d
    return-void
.end method

.method holdPending()Z
    .registers 3

    .line 24
    iget-boolean v0, p0, Lcom/kannova/app/AirGesture;->active:Z

    if-eqz v0, :cond_e

    iget v0, p0, Lcom/kannova/app/AirGesture;->count:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    iget v0, p0, Lcom/kannova/app/AirGesture;->mode:I

    if-nez v0, :cond_e

    return v1

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method update(IFFF)V
    .registers 14

    .line 53
    iget-boolean v0, p0, Lcom/kannova/app/AirGesture;->active:Z

    if-eqz v0, :cond_f4

    iget v0, p0, Lcom/kannova/app/AirGesture;->mode:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_f4

    iget v0, p0, Lcom/kannova/app/AirGesture;->count:I

    if-ne p1, v0, :cond_f4

    invoke-static {p2}, Lcom/kannova/app/AirGesture;->finite(F)Z

    move-result p1

    if-eqz p1, :cond_f4

    invoke-static {p3}, Lcom/kannova/app/AirGesture;->finite(F)Z

    move-result p1

    if-eqz p1, :cond_f4

    invoke-static {p4}, Lcom/kannova/app/AirGesture;->finite(F)Z

    move-result p1

    if-nez p1, :cond_21

    goto/16 :goto_f4

    .line 54
    :cond_21
    iget p1, p0, Lcom/kannova/app/AirGesture;->startX:F

    sub-float p1, p2, p1

    iget v0, p0, Lcom/kannova/app/AirGesture;->startY:F

    sub-float v0, p3, v0

    float-to-double v1, p1

    float-to-double v3, v0

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float p1, v0

    .line 55
    iget v0, p0, Lcom/kannova/app/AirGesture;->lastX:F

    sub-float v0, p2, v0

    iget v1, p0, Lcom/kannova/app/AirGesture;->lastY:F

    sub-float v1, p3, v1

    .line 56
    iget v2, p0, Lcom/kannova/app/AirGesture;->count:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v2, v3, :cond_58

    .line 57
    iget p4, p0, Lcom/kannova/app/AirGesture;->mode:I

    if-nez p4, :cond_49

    iget p4, p0, Lcom/kannova/app/AirGesture;->slop:F

    cmpg-float p1, p1, p4

    if-gez p1, :cond_49

    return-void

    .line 58
    :cond_49
    iget p1, p0, Lcom/kannova/app/AirGesture;->mode:I

    if-nez p1, :cond_51

    iput v3, p0, Lcom/kannova/app/AirGesture;->mode:I

    iput-boolean v4, p0, Lcom/kannova/app/AirGesture;->tapAllowed:Z

    .line 59
    :cond_51
    iget-object p1, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    invoke-interface {p1, v0, v1}, Lcom/kannova/app/AirGesture$Sink;->move(FF)V

    .line 60
    goto/16 :goto_ef

    :cond_58
    iget v2, p0, Lcom/kannova/app/AirGesture;->count:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_e7

    .line 61
    iget v2, p0, Lcom/kannova/app/AirGesture;->span0:F

    sub-float v2, p4, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 62
    iget v5, p0, Lcom/kannova/app/AirGesture;->mode:I

    const/4 v6, 0x3

    if-nez v5, :cond_a2

    .line 65
    iget v5, p0, Lcom/kannova/app/AirGesture;->slop:F

    const/high16 v7, 0x40000000    # 2.0f

    mul-float/2addr v5, v7

    iget v7, p0, Lcom/kannova/app/AirGesture;->span0:F

    const v8, 0x3e0f5c29    # 0.14f

    mul-float/2addr v7, v8

    invoke-static {v5, v7}, Ljava/lang/Math;->max(FF)F

    move-result v5

    cmpl-float v5, v2, v5

    if-ltz v5, :cond_8a

    const v5, 0x3faccccd    # 1.35f

    mul-float/2addr v5, p1

    cmpl-float v5, v2, v5

    if-lez v5, :cond_8a

    .line 66
    iput v6, p0, Lcom/kannova/app/AirGesture;->mode:I

    iput-boolean v4, p0, Lcom/kannova/app/AirGesture;->tapAllowed:Z

    .line 67
    goto :goto_a2

    :cond_8a
    iget v5, p0, Lcom/kannova/app/AirGesture;->slop:F

    const v7, 0x3f8ccccd    # 1.1f

    mul-float/2addr v5, v7

    cmpl-float v5, p1, v5

    if-ltz v5, :cond_a1

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v2, v5

    cmpl-float p1, p1, v2

    if-lez p1, :cond_a1

    .line 68
    iput v3, p0, Lcom/kannova/app/AirGesture;->mode:I

    iput-boolean v4, p0, Lcom/kannova/app/AirGesture;->tapAllowed:Z

    .line 69
    goto :goto_a2

    :cond_a1
    return-void

    .line 71
    :cond_a2
    :goto_a2
    iget p1, p0, Lcom/kannova/app/AirGesture;->mode:I

    if-ne p1, v3, :cond_ae

    iget-object p1, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    neg-float p4, v0

    neg-float v0, v1

    invoke-interface {p1, p4, v0}, Lcom/kannova/app/AirGesture$Sink;->scroll(FF)V

    goto :goto_ef

    .line 72
    :cond_ae
    iget p1, p0, Lcom/kannova/app/AirGesture;->mode:I

    if-ne p1, v6, :cond_ef

    .line 75
    iget p1, p0, Lcom/kannova/app/AirGesture;->zoomAnchor:F

    const v0, 0x3f95c28f    # 1.17f

    mul-float/2addr p1, v0

    cmpl-float p1, p4, p1

    if-lez p1, :cond_cb

    iget-object p1, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    invoke-interface {p1}, Lcom/kannova/app/AirGesture$Sink;->flush()V

    iget-object p1, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    const-string v0, "zoomIn"

    invoke-interface {p1, v0}, Lcom/kannova/app/AirGesture$Sink;->action(Ljava/lang/String;)V

    iput p4, p0, Lcom/kannova/app/AirGesture;->zoomAnchor:F

    goto :goto_ef

    .line 76
    :cond_cb
    iget p1, p0, Lcom/kannova/app/AirGesture;->slop:F

    cmpl-float p1, p4, p1

    if-lez p1, :cond_ef

    iget p1, p0, Lcom/kannova/app/AirGesture;->zoomAnchor:F

    div-float/2addr p1, v0

    cmpg-float p1, p4, p1

    if-gez p1, :cond_ef

    iget-object p1, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    invoke-interface {p1}, Lcom/kannova/app/AirGesture$Sink;->flush()V

    iget-object p1, p0, Lcom/kannova/app/AirGesture;->sink:Lcom/kannova/app/AirGesture$Sink;

    const-string v0, "zoomOut"

    invoke-interface {p1, v0}, Lcom/kannova/app/AirGesture$Sink;->action(Ljava/lang/String;)V

    iput p4, p0, Lcom/kannova/app/AirGesture;->zoomAnchor:F

    .line 78
    goto :goto_ef

    :cond_e7
    iget p4, p0, Lcom/kannova/app/AirGesture;->slop:F

    cmpl-float p1, p1, p4

    if-ltz p1, :cond_ef

    iput-boolean v4, p0, Lcom/kannova/app/AirGesture;->tapAllowed:Z

    .line 79
    :cond_ef
    :goto_ef
    iput p2, p0, Lcom/kannova/app/AirGesture;->lastX:F

    iput p3, p0, Lcom/kannova/app/AirGesture;->lastY:F

    .line 80
    return-void

    .line 53
    :cond_f4
    :goto_f4
    return-void
.end method

.method x()F
    .registers 2

    .line 26
    iget v0, p0, Lcom/kannova/app/AirGesture;->lastX:F

    return v0
.end method

.method y()F
    .registers 2

    .line 27
    iget v0, p0, Lcom/kannova/app/AirGesture;->lastY:F

    return v0
.end method
