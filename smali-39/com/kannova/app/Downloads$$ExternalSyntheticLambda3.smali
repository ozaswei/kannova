.class public final synthetic Lcom/kannova/app/Downloads$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Downloads;

.field public final synthetic f$1:Lcom/kannova/app/Downloads$Item;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Downloads;Lcom/kannova/app/Downloads$Item;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda3;->f$0:Lcom/kannova/app/Downloads;

    iput-object p2, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda3;->f$1:Lcom/kannova/app/Downloads$Item;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda3;->f$0:Lcom/kannova/app/Downloads;

    iget-object v1, p0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda3;->f$1:Lcom/kannova/app/Downloads$Item;

    invoke-virtual {v0, v1, p1, p2}, Lcom/kannova/app/Downloads;->lambda$actions$8$com-kannova-app-Downloads(Lcom/kannova/app/Downloads$Item;Landroid/content/DialogInterface;I)V

    return-void
.end method
