.class final Lcom/kannova/app/VoicePolicy399$Generation;
.super Ljava/lang/Object;
.source "VoicePolicy399.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/VoicePolicy399;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Generation"
.end annotation


# instance fields
.field private value:J


# direct methods
.method constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method advance()J
    .registers 5

    .line 44
    iget-wide v0, p0, Lcom/kannova/app/VoicePolicy399$Generation;->value:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/kannova/app/VoicePolicy399$Generation;->value:J

    return-wide v0
.end method

.method current()J
    .registers 3

    .line 43
    iget-wide v0, p0, Lcom/kannova/app/VoicePolicy399$Generation;->value:J

    return-wide v0
.end method
