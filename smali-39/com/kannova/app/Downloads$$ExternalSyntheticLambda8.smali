.class public final synthetic Lcom/kannova/app/Downloads$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Downloads;

.field public final synthetic f$1:Ljava/util/ArrayList;

.field public final synthetic f$2:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Downloads;Ljava/util/ArrayList;Landroid/app/AlertDialog;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda8;->f$0:Lcom/kannova/app/Downloads;

    iput-object p2, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda8;->f$1:Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda8;->f$2:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 14

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda8;->f$0:Lcom/kannova/app/Downloads;

    iget-object v1, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda8;->f$1:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda8;->f$2:Landroid/app/AlertDialog;

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-wide v6, p4

    invoke-virtual/range {v0 .. v7}, Lcom/kannova/app/Downloads;->lambda$show$4$com-kannova-app-Downloads(Ljava/util/ArrayList;Landroid/app/AlertDialog;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
