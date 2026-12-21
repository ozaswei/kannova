.class final Lcom/kannova/app/AirPad;
.super Landroid/view/View;
.source "AirPad.java"

# interfaces
.implements Lcom/kannova/app/AirGesture$Sink;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/AirPad$Listener;
    }
.end annotation


# instance fields
.field private final frame:Ljava/lang/Runnable;

.field private final gesture:Lcom/kannova/app/AirGesture;

.field private final hold:Ljava/lang/Runnable;

.field private final listener:Lcom/kannova/app/AirPad$Listener;

.field private final pen:Landroid/graphics/Paint;

.field private pendingH:F

.field private pendingV:F

.field private pendingX:F

.field private pendingY:F

.field private final scale:F

.field private scheduled:Z


# direct methods
.method public static synthetic $r8$lambda$E4qDvTsj3pQc4D-pcsLT1BdWwrM(Lcom/kannova/app/AirPad;)V
    .registers 1

    invoke-direct {p0}, Lcom/kannova/app/AirPad;->hold()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/kannova/app/AirPad$Listener;)V
    .registers 5

    .line 30
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 24
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    .line 25
    new-instance v0, Lcom/kannova/app/AirPad$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirPad$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/AirPad;)V

    iput-object v0, p0, Lcom/kannova/app/AirPad;->frame:Ljava/lang/Runnable;

    .line 26
    new-instance v0, Lcom/kannova/app/AirPad$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirPad$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/AirPad;)V

    iput-object v0, p0, Lcom/kannova/app/AirPad;->hold:Ljava/lang/Runnable;

    .line 31
    iput-object p2, p0, Lcom/kannova/app/AirPad;->listener:Lcom/kannova/app/AirPad$Listener;

    .line 32
    invoke-virtual {p0}, Lcom/kannova/app/AirPad;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    iput p2, p0, Lcom/kannova/app/AirPad;->scale:F

    .line 33
    new-instance p2, Lcom/kannova/app/AirGesture;

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    int-to-float p1, p1

    invoke-direct {p2, p0, p1}, Lcom/kannova/app/AirGesture;-><init>(Lcom/kannova/app/AirGesture$Sink;F)V

    iput-object p2, p0, Lcom/kannova/app/AirPad;->gesture:Lcom/kannova/app/AirGesture;

    .line 34
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 35
    const p2, -0xdee7ca

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget p2, p0, Lcom/kannova/app/AirPad;->scale:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const v0, -0xaebf94

    invoke-virtual {p1, p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 36
    const/high16 p2, 0x41900000    # 18.0f

    iget v0, p0, Lcom/kannova/app/AirPad;->scale:F

    mul-float/2addr v0, p2

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p0, p1}, Lcom/kannova/app/AirPad;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 37
    invoke-virtual {p0, v1}, Lcom/kannova/app/AirPad;->setClickable(Z)V

    invoke-virtual {p0, v1}, Lcom/kannova/app/AirPad;->setFocusable(Z)V

    invoke-virtual {p0, v1}, Lcom/kannova/app/AirPad;->setLongClickable(Z)V

    .line 38
    invoke-direct {p0}, Lcom/kannova/app/AirPad;->bluetooth()Z

    move-result p1

    if-eqz p1, :cond_6f

    const-string p1, "Touchpad. Tap to click, hold to drag, two-finger scroll or right click."

    goto :goto_71

    .line 39
    :cond_6f
    const-string p1, "Touchpad. Tap to click; hold to drag; two fingers to scroll, tap for right click, pinch to zoom. Three fingers swipe sideways for history, up for Main Control, down to dismiss; tap to play or pause. Four fingers tap for fullscreen, swipe up for tabs and history."

    .line 38
    :goto_71
    invoke-virtual {p0, p1}, Lcom/kannova/app/AirPad;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 40
    iget-object p1, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 41
    return-void
.end method

