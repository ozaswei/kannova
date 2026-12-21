.class public final synthetic Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;

.field public final synthetic f$1:Lcom/kannova/app/Upstream399$Lease;

.field public final synthetic f$2:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;Lcom/kannova/app/Upstream399$Lease;Landroid/app/AlertDialog;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda8;->f$0:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda8;->f$1:Lcom/kannova/app/Upstream399$Lease;

    iput-object p3, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda8;->f$2:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda8;->f$0:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda8;->f$1:Lcom/kannova/app/Upstream399$Lease;

    iget-object v2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda8;->f$2:Landroid/app/AlertDialog;

    invoke-static {v0, v1, v2, p1}, Lcom/kannova/app/Upstream399;->lambda$35(Ljava/lang/Runnable;Lcom/kannova/app/Upstream399$Lease;Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V

    return-void
.end method
