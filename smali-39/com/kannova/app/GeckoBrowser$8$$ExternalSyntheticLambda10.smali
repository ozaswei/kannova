.class public final synthetic Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda10;->f$0:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p2, p0, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda10;->f$1:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;

    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda10;->f$0:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda10;->f$1:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;

    invoke-static {v0, v1, p1}, Lcom/kannova/app/GeckoBrowser$8;->lambda$onButtonPrompt$4(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;Landroid/content/DialogInterface;)V

    return-void
.end method