.method private bluetooth()Z
    .registers 2

    .line 42
    iget-object v0, p0, Lcom/kannova/app/AirPad;->listener:Lcom/kannova/app/AirPad$Listener;

    instance-of v0, v0, Lcom/kannova/app/AirControl;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/kannova/app/AirPad;->listener:Lcom/kannova/app/AirPad$Listener;

    check-cast v0, Lcom/kannova/app/AirControl;

    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method private hold()V
    .registers 2

    .line 43
    iget-object v0, p0, Lcom/kannova/app/AirPad;->gesture:Lcom/kannova/app/AirGesture;

    invoke-virtual {v0}, Lcom/kannova/app/AirGesture;->hold()V

    invoke-virtual {p0}, Lcom/kannova/app/AirPad;->invalidate()V

    return-void
.end method

.method private queue()V
    .registers 2

    .line 44
    iget-boolean v0, p0, Lcom/kannova/app/AirPad;->scheduled:Z

    if-nez v0, :cond_c

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/AirPad;->scheduled:Z

    iget-object v0, p0, Lcom/kannova/app/AirPad;->frame:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirPad;->postOnAnimation(Ljava/lang/Runnable;)V

    :cond_c
    invoke-virtual {p0}, Lcom/kannova/app/AirPad;->postInvalidateOnAnimation()V

    return-void
.end method


# virtual methods
.method public action(Ljava/lang/String;)V
    .registers 3

    .line 66
    const-string v0, "click"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/kannova/app/AirPad;->performClick()Z

    return-void

    .line 67
    :cond_c
    const-string v0, "rightclick"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Lcom/kannova/app/AirPad;->performLongClick()Z

    return-void

    .line 68
    :cond_18
    iget-object v0, p0, Lcom/kannova/app/AirPad;->listener:Lcom/kannova/app/AirPad$Listener;

    instance-of v0, v0, Lcom/kannova/app/AirControl;

    if-eqz v0, :cond_2b

    invoke-direct {p0}, Lcom/kannova/app/AirPad;->bluetooth()Z

    move-result v0

    if-nez v0, :cond_2b

    iget-object v0, p0, Lcom/kannova/app/AirPad;->listener:Lcom/kannova/app/AirPad$Listener;

    check-cast v0, Lcom/kannova/app/AirControl;

    invoke-virtual {v0, p1}, Lcom/kannova/app/AirControl;->op(Ljava/lang/String;)V

    .line 69
    :cond_2b
    return-void
.end method

.method cancel()V
    .registers 3

    .line 73
    iget-object v0, p0, Lcom/kannova/app/AirPad;->frame:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirPad;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/kannova/app/AirPad;->hold:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirPad;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 74
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/AirPad;->scheduled:Z

    const/4 v1, 0x0

    iput v1, p0, Lcom/kannova/app/AirPad;->pendingV:F

    iput v1, p0, Lcom/kannova/app/AirPad;->pendingH:F

    iput v1, p0, Lcom/kannova/app/AirPad;->pendingY:F

    iput v1, p0, Lcom/kannova/app/AirPad;->pendingX:F

    .line 75
    iget-object v1, p0, Lcom/kannova/app/AirPad;->gesture:Lcom/kannova/app/AirGesture;

    invoke-virtual {v1}, Lcom/kannova/app/AirGesture;->cancel()V

    .line 76
    invoke-virtual {p0}, Lcom/kannova/app/AirPad;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_28

    invoke-virtual {p0}, Lcom/kannova/app/AirPad;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_28
    invoke-virtual {p0}, Lcom/kannova/app/AirPad;->invalidate()V

    .line 77
    return-void
.end method

.method public drag(Z)V
    .registers 3

    .line 64
    iget-object v0, p0, Lcom/kannova/app/AirPad;->listener:Lcom/kannova/app/AirPad$Listener;

    invoke-interface {v0, p1}, Lcom/kannova/app/AirPad$Listener;->onDrag(Z)V

    return-void
.end method

