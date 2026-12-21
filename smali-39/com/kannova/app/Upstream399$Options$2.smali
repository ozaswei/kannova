.class Lcom/kannova/app/Upstream399$Options$2;
.super Ljava/lang/Object;
.source "Upstream399.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/Upstream399$Options;->show(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kannova/app/Upstream399$Options;


# direct methods
.method constructor <init>(Lcom/kannova/app/Upstream399$Options;)V
    .registers 2

    .line 504
    iput-object p1, p0, Lcom/kannova/app/Upstream399$Options$2;->this$1:Lcom/kannova/app/Upstream399$Options;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$0(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .registers 1

    .line 505
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$1(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .registers 1

    .line 505
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$2(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .registers 2

    .line 506
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;->confirm(I)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$3(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .registers 1

    .line 506
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public onAlertPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 505
    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options$2;->this$1:Lcom/kannova/app/Upstream399$Options;

    iget-object v1, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;->message:Ljava/lang/String;

    new-instance v2, Lcom/kannova/app/Upstream399$Options$2$$ExternalSyntheticLambda2;

    invoke-direct {v2, p2}, Lcom/kannova/app/Upstream399$Options$2$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;)V

    new-instance v3, Lcom/kannova/app/Upstream399$Options$2$$ExternalSyntheticLambda3;

    invoke-direct {v3, p2}, Lcom/kannova/app/Upstream399$Options$2$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;)V

    invoke-virtual {v0, p1, v1, v2, v3}, Lcom/kannova/app/Upstream399$Options;->confirmOption(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lcom/kannova/app/Upstream399$Answer;Lcom/kannova/app/Upstream399$Answer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public onButtonPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 506
    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options$2;->this$1:Lcom/kannova/app/Upstream399$Options;

    iget-object v1, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;->message:Ljava/lang/String;

    new-instance v2, Lcom/kannova/app/Upstream399$Options$2$$ExternalSyntheticLambda0;

    invoke-direct {v2, p2}, Lcom/kannova/app/Upstream399$Options$2$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;)V

    new-instance v3, Lcom/kannova/app/Upstream399$Options$2$$ExternalSyntheticLambda1;

    invoke-direct {v3, p2}, Lcom/kannova/app/Upstream399$Options$2$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;)V

    invoke-virtual {v0, p1, v1, v2, v3}, Lcom/kannova/app/Upstream399$Options;->confirmOption(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lcom/kannova/app/Upstream399$Answer;Lcom/kannova/app/Upstream399$Answer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
