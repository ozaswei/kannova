.class final Lcom/kannova/app/SiteStorage399$Request;
.super Ljava/lang/Object;
.source "SiteStorage399.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/SiteStorage399;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Request"
.end annotation


# instance fields
.field dialog:Landroid/app/AlertDialog;

.field done:Z

.field final expire:Ljava/lang/Runnable;

.field final result:Lorg/mozilla/geckoview/GeckoResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final session:Lorg/mozilla/geckoview/GeckoSession;

.field final third:Ljava/lang/String;

.field final synthetic this$0:Lcom/kannova/app/SiteStorage399;

.field final url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/kannova/app/SiteStorage399;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 51
    iput-object p1, p0, Lcom/kannova/app/SiteStorage399$Request;->this$0:Lcom/kannova/app/SiteStorage399;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/SiteStorage399$Request;->result:Lorg/mozilla/geckoview/GeckoResult;

    .line 48
    new-instance p1, Lcom/kannova/app/SiteStorage399$Request$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lcom/kannova/app/SiteStorage399$Request$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/SiteStorage399$Request;)V

    iput-object p1, p0, Lcom/kannova/app/SiteStorage399$Request;->expire:Ljava/lang/Runnable;

    .line 51
    iput-object p2, p0, Lcom/kannova/app/SiteStorage399$Request;->session:Lorg/mozilla/geckoview/GeckoSession;

    iput-object p3, p0, Lcom/kannova/app/SiteStorage399$Request;->url:Ljava/lang/String;

    iput-object p4, p0, Lcom/kannova/app/SiteStorage399$Request;->third:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method finish(Z)V
    .registers 5

    .line 65
    iget-boolean v0, p0, Lcom/kannova/app/SiteStorage399$Request;->done:Z

    if-eqz v0, :cond_5

    return-void

    .line 66
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/SiteStorage399$Request;->done:Z

    .line 67
    iget-object v1, p0, Lcom/kannova/app/SiteStorage399$Request;->this$0:Lcom/kannova/app/SiteStorage399;

    # getter for: Lcom/kannova/app/SiteStorage399;->b:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v1}, Lcom/kannova/app/SiteStorage399;->access$1(Lcom/kannova/app/SiteStorage399;)Lcom/kannova/app/GeckoBrowser;

    move-result-object v1

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/kannova/app/SiteStorage399$Request;->expire:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 68
    iget-object v1, p0, Lcom/kannova/app/SiteStorage399$Request;->this$0:Lcom/kannova/app/SiteStorage399;

    # getter for: Lcom/kannova/app/SiteStorage399;->pending:Lcom/kannova/app/SiteStorage399$Request;
    invoke-static {v1}, Lcom/kannova/app/SiteStorage399;->access$2(Lcom/kannova/app/SiteStorage399;)Lcom/kannova/app/SiteStorage399$Request;

    move-result-object v1

    if-ne v1, p0, :cond_23

    iget-object v1, p0, Lcom/kannova/app/SiteStorage399$Request;->this$0:Lcom/kannova/app/SiteStorage399;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/kannova/app/SiteStorage399;->access$3(Lcom/kannova/app/SiteStorage399;Lcom/kannova/app/SiteStorage399$Request;)V

    .line 69
    :cond_23
    if-eqz p1, :cond_8d

    iget-object p1, p0, Lcom/kannova/app/SiteStorage399$Request;->this$0:Lcom/kannova/app/SiteStorage399;

    iget-object v1, p0, Lcom/kannova/app/SiteStorage399$Request;->session:Lorg/mozilla/geckoview/GeckoSession;

    # invokes: Lcom/kannova/app/SiteStorage399;->active(Lorg/mozilla/geckoview/GeckoSession;)Z
    invoke-static {p1, v1}, Lcom/kannova/app/SiteStorage399;->access$4(Lcom/kannova/app/SiteStorage399;Lorg/mozilla/geckoview/GeckoSession;)Z

    move-result p1

    if-eqz p1, :cond_8d

    iget-object p1, p0, Lcom/kannova/app/SiteStorage399$Request;->url:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/SiteStorage399$Request;->this$0:Lcom/kannova/app/SiteStorage399;

    # getter for: Lcom/kannova/app/SiteStorage399;->b:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v1}, Lcom/kannova/app/SiteStorage399;->access$1(Lcom/kannova/app/SiteStorage399;)Lcom/kannova/app/GeckoBrowser;

    move-result-object v1

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {p1, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8d

    .line 70
    iget-object p1, p0, Lcom/kannova/app/SiteStorage399$Request;->this$0:Lcom/kannova/app/SiteStorage399;

    # getter for: Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;
    invoke-static {p1}, Lcom/kannova/app/SiteStorage399;->access$0(Lcom/kannova/app/SiteStorage399;)Lcom/kannova/app/MainActivity;

    move-result-object p1

    iget-boolean p1, p1, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez p1, :cond_8d

    iget-object p1, p0, Lcom/kannova/app/SiteStorage399$Request;->this$0:Lcom/kannova/app/SiteStorage399;

    # getter for: Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;
    invoke-static {p1}, Lcom/kannova/app/SiteStorage399;->access$0(Lcom/kannova/app/SiteStorage399;)Lcom/kannova/app/MainActivity;

    move-result-object p1

    iget p1, p1, Lcom/kannova/app/MainActivity;->level:I

    if-ltz p1, :cond_8d

    iget-object p1, p0, Lcom/kannova/app/SiteStorage399$Request;->this$0:Lcom/kannova/app/SiteStorage399;

    # getter for: Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;
    invoke-static {p1}, Lcom/kannova/app/SiteStorage399;->access$0(Lcom/kannova/app/SiteStorage399;)Lcom/kannova/app/MainActivity;

    move-result-object p1

    iget p1, p1, Lcom/kannova/app/MainActivity;->level:I

    if-gt p1, v0, :cond_8d

    iget-object p1, p0, Lcom/kannova/app/SiteStorage399$Request;->this$0:Lcom/kannova/app/SiteStorage399;

    # getter for: Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;
    invoke-static {p1}, Lcom/kannova/app/SiteStorage399;->access$0(Lcom/kannova/app/SiteStorage399;)Lcom/kannova/app/MainActivity;

    move-result-object p1

    iget-boolean p1, p1, Lcom/kannova/app/MainActivity;->inMenu:Z

    if-nez p1, :cond_8d

    .line 71
    iget-object p1, p0, Lcom/kannova/app/SiteStorage399$Request;->dialog:Landroid/app/AlertDialog;

    if-eqz p1, :cond_8d

    iget-object p1, p0, Lcom/kannova/app/SiteStorage399$Request;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_8d

    iget-object p1, p0, Lcom/kannova/app/SiteStorage399$Request;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_8d

    .line 72
    iget-object p1, p0, Lcom/kannova/app/SiteStorage399$Request;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->hasWindowFocus()Z

    move-result p1

    if-eqz p1, :cond_8d

    .line 69
    move p1, v0

    goto :goto_8e

    :cond_8d
    const/4 p1, 0x0

    .line 73
    :goto_8e
    iget-object v1, p0, Lcom/kannova/app/SiteStorage399$Request;->dialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_9f

    iget-object v1, p0, Lcom/kannova/app/SiteStorage399$Request;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_9f

    iget-object v1, p0, Lcom/kannova/app/SiteStorage399$Request;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    .line 74
    :cond_9f
    iget-object v1, p0, Lcom/kannova/app/SiteStorage399$Request;->result:Lorg/mozilla/geckoview/GeckoResult;

    if-eqz p1, :cond_a4

    goto :goto_a5

    :cond_a4
    const/4 v0, 0x2

    :goto_a5
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 75
    return-void
.end method

.method synthetic lambda$0$com-kannova-app-SiteStorage399$Request()V
    .registers 2

    .line 48
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/kannova/app/SiteStorage399$Request;->finish(Z)V

    return-void
.end method

.method synthetic lambda$1$com-kannova-app-SiteStorage399$Request(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 56
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/kannova/app/SiteStorage399$Request;->finish(Z)V

    return-void
.end method

.method synthetic lambda$2$com-kannova-app-SiteStorage399$Request(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 57
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/kannova/app/SiteStorage399$Request;->finish(Z)V

    return-void
.end method

.method synthetic lambda$3$com-kannova-app-SiteStorage399$Request(Landroid/content/DialogInterface;)V
    .registers 2

    .line 58
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/kannova/app/SiteStorage399$Request;->finish(Z)V

    return-void
.end method

.method synthetic lambda$4$com-kannova-app-SiteStorage399$Request(Landroid/content/DialogInterface;)V
    .registers 2

    .line 59
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/kannova/app/SiteStorage399$Request;->finish(Z)V

    return-void
.end method

.method show()V
    .registers 5

    .line 53
    iget-object v0, p0, Lcom/kannova/app/SiteStorage399$Request;->url:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/SiteStoragePolicy399;->origin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 54
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/kannova/app/SiteStorage399$Request;->this$0:Lcom/kannova/app/SiteStorage399;

    # getter for: Lcom/kannova/app/SiteStorage399;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v2}, Lcom/kannova/app/SiteStorage399;->access$0(Lcom/kannova/app/SiteStorage399;)Lcom/kannova/app/MainActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Website cookie access"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 55
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/kannova/app/SiteStorage399$Request;->third:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, " on "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " is requesting access to its cookies and site data. This can be needed for an embedded sign-in or player, and can reduce privacy. Allow only if you expected this request."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 56
    new-instance v1, Lcom/kannova/app/SiteStorage399$Request$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/kannova/app/SiteStorage399$Request$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/SiteStorage399$Request;)V

    const-string v2, "Deny"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 57
    new-instance v1, Lcom/kannova/app/SiteStorage399$Request$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/kannova/app/SiteStorage399$Request$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/SiteStorage399$Request;)V

    const-string v2, "Allow"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 58
    new-instance v1, Lcom/kannova/app/SiteStorage399$Request$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/kannova/app/SiteStorage399$Request$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/SiteStorage399$Request;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 54
    iput-object v0, p0, Lcom/kannova/app/SiteStorage399$Request;->dialog:Landroid/app/AlertDialog;

    .line 59
    iget-object v0, p0, Lcom/kannova/app/SiteStorage399$Request;->dialog:Landroid/app/AlertDialog;

    new-instance v1, Lcom/kannova/app/SiteStorage399$Request$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/kannova/app/SiteStorage399$Request$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/SiteStorage399$Request;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 61
    iget-object v0, p0, Lcom/kannova/app/SiteStorage399$Request;->dialog:Landroid/app/AlertDialog;

    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V

    .line 62
    iget-object v0, p0, Lcom/kannova/app/SiteStorage399$Request;->this$0:Lcom/kannova/app/SiteStorage399;

    # getter for: Lcom/kannova/app/SiteStorage399;->b:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0}, Lcom/kannova/app/SiteStorage399;->access$1(Lcom/kannova/app/SiteStorage399;)Lcom/kannova/app/GeckoBrowser;

    move-result-object v0

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/SiteStorage399$Request;->expire:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 63
    return-void
.end method
