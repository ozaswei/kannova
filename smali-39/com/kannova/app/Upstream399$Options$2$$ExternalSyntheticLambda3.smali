.class public final synthetic Lcom/kannova/app/Upstream399$Options$2$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/kannova/app/Upstream399$Answer;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Upstream399$Options$2$$ExternalSyntheticLambda3;->f$0:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;

    return-void
.end method


# virtual methods
.method public final get()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options$2$$ExternalSyntheticLambda3;->f$0:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;

    invoke-static {v0}, Lcom/kannova/app/Upstream399$Options$2;->lambda$1(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v0

    return-object v0
.end method
