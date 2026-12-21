.class public final synthetic Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;

.field public final synthetic f$1:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;Landroid/app/AlertDialog;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda9;->f$0:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda9;->f$1:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda9;->f$0:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda9;->f$1:Landroid/app/AlertDialog;

    invoke-static {v0, v1}, Lcom/kannova/app/Upstream399;->lambda$36(Ljava/lang/Runnable;Landroid/app/AlertDialog;)V

    return-void
.end method
