.class Lcom/kannova/app/ControlCenter$3;
.super Landroid/widget/ArrayAdapter;
.source "ControlCenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/ControlCenter;->selector(Ljava/lang/String;[Ljava/lang/String;ILcom/kannova/app/MainActivity$IntAction;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/ControlCenter;


# direct methods
.method constructor <init>(Lcom/kannova/app/ControlCenter;Landroid/content/Context;I[Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 294
    iput-object p1, p0, Lcom/kannova/app/ControlCenter$3;->this$0:Lcom/kannova/app/ControlCenter;

    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 7

    .line 296
    iget-object p2, p0, Lcom/kannova/app/ControlCenter$3;->this$0:Lcom/kannova/app/ControlCenter;

    invoke-virtual {p0, p1}, Lcom/kannova/app/ControlCenter$3;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iget-object p3, p0, Lcom/kannova/app/ControlCenter$3;->this$0:Lcom/kannova/app/ControlCenter;

    iget p3, p3, Lcom/kannova/app/ControlCenter;->fg:I

    const/4 v0, 0x0

    const/16 v1, 0xf

    invoke-virtual {p2, p1, v1, p3, v0}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lcom/kannova/app/ControlCenter$3;->this$0:Lcom/kannova/app/ControlCenter;

    iget p2, p2, Lcom/kannova/app/ControlCenter;->panel:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    iget-object p2, p0, Lcom/kannova/app/ControlCenter$3;->this$0:Lcom/kannova/app/ControlCenter;

    const/high16 p3, 0x41600000    # 14.0f

    invoke-virtual {p2, p3}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result p2

    iget-object v0, p0, Lcom/kannova/app/ControlCenter$3;->this$0:Lcom/kannova/app/ControlCenter;

    invoke-virtual {v0, p3}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v0

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$3;->this$0:Lcom/kannova/app/ControlCenter;

    invoke-virtual {v1, p3}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v1

    iget-object v2, p0, Lcom/kannova/app/ControlCenter$3;->this$0:Lcom/kannova/app/ControlCenter;

    invoke-virtual {v2, p3}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result p3

    invoke-virtual {p1, p2, v0, v1, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 7

    .line 295
    iget-object p2, p0, Lcom/kannova/app/ControlCenter$3;->this$0:Lcom/kannova/app/ControlCenter;

    invoke-virtual {p0, p1}, Lcom/kannova/app/ControlCenter$3;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iget-object p3, p0, Lcom/kannova/app/ControlCenter$3;->this$0:Lcom/kannova/app/ControlCenter;

    iget p3, p3, Lcom/kannova/app/ControlCenter;->fg:I

    const/4 v0, 0x0

    const/16 v1, 0xf

    invoke-virtual {p2, p1, v1, p3, v0}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lcom/kannova/app/ControlCenter$3;->this$0:Lcom/kannova/app/ControlCenter;

    const/high16 p3, 0x41000000    # 8.0f

    invoke-virtual {p2, p3}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result p2

    iget-object v0, p0, Lcom/kannova/app/ControlCenter$3;->this$0:Lcom/kannova/app/ControlCenter;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v0

    iget-object v2, p0, Lcom/kannova/app/ControlCenter$3;->this$0:Lcom/kannova/app/ControlCenter;

    invoke-virtual {v2, p3}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result p3

    iget-object v2, p0, Lcom/kannova/app/ControlCenter$3;->this$0:Lcom/kannova/app/ControlCenter;

    invoke-virtual {v2, v1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v1

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method
