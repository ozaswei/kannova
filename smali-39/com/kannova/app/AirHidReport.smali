.class final Lcom/kannova/app/AirHidReport;
.super Ljava/lang/Object;
.source "AirHidReport.java"


# static fields
.field static final DESCRIPTOR:[B


# instance fields
.field private boot:Z

.field private buttons:B

.field private wheel:D

.field private x:D

.field private y:D


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x34

    .line 6
    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Lcom/kannova/app/AirHidReport;->DESCRIPTOR:[B

    return-void

    :array_a
    .array-data 1
        0x5t
        0x1t
        0x9t
        0x2t
        -0x5ft
        0x1t
        0x9t
        0x1t
        -0x5ft
        0x0t
        0x5t
        0x9t
        0x19t
        0x1t
        0x29t
        0x3t
        0x15t
        0x0t
        0x25t
        0x1t
        -0x6bt
        0x3t
        0x75t
        0x1t
        -0x7ft
        0x2t
        -0x6bt
        0x1t
        0x75t
        0x5t
        -0x7ft
        0x3t
        0x5t
        0x1t
        0x9t
        0x30t
        0x9t
        0x31t
        0x9t
        0x38t
        0x15t
        -0x7ft
        0x25t
        0x7ft
        0x75t
        0x8t
        -0x6bt
        0x3t
        -0x7ft
        0x6t
        -0x40t
        -0x40t
    .end array-data
.end method

.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static delta(D)I
    .registers 4

    const-wide v0, 0x405fc00000000000L    # 127.0

    .line 25
    invoke-static {p0, p1}, Ljava/lang/Math;->rint(D)D

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    const-wide v0, -0x3fa0400000000000L    # -127.0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    double-to-int p0, p0

    return p0
.end method

.method private report(IIII)[B
    .registers 10

    .line 21
    iget-boolean v0, p0, Lcom/kannova/app/AirHidReport;->boot:Z

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_14

    int-to-byte p1, p1

    int-to-byte p2, p2

    int-to-byte p3, p3

    new-array p4, v1, [B

    aput-byte p1, p4, v4

    aput-byte p2, p4, v3

    aput-byte p3, p4, v2

    return-object p4

    :cond_14
    int-to-byte p1, p1

    int-to-byte p2, p2

    int-to-byte p3, p3

    int-to-byte p4, p4

    const/4 v0, 0x4

    .line 22
    new-array v0, v0, [B

    aput-byte p1, v0, v4

    aput-byte p2, v0, v3

    aput-byte p3, v0, v2

    aput-byte p4, v0, v1

    return-object v0
.end method


# virtual methods
.method current()[B
    .registers 3

    .line 19
    iget-byte v0, p0, Lcom/kannova/app/AirHidReport;->buttons:B

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, v1, v1}, Lcom/kannova/app/AirHidReport;->report(IIII)[B

    move-result-object v0

    return-object v0
.end method

.method move(DD)[B
    .registers 15

    .line 28
    invoke-static {p1, p2}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_79

    invoke-static {p3, p4}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_79

    .line 29
    :cond_e
    iget-wide v2, p0, Lcom/kannova/app/AirHidReport;->x:D

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    invoke-static {v4, v5, p1, p2}, Ljava/lang/Math;->min(DD)D

    move-result-wide p1

    const-wide/high16 v6, -0x4010000000000000L    # -1.0

    invoke-static {v6, v7, p1, p2}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    const-wide/high16 v8, 0x4099000000000000L    # 1600.0

    mul-double/2addr p1, v8

    add-double/2addr v2, p1

    iput-wide v2, p0, Lcom/kannova/app/AirHidReport;->x:D

    .line 30
    iget-wide p1, p0, Lcom/kannova/app/AirHidReport;->y:D

    invoke-static {v4, v5, p3, p4}, Ljava/lang/Math;->min(DD)D

    move-result-wide p3

    invoke-static {v6, v7, p3, p4}, Ljava/lang/Math;->max(DD)D

    move-result-wide p3

    const-wide v2, 0x408c200000000000L    # 900.0

    mul-double/2addr p3, v2

    add-double/2addr p1, p3

    iput-wide p1, p0, Lcom/kannova/app/AirHidReport;->y:D

    .line 31
    iget-wide p1, p0, Lcom/kannova/app/AirHidReport;->x:D

    invoke-static {p1, p2}, Lcom/kannova/app/AirHidReport;->delta(D)I

    move-result p1

    iget-wide p2, p0, Lcom/kannova/app/AirHidReport;->y:D

    invoke-static {p2, p3}, Lcom/kannova/app/AirHidReport;->delta(D)I

    move-result p2

    .line 33
    iget-wide p3, p0, Lcom/kannova/app/AirHidReport;->x:D

    invoke-static {p3, p4}, Ljava/lang/Math;->abs(D)D

    move-result-wide p3

    const-wide v2, 0x405fc00000000000L    # 127.0

    cmpl-double p3, p3, v2

    const-wide/16 v4, 0x0

    if-lez p3, :cond_54

    move-wide p3, v4

    goto :goto_58

    :cond_54
    iget-wide p3, p0, Lcom/kannova/app/AirHidReport;->x:D

    int-to-double v6, p1

    sub-double/2addr p3, v6

    :goto_58
    iput-wide p3, p0, Lcom/kannova/app/AirHidReport;->x:D

    .line 34
    iget-wide p3, p0, Lcom/kannova/app/AirHidReport;->y:D

    invoke-static {p3, p4}, Ljava/lang/Math;->abs(D)D

    move-result-wide p3

    cmpl-double p3, p3, v2

    if-lez p3, :cond_65

    goto :goto_6a

    :cond_65
    iget-wide p3, p0, Lcom/kannova/app/AirHidReport;->y:D

    int-to-double v2, p2

    sub-double v4, p3, v2

    :goto_6a
    iput-wide v4, p0, Lcom/kannova/app/AirHidReport;->y:D

    if-nez p1, :cond_71

    if-nez p2, :cond_71

    return-object v1

    .line 35
    :cond_71
    iget-byte p3, p0, Lcom/kannova/app/AirHidReport;->buttons:B

    const/4 p4, 0x0

    invoke-direct {p0, p3, p1, p2, p4}, Lcom/kannova/app/AirHidReport;->report(IIII)[B

    move-result-object p1

    return-object p1

    :cond_79
    :goto_79
    return-object v1
.end method

.method press(I)[B
    .registers 2

    and-int/lit8 p1, p1, 0x3

    int-to-byte p1, p1

    .line 47
    iput-byte p1, p0, Lcom/kannova/app/AirHidReport;->buttons:B

    .line 48
    invoke-virtual {p0}, Lcom/kannova/app/AirHidReport;->current()[B

    move-result-object p1

    return-object p1
.end method

.method protocol(Z)V
    .registers 4

    .line 18
    iput-boolean p1, p0, Lcom/kannova/app/AirHidReport;->boot:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/kannova/app/AirHidReport;->wheel:D

    return-void
.end method

.method reset()[B
    .registers 3

    const-wide/16 v0, 0x0

    .line 51
    iput-wide v0, p0, Lcom/kannova/app/AirHidReport;->wheel:D

    iput-wide v0, p0, Lcom/kannova/app/AirHidReport;->y:D

    iput-wide v0, p0, Lcom/kannova/app/AirHidReport;->x:D

    const/4 v0, 0x0

    .line 52
    invoke-virtual {p0, v0}, Lcom/kannova/app/AirHidReport;->press(I)[B

    move-result-object v0

    return-object v0
.end method

.method scroll(D)[B
    .registers 9

    .line 38
    iget-boolean v0, p0, Lcom/kannova/app/AirHidReport;->boot:Z

    const/4 v1, 0x0

    if-nez v0, :cond_47

    invoke-static {p1, p2}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_47

    const-wide/16 v2, 0x0

    cmpl-double v0, p1, v2

    if-nez v0, :cond_12

    goto :goto_47

    :cond_12
    const-wide v4, 0x3fc3333333333333L    # 0.15

    .line 39
    invoke-static {v4, v5, p1, p2}, Ljava/lang/Math;->min(DD)D

    move-result-wide p1

    const-wide v4, -0x403ccccccccccccdL    # -0.15

    invoke-static {v4, v5, p1, p2}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    neg-double p1, p1

    const-wide v4, 0x3fb1eb851eb851ecL    # 0.07

    div-double/2addr p1, v4

    .line 40
    iget-wide v4, p0, Lcom/kannova/app/AirHidReport;->wheel:D

    mul-double/2addr v4, p1

    cmpg-double v0, v4, v2

    if-gez v0, :cond_34

    iput-wide v2, p0, Lcom/kannova/app/AirHidReport;->wheel:D

    .line 41
    :cond_34
    iget-wide v2, p0, Lcom/kannova/app/AirHidReport;->wheel:D

    add-double/2addr v2, p1

    double-to-int p1, v2

    int-to-double v4, p1

    sub-double/2addr v2, v4

    .line 43
    iput-wide v2, p0, Lcom/kannova/app/AirHidReport;->wheel:D

    if-nez p1, :cond_3f

    return-object v1

    .line 44
    :cond_3f
    iget-byte p2, p0, Lcom/kannova/app/AirHidReport;->buttons:B

    const/4 v0, 0x0

    invoke-direct {p0, p2, v0, v0, p1}, Lcom/kannova/app/AirHidReport;->report(IIII)[B

    move-result-object p1

    return-object p1

    :cond_47
    :goto_47
    return-object v1
.end method
