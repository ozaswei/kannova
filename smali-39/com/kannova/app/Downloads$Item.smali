.class Lcom/kannova/app/Downloads$Item;
.super Ljava/lang/Object;
.source "Downloads.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/Downloads;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Item"
.end annotation


# instance fields
.field bytes:J

.field id:J

.field mime:Ljava/lang/String;

.field reason:I

.field status:I

.field title:Ljava/lang/String;

.field total:J


# direct methods
.method constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method label()Ljava/lang/String;
    .registers 9

    .line 19
    iget v0, p0, Lcom/kannova/app/Downloads$Item;->status:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_9

    const-string v0, "Ready"

    goto :goto_31

    :cond_9
    const/16 v1, 0x10

    if-ne v0, v1, :cond_23

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/kannova/app/Downloads$Item;->reason:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_31

    :cond_23
    const/4 v1, 0x2

    if-ne v0, v1, :cond_29

    const-string v0, "Downloading"

    goto :goto_31

    :cond_29
    const/4 v1, 0x4

    if-ne v0, v1, :cond_2f

    const-string v0, "Waiting / retrying"

    goto :goto_31

    :cond_2f
    const-string v0, "Queued"

    .line 20
    :goto_31
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/kannova/app/Downloads$Item;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/kannova/app/Downloads$Item;->total:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    const-string v2, " \u00b7 "

    if-lez v0, :cond_8a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/kannova/app/Downloads$Item;->bytes:J

    long-to-double v2, v2

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    mul-double/2addr v2, v4

    iget-wide v4, p0, Lcom/kannova/app/Downloads$Item;->total:J

    long-to-double v4, v4

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    const-wide/16 v4, 0x64

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "% \u00b7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/kannova/app/Downloads$Item;->bytes:J

    invoke-static {v2, v3}, Lcom/kannova/app/Downloads;->size(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " / "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/kannova/app/Downloads$Item;->total:J

    :goto_7e
    invoke-static {v2, v3}, Lcom/kannova/app/Downloads;->size(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9a

    :cond_8a
    iget-wide v6, p0, Lcom/kannova/app/Downloads$Item;->bytes:J

    cmp-long v0, v6, v4

    if-lez v0, :cond_98

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/kannova/app/Downloads$Item;->bytes:J

    goto :goto_7e

    :cond_98
    const-string v0, ""

    :goto_9a
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
