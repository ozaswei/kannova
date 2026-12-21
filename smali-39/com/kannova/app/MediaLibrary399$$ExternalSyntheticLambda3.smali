.class public final synthetic Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MediaLibrary399;

.field public final synthetic f$1:Lcom/kannova/app/Downloads;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MediaLibrary399;Lcom/kannova/app/Downloads;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda3;->f$0:Lcom/kannova/app/MediaLibrary399;

    iput-object p2, p0, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda3;->f$1:Lcom/kannova/app/Downloads;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 13

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda3;->f$0:Lcom/kannova/app/MediaLibrary399;

    iget-object v1, p0, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda3;->f$1:Lcom/kannova/app/Downloads;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-wide v5, p4

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/MediaLibrary399;->lambda$1$com-kannova-app-MediaLibrary399(Lcom/kannova/app/Downloads;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
