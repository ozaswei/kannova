.class public final synthetic Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/kannova/app/VoiceMicProbe399$Result;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/VoiceControl399;

.field public final synthetic f$1:Lcom/kannova/app/VoicePolicy399$Document;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoicePolicy399$Document;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda11;->f$0:Lcom/kannova/app/VoiceControl399;

    iput-object p2, p0, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda11;->f$1:Lcom/kannova/app/VoicePolicy399$Document;

    return-void
.end method


# virtual methods
.method public final complete(Ljava/lang/String;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda11;->f$0:Lcom/kannova/app/VoiceControl399;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda11;->f$1:Lcom/kannova/app/VoicePolicy399$Document;

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/VoiceControl399;->lambda$8$com-kannova-app-VoiceControl399(Lcom/kannova/app/VoicePolicy399$Document;Ljava/lang/String;)V

    return-void
.end method
