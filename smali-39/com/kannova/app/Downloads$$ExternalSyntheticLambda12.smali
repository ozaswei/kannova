.class public final synthetic Lcom/kannova/app/Downloads$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Downloads;

.field public final synthetic f$1:Landroid/widget/CheckBox;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Downloads;Landroid/widget/CheckBox;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda12;->f$0:Lcom/kannova/app/Downloads;

    iput-object p2, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda12;->f$1:Landroid/widget/CheckBox;

    iput-object p3, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda12;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda12;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda12;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 10

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda12;->f$0:Lcom/kannova/app/Downloads;

    iget-object v1, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda12;->f$1:Landroid/widget/CheckBox;

    iget-object v2, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda12;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda12;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda12;->f$4:Ljava/lang/String;

    move-object v5, p1

    move v6, p2

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/Downloads;->lambda$confirm$0$com-kannova-app-Downloads(Landroid/widget/CheckBox;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