.method public flush()V
    .registers 7

    .line 54
    iget-boolean v0, p0, Lcom/kannova/app/AirPad;->scheduled:Z

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/kannova/app/AirPad;->frame:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirPad;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 55
    :cond_9
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/AirPad;->scheduled:Z

    .line 56
    iget v0, p0, Lcom/kannova/app/AirPad;->pendingX:F

    iget v1, p0, Lcom/kannova/app/AirPad;->pendingY:F

    iget v2, p0, Lcom/kannova/app/AirPad;->pendingH:F

    iget v3, p0, Lcom/kannova/app/AirPad;->pendingV:F

    .line 57
    const/4 v4, 0x0

    iput v4, p0, Lcom/kannova/app/AirPad;->pendingV:F

    iput v4, p0, Lcom/kannova/app/AirPad;->pendingH:F

    iput v4, p0, Lcom/kannova/app/AirPad;->pendingY:F

    iput v4, p0, Lcom/kannova/app/AirPad;->pendingX:F

    .line 58
    cmpl-float v5, v0, v4

    if-nez v5, :cond_25

    cmpl-float v5, v1, v4

    if-eqz v5, :cond_2a

    :cond_25
    iget-object v5, p0, Lcom/kannova/app/AirPad;->listener:Lcom/kannova/app/AirPad$Listener;

    invoke-interface {v5, v0, v1}, Lcom/kannova/app/AirPad$Listener;->onMove(FF)V

    .line 59
    :cond_2a
    cmpl-float v0, v2, v4

    if-nez v0, :cond_32

    cmpl-float v0, v3, v4

    if-eqz v0, :cond_4f

    .line 60
    :cond_32
    iget-object v0, p0, Lcom/kannova/app/AirPad;->listener:Lcom/kannova/app/AirPad$Listener;

    instance-of v0, v0, Lcom/kannova/app/AirControl;

    if-eqz v0, :cond_46

    invoke-direct {p0}, Lcom/kannova/app/AirPad;->bluetooth()Z

    move-result v0

    if-nez v0, :cond_46

    iget-object v0, p0, Lcom/kannova/app/AirPad;->listener:Lcom/kannova/app/AirPad$Listener;

    check-cast v0, Lcom/kannova/app/AirControl;

    invoke-virtual {v0, v2, v3}, Lcom/kannova/app/AirControl;->onScrollXY(FF)V

    goto :goto_4f

    .line 61
    :cond_46
    cmpl-float v0, v3, v4

    if-eqz v0, :cond_4f

    iget-object v0, p0, Lcom/kannova/app/AirPad;->listener:Lcom/kannova/app/AirPad$Listener;

    invoke-interface {v0, v3}, Lcom/kannova/app/AirPad$Listener;->onScroll(F)V

    .line 63
    :cond_4f
    :goto_4f
    return-void
.end method

