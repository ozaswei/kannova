.class final Lcom/kannova/app/Upstream399$Options;
.super Ljava/lang/Object;
.source "Upstream399.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/Upstream399;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Options"
.end annotation


# instance fields
.field final b:Lcom/kannova/app/GeckoBrowser;

.field final base:Ljava/lang/String;

.field closed:Z

.field currentUri:Ljava/lang/String;

.field dialog:Landroid/app/Dialog;

.field final index:I

.field pendingPrompt:Landroid/app/AlertDialog;

.field session:Lorg/mozilla/geckoview/GeckoSession;

.field final synthetic this$0:Lcom/kannova/app/Upstream399;


# direct methods
.method constructor <init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;ILjava/lang/String;)V
    .registers 5

    .line 494
    iput-object p1, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 492
    const-string p1, ""

    iput-object p1, p0, Lcom/kannova/app/Upstream399$Options;->currentUri:Ljava/lang/String;

    .line 494
    iput-object p2, p0, Lcom/kannova/app/Upstream399$Options;->b:Lcom/kannova/app/GeckoBrowser;

    iput p3, p0, Lcom/kannova/app/Upstream399$Options;->index:I

    iput-object p4, p0, Lcom/kannova/app/Upstream399$Options;->base:Ljava/lang/String;

    return-void
.end method

