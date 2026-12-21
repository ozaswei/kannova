.class public final synthetic Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MediaLibrary399;

.field public final synthetic f$1:Lcom/kannova/app/Downloads;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MediaLibrary399;Lcom/kannova/app/Downloads;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda4;->f$0:Lcom/kannova/app/MediaLibrary399;

    iput-object p2, p0, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda4;->f$1:Lcom/kannova/app/Downloads;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda4;->f$0:Lcom/kannova/app/MediaLibrary399;

    iget-object v1, p0, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda4;->f$1:Lcom/kannova/app/Downloads;

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/MediaLibrary399;->lambda$2$com-kannova-app-MediaLibrary399(Lcom/kannova/app/Downloads;Landroid/content/DialogInterface;)V

    return-void
.end method
