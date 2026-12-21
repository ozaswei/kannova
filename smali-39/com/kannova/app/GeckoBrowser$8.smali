.class Lcom/kannova/app/GeckoBrowser$8;
.super Ljava/lang/Object;
.source "GeckoBrowser.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/GeckoBrowser;-><init>(Lcom/kannova/app/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/GeckoBrowser;


# direct methods
.method constructor <init>(Lcom/kannova/app/GeckoBrowser;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser$8;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onAlertPrompt$0(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 118
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$onAlertPrompt$1(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;Landroid/content/DialogInterface;)V
    .registers 3

    .line 118
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$onButtonPrompt$2(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;Landroid/content/DialogInterface;I)V
    .registers 4

    const/4 p2, 0x2

    .line 122
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;->confirm(I)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$onButtonPrompt$3(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;Landroid/content/DialogInterface;I)V
    .registers 4

    const/4 p2, 0x0

    .line 122
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;->confirm(I)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$onButtonPrompt$4(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;Landroid/content/DialogInterface;)V
    .registers 3

    .line 122
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$onChoicePrompt$10([ZLandroid/content/DialogInterface;IZ)V
    .registers 4

    .line 133
    aput-boolean p3, p0, p2

    return-void
.end method

.method static synthetic lambda$onChoicePrompt$11([ZLjava/util/ArrayList;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;Landroid/content/DialogInterface;I)V
    .registers 8

    .line 133
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    const/4 p5, 0x0

    move v0, p5

    :goto_7
    array-length v1, p0

    if-ge v0, v1, :cond_1a

    aget-boolean v1, p0, v0

    if-eqz v1, :cond_17

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    invoke-virtual {p4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_17
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_1a
    new-array p0, p5, [Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    invoke-virtual {p4, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    invoke-virtual {p3, p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->confirm([Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-virtual {p2, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$onChoicePrompt$12(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;Ljava/util/ArrayList;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 134
    invoke-virtual {p2, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->confirm(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    invoke-interface {p3}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method static synthetic lambda$onChoicePrompt$8(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;Landroid/content/DialogInterface;)V
    .registers 3

    .line 132
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$onChoicePrompt$9(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 132
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$onTextPrompt$5(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 126
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$onTextPrompt$6(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 126
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;->confirm(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$onTextPrompt$7(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;Landroid/content/DialogInterface;)V
    .registers 3

    .line 126
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method flatten([Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;Ljava/util/ArrayList;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_3

    goto :goto_26

    .line 128
    :cond_3
    array-length v0, p1

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_26

    aget-object v2, p1, v1

    iget-object v3, v2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;->items:[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    if-eqz v3, :cond_18

    iget-object v3, v2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;->items:[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    array-length v3, v3

    if-lez v3, :cond_18

    iget-object v2, v2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;->items:[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    invoke-virtual {p0, v2, p2}, Lcom/kannova/app/GeckoBrowser$8;->flatten([Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;Ljava/util/ArrayList;)V

    goto :goto_23

    :cond_18
    iget-boolean v3, v2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;->separator:Z

    if-nez v3, :cond_23

    iget-boolean v3, v2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;->disabled:Z

    if-nez v3, :cond_23

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_23
    :goto_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_26
    :goto_26
    return-void
.end method

.method public onAlertPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 6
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

    .line 118
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$8;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;->message:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/kannova/app/NavGuard39a;->suppressPrompt(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :show_website_dialog

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    :show_website_dialog
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser$8;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser$8;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v1}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda11;

    invoke-direct {v1, p1, p2}, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda11;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;)V

    const-string v2, "OK"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda12;

    invoke-direct {v1, p1, p2}, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda12;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    invoke-static {p2}, Lcom/kannova/app/LegacyDialogs;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    return-object p1
.end method

.method public onButtonPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 6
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

    .line 121
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$8;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;->message:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/kannova/app/NavGuard39a;->suppressPrompt(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :show_website_dialog

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    :show_website_dialog
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser$8;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser$8;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v1}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda8;

    invoke-direct {v1, p1, p2}, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda8;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;)V

    .line 122
    const-string v2, "Cancel"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda9;

    invoke-direct {v1, p1, p2}, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda9;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;)V

    const-string v2, "OK"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda10;

    invoke-direct {v1, p1, p2}, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda10;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    invoke-static {p2}, Lcom/kannova/app/LegacyDialogs;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    return-object p1
.end method

.method public onChoicePrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 130
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->choices:[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    invoke-virtual {p0, v1, v0}, Lcom/kannova/app/GeckoBrowser$8;->flatten([Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;Ljava/util/ArrayList;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 131
    :cond_1e
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Z

    const/4 v3, -0x1

    const/4 v4, 0x0

    :goto_2c
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_4c

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    iget-object v5, v5, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;->label:Ljava/lang/String;

    aput-object v5, v1, v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    iget-boolean v5, v5, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;->selected:Z

    aput-boolean v5, v2, v4

    if-eqz v5, :cond_49

    move v3, v4

    :cond_49
    add-int/lit8 v4, v4, 0x1

    goto :goto_2c

    .line 132
    :cond_4c
    new-instance v4, Landroid/app/AlertDialog$Builder;

    iget-object v5, p0, Lcom/kannova/app/GeckoBrowser$8;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v5, v5, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v5, "Select option"

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    new-instance v5, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda3;

    invoke-direct {v5, p1, p2}, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;)V

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    new-instance v5, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda4;

    invoke-direct {v5, p1, p2}, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;)V

    const-string v6, "Cancel"

    invoke-virtual {v4, v6, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 133
    iget v5, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->type:I

    const/4 v6, 0x3

    if-ne v5, v6, :cond_88

    new-instance v3, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda5;

    invoke-direct {v3, v2}, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda5;-><init>([Z)V

    invoke-virtual {v4, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda6;

    invoke-direct {v3, v2, v0, p1, p2}, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda6;-><init>([ZLjava/util/ArrayList;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;)V

    const-string p2, "Apply"

    invoke-virtual {v1, p2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_90

    .line 134
    :cond_88
    new-instance v2, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda7;

    invoke-direct {v2, p1, p2, v0}, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;Ljava/util/ArrayList;)V

    invoke-virtual {v4, v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :goto_90
    invoke-static {v4}, Lcom/kannova/app/LegacyDialogs;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    return-object p1
.end method

.method public onFilePrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 138
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$8;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p1, p1, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz p1, :cond_11

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 139
    :cond_11
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$8;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-object p2, p1, Lcom/kannova/app/GeckoBrowser;->filePrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$8;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-object p1, v0, Lcom/kannova/app/GeckoBrowser;->fileResult:Lorg/mozilla/geckoview/GeckoResult;

    .line 140
    :try_start_1e
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->mimeTypes:[Ljava/lang/String;

    if-eqz v1, :cond_41

    iget-object v1, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->mimeTypes:[Ljava/lang/String;

    array-length v1, v1

    if-lez v1, :cond_41

    const-string v1, "android.intent.extra.MIME_TYPES"

    iget-object v2, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->mimeTypes:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    :cond_41
    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    iget p2, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->type:I

    const/4 v2, 0x2

    if-ne p2, v2, :cond_4a

    const/4 p2, 0x1

    goto :goto_4b

    :cond_4a
    const/4 p2, 0x0

    :goto_4b
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-object p2, p0, Lcom/kannova/app/GeckoBrowser$8;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p2, p2, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    const/16 v1, 0x33

    invoke-virtual {p2, v0, v1}, Lcom/kannova/app/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_57} :catch_58

    return-object p1

    :catch_58
    iget-object p2, p0, Lcom/kannova/app/GeckoBrowser$8;->this$0:Lcom/kannova/app/GeckoBrowser;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lcom/kannova/app/GeckoBrowser;->filePicked(Landroid/content/Intent;)V

    return-object p1
.end method

.method public onTextPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 125
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser$8;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iget-object v1, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;->defaultValue:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 126
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/kannova/app/GeckoBrowser$8;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v2, v2, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/kannova/app/GeckoBrowser$8;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v2, v2, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v2}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v2, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;->message:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, p2}, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;)V

    const-string v3, "Cancel"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1, p2, v0}, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;Landroid/widget/EditText;)V

    const-string v0, "OK"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1, p2}, Lcom/kannova/app/GeckoBrowser$8$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    invoke-static {p2}, Lcom/kannova/app/LegacyDialogs;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    return-object p1
.end method