.method public move(FF)V
    .registers 7

    .line 46
    iget v0, p0, Lcom/kannova/app/AirPad;->pendingX:F

    const/high16 v1, 0x43480000    # 200.0f

    iget v2, p0, Lcom/kannova/app/AirPad;->scale:F

    mul-float/2addr v2, v1

    invoke-virtual {p0}, Lcom/kannova/app/AirPad;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v3, 0x3f666666    # 0.9f

    mul-float/2addr v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr p1, v1

    add-float/2addr v0, p1

    iput v0, p0, Lcom/kannova/app/AirPad;->pendingX:F

    .line 47
    iget p1, p0, Lcom/kannova/app/AirPad;->pendingY:F

    const/high16 v0, 0x43200000    # 160.0f

    iget v1, p0, Lcom/kannova/app/AirPad;->scale:F

    mul-float/2addr v1, v0

    invoke-virtual {p0}, Lcom/kannova/app/AirPad;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v3

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr p2, v0

    add-float/2addr p1, p2

    iput p1, p0, Lcom/kannova/app/AirPad;->pendingY:F

    invoke-direct {p0}, Lcom/kannova/app/AirPad;->queue()V

    .line 48
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 1

    .line 78
    invoke-virtual {p0}, Lcom/kannova/app/AirPad;->cancel()V

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 16

    .line 108
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 109
    invoke-virtual {p0}, Lcom/kannova/app/AirPad;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/kannova/app/AirPad;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 110
    invoke-virtual {p0}, Lcom/kannova/app/AirPad;->isFocused()Z

    move-result v2

    const v3, -0x344901

    const/high16 v4, 0x40000000    # 2.0f

    const/high16 v5, 0x41880000    # 17.0f

    if-eqz v2, :cond_48

    iget-object v2, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    iget v6, p0, Lcom/kannova/app/AirPad;->scale:F

    mul-float/2addr v6, v4

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 111
    iget v7, p0, Lcom/kannova/app/AirPad;->scale:F

    iget v8, p0, Lcom/kannova/app/AirPad;->scale:F

    iget v2, p0, Lcom/kannova/app/AirPad;->scale:F

    sub-float v9, v0, v2

    iget v2, p0, Lcom/kannova/app/AirPad;->scale:F

    sub-float v10, v1, v2

    iget v2, p0, Lcom/kannova/app/AirPad;->scale:F

    mul-float v11, v2, v5

    iget v2, p0, Lcom/kannova/app/AirPad;->scale:F

    mul-float v12, v2, v5

    iget-object v13, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    move-object v6, p1

    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 112
    :cond_48
    iget-object v2, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 113
    iget-object v2, p0, Lcom/kannova/app/AirPad;->gesture:Lcom/kannova/app/AirGesture;

    invoke-virtual {v2}, Lcom/kannova/app/AirGesture;->active()Z

    move-result v2

    if-eqz v2, :cond_9a

    .line 114
    iget-object v2, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    const v6, 0x30cbb6ff

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/kannova/app/AirPad;->gesture:Lcom/kannova/app/AirGesture;

    invoke-virtual {v2}, Lcom/kannova/app/AirGesture;->x()F

    move-result v2

    iget-object v6, p0, Lcom/kannova/app/AirPad;->gesture:Lcom/kannova/app/AirGesture;

    invoke-virtual {v6}, Lcom/kannova/app/AirGesture;->y()F

    move-result v6

    const/high16 v7, 0x41a00000    # 20.0f

    iget v8, p0, Lcom/kannova/app/AirPad;->scale:F

    mul-float/2addr v8, v7

    iget-object v7, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v6, v8, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 115
    iget-object v2, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/kannova/app/AirPad;->gesture:Lcom/kannova/app/AirGesture;

    invoke-virtual {v2}, Lcom/kannova/app/AirGesture;->x()F

    move-result v2

    iget-object v3, p0, Lcom/kannova/app/AirPad;->gesture:Lcom/kannova/app/AirGesture;

    invoke-virtual {v3}, Lcom/kannova/app/AirGesture;->y()F

    move-result v3

    iget-object v6, p0, Lcom/kannova/app/AirPad;->gesture:Lcom/kannova/app/AirGesture;

    invoke-virtual {v6}, Lcom/kannova/app/AirGesture;->dragging()Z

    move-result v6

    if-eqz v6, :cond_90

    const/4 v6, 0x7

    goto :goto_91

    :cond_90
    const/4 v6, 0x4

    :goto_91
    int-to-float v6, v6

    iget v7, p0, Lcom/kannova/app/AirPad;->scale:F

    mul-float/2addr v6, v7

    iget-object v7, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 117
    :cond_9a
    iget-object v2, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    const v3, -0xe1701

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    const/high16 v3, 0x41800000    # 16.0f

    iget v6, p0, Lcom/kannova/app/AirPad;->scale:F

    mul-float/2addr v6, v3

    div-float v3, v0, v5

    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 118
    div-float v2, v0, v4

    const v3, 0x3e8f5c29    # 0.28f

    mul-float/2addr v3, v1

    const/high16 v4, 0x41d00000    # 26.0f

    iget v5, p0, Lcom/kannova/app/AirPad;->scale:F

    mul-float/2addr v5, v4

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iget-object v4, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    const-string v5, "Touchpad"

    invoke-virtual {p1, v5, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 119
    iget-object v3, p0, Lcom/kannova/app/AirPad;->gesture:Lcom/kannova/app/AirGesture;

    invoke-virtual {v3}, Lcom/kannova/app/AirGesture;->active()Z

    move-result v3

    if-nez v3, :cond_117

    const/high16 v3, 0x42780000    # 62.0f

    iget v4, p0, Lcom/kannova/app/AirPad;->scale:F

    mul-float/2addr v4, v3

    cmpl-float v3, v1, v4

    if-lez v3, :cond_117

    .line 120
    iget-object v3, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    const v4, -0x35471b

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    const/high16 v4, 0x41300000    # 11.0f

    iget v5, p0, Lcom/kannova/app/AirPad;->scale:F

    mul-float/2addr v5, v4

    const/high16 v4, 0x42040000    # 33.0f

    div-float/2addr v0, v4

    invoke-static {v5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 121
    const v0, 0x3f051eb8    # 0.52f

    mul-float/2addr v0, v1

    iget-object v3, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    const-string v4, "Tap \u2022 Hold + drag \u2022 2-finger scroll"

    invoke-virtual {p1, v4, v2, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 122
    invoke-direct {p0}, Lcom/kannova/app/AirPad;->bluetooth()Z

    move-result v0

    if-nez v0, :cond_117

    const/high16 v0, 0x42b80000    # 92.0f

    iget v3, p0, Lcom/kannova/app/AirPad;->scale:F

    mul-float/2addr v3, v0

    cmpl-float v0, v1, v3

    if-lez v0, :cond_117

    const v0, 0x3f3d70a4    # 0.74f

    mul-float/2addr v1, v0

    iget-object v0, p0, Lcom/kannova/app/AirPad;->pen:Landroid/graphics/Paint;

    const-string v3, "Pinch zoom \u2022 3-finger swipe \u2022 4-finger tap"

    invoke-virtual {p1, v3, v2, v1, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 124
    :cond_117
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 19

    .line 80
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v4

    .line 81
    const/4 v3, 0x3

    const/4 v10, 0x1

    if-ne v2, v3, :cond_14

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirPad;->cancel()V

    return v10

    .line 82
    :cond_14
    if-nez v2, :cond_54

    .line 83
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirPad;->cancel()V

    iget-object v11, v0, Lcom/kannova/app/AirPad;->gesture:Lcom/kannova/app/AirGesture;

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v12

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v13

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v14

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirPad;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirPad;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    move/from16 v16, v1

    invoke-virtual/range {v11 .. v16}, Lcom/kannova/app/AirGesture;->begin(FFJF)V

    .line 84
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirPad;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_46

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirPad;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1, v10}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 85
    :cond_46
    iget-object v1, v0, Lcom/kannova/app/AirPad;->hold:Ljava/lang/Runnable;

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/kannova/app/AirPad;->postDelayed(Ljava/lang/Runnable;J)Z

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirPad;->invalidate()V

    return v10

    .line 87
    :cond_54
    iget-object v3, v0, Lcom/kannova/app/AirPad;->gesture:Lcom/kannova/app/AirGesture;

    invoke-virtual {v3}, Lcom/kannova/app/AirGesture;->active()Z

    move-result v3

    const/4 v11, 0x0

    if-nez v3, :cond_6d

    if-ne v2, v10, :cond_6c

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirPad;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_6c

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirPad;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1, v11}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_6c
    return v10

    .line 88
    :cond_6d
    nop

    .line 89
    const/4 v3, 0x0

    move v6, v3

    move v7, v6

    move v5, v11

    :goto_72
    if-lt v5, v4, :cond_e9

    int-to-float v5, v4

    div-float/2addr v6, v5

    div-float/2addr v7, v5

    .line 90
    nop

    .line 91
    const/4 v5, 0x2

    if-ne v4, v5, :cond_94

    invoke-virtual {v1, v11}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    invoke-virtual {v1, v10}, Landroid/view/MotionEvent;->getX(I)F

    move-result v5

    sub-float/2addr v3, v5

    float-to-double v8, v3

    invoke-virtual {v1, v11}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    invoke-virtual {v1, v10}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    sub-float/2addr v3, v5

    float-to-double v12, v3

    invoke-static {v8, v9, v12, v13}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    double-to-float v3, v8

    :cond_94
    move v8, v3

    .line 92
    packed-switch v2, :pswitch_data_f8

    .line 103
    :pswitch_98
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1

    return v1

    .line 94
    :pswitch_9d
    iget-object v2, v0, Lcom/kannova/app/AirPad;->hold:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Lcom/kannova/app/AirPad;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v3, v0, Lcom/kannova/app/AirPad;->gesture:Lcom/kannova/app/AirGesture;

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v1

    move v5, v6

    move v6, v7

    move v7, v8

    move-wide v8, v1

    invoke-virtual/range {v3 .. v9}, Lcom/kannova/app/AirGesture;->add(IFFFJ)V

    goto :goto_e5

    .line 96
    :pswitch_b0
    iget-object v1, v0, Lcom/kannova/app/AirPad;->gesture:Lcom/kannova/app/AirGesture;

    invoke-virtual {v1, v4, v6, v7, v8}, Lcom/kannova/app/AirGesture;->update(IFFF)V

    iget-object v1, v0, Lcom/kannova/app/AirPad;->gesture:Lcom/kannova/app/AirGesture;

    invoke-virtual {v1}, Lcom/kannova/app/AirGesture;->holdPending()Z

    move-result v1

    if-nez v1, :cond_e5

    iget-object v1, v0, Lcom/kannova/app/AirPad;->hold:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirPad;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 97
    goto :goto_e5

    .line 100
    :pswitch_c3
    iget-object v3, v0, Lcom/kannova/app/AirPad;->hold:Ljava/lang/Runnable;

    invoke-virtual {v0, v3}, Lcom/kannova/app/AirPad;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v3, v0, Lcom/kannova/app/AirPad;->gesture:Lcom/kannova/app/AirGesture;

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v12

    move v5, v6

    move v6, v7

    move v7, v8

    move-wide v8, v12

    invoke-virtual/range {v3 .. v9}, Lcom/kannova/app/AirGesture;->end(IFFFJ)V

    .line 101
    if-ne v2, v10, :cond_e5

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirPad;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_e5

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirPad;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1, v11}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 102
    nop

    .line 105
    :cond_e5
    :goto_e5
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirPad;->postInvalidateOnAnimation()V

    return v10

    .line 89
    :cond_e9
    invoke-virtual {v1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v8

    add-float/2addr v6, v8

    invoke-virtual {v1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result v8

    add-float/2addr v7, v8

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_72

    nop

    :pswitch_data_f8
    .packed-switch 0x1
        :pswitch_c3
        :pswitch_b0
        :pswitch_98
        :pswitch_98
        :pswitch_9d
        :pswitch_c3
    .end packed-switch
.end method

.method public performClick()Z
    .registers 2

    .line 70
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    iget-object v0, p0, Lcom/kannova/app/AirPad;->listener:Lcom/kannova/app/AirPad$Listener;

    invoke-interface {v0}, Lcom/kannova/app/AirPad$Listener;->onClick()V

    const/4 v0, 0x1

    return v0
.end method

.method public performLongClick()Z
    .registers 2

    .line 71
    iget-object v0, p0, Lcom/kannova/app/AirPad;->listener:Lcom/kannova/app/AirPad$Listener;

    invoke-interface {v0}, Lcom/kannova/app/AirPad$Listener;->onContextClick()V

    const/4 v0, 0x1

    return v0
.end method

.method public scroll(FF)V
    .registers 7

    .line 50
    iget v0, p0, Lcom/kannova/app/AirPad;->pendingH:F

    iget v1, p0, Lcom/kannova/app/AirPad;->scale:F

    const/high16 v2, 0x43a00000    # 320.0f

    mul-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/kannova/app/AirPad;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr p1, v1

    add-float/2addr v0, p1

    iput v0, p0, Lcom/kannova/app/AirPad;->pendingH:F

    .line 51
    iget p1, p0, Lcom/kannova/app/AirPad;->pendingV:F

    iget v0, p0, Lcom/kannova/app/AirPad;->scale:F

    mul-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/kannova/app/AirPad;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr p2, v0

    add-float/2addr p1, p2

    iput p1, p0, Lcom/kannova/app/AirPad;->pendingV:F

    invoke-direct {p0}, Lcom/kannova/app/AirPad;->queue()V

    .line 52
    return-void
.end method
