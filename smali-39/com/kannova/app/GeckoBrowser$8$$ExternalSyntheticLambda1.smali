.class public final synthetic Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;

.field public final synthetic f$2:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;Landroid/widget/EditText;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p2, p0, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda1;->f$1:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;

    iput-object p3, p0, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda1;->f$2:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda1;->f$1:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;

    iget-object v2, p0, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda1;->f$2:Landroid/widget/EditText;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/kannova/app/GeckoBrowser$8;->lambda$onTextPrompt$6(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method