.method static synthetic lambda$2([ZLorg/mozilla/geckoview/GeckoResult;Lcom/kannova/app/Upstream399$Answer;)V
    .registers 5

    .line 525
    const/4 v0, 0x0

    aget-boolean v1, p0, v0

    if-nez v1, :cond_f

    const/4 v1, 0x1

    aput-boolean v1, p0, v0

    invoke-interface {p2}, Lcom/kannova/app/Upstream399$Answer;->get()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    :cond_f
    return-void
.end method

.method static synthetic lambda$3(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 527
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method


# virtual methods
.method close()V
    .registers 5

    .line 536
    iget-boolean v0, p0, Lcom/kannova/app/Upstream399$Options;->closed:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/Upstream399$Options;->closed:Z

    .line 537
    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->pendingPrompt:Landroid/app/AlertDialog;

    if-eqz v1, :cond_14

    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->pendingPrompt:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/kannova/app/Upstream399$Options;->pendingPrompt:Landroid/app/AlertDialog;

    .line 538
    :cond_14
    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->dialog:Landroid/app/Dialog;

    if-eqz v1, :cond_25

    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_25

    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    .line 539
    :cond_25
    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v1, :cond_44

    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_44

    :try_start_31
    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    # getter for: Lcom/kannova/app/Upstream399;->controller:Lorg/mozilla/geckoview/WebExtensionController;
    invoke-static {v1}, Lcom/kannova/app/Upstream399;->access$8(Lcom/kannova/app/Upstream399;)Lorg/mozilla/geckoview/WebExtensionController;

    move-result-object v1

    iget-object v2, p0, Lcom/kannova/app/Upstream399$Options;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/geckoview/WebExtensionController;->setTabActive(Lorg/mozilla/geckoview/GeckoSession;Z)V

    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession;->close()V
    :try_end_42
    .catch Ljava/lang/RuntimeException; {:try_start_31 .. :try_end_42} :catch_43

    goto :goto_44

    :catch_43
    move-exception v1

    .line 540
    :cond_44
    :goto_44
    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    iget-object v2, p0, Lcom/kannova/app/Upstream399$Options;->b:Lcom/kannova/app/GeckoBrowser;

    # invokes: Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z
    invoke-static {v1, v2}, Lcom/kannova/app/Upstream399;->access$2(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;)Z

    move-result v1

    if-eqz v1, :cond_79

    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v1, v1, Lcom/kannova/app/MainActivity;->activityResumed399:Z

    if-eqz v1, :cond_79

    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    # getter for: Lcom/kannova/app/Upstream399;->current:Ljava/lang/ref/WeakReference;
    invoke-static {v1}, Lcom/kannova/app/Upstream399;->access$10(Lcom/kannova/app/Upstream399;)Ljava/lang/ref/WeakReference;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, Lcom/kannova/app/Upstream399$Options;->b:Lcom/kannova/app/GeckoBrowser;

    if-ne v1, v2, :cond_79

    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->b:Lcom/kannova/app/GeckoBrowser;

    iget-boolean v1, v1, Lcom/kannova/app/GeckoBrowser;->nativeOwnsForeground399:Z

    if-nez v1, :cond_79

    .line 541
    :try_start_6a
    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    # getter for: Lcom/kannova/app/Upstream399;->controller:Lorg/mozilla/geckoview/WebExtensionController;
    invoke-static {v1}, Lcom/kannova/app/Upstream399;->access$8(Lcom/kannova/app/Upstream399;)Lorg/mozilla/geckoview/WebExtensionController;

    move-result-object v1

    iget-object v2, p0, Lcom/kannova/app/Upstream399$Options;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v2, v2, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/geckoview/WebExtensionController;->setTabActive(Lorg/mozilla/geckoview/GeckoSession;Z)V
    :try_end_77
    .catch Ljava/lang/RuntimeException; {:try_start_6a .. :try_end_77} :catch_78

    goto :goto_79

    :catch_78
    move-exception v0

    .line 542
    :cond_79
    :goto_79
    return-void
.end method

.method confirmOption(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lcom/kannova/app/Upstream399$Answer;Lcom/kannova/app/Upstream399$Answer;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            "Lcom/kannova/app/Upstream399$Answer;",
            "Lcom/kannova/app/Upstream399$Answer;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 521
    invoke-virtual {p0, p1}, Lcom/kannova/app/Upstream399$Options;->validOption(Lorg/mozilla/geckoview/GeckoSession;)Z

    move-result v0

    if-eqz v0, :cond_a1

    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options;->base:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->currentUri:Ljava/lang/String;

    # invokes: Lcom/kannova/app/Upstream399;->sameExtensionOrigin(Ljava/lang/String;Ljava/lang/String;)Z
    invoke-static {v0, v1}, Lcom/kannova/app/Upstream399;->access$5(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a1

    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options;->pendingPrompt:Landroid/app/AlertDialog;

    if-nez v0, :cond_a1

    if-eqz p2, :cond_a1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x1000

    if-le v0, v1, :cond_20

    goto/16 :goto_a1

    .line 523
    :cond_20
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 524
    const/4 v1, 0x1

    new-array v4, v1, [Z

    .line 525
    new-instance v1, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda0;

    invoke-direct {v1, v4, v0, p4}, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda0;-><init>([ZLorg/mozilla/geckoview/GeckoResult;Lcom/kannova/app/Upstream399$Answer;)V

    .line 526
    new-instance p4, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/kannova/app/Upstream399$Options;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v2, v2, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {p4, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    # getter for: Lcom/kannova/app/Upstream399;->NAMES:[Ljava/lang/String;
    invoke-static {}, Lcom/kannova/app/Upstream399;->access$6()[Ljava/lang/String;

    move-result-object v3

    iget v5, p0, Lcom/kannova/app/Upstream399$Options;->index:I

    aget-object v3, v3, v5

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, " settings"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p4, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p4

    invoke-virtual {p4, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 527
    new-instance p4, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda1;

    invoke-direct {p4, v1}, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;)V

    const-string v2, "Cancel"

    invoke-virtual {p2, v2, p4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p4, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda2;

    move-object v2, p4

    move-object v3, p0

    move-object v5, p1

    move-object v6, v1

    move-object v7, v0

    move-object v8, p3

    invoke-direct/range {v2 .. v8}, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/Upstream399$Options;[ZLorg/mozilla/geckoview/GeckoSession;Ljava/lang/Runnable;Lorg/mozilla/geckoview/GeckoResult;Lcom/kannova/app/Upstream399$Answer;)V

    const-string p1, "OK"

    invoke-virtual {p2, p1, p4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 531
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 526
    nop

    .line 532
    iput-object p1, p0, Lcom/kannova/app/Upstream399$Options;->pendingPrompt:Landroid/app/AlertDialog;

    new-instance p2, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0, v1, p1}, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/Upstream399$Options;Ljava/lang/Runnable;Landroid/app/AlertDialog;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 533
    :try_start_84
    invoke-static {p1}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V
    :try_end_87
    .catch Ljava/lang/RuntimeException; {:try_start_84 .. :try_end_87} :catch_99

    iget-object p2, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    # getter for: Lcom/kannova/app/Upstream399;->main:Landroid/os/Handler;
    invoke-static {p2}, Lcom/kannova/app/Upstream399;->access$9(Lcom/kannova/app/Upstream399;)Landroid/os/Handler;

    move-result-object p2

    new-instance p3, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda4;

    invoke-direct {p3, p0, p1}, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/Upstream399$Options;Landroid/app/AlertDialog;)V

    const-wide/32 v1, 0x1d4c0

    invoke-virtual {p2, p3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-object v0

    :catch_99
    move-exception p1

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/kannova/app/Upstream399$Options;->pendingPrompt:Landroid/app/AlertDialog;

    return-object v0

    .line 522
    :cond_a1
    :goto_a1
    invoke-interface {p4}, Lcom/kannova/app/Upstream399$Answer;->get()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$0$com-kannova-app-Upstream399$Options(Landroid/view/View;)V
    .registers 2

    .line 513
    iget-object p1, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    # invokes: Lcom/kannova/app/Upstream399;->closeOptions()V
    invoke-static {p1}, Lcom/kannova/app/Upstream399;->access$7(Lcom/kannova/app/Upstream399;)V

    return-void
.end method

.method synthetic lambda$1$com-kannova-app-Upstream399$Options(Landroid/content/DialogInterface;)V
    .registers 2

    .line 515
    iget-object p1, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    # getter for: Lcom/kannova/app/Upstream399;->options:Lcom/kannova/app/Upstream399$Options;
    invoke-static {p1}, Lcom/kannova/app/Upstream399;->access$1(Lcom/kannova/app/Upstream399;)Lcom/kannova/app/Upstream399$Options;

    move-result-object p1

    if-ne p1, p0, :cond_d

    iget-object p1, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    # invokes: Lcom/kannova/app/Upstream399;->closeOptions()V
    invoke-static {p1}, Lcom/kannova/app/Upstream399;->access$7(Lcom/kannova/app/Upstream399;)V

    :cond_d
    return-void
.end method

.method synthetic lambda$4$com-kannova-app-Upstream399$Options([ZLorg/mozilla/geckoview/GeckoSession;Ljava/lang/Runnable;Lorg/mozilla/geckoview/GeckoResult;Lcom/kannova/app/Upstream399$Answer;Landroid/content/DialogInterface;I)V
    .registers 8

    .line 528
    const/4 p6, 0x0

    aget-boolean p7, p1, p6

    if-eqz p7, :cond_6

    return-void

    .line 529
    :cond_6
    invoke-virtual {p0, p2}, Lcom/kannova/app/Upstream399$Options;->validOption(Lorg/mozilla/geckoview/GeckoSession;)Z

    move-result p2

    if-eqz p2, :cond_22

    iget-object p2, p0, Lcom/kannova/app/Upstream399$Options;->base:Ljava/lang/String;

    iget-object p7, p0, Lcom/kannova/app/Upstream399$Options;->currentUri:Ljava/lang/String;

    # invokes: Lcom/kannova/app/Upstream399;->sameExtensionOrigin(Ljava/lang/String;Ljava/lang/String;)Z
    invoke-static {p2, p7}, Lcom/kannova/app/Upstream399;->access$5(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_17

    goto :goto_22

    .line 530
    :cond_17
    const/4 p2, 0x1

    aput-boolean p2, p1, p6

    invoke-interface {p5}, Lcom/kannova/app/Upstream399$Answer;->get()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    invoke-virtual {p4, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 531
    return-void

    .line 529
    :cond_22
    :goto_22
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$5$com-kannova-app-Upstream399$Options(Ljava/lang/Runnable;Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .registers 4

    .line 532
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    iget-object p1, p0, Lcom/kannova/app/Upstream399$Options;->pendingPrompt:Landroid/app/AlertDialog;

    if-ne p1, p2, :cond_a

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/kannova/app/Upstream399$Options;->pendingPrompt:Landroid/app/AlertDialog;

    :cond_a
    return-void
.end method

.method synthetic lambda$6$com-kannova-app-Upstream399$Options(Landroid/app/AlertDialog;)V
    .registers 3

    .line 533
    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options;->pendingPrompt:Landroid/app/AlertDialog;

    if-ne v0, p1, :cond_7

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_7
    return-void
.end method

.method show(Ljava/lang/String;)V
    .registers 9

    .line 498
    :try_start_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->usePrivateMode(Z)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->build()Lorg/mozilla/geckoview/GeckoSessionSettings;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V

    iput-object v0, p0, Lcom/kannova/app/Upstream399$Options;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 499
    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/kannova/app/Upstream399$Options$1;

    invoke-direct {v1, p0}, Lcom/kannova/app/Upstream399$Options$1;-><init>(Lcom/kannova/app/Upstream399$Options;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setNavigationDelegate(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;)V

    .line 504
    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/kannova/app/Upstream399$Options$2;

    invoke-direct {v1, p0}, Lcom/kannova/app/Upstream399$Options$2;-><init>(Lcom/kannova/app/Upstream399$Options;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setPromptDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)V

    .line 508
    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options;->session:Lorg/mozilla/geckoview/GeckoSession;

    sget-object v1, Lcom/kannova/app/GeckoBrowser;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 509
    new-instance v0, Lorg/mozilla/geckoview/GeckoView;

    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoView;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 510
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->setFocusableInTouchMode(Z)V

    .line 511
    new-instance v3, Landroid/app/Dialog;

    iget-object v4, p0, Lcom/kannova/app/Upstream399$Options;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v4, v4, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v3, v4}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/kannova/app/Upstream399$Options;->dialog:Landroid/app/Dialog;

    iget-object v3, p0, Lcom/kannova/app/Upstream399$Options;->dialog:Landroid/app/Dialog;

    new-instance v4, Ljava/lang/StringBuilder;

    # getter for: Lcom/kannova/app/Upstream399;->NAMES:[Ljava/lang/String;
    invoke-static {}, Lcom/kannova/app/Upstream399;->access$6()[Ljava/lang/String;

    move-result-object v5

    iget v6, p0, Lcom/kannova/app/Upstream399$Options;->index:I

    aget-object v5, v5, v6

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " settings"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 512
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/kannova/app/Upstream399$Options;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v4, v4, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 513
    new-instance v4, Landroid/widget/Button;

    iget-object v5, p0, Lcom/kannova/app/Upstream399$Options;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v5, v5, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v4, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v5, "Close extension settings"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v5, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda5;

    invoke-direct {v5, p0}, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda5;-><init>(Lcom/kannova/app/Upstream399$Options;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 514
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x1

    invoke-direct {v4, v6, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 515
    iget-object v4, p0, Lcom/kannova/app/Upstream399$Options;->dialog:Landroid/app/Dialog;

    invoke-virtual {v4, v3}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    iget-object v3, p0, Lcom/kannova/app/Upstream399$Options;->dialog:Landroid/app/Dialog;

    new-instance v4, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda6;

    invoke-direct {v4, p0}, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/Upstream399$Options;)V

    invoke-virtual {v3, v4}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 516
    iget-object v3, p0, Lcom/kannova/app/Upstream399$Options;->dialog:Landroid/app/Dialog;

    invoke-static {v3}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V

    iget-object v3, p0, Lcom/kannova/app/Upstream399$Options;->dialog:Landroid/app/Dialog;

    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3, v6, v6}, Landroid/view/Window;->setLayout(II)V

    iget-object v3, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    # getter for: Lcom/kannova/app/Upstream399;->controller:Lorg/mozilla/geckoview/WebExtensionController;
    invoke-static {v3}, Lcom/kannova/app/Upstream399;->access$8(Lcom/kannova/app/Upstream399;)Lorg/mozilla/geckoview/WebExtensionController;

    move-result-object v3

    iget-object v4, p0, Lcom/kannova/app/Upstream399$Options;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v4, v4, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v3, v4, v2}, Lorg/mozilla/geckoview/WebExtensionController;->setTabActive(Lorg/mozilla/geckoview/GeckoSession;Z)V

    iget-object v2, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    # getter for: Lcom/kannova/app/Upstream399;->controller:Lorg/mozilla/geckoview/WebExtensionController;
    invoke-static {v2}, Lcom/kannova/app/Upstream399;->access$8(Lcom/kannova/app/Upstream399;)Lorg/mozilla/geckoview/WebExtensionController;

    move-result-object v2

    iget-object v3, p0, Lcom/kannova/app/Upstream399$Options;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2, v3, v1}, Lorg/mozilla/geckoview/WebExtensionController;->setTabActive(Lorg/mozilla/geckoview/GeckoSession;Z)V

    .line 517
    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->requestFocus()Z
    :try_end_da
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_da} :catch_db

    .line 518
    goto :goto_ec

    :catch_db
    move-exception p1

    iget-object p1, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    # invokes: Lcom/kannova/app/Upstream399;->closeOptions()V
    invoke-static {p1}, Lcom/kannova/app/Upstream399;->access$7(Lcom/kannova/app/Upstream399;)V

    iget-object p1, p0, Lcom/kannova/app/Upstream399$Options;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "Extension settings"

    const-string v1, "Unable to open safely."

    invoke-virtual {p1, v0, v1}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    .line 519
    :goto_ec
    return-void
.end method

.method validOption(Lorg/mozilla/geckoview/GeckoSession;)Z
    .registers 3

    .line 495
    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    # getter for: Lcom/kannova/app/Upstream399;->processBlocked:Z
    invoke-static {v0}, Lcom/kannova/app/Upstream399;->access$0(Lcom/kannova/app/Upstream399;)Z

    move-result v0

    if-nez v0, :cond_5e

    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    # getter for: Lcom/kannova/app/Upstream399;->options:Lcom/kannova/app/Upstream399$Options;
    invoke-static {v0}, Lcom/kannova/app/Upstream399;->access$1(Lcom/kannova/app/Upstream399;)Lcom/kannova/app/Upstream399$Options;

    move-result-object v0

    if-ne v0, p0, :cond_5e

    iget-boolean v0, p0, Lcom/kannova/app/Upstream399$Options;->closed:Z

    if-nez v0, :cond_5e

    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-ne v0, p1, :cond_5e

    iget-object p1, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options;->b:Lcom/kannova/app/GeckoBrowser;

    # invokes: Lcom/kannova/app/Upstream399;->valid(Lcom/kannova/app/GeckoBrowser;)Z
    invoke-static {p1, v0}, Lcom/kannova/app/Upstream399;->access$2(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;)Z

    move-result p1

    if-eqz p1, :cond_5e

    iget-object p1, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    # getter for: Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;
    invoke-static {p1}, Lcom/kannova/app/Upstream399;->access$3(Lcom/kannova/app/Upstream399;)[Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    iget v0, p0, Lcom/kannova/app/Upstream399$Options;->index:I

    aget-object p1, p1, v0

    iget v0, p0, Lcom/kannova/app/Upstream399$Options;->index:I

    # invokes: Lcom/kannova/app/Upstream399;->authentic(Lorg/mozilla/geckoview/WebExtension;I)Z
    invoke-static {p1, v0}, Lcom/kannova/app/Upstream399;->access$4(Lorg/mozilla/geckoview/WebExtension;I)Z

    move-result p1

    if-eqz p1, :cond_5e

    iget-object p1, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    # getter for: Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;
    invoke-static {p1}, Lcom/kannova/app/Upstream399;->access$3(Lcom/kannova/app/Upstream399;)[Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    iget v0, p0, Lcom/kannova/app/Upstream399$Options;->index:I

    aget-object p1, p1, v0

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget-boolean p1, p1, Lorg/mozilla/geckoview/WebExtension$MetaData;->enabled:Z

    if-eqz p1, :cond_5e

    iget-object p1, p0, Lcom/kannova/app/Upstream399$Options;->this$0:Lcom/kannova/app/Upstream399;

    # getter for: Lcom/kannova/app/Upstream399;->installed:[Lorg/mozilla/geckoview/WebExtension;
    invoke-static {p1}, Lcom/kannova/app/Upstream399;->access$3(Lcom/kannova/app/Upstream399;)[Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    iget v0, p0, Lcom/kannova/app/Upstream399$Options;->index:I

    aget-object p1, p1, v0

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    iget p1, p1, Lorg/mozilla/geckoview/WebExtension$MetaData;->disabledFlags:I

    if-nez p1, :cond_5e

    iget-object p1, p0, Lcom/kannova/app/Upstream399$Options;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p1, p1, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez p1, :cond_5e

    const/4 p1, 0x1

    return p1

    :cond_5e
    const/4 p1, 0x0

    return p1
.end method
