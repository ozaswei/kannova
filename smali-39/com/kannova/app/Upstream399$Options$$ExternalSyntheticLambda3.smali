.class public final synthetic Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Upstream399$Options;

.field public final synthetic f$1:Ljava/lang/Runnable;

.field public final synthetic f$2:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Upstream399$Options;Ljava/lang/Runnable;Landroid/app/AlertDialog;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda3;->f$0:Lcom/kannova/app/Upstream399$Options;

    iput-object p2, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda3;->f$1:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda3;->f$2:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda3;->f$0:Lcom/kannova/app/Upstream399$Options;

    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda3;->f$1:Ljava/lang/Runnable;

    iget-object v2, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda3;->f$2:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1, v2, p1}, Lcom/kannova/app/Upstream399$Options;->lambda$5$com-kannova-app-Upstream399$Options(Ljava/lang/Runnable;Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V

    return-void
.end method
