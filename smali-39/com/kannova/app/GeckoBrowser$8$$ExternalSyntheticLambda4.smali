.class public final synthetic Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda4;->f$0:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p2, p0, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda4;->f$1:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda4;->f$0:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda4;->f$1:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;

    invoke-static {v0, v1, p1, p2}, Lcom/kannova/app/GeckoBrowser$8;->lambda$onChoicePrompt$9(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;Landroid/content/DialogInterface;I)V

    return-void
.end method
