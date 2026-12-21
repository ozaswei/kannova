.class final Lcom/kannova/app/VoicePolicy399$Document;
.super Ljava/lang/Object;
.source "VoicePolicy399.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/VoicePolicy399;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Document"
.end annotation


# instance fields
.field final generation:J

.field final session:Ljava/lang/Object;

.field final url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Object;JLjava/lang/String;)V
    .registers 5

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/VoicePolicy399$Document;->session:Ljava/lang/Object;

    iput-wide p2, p0, Lcom/kannova/app/VoicePolicy399$Document;->generation:J

    iput-object p4, p0, Lcom/kannova/app/VoicePolicy399$Document;->url:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method matches(Ljava/lang/Object;JLjava/lang/String;Z)Z
    .registers 8

    .line 55
    if-eqz p5, :cond_1e

    iget-object p5, p0, Lcom/kannova/app/VoicePolicy399$Document;->session:Ljava/lang/Object;

    if-ne p1, p5, :cond_1e

    iget-wide v0, p0, Lcom/kannova/app/VoicePolicy399$Document;->generation:J

    cmp-long p1, v0, p2

    if-nez p1, :cond_1e

    iget-object p1, p0, Lcom/kannova/app/VoicePolicy399$Document;->url:Ljava/lang/String;

    invoke-static {p1, p4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1e

    iget-object p1, p0, Lcom/kannova/app/VoicePolicy399$Document;->url:Ljava/lang/String;

    invoke-static {p1}, Lcom/kannova/app/VoicePolicy399;->secureOrigin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1e

    const/4 p1, 0x1

    return p1

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method
