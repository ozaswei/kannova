.class Lcom/kannova/app/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/MainActivity;->installEdgeDrag()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field dragging:Z

.field startX:F

.field startY:F

.field final synthetic this$0:Lcom/kannova/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/kannova/app/MainActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 816
    iput-object p1, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 13

    .line 817
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_20

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/kannova/app/MainActivity$1;->startX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/kannova/app/MainActivity$1;->startY:F

    iput-boolean v2, p0, Lcom/kannova/app/MainActivity$1;->dragging:Z

    iget-object p1, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setAlpha(F)V

    return v3

    :cond_20
    const/4 v4, 0x3

    const/4 v5, 0x2

    if-ne v0, v5, :cond_f6

    .line 818
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v0, p0, Lcom/kannova/app/MainActivity$1;->startX:F

    sub-float/2addr p1, v0

    float-to-double v6, p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v0, p0, Lcom/kannova/app/MainActivity$1;->startY:F

    sub-float/2addr p1, v0

    float-to-double v8, p1

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    iget-object p1, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    const/high16 v0, 0x41000000    # 8.0f

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result p1

    int-to-double v8, p1

    cmpl-double p1, v6, v8

    if-lez p1, :cond_47

    iput-boolean v3, p0, Lcom/kannova/app/MainActivity$1;->dragging:Z

    :cond_47
    iget-boolean p1, p0, Lcom/kannova/app/MainActivity$1;->dragging:Z

    if-eqz p1, :cond_f5

    new-array p1, v5, [I

    iget-object v0, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->getLocationOnScreen([I)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    aget v5, p1, v2

    int-to-float v5, v5

    sub-float/2addr v0, v5

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    aget p1, p1, v3

    int-to-float p1, p1

    sub-float/2addr p2, p1

    iget-object p1, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result p1

    int-to-float p1, p1

    iget-object v5, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    iget-object v5, v5, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v5

    int-to-float v5, v5

    sub-float v6, p1, v0

    invoke-static {v0, v6}, Ljava/lang/Math;->min(FF)F

    move-result v7

    sub-float v8, v5, p2

    invoke-static {p2, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v7

    iget-object v8, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    cmpl-float v9, v7, v0

    if-nez v9, :cond_8e

    move v2, v3

    goto :goto_9a

    :cond_8e
    cmpl-float v6, v7, v6

    if-nez v6, :cond_93

    goto :goto_9a

    :cond_93
    cmpl-float v2, v7, p2

    if-nez v2, :cond_99

    const/4 v2, 0x4

    goto :goto_9a

    :cond_99
    move v2, v4

    :goto_9a
    iput v2, v8, Lcom/kannova/app/MainActivity;->edgePosition:I

    iget-object v2, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    iget v4, v2, Lcom/kannova/app/MainActivity;->edgePosition:I

    if-eqz v4, :cond_c3

    iget-object v4, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    iget v4, v4, Lcom/kannova/app/MainActivity;->edgePosition:I

    if-ne v4, v3, :cond_a9

    goto :goto_c3

    :cond_a9
    iget-object p2, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {p2, v4}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result p2

    int-to-float p2, p2

    sub-float/2addr v0, p2

    iget-object p2, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    const/high16 v4, 0x42000000    # 32.0f

    invoke-virtual {p2, v4}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result p2

    int-to-float p2, p2

    sub-float/2addr p1, p2

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    div-float/2addr v0, p1

    goto :goto_dd

    :cond_c3
    :goto_c3
    iget-object p1, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    const/high16 v0, 0x41d00000    # 26.0f

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr p2, p1

    iget-object p1, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    const/high16 v0, 0x42500000    # 52.0f

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr v5, p1

    invoke-static {v1, v5}, Ljava/lang/Math;->max(FF)F

    move-result p1

    div-float v0, p2, p1

    :goto_dd
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, v2, Lcom/kannova/app/MainActivity;->edgeFraction:F

    iget-object p1, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    invoke-virtual {p2}, Lcom/kannova/app/MainActivity;->edgeParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_f5
    return v3

    :cond_f6
    if-ne v0, v3, :cond_11f

    .line 819
    iget-boolean p2, p0, Lcom/kannova/app/MainActivity$1;->dragging:Z

    if-eqz p2, :cond_11b

    iget-object p1, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    const-string p2, "edgePosition"

    iget v0, p1, Lcom/kannova/app/MainActivity;->edgePosition:I

    invoke-virtual {p1, p2, v0}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    iget p2, p1, Lcom/kannova/app/MainActivity;->edgeFraction:F

    const/high16 v0, 0x447a0000    # 1000.0f

    mul-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    const-string v0, "edgeFraction"

    invoke-virtual {p1, v0, p2}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/kannova/app/MainActivity$1;->this$0:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->revealEdge()V

    goto :goto_11e

    :cond_11b
    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    :goto_11e
    return v3

    :cond_11f
    if-ne v0, v4, :cond_122

    return v3

    :cond_122
    return v2
.end method
