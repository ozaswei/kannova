.class Lcom/kannova/app/ControlCenter$4;
.super Ljava/lang/Object;
.source "ControlCenter.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/ControlCenter;->selector(Ljava/lang/String;[Ljava/lang/String;ILcom/kannova/app/MainActivity$IntAction;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/ControlCenter;

.field final synthetic val$cb:Lcom/kannova/app/MainActivity$IntAction;

.field final synthetic val$last:[I


# direct methods
.method constructor <init>(Lcom/kannova/app/ControlCenter;[ILcom/kannova/app/MainActivity$IntAction;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 299
    iput-object p1, p0, Lcom/kannova/app/ControlCenter$4;->this$0:Lcom/kannova/app/ControlCenter;

    iput-object p2, p0, Lcom/kannova/app/ControlCenter$4;->val$last:[I

    iput-object p3, p0, Lcom/kannova/app/ControlCenter$4;->val$cb:Lcom/kannova/app/MainActivity$IntAction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 299
    iget-object p1, p0, Lcom/kannova/app/ControlCenter$4;->val$last:[I

    const/4 p2, 0x0

    aget p4, p1, p2

    if-eq p3, p4, :cond_e

    aput p3, p1, p2

    iget-object p1, p0, Lcom/kannova/app/ControlCenter$4;->val$cb:Lcom/kannova/app/MainActivity$IntAction;

    invoke-interface {p1, p3}, Lcom/kannova/app/MainActivity$IntAction;->accept(I)V

    :cond_e
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
