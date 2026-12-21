.class Lcom/kannova/app/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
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

    .line 828
    iput-object p1, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 829
    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->stickRunning:Z

    if-eqz v0, :cond_10b

    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_10b

    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->inMenu:Z

    if-nez v0, :cond_10b

    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_10b

    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget v0, v0, Lcom/kannova/app/MainActivity;->stickDevice:I

    invoke-static {v0}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v0

    if-eqz v0, :cond_10b

    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->usePointer()Z

    move-result v0

    if-nez v0, :cond_30

    goto/16 :goto_10b

    .line 830
    :cond_30
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget v0, v0, Lcom/kannova/app/MainActivity;->stickX:F

    const/4 v9, 0x0

    cmpl-float v0, v0, v9

    if-nez v0, :cond_45

    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget v0, v0, Lcom/kannova/app/MainActivity;->stickY:F

    cmpl-float v0, v0, v9

    if-eqz v0, :cond_be

    :cond_45
    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget-object v3, v0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    add-int/lit8 v3, v3, -0x2

    int-to-float v3, v3

    iget-object v4, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget v4, v4, Lcom/kannova/app/MainActivity;->x:F

    iget-object v5, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget v6, v5, Lcom/kannova/app/MainActivity;->cursorSpeed:I

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget v6, v6, Lcom/kannova/app/MainActivity;->stickX:F

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iput v3, v0, Lcom/kannova/app/MainActivity;->x:F

    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget-object v3, v0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v3

    add-int/lit8 v3, v3, -0x2

    int-to-float v3, v3

    iget-object v5, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget v5, v5, Lcom/kannova/app/MainActivity;->y:F

    iget-object v6, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget v7, v6, Lcom/kannova/app/MainActivity;->cursorSpeed:I

    int-to-float v7, v7

    invoke-virtual {v6, v7}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v6

    int-to-float v6, v6

    iget-object v7, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget v7, v7, Lcom/kannova/app/MainActivity;->stickY:F

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iput v3, v0, Lcom/kannova/app/MainActivity;->y:F

    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->showPointer()V

    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget v6, v0, Lcom/kannova/app/MainActivity;->x:F

    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget v7, v0, Lcom/kannova/app/MainActivity;->y:F

    const/4 v8, 0x0

    const/4 v5, 0x7

    move-wide v3, v1

    invoke-static/range {v1 .. v8}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v0

    const/16 v1, 0x2002

    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->setSource(I)V

    iget-object v1, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->activeView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 831
    :cond_be
    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v0, :cond_101

    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v0, :cond_101

    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget v0, v0, Lcom/kannova/app/MainActivity;->scrollX:F

    cmpl-float v0, v0, v9

    if-nez v0, :cond_da

    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget v0, v0, Lcom/kannova/app/MainActivity;->scrollY:F

    cmpl-float v0, v0, v9

    if-eqz v0, :cond_101

    :cond_da
    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget v2, v1, Lcom/kannova/app/MainActivity;->cursorSpeed:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget v2, v2, Lcom/kannova/app/MainActivity;->scrollX:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    iget-object v2, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget v3, v2, Lcom/kannova/app/MainActivity;->cursorSpeed:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget v3, v3, Lcom/kannova/app/MainActivity;->scrollY:F

    mul-float/2addr v2, v3

    float-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Lcom/kannova/app/GeckoBrowser;->scrollByPage(II)V

    :cond_101
    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x10

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 829
    :cond_10b
    :goto_10b
    iget-object v0, p0, Lcom/kannova/app/MainActivity$2;->this$0:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/kannova/app/MainActivity;->stickRunning:Z

    return-void
.end method
