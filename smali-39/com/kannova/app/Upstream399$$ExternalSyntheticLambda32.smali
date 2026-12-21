.class public final synthetic Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Upstream399;

.field public final synthetic f$1:Lcom/kannova/app/GeckoBrowser;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda32;->f$0:Lcom/kannova/app/Upstream399;

    iput-object p2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda32;->f$1:Lcom/kannova/app/GeckoBrowser;

    iput p3, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda32;->f$2:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda32;->f$0:Lcom/kannova/app/Upstream399;

    iget-object v1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda32;->f$1:Lcom/kannova/app/GeckoBrowser;

    iget v2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda32;->f$2:I

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/kannova/app/Upstream399;->lambda$14$com-kannova-app-Upstream399(Lcom/kannova/app/GeckoBrowser;ILandroid/content/DialogInterface;I)V

    return-void
.end method
