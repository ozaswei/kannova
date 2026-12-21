.class final Lcom/kannova/app/VoicePeerWire399$Frames;
.super Ljava/lang/Object;
.source "VoicePeerWire399.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/VoicePeerWire399;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Frames"
.end annotation


# instance fields
.field previous:I

.field sampled:J

.field tokens:D


# direct methods
.method constructor <init>()V
    .registers 3

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const/4 v0, -0x1

    iput v0, p0, Lcom/kannova/app/VoicePeerWire399$Frames;->previous:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/kannova/app/VoicePeerWire399$Frames;->sampled:J

    const-wide/high16 v0, 0x4018000000000000L    # 6.0

    iput-wide v0, p0, Lcom/kannova/app/VoicePeerWire399$Frames;->tokens:D

    .line 22
    return-void
.end method


# virtual methods
.method accept(IJLjava/lang/String;)Z
    .registers 12

    .line 25
    const/4 v0, 0x0

    if-ltz p1, :cond_4a

    const/16 v1, 0x3a99

    if-ge p1, v1, :cond_4a

    iget v1, p0, Lcom/kannova/app/VoicePeerWire399$Frames;->previous:I

    if-le p1, v1, :cond_4a

    invoke-static {p4}, Lcom/kannova/app/VoicePeerWire399;->validFrame(Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_12

    goto :goto_4a

    .line 26
    :cond_12
    iget-wide v1, p0, Lcom/kannova/app/VoicePeerWire399$Frames;->sampled:J

    const-wide/16 v3, 0x0

    cmp-long p4, v1, v3

    if-gez p4, :cond_1c

    iput-wide p2, p0, Lcom/kannova/app/VoicePeerWire399$Frames;->sampled:J

    .line 27
    :cond_1c
    iget-wide v1, p0, Lcom/kannova/app/VoicePeerWire399$Frames;->sampled:J

    cmp-long p4, p2, v1

    if-gez p4, :cond_23

    return v0

    .line 28
    :cond_23
    iget-wide v1, p0, Lcom/kannova/app/VoicePeerWire399$Frames;->tokens:D

    iget-wide v3, p0, Lcom/kannova/app/VoicePeerWire399$Frames;->sampled:J

    sub-long v3, p2, v3

    long-to-double v3, v3

    const-wide/high16 v5, 0x4044000000000000L    # 40.0

    div-double/2addr v3, v5

    add-double/2addr v1, v3

    const-wide/high16 v3, 0x4018000000000000L    # 6.0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    iput-wide v1, p0, Lcom/kannova/app/VoicePeerWire399$Frames;->tokens:D

    iput-wide p2, p0, Lcom/kannova/app/VoicePeerWire399$Frames;->sampled:J

    .line 29
    iget-wide p2, p0, Lcom/kannova/app/VoicePeerWire399$Frames;->tokens:D

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    cmpg-double p2, p2, v1

    if-gez p2, :cond_41

    return v0

    .line 30
    :cond_41
    iget-wide p2, p0, Lcom/kannova/app/VoicePeerWire399$Frames;->tokens:D

    sub-double/2addr p2, v1

    iput-wide p2, p0, Lcom/kannova/app/VoicePeerWire399$Frames;->tokens:D

    iput p1, p0, Lcom/kannova/app/VoicePeerWire399$Frames;->previous:I

    const/4 p1, 0x1

    return p1

    .line 25
    :cond_4a
    :goto_4a
    return v0
.end method
