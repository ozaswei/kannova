.class final Lcom/kannova/app/VoicePolicy399$Once;
.super Ljava/lang/Object;
.source "VoicePolicy399.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/VoicePolicy399;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Once"
.end annotation


# instance fields
.field private done:Z


# direct methods
.method constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method pending()Z
    .registers 2

    .line 61
    iget-boolean v0, p0, Lcom/kannova/app/VoicePolicy399$Once;->done:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method take()Z
    .registers 2

    .line 60
    iget-boolean v0, p0, Lcom/kannova/app/VoicePolicy399$Once;->done:Z

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/VoicePolicy399$Once;->done:Z

    return v0
.end method
