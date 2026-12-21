.class final Lcom/kannova/app/VoiceProbeMeter399;
.super Ljava/lang/Object;
.source "VoiceProbeMeter399.java"


# static fields
.field static final MIN_FRAMES:I = 0x640

.field static final SIGNAL_PEAK:I = 0x40


# instance fields
.field private frames:J

.field private peak:I


# direct methods
.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method add([SI)V
    .registers 7

    .line 9
    if-eqz p1, :cond_22

    if-ltz p2, :cond_22

    array-length v0, p1

    if-gt p2, v0, :cond_22

    .line 10
    iget-wide v0, p0, Lcom/kannova/app/VoiceProbeMeter399;->frames:J

    int-to-long v2, p2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/kannova/app/VoiceProbeMeter399;->frames:J

    .line 11
    const/4 v0, 0x0

    :goto_e
    if-lt v0, p2, :cond_11

    .line 12
    return-void

    .line 11
    :cond_11
    iget v1, p0, Lcom/kannova/app/VoiceProbeMeter399;->peak:I

    aget-short v2, p1, v0

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lcom/kannova/app/VoiceProbeMeter399;->peak:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 9
    :cond_22
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid PCM sample count"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method delivered()Z
    .registers 5

    .line 13
    iget-wide v0, p0, Lcom/kannova/app/VoiceProbeMeter399;->frames:J

    const-wide/16 v2, 0x640

    cmp-long v0, v0, v2

    if-ltz v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method report()Ljava/lang/String;
    .registers 4

    .line 16
    invoke-virtual {p0}, Lcom/kannova/app/VoiceProbeMeter399;->delivered()Z

    move-result v0

    if-nez v0, :cond_1e

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Microphone delivered too few samples ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/kannova/app/VoiceProbeMeter399;->frames:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " frames). Check the microphone connection, permission and mute."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 17
    :cond_1e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Microphone delivered "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/kannova/app/VoiceProbeMeter399;->frames:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " frames. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/kannova/app/VoiceProbeMeter399;->signal()Z

    move-result v1

    if-eqz v1, :cond_3a

    const-string v1, "Input signal detected."

    goto :goto_3c

    :cond_3a
    const-string v1, "No significant signal detected; the microphone may be muted or the room silent."

    :goto_3c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 18
    const-string v1, "\n\nThis is a local hardware check, not proof of Discord or phone-microphone compatibility. No recording was saved or sent."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 17
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method signal()Z
    .registers 3

    .line 14
    iget v0, p0, Lcom/kannova/app/VoiceProbeMeter399;->peak:I

    const/16 v1, 0x40

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method
