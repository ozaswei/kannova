.class public final synthetic Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda61;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Landroid/app/AlertDialog;

.field public final synthetic f$3:Lcom/kannova/app/MainActivity$TextAction;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;ZLandroid/app/AlertDialog;Lcom/kannova/app/MainActivity$TextAction;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda61;->f$0:Landroid/widget/EditText;

    iput-boolean p2, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda61;->f$1:Z

    iput-object p3, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda61;->f$2:Landroid/app/AlertDialog;

    iput-object p4, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda61;->f$3:Lcom/kannova/app/MainActivity$TextAction;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda61;->f$0:Landroid/widget/EditText;

    iget-boolean v1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda61;->f$1:Z

    iget-object v2, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda61;->f$2:Landroid/app/AlertDialog;

    iget-object v3, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda61;->f$3:Lcom/kannova/app/MainActivity$TextAction;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/kannova/app/MainActivity;->lambda$input$15(Landroid/widget/EditText;ZLandroid/app/AlertDialog;Lcom/kannova/app/MainActivity$TextAction;Landroid/view/View;)V

    return-void
.end method
