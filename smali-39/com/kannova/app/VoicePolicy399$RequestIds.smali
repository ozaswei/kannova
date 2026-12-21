.class final Lcom/kannova/app/VoicePolicy399$RequestIds;
.super Ljava/lang/Object;
.source "VoicePolicy399.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/VoicePolicy399;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "RequestIds"
.end annotation


# instance fields
.field private next:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    const/16 v0, 0x4000

    iput v0, p0, Lcom/kannova/app/VoicePolicy399$RequestIds;->next:I

    .line 46
    return-void
.end method


# virtual methods
.method reserved(I)Z
    .registers 3

    .line 49
    const/16 v0, 0x4000

    if-lt p1, v0, :cond_a

    const/16 v0, 0x7fff

    if-gt p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method take()I
    .registers 3

    .line 48
    iget v0, p0, Lcom/kannova/app/VoicePolicy399$RequestIds;->next:I

    const/16 v1, 0x7fff

    if-gt v0, v1, :cond_d

    iget v0, p0, Lcom/kannova/app/VoicePolicy399$RequestIds;->next:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/kannova/app/VoicePolicy399$RequestIds;->next:I

    goto :goto_e

    :cond_d
    const/4 v0, -0x1

    :goto_e
    return v0
.end method
