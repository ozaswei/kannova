.class final Lcom/kannova/app/VoicePolicy399$RouteLease;
.super Ljava/lang/Object;
.source "VoicePolicy399.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/VoicePolicy399;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "RouteLease"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/VoicePolicy399$RouteLease$Status;
    }
.end annotation


# instance fields
.field final acceptedAt:J

.field final document:Lcom/kannova/app/VoicePolicy399$Document;

.field final endpoint:I

.field private sawCapture:Z

.field private status:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;


# direct methods
.method constructor <init>(ILcom/kannova/app/VoicePolicy399$Document;JZ)V
    .registers 7

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    sget-object v0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->WAIT_CONFIRM:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    iput-object v0, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->status:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    .line 70
    iput p1, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->endpoint:I

    iput-object p2, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->document:Lcom/kannova/app/VoicePolicy399$Document;

    iput-wide p3, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->acceptedAt:J

    iput-boolean p5, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->sawCapture:Z

    .line 71
    return-void
.end method


# virtual methods
.method check(JZZI)Z
    .registers 10

    .line 74
    iget-object v0, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->status:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    sget-object v1, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->CLOSED:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    if-eq v0, v1, :cond_65

    iget-object v0, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->status:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    sget-object v1, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->CLEAR_PENDING:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    if-ne v0, v1, :cond_d

    goto :goto_65

    .line 75
    :cond_d
    if-eqz p3, :cond_60

    iget-wide v0, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->acceptedAt:J

    cmp-long p3, p1, v0

    if-ltz p3, :cond_60

    if-nez p4, :cond_1b

    iget-boolean p3, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->sawCapture:Z

    if-nez p3, :cond_60

    :cond_1b
    if-nez p4, :cond_29

    iget-wide v0, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->acceptedAt:J

    sub-long v0, p1, v0

    const-wide/32 v2, 0xea60

    cmp-long p3, v0, v2

    if-ltz p3, :cond_29

    goto :goto_60

    .line 76
    :cond_29
    const/4 p3, 0x1

    if-eqz p4, :cond_2e

    iput-boolean p3, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->sawCapture:Z

    .line 77
    :cond_2e
    iget-object v0, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->status:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    sget-object v1, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->WAIT_CONFIRM:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    if-ne v0, v1, :cond_50

    .line 78
    iget-wide v0, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->acceptedAt:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x7530

    cmp-long p1, p1, v0

    if-ltz p1, :cond_42

    invoke-virtual {p0}, Lcom/kannova/app/VoicePolicy399$RouteLease;->clearNeeded()Z

    move-result p1

    return p1

    .line 79
    :cond_42
    iget p1, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->endpoint:I

    if-ne p5, p1, :cond_5f

    if-eqz p4, :cond_4b

    sget-object p1, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->ACTIVE:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    goto :goto_4d

    :cond_4b
    sget-object p1, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->PREPARED:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    :goto_4d
    iput-object p1, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->status:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    .line 80
    goto :goto_5f

    :cond_50
    iget p1, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->endpoint:I

    if-eq p5, p1, :cond_59

    invoke-virtual {p0}, Lcom/kannova/app/VoicePolicy399$RouteLease;->clearNeeded()Z

    move-result p1

    return p1

    .line 81
    :cond_59
    if-eqz p4, :cond_5f

    sget-object p1, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->ACTIVE:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    iput-object p1, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->status:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    .line 82
    :cond_5f
    :goto_5f
    return p3

    .line 75
    :cond_60
    :goto_60
    invoke-virtual {p0}, Lcom/kannova/app/VoicePolicy399$RouteLease;->clearNeeded()Z

    move-result p1

    return p1

    .line 74
    :cond_65
    :goto_65
    const/4 p1, 0x0

    return p1
.end method

.method clearNeeded()Z
    .registers 3

    .line 84
    iget-object v0, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->status:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    sget-object v1, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->CLOSED:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    if-eq v0, v1, :cond_a

    sget-object v0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->CLEAR_PENDING:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    iput-object v0, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->status:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method cleared()V
    .registers 2

    .line 85
    sget-object v0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->CLOSED:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    iput-object v0, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->status:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    return-void
.end method

.method status()Lcom/kannova/app/VoicePolicy399$RouteLease$Status;
    .registers 2

    .line 72
    iget-object v0, p0, Lcom/kannova/app/VoicePolicy399$RouteLease;->status:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    return-object v0
.end method
