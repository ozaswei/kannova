.class public final synthetic Lcom/kannova/app/Downloads$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Downloads;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Downloads;Ljava/lang/Runnable;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda9;->f$0:Lcom/kannova/app/Downloads;

    iput-object p2, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda9;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda9;->f$0:Lcom/kannova/app/Downloads;

    iget-object v1, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda9;->f$1:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/Downloads;->lambda$show$5$com-kannova-app-Downloads(Ljava/lang/Runnable;Landroid/content/DialogInterface;)V

    return-void
.end method
