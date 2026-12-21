.class final Lcom/kannova/app/ControlCenter$CappedScroll;
.super Landroid/widget/ScrollView;
.source "ControlCenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/ControlCenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "CappedScroll"
.end annotation


# instance fields
.field cap:I

.field final synthetic this$0:Lcom/kannova/app/ControlCenter;


# direct methods
.method constructor <init>(Lcom/kannova/app/ControlCenter;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 40
    iput-object p1, p0, Lcom/kannova/app/ControlCenter$CappedScroll;->this$0:Lcom/kannova/app/ControlCenter;

    iget-object p1, p1, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .registers 6

    .line 42
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 43
    iget v2, p0, Lcom/kannova/app/ControlCenter$CappedScroll;->cap:I

    if-lez v2, :cond_14

    if-nez v0, :cond_10

    move v1, v2

    goto :goto_14

    :cond_10
    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 44
    :cond_14
    :goto_14
    iget v0, p0, Lcom/kannova/app/ControlCenter$CappedScroll;->cap:I

    if-lez v0, :cond_1e

    const/high16 p2, -0x80000000

    invoke-static {v1, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    :cond_1e
    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->onMeasure(II)V

    return-void
.end method
