.class final Lcom/kannova/app/AirInput;
.super Ljava/lang/Object;
.source "AirInput.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;
.implements Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/AirInput$Cursor;
    }
.end annotation


# static fields
.field static final DEVICE:I = -0x24


# instance fields
.field private final a:Lcom/kannova/app/MainActivity;

.field private final cursor:Lcom/kannova/app/AirInput$Cursor;

.field private drag:Landroid/view/View;

.field private edgeHighlighted:Z

.field private final endHover:Ljava/lang/Runnable;

.field private final frame:Ljava/lang/Runnable;

.field private hideAt:J

.field private host:Landroid/view/View;

.field private hoverTarget:Landroid/view/View;

.field private lastHover:J

.field private overlayHost:Landroid/view/View;

.field private pending:Landroid/view/View;

.field private pendingX:F

.field private pendingY:F

.field private start:J

.field private final timeout:Ljava/lang/Runnable;

.field visible:Z


# direct methods
.method public static synthetic $r8$lambda$5ZQKYUFNkBcEqACZPIytYkU4Hqk(Lcom/kannova/app/AirInput;)V
    .registers 1

    invoke-direct {p0}, Lcom/kannova/app/AirInput;->expire()V

    return-void
.end method

.method public static synthetic $r8$lambda$LBgx71nqxz0EuKIvQAkvT5GQkvw(Lcom/kannova/app/AirInput;)V
    .registers 1

    invoke-direct {p0}, Lcom/kannova/app/AirInput;->finishHover()V

    return-void
.end method

.method constructor <init>(Lcom/kannova/app/MainActivity;)V
    .registers 4

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Lcom/kannova/app/AirInput$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirInput$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/AirInput;)V

    iput-object v0, p0, Lcom/kannova/app/AirInput;->timeout:Ljava/lang/Runnable;

    .line 19
    new-instance v0, Lcom/kannova/app/AirInput$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirInput$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/AirInput;)V

    iput-object v0, p0, Lcom/kannova/app/AirInput;->frame:Ljava/lang/Runnable;

    .line 20
    new-instance v0, Lcom/kannova/app/AirInput$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirInput$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/AirInput;)V

    iput-object v0, p0, Lcom/kannova/app/AirInput;->endHover:Ljava/lang/Runnable;

    .line 42
    new-instance v0, Lcom/kannova/app/AirInput$Cursor;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/kannova/app/AirInput$Cursor;-><init>(Lcom/kannova/app/AirInput$Cursor;)V

    iput-object v0, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    .line 49
    iput-object p1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    return-void
.end method

.method private expire()V
    .registers 5

    .line 24
    iget-wide v0, p0, Lcom/kannova/app/AirInput;->hideAt:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 25
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_17

    iget-object v2, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/kannova/app/AirInput;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1a

    .line 26
    :cond_17
    invoke-virtual {p0}, Lcom/kannova/app/AirInput;->cancel()V

    .line 27
    :goto_1a
    return-void
.end method

.method private finishHover()V
    .registers 4

    .line 29
    iget-object v0, p0, Lcom/kannova/app/AirInput;->hoverTarget:Landroid/view/View;

    .line 30
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/kannova/app/AirInput;->hoverTarget:Landroid/view/View;

    .line 31
    if-eqz v0, :cond_1c

    iget-object v1, p0, Lcom/kannova/app/AirInput;->host:Landroid/view/View;

    if-ne v0, v1, :cond_1c

    iget-object v1, p0, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-nez v1, :cond_1c

    invoke-direct {p0}, Lcom/kannova/app/AirInput;->target()Landroid/view/View;

    move-result-object v1

    if-ne v0, v1, :cond_1c

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-direct {p0, v0, v1, v2}, Lcom/kannova/app/AirInput;->hover(Landroid/view/View;J)V

    .line 32
    :cond_1c
    return-void
.end method

.method private flush(Z)V
    .registers 11

    .line 147
    iget-object v0, p0, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    .line 148
    if-nez v0, :cond_5

    return-void

    .line 149
    :cond_5
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    .line 150
    if-nez p1, :cond_f

    iget-object v1, p0, Lcom/kannova/app/AirInput;->frame:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 151
    :cond_f
    invoke-direct {p0}, Lcom/kannova/app/AirInput;->target()Landroid/view/View;

    move-result-object v1

    if-ne v0, v1, :cond_9b

    iget-object v1, p0, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-eqz v1, :cond_1f

    iget-object v1, p0, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-eq v1, v0, :cond_1f

    goto/16 :goto_9b

    .line 152
    :cond_1f
    iget-object v1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget v2, v2, Lcom/kannova/app/MainActivity;->x:F

    iget v3, p0, Lcom/kannova/app/AirInput;->pendingX:F

    iget-object v4, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v4, v4, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v4

    invoke-static {v2, v3, v4}, Lcom/kannova/app/InputPolicy;->position(FFI)F

    move-result v2

    iput v2, v1, Lcom/kannova/app/MainActivity;->x:F

    .line 153
    iget-object v1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget v2, v2, Lcom/kannova/app/MainActivity;->y:F

    iget v3, p0, Lcom/kannova/app/AirInput;->pendingY:F

    iget-object v4, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v4, v4, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v4

    invoke-static {v2, v3, v4}, Lcom/kannova/app/InputPolicy;->position(FFI)F

    move-result v2

    iput v2, v1, Lcom/kannova/app/MainActivity;->y:F

    .line 154
    const/4 v1, 0x0

    iput v1, p0, Lcom/kannova/app/AirInput;->pendingY:F

    iput v1, p0, Lcom/kannova/app/AirInput;->pendingX:F

    .line 155
    iget-object v1, p0, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-eqz v1, :cond_59

    const/4 p1, 0x2

    invoke-direct {p0, v0, p1}, Lcom/kannova/app/AirInput;->touch(Landroid/view/View;I)V

    goto :goto_97

    .line 157
    :cond_59
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 160
    if-eqz p1, :cond_91

    iget-object p1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p1, p1, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz p1, :cond_91

    iget-object p1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-nez p1, :cond_91

    iget-object p1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->activeView()Landroid/view/View;

    move-result-object p1

    if-ne v0, p1, :cond_91

    .line 161
    iget-wide v3, p0, Lcom/kannova/app/AirInput;->lastHover:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x21

    cmp-long p1, v3, v5

    if-gez p1, :cond_91

    .line 162
    iget-object p1, p0, Lcom/kannova/app/AirInput;->hoverTarget:Landroid/view/View;

    if-nez p1, :cond_97

    .line 163
    iput-object v0, p0, Lcom/kannova/app/AirInput;->hoverTarget:Landroid/view/View;

    .line 164
    iget-object p1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/kannova/app/AirInput;->endHover:Ljava/lang/Runnable;

    iget-wide v7, p0, Lcom/kannova/app/AirInput;->lastHover:J

    sub-long/2addr v1, v7

    sub-long/2addr v5, v1

    invoke-virtual {p1, v3, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 166
    goto :goto_97

    :cond_91
    invoke-direct {p0}, Lcom/kannova/app/AirInput;->stopHover()V

    invoke-direct {p0, v0, v1, v2}, Lcom/kannova/app/AirInput;->hover(Landroid/view/View;J)V

    .line 168
    :cond_97
    :goto_97
    invoke-direct {p0, v0}, Lcom/kannova/app/AirInput;->reveal(Landroid/view/View;)V

    .line 169
    return-void

    .line 151
    :cond_9b
    :goto_9b
    invoke-virtual {p0}, Lcom/kannova/app/AirInput;->cancel()V

    return-void
.end method

.method private highlight(Z)V
    .registers 3

    .line 93
    iget-boolean v0, p0, Lcom/kannova/app/AirInput;->edgeHighlighted:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 94
    :cond_5
    iput-boolean p1, p0, Lcom/kannova/app/AirInput;->edgeHighlighted:Z

    .line 95
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    if-eqz v0, :cond_22

    .line 96
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setHovered(Z)V

    .line 99
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setPressed(Z)V

    .line 100
    iget-object p1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->invalidate()V

    .line 102
    :cond_22
    return-void
.end method

.method private hover(Landroid/view/View;J)V
    .registers 12

    .line 34
    iput-wide p2, p0, Lcom/kannova/app/AirInput;->lastHover:J

    .line 35
    invoke-direct {p0, p1}, Lcom/kannova/app/AirInput;->localX(Landroid/view/View;)F

    move-result v5

    invoke-direct {p0, p1}, Lcom/kannova/app/AirInput;->localY(Landroid/view/View;)F

    move-result v6

    const/4 v7, 0x0

    const/4 v4, 0x7

    move-wide v0, p2

    move-wide v2, p2

    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p2

    .line 36
    const/16 p3, 0x2002

    invoke-virtual {p2, p3}, Landroid/view/MotionEvent;->setSource(I)V

    .line 37
    :try_start_17
    invoke-virtual {p1, p2}, Landroid/view/View;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1e

    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    .line 38
    return-void

    .line 37
    :catchall_1e
    move-exception p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    throw p1
.end method

.method private key(ILcom/kannova/app/ControlCenter;)V
    .registers 25

    .line 191
    move-object/from16 v0, p0

    move/from16 v14, p1

    move-object/from16 v15, p2

    invoke-static/range {p1 .. p1}, Lcom/kannova/app/InputPolicy;->key(I)Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    .line 192
    :cond_d
    iget-object v1, v0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v1, v14}, Lcom/kannova/app/LegacyDialogs;->key(Lcom/kannova/app/MainActivity;I)Z

    move-result v1

    if-eqz v1, :cond_16

    return-void

    .line 193
    :cond_16
    const/4 v1, 0x4

    if-ne v14, v1, :cond_1f

    iget-object v1, v0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->onBackPressed()V

    return-void

    .line 194
    :cond_1f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v16

    .line 195
    if-eqz v15, :cond_32

    iget-object v1, v15, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_32

    iget-object v1, v15, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->requestFocusFromTouch()Z

    .line 196
    :cond_32
    const/4 v13, 0x0

    move v12, v13

    :goto_34
    const/4 v1, 0x1

    if-le v12, v1, :cond_60

    .line 200
    if-eqz v15, :cond_5f

    iget-object v1, v0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v1, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-ne v15, v1, :cond_5f

    const/16 v1, 0x13

    if-lt v14, v1, :cond_5f

    const/16 v1, 0x16

    if-gt v14, v1, :cond_5f

    .line 201
    iget-object v1, v15, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    .line 202
    if-eqz v1, :cond_5f

    new-instance v2, Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-direct {v2, v13, v13, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v1, v2, v13}, Landroid/view/View;->requestRectangleOnScreen(Landroid/graphics/Rect;Z)Z

    .line 204
    :cond_5f
    return-void

    .line 197
    :cond_60
    new-instance v11, Landroid/view/KeyEvent;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const/16 v18, 0x0

    const/16 v19, 0x201

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, -0x24

    const/16 v20, 0x0

    move-object v1, v11

    move-wide/from16 v2, v16

    move v6, v12

    move/from16 v7, p1

    move-object/from16 v21, v11

    move/from16 v11, v20

    move/from16 v20, v12

    move/from16 v12, v18

    move/from16 v18, v13

    move/from16 v13, v19

    invoke-direct/range {v1 .. v13}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    .line 198
    if-eqz v15, :cond_8f

    iget-object v1, v15, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    move-object/from16 v2, v21

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    goto :goto_96

    :cond_8f
    move-object/from16 v2, v21

    iget-object v1, v0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1, v2}, Lcom/kannova/app/MainActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 196
    :goto_96
    add-int/lit8 v12, v20, 0x1

    move/from16 v13, v18

    goto :goto_34
.end method

.method private localX(Landroid/view/View;)F
    .registers 4

    .line 117
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget v0, v0, Lcom/kannova/app/MainActivity;->x:F

    iget-object v1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v1, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/kannova/app/AirCoords;->local(FII)F

    move-result p1

    return p1
.end method

.method private localY(Landroid/view/View;)F
    .registers 4

    .line 118
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget v0, v0, Lcom/kannova/app/MainActivity;->y:F

    iget-object v1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v1, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/kannova/app/AirCoords;->local(FII)F

    move-result p1

    return p1
.end method

.method private removeOverlay()V
    .registers 4

    .line 82
    iget-object v0, p0, Lcom/kannova/app/AirInput;->host:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 83
    :cond_5
    iget-object v0, p0, Lcom/kannova/app/AirInput;->host:Landroid/view/View;

    .line 84
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/kannova/app/AirInput;->host:Landroid/view/View;

    .line 85
    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 86
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 87
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnWindowFocusChangeListener(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V

    .line 88
    :cond_1e
    iget-object v0, p0, Lcom/kannova/app/AirInput;->overlayHost:Landroid/view/View;

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/kannova/app/AirInput;->overlayHost:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object v0

    iget-object v2, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    invoke-virtual {v0, v2}, Landroid/view/ViewOverlay;->remove(Landroid/graphics/drawable/Drawable;)V

    .line 89
    :cond_2d
    iput-object v1, p0, Lcom/kannova/app/AirInput;->overlayHost:Landroid/view/View;

    .line 90
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/kannova/app/AirInput;->highlight(Z)V

    .line 91
    return-void
.end method

.method private reveal(Landroid/view/View;)V
    .registers 7

    .line 120
    invoke-direct {p0}, Lcom/kannova/app/AirInput;->target()Landroid/view/View;

    move-result-object v0

    if-ne v0, p1, :cond_108

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_108

    .line 121
    :cond_e
    iget-object v0, p0, Lcom/kannova/app/AirInput;->host:Landroid/view/View;

    const/4 v1, 0x0

    if-eq v0, p1, :cond_66

    .line 122
    invoke-direct {p0}, Lcom/kannova/app/AirInput;->removeOverlay()V

    .line 123
    iput-object p1, p0, Lcom/kannova/app/AirInput;->host:Landroid/view/View;

    .line 124
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->hidePointer()V

    .line 125
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->hidePointer:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 126
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    const-string v2, "clear"

    invoke-virtual {v0, v2, v1}, Lcom/kannova/app/GeckoBrowser;->navigate(Ljava/lang/String;I)Z

    .line 127
    :cond_37
    invoke-virtual {p1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 128
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnWindowFocusChangeListener(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V

    .line 129
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->activeView()Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_59

    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->inMenu:Z

    if-nez v0, :cond_59

    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-nez v0, :cond_59

    iget-object p1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    :cond_59
    iput-object p1, p0, Lcom/kannova/app/AirInput;->overlayHost:Landroid/view/View;

    .line 130
    iget-object p1, p0, Lcom/kannova/app/AirInput;->overlayHost:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object p1

    iget-object v0, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    invoke-virtual {p1, v0}, Landroid/view/ViewOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    .line 132
    :cond_66
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/kannova/app/AirInput;->visible:Z

    .line 133
    iget-object v0, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    iget-object v2, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v3, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget v3, v3, Lcom/kannova/app/MainActivity;->cursorSize:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v2

    const/4 v3, 0x3

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lcom/kannova/app/AirInput$Cursor;->radius:I

    .line 134
    iget-object v0, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    iget-object v2, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v2, v3}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v2

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lcom/kannova/app/AirInput$Cursor;->border:I

    .line 135
    iget-object v0, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    iget-object v2, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget v2, v2, Lcom/kannova/app/MainActivity;->cursorColor:I

    iput v2, v0, Lcom/kannova/app/AirInput$Cursor;->color:I

    .line 136
    iget-object v0, p0, Lcom/kannova/app/AirInput;->overlayHost:Landroid/view/View;

    iget-object v2, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    if-ne v0, v2, :cond_ac

    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    if-eqz v0, :cond_ac

    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->overEdge()Z

    move-result v0

    if-eqz v0, :cond_ac

    move v1, p1

    :cond_ac
    invoke-direct {p0, v1}, Lcom/kannova/app/AirInput;->highlight(Z)V

    .line 137
    iget-object v0, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    iget-boolean v1, p0, Lcom/kannova/app/AirInput;->edgeHighlighted:Z

    iput-boolean v1, v0, Lcom/kannova/app/AirInput$Cursor;->halo:Z

    .line 138
    iget-object v0, p0, Lcom/kannova/app/AirInput;->overlayHost:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/kannova/app/AirInput;->localX(Landroid/view/View;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget-object v1, p0, Lcom/kannova/app/AirInput;->overlayHost:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/kannova/app/AirInput;->localY(Landroid/view/View;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget-object v2, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    iget v2, v2, Lcom/kannova/app/AirInput$Cursor;->radius:I

    iget-object v3, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    iget v3, v3, Lcom/kannova/app/AirInput$Cursor;->border:I

    iget-object v4, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    iget-boolean v4, v4, Lcom/kannova/app/AirInput$Cursor;->halo:Z

    if-eqz v4, :cond_d9

    const/4 v4, 0x4

    goto :goto_da

    :cond_d9
    move v4, p1

    :goto_da
    mul-int/2addr v3, v4

    add-int/2addr v2, v3

    add-int/2addr v2, p1

    .line 139
    iget-object p1, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    sub-int v3, v0, v2

    sub-int v4, v1, v2

    add-int/2addr v0, v2

    add-int/2addr v1, v2

    invoke-virtual {p1, v3, v4, v0, v1}, Lcom/kannova/app/AirInput$Cursor;->setBounds(IIII)V

    .line 140
    iget-object p1, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    invoke-virtual {p1}, Lcom/kannova/app/AirInput$Cursor;->invalidateSelf()V

    .line 143
    iget-wide v0, p0, Lcom/kannova/app/AirInput;->hideAt:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    const-wide/16 v0, 0x2904

    if-nez p1, :cond_100

    iget-object p1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/kannova/app/AirInput;->timeout:Ljava/lang/Runnable;

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 144
    :cond_100
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/kannova/app/AirInput;->hideAt:J

    .line 145
    return-void

    .line 120
    :cond_108
    :goto_108
    invoke-virtual {p0}, Lcom/kannova/app/AirInput;->cancel()V

    return-void
.end method

.method private rightClick(Landroid/view/View;)V
    .registers 27

    .line 178
    move-object/from16 v0, p1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v17

    .line 179
    new-instance v15, Landroid/view/MotionEvent$PointerProperties;

    invoke-direct {v15}, Landroid/view/MotionEvent$PointerProperties;-><init>()V

    .line 180
    const/4 v14, 0x0

    iput v14, v15, Landroid/view/MotionEvent$PointerProperties;->id:I

    const/4 v1, 0x3

    iput v1, v15, Landroid/view/MotionEvent$PointerProperties;->toolType:I

    .line 181
    new-instance v13, Landroid/view/MotionEvent$PointerCoords;

    invoke-direct {v13}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    .line 182
    invoke-direct/range {p0 .. p1}, Lcom/kannova/app/AirInput;->localX(Landroid/view/View;)F

    move-result v1

    iput v1, v13, Landroid/view/MotionEvent$PointerCoords;->x:F

    invoke-direct/range {p0 .. p1}, Lcom/kannova/app/AirInput;->localY(Landroid/view/View;)F

    move-result v1

    iput v1, v13, Landroid/view/MotionEvent$PointerCoords;->y:F

    .line 183
    move v12, v14

    :goto_23
    const/4 v1, 0x1

    if-gt v12, v1, :cond_7b

    invoke-direct/range {p0 .. p0}, Lcom/kannova/app/AirInput;->target()Landroid/view/View;

    move-result-object v1

    if-eq v0, v1, :cond_2d

    goto :goto_7b

    .line 184
    :cond_2d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 185
    filled-new-array {v15}, [Landroid/view/MotionEvent$PointerProperties;

    move-result-object v7

    filled-new-array {v13}, [Landroid/view/MotionEvent$PointerCoords;

    move-result-object v8

    .line 186
    if-nez v12, :cond_3e

    const/4 v1, 0x2

    move v10, v1

    goto :goto_3f

    :cond_3e
    move v10, v14

    .line 184
    :goto_3f
    const/4 v6, 0x1

    const/4 v9, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v16, 0x3f800000    # 1.0f

    const/16 v19, -0x24

    const/16 v20, 0x0

    const/16 v21, 0x2002

    const/16 v22, 0x0

    move-wide/from16 v1, v17

    move v5, v12

    move/from16 v23, v12

    move/from16 v12, v16

    move-object/from16 v24, v13

    move/from16 v13, v19

    move/from16 v19, v14

    move/from16 v14, v20

    move-object/from16 v20, v15

    move/from16 v15, v21

    move/from16 v16, v22

    invoke-static/range {v1 .. v16}, Landroid/view/MotionEvent;->obtain(JJII[Landroid/view/MotionEvent$PointerProperties;[Landroid/view/MotionEvent$PointerCoords;IIFFIIII)Landroid/view/MotionEvent;

    move-result-object v1

    .line 187
    :try_start_66
    invoke-virtual {v0, v1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_75

    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    .line 183
    add-int/lit8 v12, v23, 0x1

    move/from16 v14, v19

    move-object/from16 v15, v20

    move-object/from16 v13, v24

    goto :goto_23

    .line 187
    :catchall_75
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    throw v2

    .line 189
    :cond_7b
    :goto_7b
    return-void
.end method

.method private scrollNative(Landroid/view/View;FF)Z
    .registers 21

    .line 221
    move/from16 v0, p2

    move/from16 v1, p3

    const/4 v2, 0x0

    cmpl-float v3, v0, v2

    if-nez v3, :cond_f

    cmpl-float v2, v1, v2

    if-nez v2, :cond_f

    const/4 v0, 0x1

    return v0

    .line 222
    :cond_f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 223
    new-instance v2, Landroid/view/MotionEvent$PointerProperties;

    invoke-direct {v2}, Landroid/view/MotionEvent$PointerProperties;-><init>()V

    .line 224
    const/4 v5, 0x0

    iput v5, v2, Landroid/view/MotionEvent$PointerProperties;->id:I

    const/4 v5, 0x3

    iput v5, v2, Landroid/view/MotionEvent$PointerProperties;->toolType:I

    .line 225
    new-instance v5, Landroid/view/MotionEvent$PointerCoords;

    invoke-direct {v5}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    .line 226
    invoke-direct/range {p0 .. p1}, Lcom/kannova/app/AirInput;->localX(Landroid/view/View;)F

    move-result v6

    iput v6, v5, Landroid/view/MotionEvent$PointerCoords;->x:F

    invoke-direct/range {p0 .. p1}, Lcom/kannova/app/AirInput;->localY(Landroid/view/View;)F

    move-result v6

    iput v6, v5, Landroid/view/MotionEvent$PointerCoords;->y:F

    .line 227
    move-object/from16 v15, p0

    iget-object v6, v15, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v6}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v6

    .line 228
    neg-float v0, v0

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v0, v7

    invoke-virtual {v6}, Landroid/view/ViewConfiguration;->getScaledHorizontalScrollFactor()F

    move-result v7

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    div-float/2addr v0, v7

    const/16 v7, 0xa

    invoke-virtual {v5, v7, v0}, Landroid/view/MotionEvent$PointerCoords;->setAxisValue(IF)V

    .line 229
    neg-float v0, v1

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v0, v1

    invoke-virtual {v6}, Landroid/view/ViewConfiguration;->getScaledVerticalScrollFactor()F

    move-result v1

    invoke-static {v8, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v0, v1

    const/16 v1, 0x9

    invoke-virtual {v5, v1, v0}, Landroid/view/MotionEvent$PointerCoords;->setAxisValue(IF)V

    .line 230
    nop

    .line 231
    filled-new-array {v2}, [Landroid/view/MotionEvent$PointerProperties;

    move-result-object v7

    filled-new-array {v5}, [Landroid/view/MotionEvent$PointerCoords;

    move-result-object v8

    .line 232
    nop

    .line 230
    const/16 v5, 0x8

    const/4 v6, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/16 v13, -0x24

    const/4 v14, 0x0

    const/16 v0, 0x2002

    const/16 v16, 0x0

    move-wide v1, v3

    move v15, v0

    invoke-static/range {v1 .. v16}, Landroid/view/MotionEvent;->obtain(JJII[Landroid/view/MotionEvent$PointerProperties;[Landroid/view/MotionEvent$PointerCoords;IIFFIIII)Landroid/view/MotionEvent;

    move-result-object v1

    .line 233
    move-object/from16 v0, p1

    :try_start_85
    invoke-virtual {v0, v1}, Landroid/view/View;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result v0
    :try_end_89
    .catchall {:try_start_85 .. :try_end_89} :catchall_8d

    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    return v0

    :catchall_8d
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    throw v2
.end method

.method private scrollWebsite(FF)V
    .registers 7

    .line 236
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_6e

    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v0, :cond_6e

    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-eqz v0, :cond_13

    goto :goto_6e

    .line 237
    :cond_13
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-direct {p0, v0}, Lcom/kannova/app/AirInput;->localX(Landroid/view/View;)F

    move-result v0

    iget-object v1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v1, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 238
    iget-object v1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v1, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-direct {p0, v1}, Lcom/kannova/app/AirInput;->localY(Landroid/view/View;)F

    move-result v1

    iget-object v3, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v3, v3, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 239
    iget-object v2, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2, p1, p2, v0, v1}, Lcom/kannova/app/GeckoBrowser;->panelScroll(FFFF)Z

    move-result v0

    if-nez v0, :cond_6d

    .line 240
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v1, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget-object v1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v1, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lcom/kannova/app/GeckoBrowser;->scrollByPage(II)V

    .line 242
    :cond_6d
    return-void

    .line 236
    :cond_6e
    :goto_6e
    return-void
.end method

.method private stopHover()V
    .registers 3

    .line 40
    iget-object v0, p0, Lcom/kannova/app/AirInput;->hoverTarget:Landroid/view/View;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/AirInput;->endHover:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/kannova/app/AirInput;->hoverTarget:Landroid/view/View;

    .line 41
    :cond_10
    return-void
.end method

.method private target()Landroid/view/View;
    .registers 4

    .line 68
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->blocksRemote(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return-object v1

    .line 69
    :cond_a
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->target(Lcom/kannova/app/MainActivity;)Landroid/view/View;

    move-result-object v0

    .line 70
    if-eqz v0, :cond_13

    return-object v0

    .line 71
    :cond_13
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    .line 72
    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->inMenu:Z

    if-nez v0, :cond_2d

    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->activeView()Landroid/view/View;

    move-result-object v1

    :cond_2d
    return-object v1

    .line 73
    :cond_2e
    iget-object v0, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    .line 74
    if-eqz v0, :cond_4f

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_4f

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-nez v2, :cond_3f

    goto :goto_4f

    .line 75
    :cond_3f
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 76
    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    move-result v2

    if-eqz v2, :cond_4e

    move-object v1, v0

    :cond_4e
    return-object v1

    .line 74
    :cond_4f
    :goto_4f
    return-object v1
.end method

.method private text(Ljava/lang/String;Lcom/kannova/app/ControlCenter;)V
    .registers 6

    .line 206
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x1000

    if-le v0, v1, :cond_9

    return-void

    .line 207
    :cond_9
    if-nez p2, :cond_1d

    .line 208
    iget-object p2, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object p2, p2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p2, p1}, Lcom/kannova/app/GeckoBrowser;->insertText(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1c

    iget-object p1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    const-string p2, "Select a website text field first."

    invoke-virtual {p1, p2}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 209
    :cond_1c
    return-void

    .line 211
    :cond_1d
    iget-object p2, p2, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {p2}, Landroid/app/Dialog;->getCurrentFocus()Landroid/view/View;

    move-result-object p2

    .line 212
    instance-of v0, p2, Landroid/widget/EditText;

    if-eqz v0, :cond_50

    invoke-virtual {p2}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_2e

    goto :goto_50

    .line 213
    :cond_2e
    check-cast p2, Landroid/widget/EditText;

    .line 214
    invoke-virtual {p2}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v0

    invoke-virtual {p2}, Landroid/widget/EditText;->getSelectionEnd()I

    move-result v1

    .line 215
    if-ltz v0, :cond_4c

    if-ltz v1, :cond_4c

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-interface {p2, v2, v0, p1}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    goto :goto_4f

    .line 216
    :cond_4c
    invoke-virtual {p2, p1}, Landroid/widget/EditText;->append(Ljava/lang/CharSequence;)V

    .line 217
    :goto_4f
    return-void

    .line 212
    :cond_50
    :goto_50
    return-void
.end method

.method private touch(Landroid/view/View;I)V
    .registers 11

    .line 171
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 172
    if-nez p2, :cond_8

    iput-wide v2, p0, Lcom/kannova/app/AirInput;->start:J

    .line 173
    :cond_8
    iget-wide v0, p0, Lcom/kannova/app/AirInput;->start:J

    invoke-direct {p0, p1}, Lcom/kannova/app/AirInput;->localX(Landroid/view/View;)F

    move-result v5

    invoke-direct {p0, p1}, Lcom/kannova/app/AirInput;->localY(Landroid/view/View;)F

    move-result v6

    const/4 v7, 0x0

    move v4, p2

    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p2

    .line 174
    const/16 v0, 0x1002

    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->setSource(I)V

    .line 175
    :try_start_1d
    invoke-virtual {p1, p2}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_24

    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    .line 176
    return-void

    .line 175
    :catchall_24
    move-exception p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    throw p1
.end method


# virtual methods
.method accept(Ljava/lang/String;)V
    .registers 20

    .line 244
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "fullscreen"

    const-string v4, "text"

    const-string v5, "move"

    if-eqz v2, :cond_4e1

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x2000

    if-le v6, v7, :cond_16

    goto/16 :goto_4e1

    .line 246
    :cond_16
    :try_start_16
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 247
    const-string v7, "op"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 248
    const-string v8, "hide"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2d

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    return-void

    .line 249
    :cond_2d
    invoke-direct/range {p0 .. p0}, Lcom/kannova/app/AirInput;->target()Landroid/view/View;

    move-result-object v8

    .line 250
    if-nez v8, :cond_37

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    return-void

    .line 251
    :cond_37
    iget-object v9, v1, Lcom/kannova/app/AirInput;->host:Landroid/view/View;

    if-eqz v9, :cond_3f

    iget-object v9, v1, Lcom/kannova/app/AirInput;->host:Landroid/view/View;

    if-ne v9, v8, :cond_4f

    :cond_3f
    iget-object v9, v1, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    if-eqz v9, :cond_47

    iget-object v9, v1, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    if-ne v9, v8, :cond_4f

    :cond_47
    iget-object v9, v1, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-eqz v9, :cond_52

    iget-object v9, v1, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-eq v9, v8, :cond_52

    :cond_4f
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    .line 252
    :cond_52
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const/4 v10, 0x0

    if-nez v9, :cond_73

    .line 253
    invoke-direct {v1, v10}, Lcom/kannova/app/AirInput;->flush(Z)V

    .line 254
    iget-object v9, v1, Lcom/kannova/app/AirInput;->hoverTarget:Landroid/view/View;

    if-eqz v9, :cond_6c

    iget-object v9, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v9, v9, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v11, v1, Lcom/kannova/app/AirInput;->endHover:Ljava/lang/Runnable;

    invoke-virtual {v9, v11}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct/range {p0 .. p0}, Lcom/kannova/app/AirInput;->finishHover()V

    .line 255
    :cond_6c
    invoke-direct/range {p0 .. p0}, Lcom/kannova/app/AirInput;->target()Landroid/view/View;

    move-result-object v9

    if-eq v8, v9, :cond_73

    return-void

    .line 257
    :cond_73
    iget-object v9, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v9, v9, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    .line 258
    iget-object v11, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v11}, Lcom/kannova/app/LegacyDialogs;->focused(Lcom/kannova/app/MainActivity;)Landroid/app/Dialog;

    move-result-object v11

    if-eqz v11, :cond_81

    const/4 v11, 0x1

    goto :goto_82

    :cond_81
    move v11, v10

    .line 259
    :goto_82
    if-eqz v11, :cond_8b

    invoke-static {v7}, Lcom/kannova/app/LegacyDialogs;->allowRemoteOp(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_8b

    return-void

    .line 260
    :cond_8b
    if-nez v11, :cond_9f

    if-nez v9, :cond_9f

    iget-object v13, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v13, v13, Lcom/kannova/app/MainActivity;->inMenu:Z

    if-nez v13, :cond_9f

    iget-object v13, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v13}, Lcom/kannova/app/MainActivity;->hasWindowFocus()Z

    move-result v13

    if-eqz v13, :cond_9f

    const/4 v13, 0x1

    goto :goto_a0

    :cond_9f
    move v13, v10

    .line 261
    :goto_a0
    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v14
    :try_end_a4
    .catch Lorg/json/JSONException; {:try_start_16 .. :try_end_a4} :catch_4dc
    .catch Ljava/lang/SecurityException; {:try_start_16 .. :try_end_a4} :catch_4da

    const-string v10, "main"

    const-string v12, "amount"

    const-string v15, "url"

    move-object/from16 v16, v5

    const-string v5, "top"

    const-string v2, "zoomIn"

    move-object/from16 v17, v8

    const/4 v8, 0x3

    sparse-switch v14, :sswitch_data_4e2

    move-object/from16 v3, v17

    goto/16 :goto_3d6

    :sswitch_ba
    :try_start_ba
    const-string v2, "historyBack"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c4

    goto/16 :goto_20f

    .line 332
    :cond_c4
    if-eqz v13, :cond_ec

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v2, :cond_ec

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v2, :cond_ec

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v2, :cond_ec

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2}, Lcom/kannova/app/GeckoBrowser;->canGoBack()Z

    move-result v2

    if-eqz v2, :cond_ec

    .line 333
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2}, Lcom/kannova/app/GeckoBrowser;->goBack()V

    .line 335
    :cond_ec
    return-void

    .line 261
    :sswitch_ed
    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f5

    goto/16 :goto_24a

    .line 315
    :cond_f5
    if-eqz v13, :cond_119

    .line 316
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    .line 317
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-eqz v2, :cond_108

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    const-string v3, "The native player is already fullscreen."

    invoke-virtual {v2, v3}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_119

    .line 318
    :cond_108
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-eqz v2, :cond_114

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->exitWebFullscreen()V

    goto :goto_119

    .line 319
    :cond_114
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2, v3}, Lcom/kannova/app/MainActivity;->videoAction(Ljava/lang/String;)V

    .line 321
    :cond_119
    :goto_119
    return-void

    .line 261
    :sswitch_11a
    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_122

    goto/16 :goto_26d

    .line 277
    :cond_122
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v2}, Lcom/kannova/app/AirUi39a;->remoteTyping(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v9}, Lcom/kannova/app/AirInput;->text(Ljava/lang/String;Lcom/kannova/app/ControlCenter;)V

    return-void

    .line 261
    :sswitch_12f
    const-string v2, "tabs"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_139

    goto/16 :goto_24a

    .line 352
    :cond_139
    if-eqz v13, :cond_143

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->tabsMenu()V

    .line 353
    :cond_143
    return-void

    .line 261
    :sswitch_144
    const-string v2, "menu"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_14e

    goto/16 :goto_26d

    .line 263
    :cond_14e
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    .line 264
    if-nez v9, :cond_159

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->master()V

    goto :goto_169

    .line 266
    :cond_159
    iget-object v2, v9, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 267
    invoke-virtual {v9}, Lcom/kannova/app/ControlCenter;->closeAll()V

    .line 268
    if-nez v2, :cond_169

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->master()V

    .line 270
    :cond_169
    :goto_169
    return-void

    .line 261
    :sswitch_16a
    const-string v2, "home"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_174

    goto/16 :goto_24a

    .line 285
    :cond_174
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_181

    const-string v2, "https://www.amazon.ca/"

    goto :goto_185

    :cond_181
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    .line 286
    :goto_185
    if-eqz v2, :cond_194

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    if-eqz v9, :cond_18f

    invoke-virtual {v9}, Lcom/kannova/app/ControlCenter;->closeAll()V

    :cond_18f
    iget-object v3, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v3, v2}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    .line 287
    :cond_194
    return-void

    .line 261
    :sswitch_195
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_339

    goto/16 :goto_26d

    :sswitch_19d
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_357

    goto/16 :goto_24a

    :sswitch_1a5
    const-string v2, "key"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1ae

    goto :goto_20f

    .line 272
    :cond_1ae
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v2}, Lcom/kannova/app/AirUi39a;->remoteTyping(Lcom/kannova/app/MainActivity;)V

    .line 273
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    .line 274
    const-string v2, "code"

    const/4 v3, -0x1

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-direct {v1, v2, v9}, Lcom/kannova/app/AirInput;->key(ILcom/kannova/app/ControlCenter;)V

    .line 275
    return-void

    .line 261
    :sswitch_1c1
    const-string v3, "zoomOut"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_217

    goto/16 :goto_24a

    :sswitch_1cb
    const-string v2, "menuOpen"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1d5

    goto/16 :goto_26d

    .line 342
    :cond_1d5
    if-nez v11, :cond_1f2

    .line 343
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    .line 344
    if-nez v9, :cond_1e2

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->master()V

    goto :goto_1f2

    .line 345
    :cond_1e2
    iget-object v2, v9, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1f2

    invoke-virtual {v9}, Lcom/kannova/app/ControlCenter;->closeAll()V

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->master()V

    .line 347
    :cond_1f2
    :goto_1f2
    return-void

    .line 261
    :sswitch_1f3
    const-string v2, "panelDismiss"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1fc

    goto :goto_24a

    .line 349
    :cond_1fc
    if-nez v11, :cond_206

    if-eqz v9, :cond_206

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    invoke-virtual {v9}, Lcom/kannova/app/ControlCenter;->closeAll()V

    .line 350
    :cond_206
    return-void

    .line 261
    :sswitch_207
    const-string v2, "forward"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2fd

    :goto_20f
    goto :goto_26d

    :sswitch_210
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_217

    goto :goto_24a

    .line 327
    :cond_217
    if-eqz v13, :cond_240

    iget-object v3, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v3, v3, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v3, :cond_240

    iget-object v3, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v3, v3, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v3, :cond_240

    iget-object v3, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v3, v3, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v3, :cond_240

    .line 328
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_239

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2}, Lcom/kannova/app/GeckoBrowser;->zoomIn()V

    goto :goto_240

    :cond_239
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2}, Lcom/kannova/app/GeckoBrowser;->zoomOut()V

    .line 330
    :cond_240
    :goto_240
    return-void

    .line 261
    :sswitch_241
    const/4 v3, -0x1

    const-string v2, "volume"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_24b

    :goto_24a
    goto :goto_26d

    .line 289
    :cond_24b
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    const-class v4, Landroid/media/AudioManager;

    invoke-virtual {v2, v4}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/AudioManager;

    .line 290
    if-eqz v2, :cond_264

    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_25f

    const/4 v15, 0x1

    goto :goto_260

    :cond_25f
    move v15, v3

    :goto_260
    const/4 v3, 0x1

    invoke-virtual {v2, v8, v15, v3}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    .line 291
    :cond_264
    return-void

    .line 261
    :sswitch_265
    const-string v2, "scroll"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_271

    :goto_26d
    move-object/from16 v3, v17

    goto/16 :goto_3d6

    .line 293
    :cond_271
    const-wide/16 v2, 0x0

    invoke-virtual {v6, v12, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    const v7, 0x3e19999a    # 0.15f

    invoke-static {v4, v5, v7}, Lcom/kannova/app/InputPolicy;->fraction(DF)F

    move-result v4

    .line 294
    const-string v5, "horizontal"

    invoke-virtual {v6, v5, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    invoke-static {v2, v3, v7}, Lcom/kannova/app/InputPolicy;->fraction(DF)F

    move-result v2

    .line 295
    if-nez v11, :cond_293

    if-eqz v9, :cond_28d

    goto :goto_293

    .line 298
    :cond_28d
    if-eqz v13, :cond_292

    invoke-direct {v1, v2, v4}, Lcom/kannova/app/AirInput;->scrollWebsite(FF)V

    :cond_292
    :goto_292
    goto :goto_2bb

    .line 296
    :cond_293
    :goto_293
    move-object/from16 v3, v17

    invoke-direct {v1, v3, v2, v4}, Lcom/kannova/app/AirInput;->scrollNative(Landroid/view/View;FF)Z

    move-result v2

    if-nez v2, :cond_2bb

    if-nez v11, :cond_2bb

    if-eqz v9, :cond_2bb

    iget-object v2, v9, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    if-eqz v2, :cond_2bb

    const/4 v2, 0x0

    cmpl-float v2, v4, v2

    if-eqz v2, :cond_2bb

    .line 297
    iget-object v2, v9, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    iget-object v3, v9, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    invoke-virtual {v3}, Lcom/kannova/app/ControlCenter$CappedScroll;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Lcom/kannova/app/ControlCenter$CappedScroll;->smoothScrollBy(II)V

    goto :goto_292

    .line 299
    :cond_2bb
    :goto_2bb
    return-void

    .line 261
    :sswitch_2bc
    move-object/from16 v3, v17

    const-string v2, "historyForward"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2c8

    goto/16 :goto_3c9

    .line 337
    :cond_2c8
    if-eqz v13, :cond_2f0

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v2, :cond_2f0

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v2, :cond_2f0

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v2, :cond_2f0

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2}, Lcom/kannova/app/GeckoBrowser;->canGoForward()Z

    move-result v2

    if-eqz v2, :cond_2f0

    .line 338
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2}, Lcom/kannova/app/GeckoBrowser;->goForward()V

    .line 340
    :cond_2f0
    return-void

    .line 261
    :sswitch_2f1
    move-object/from16 v3, v17

    const-string v2, "rewind"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2fd

    goto/16 :goto_3c9

    .line 312
    :cond_2fd
    if-eqz v13, :cond_307

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2, v7}, Lcom/kannova/app/MainActivity;->videoAction(Ljava/lang/String;)V

    .line 313
    :cond_307
    return-void

    .line 261
    :sswitch_308
    move-object/from16 v3, v17

    const-string v2, "reload"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_314

    goto/16 :goto_3c9

    .line 282
    :cond_314
    if-eqz v13, :cond_32c

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v2, :cond_32c

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v2, :cond_32c

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2}, Lcom/kannova/app/GeckoBrowser;->reload()V

    .line 283
    :cond_32c
    return-void

    .line 261
    :sswitch_32d
    move-object/from16 v3, v17

    const-string v2, "urlField"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_339

    goto/16 :goto_3c9

    .line 279
    :cond_339
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v2}, Lcom/kannova/app/AirUi39a;->remoteTyping(Lcom/kannova/app/MainActivity;)V

    .line 280
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v6, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/kannova/app/AirUi39a;->stageUrl(Lcom/kannova/app/MainActivity;Ljava/lang/String;)Z

    return-void

    .line 261
    :sswitch_34b
    move-object/from16 v3, v17

    const-string v2, "bottom"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_357

    goto/16 :goto_3c9

    .line 302
    :cond_357
    if-eqz v11, :cond_35a

    return-void

    .line 303
    :cond_35a
    if-eqz v9, :cond_371

    iget-object v2, v9, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    if-eqz v2, :cond_371

    .line 304
    iget-object v2, v9, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_36b

    const/16 v3, 0x21

    goto :goto_36d

    :cond_36b
    const/16 v3, 0x82

    :goto_36d
    invoke-virtual {v2, v3}, Lcom/kannova/app/ControlCenter$CappedScroll;->fullScroll(I)Z

    goto :goto_3bd

    .line 305
    :cond_371
    if-eqz v13, :cond_3bd

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v2, :cond_3bd

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v2, :cond_3bd

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v2, :cond_3bd

    .line 306
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v3, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v3, v3, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-direct {v1, v3}, Lcom/kannova/app/AirInput;->localX(Landroid/view/View;)F

    move-result v3

    iget-object v4, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v4, v4, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    .line 307
    iget-object v4, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v4, v4, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-direct {v1, v4}, Lcom/kannova/app/AirInput;->localY(Landroid/view/View;)F

    move-result v4

    iget-object v5, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v5, v5, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v5

    const/4 v6, 0x1

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 306
    move-object/from16 v5, p1

    invoke-virtual {v2, v7, v3, v4, v5}, Lcom/kannova/app/GeckoBrowser;->panelBoundary(Ljava/lang/String;FFLjava/lang/String;)Z

    goto :goto_3be

    .line 305
    :cond_3bd
    :goto_3bd
    nop

    .line 309
    :goto_3be
    return-void

    .line 261
    :sswitch_3bf
    move-object/from16 v3, v17

    const-string v2, "playpause"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3ca

    :goto_3c9
    goto :goto_3d6

    .line 323
    :cond_3ca
    if-eqz v13, :cond_3d5

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    const/16 v2, 0x55

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/kannova/app/AirInput;->key(ILcom/kannova/app/ControlCenter;)V

    .line 324
    :cond_3d5
    return-void

    .line 357
    :goto_3d6
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget v2, v2, Lcom/kannova/app/MainActivity;->mode:I

    if-lt v2, v8, :cond_3e0

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    return-void

    .line 358
    :cond_3e0
    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_53c

    :goto_3e7
    goto/16 :goto_4d9

    :sswitch_3e9
    const-string v2, "click"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3f2

    goto :goto_3e7

    .line 379
    :cond_3f2
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v2}, Lcom/kannova/app/AirUi39a;->remoteTyping(Lcom/kannova/app/MainActivity;)V

    .line 380
    iget-object v2, v1, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-eqz v2, :cond_3fc

    return-void

    .line 381
    :cond_3fc
    if-nez v9, :cond_411

    if-nez v11, :cond_411

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->overEdge()Z

    move-result v2

    if-eqz v2, :cond_411

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->master()V

    return-void

    .line 382
    :cond_411
    const/4 v2, 0x0

    invoke-direct {v1, v3, v2}, Lcom/kannova/app/AirInput;->touch(Landroid/view/View;I)V

    .line 383
    invoke-direct/range {p0 .. p0}, Lcom/kannova/app/AirInput;->target()Landroid/view/View;

    move-result-object v2

    if-ne v2, v3, :cond_421

    const/4 v2, 0x1

    invoke-direct {v1, v3, v2}, Lcom/kannova/app/AirInput;->touch(Landroid/view/View;I)V

    goto/16 :goto_4d5

    .line 384
    :cond_421
    invoke-virtual {v3}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_4d5

    invoke-direct {v1, v3, v8}, Lcom/kannova/app/AirInput;->touch(Landroid/view/View;I)V

    .line 385
    goto/16 :goto_4d5

    .line 358
    :sswitch_42c
    move-object/from16 v2, v16

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_435

    goto :goto_3e7

    .line 360
    :cond_435
    const-string v2, "x"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v4

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v4, v5, v2}, Lcom/kannova/app/InputPolicy;->fraction(DF)F

    move-result v4

    .line 361
    const-string v5, "y"

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-static {v5, v6, v2}, Lcom/kannova/app/InputPolicy;->fraction(DF)F

    move-result v2

    .line 362
    iget v5, v1, Lcom/kannova/app/AirInput;->pendingX:F

    add-float/2addr v5, v4

    iput v5, v1, Lcom/kannova/app/AirInput;->pendingX:F

    iget v4, v1, Lcom/kannova/app/AirInput;->pendingY:F

    add-float/2addr v4, v2

    iput v4, v1, Lcom/kannova/app/AirInput;->pendingY:F

    .line 363
    iget-object v2, v1, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    if-nez v2, :cond_460

    iput-object v3, v1, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    iget-object v2, v1, Lcom/kannova/app/AirInput;->frame:Ljava/lang/Runnable;

    invoke-virtual {v3, v2}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 364
    :cond_460
    return-void

    .line 358
    :sswitch_461
    const-string v2, "down"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_46b

    goto/16 :goto_3e7

    .line 370
    :cond_46b
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v2}, Lcom/kannova/app/AirUi39a;->remoteTyping(Lcom/kannova/app/MainActivity;)V

    .line 371
    iget-object v2, v1, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-nez v2, :cond_4d5

    iput-object v3, v1, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    const/4 v2, 0x0

    invoke-direct {v1, v3, v2}, Lcom/kannova/app/AirInput;->touch(Landroid/view/View;I)V

    .line 372
    goto :goto_4d5

    .line 358
    :sswitch_47b
    const-string v2, "up"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_485

    goto/16 :goto_3e7

    .line 374
    :cond_485
    iget-object v2, v1, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-nez v2, :cond_48a

    return-void

    .line 375
    :cond_48a
    const/4 v2, 0x0

    iput-object v2, v1, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    .line 376
    const/4 v2, 0x1

    invoke-direct {v1, v3, v2}, Lcom/kannova/app/AirInput;->touch(Landroid/view/View;I)V

    .line 377
    goto :goto_4d5

    .line 358
    :sswitch_492
    const-string v2, "center"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_49c

    goto/16 :goto_3e7

    .line 366
    :cond_49c
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    .line 367
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v4, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v4, v4, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    iput v4, v2, Lcom/kannova/app/MainActivity;->x:F

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v4, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v4, v4, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v5

    iput v4, v2, Lcom/kannova/app/MainActivity;->y:F

    .line 368
    goto :goto_4d5

    .line 358
    :sswitch_4be
    const-string v2, "rightclick"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4c8

    goto/16 :goto_3e7

    .line 387
    :cond_4c8
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v2}, Lcom/kannova/app/AirUi39a;->remoteTyping(Lcom/kannova/app/MainActivity;)V

    .line 388
    iget-object v2, v1, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-nez v2, :cond_4d5

    invoke-direct {v1, v3}, Lcom/kannova/app/AirInput;->rightClick(Landroid/view/View;)V

    .line 389
    nop

    .line 392
    :cond_4d5
    :goto_4d5
    invoke-direct {v1, v3}, Lcom/kannova/app/AirInput;->reveal(Landroid/view/View;)V
    :try_end_4d8
    .catch Lorg/json/JSONException; {:try_start_ba .. :try_end_4d8} :catch_4dc
    .catch Ljava/lang/SecurityException; {:try_start_ba .. :try_end_4d8} :catch_4da

    .line 393
    goto :goto_4e0

    .line 390
    :goto_4d9
    return-void

    .line 393
    :catch_4da
    move-exception v0

    goto :goto_4dd

    :catch_4dc
    move-exception v0

    :goto_4dd
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    .line 394
    :goto_4e0
    return-void

    .line 244
    :cond_4e1
    :goto_4e1
    return-void

    :sswitch_data_4e2
    .sparse-switch
        -0x6f0184be -> :sswitch_3bf
        -0x527265d5 -> :sswitch_34b
        -0x3b390735 -> :sswitch_32d
        -0x37b57e67 -> :sswitch_308
        -0x37b09345 -> :sswitch_2f1
        -0x371e486f -> :sswitch_2bc
        -0x361a1933 -> :sswitch_265
        -0x305518e6 -> :sswitch_241
        -0x29807ba8 -> :sswitch_210
        -0x285c6d3b -> :sswitch_207
        -0x27364c1a -> :sswitch_1f3
        -0x23ff17b7 -> :sswitch_1cb
        -0x68ee185 -> :sswitch_1c1
        0x19e5f -> :sswitch_1a5
        0x1c155 -> :sswitch_19d
        0x1c56f -> :sswitch_195
        0x30f4df -> :sswitch_16a
        0x33155f -> :sswitch_144
        0x36337e -> :sswitch_12f
        0x36452d -> :sswitch_11a
        0x68f7bbb -> :sswitch_ed
        0x14f2f39b -> :sswitch_ba
    .end sparse-switch

    :sswitch_data_53c
    .sparse-switch
        -0x52810b14 -> :sswitch_4be
        -0x514d33ab -> :sswitch_492
        0xe9b -> :sswitch_47b
        0x2f24a2 -> :sswitch_461
        0x333bd1 -> :sswitch_42c
        0x5a5c588 -> :sswitch_3e9
    .end sparse-switch
.end method

.method cancel()V
    .registers 4

    .line 104
    iget-object v0, p0, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    iget-object v1, p0, Lcom/kannova/app/AirInput;->frame:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 105
    :cond_b
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    .line 106
    const/4 v1, 0x0

    iput v1, p0, Lcom/kannova/app/AirInput;->pendingY:F

    iput v1, p0, Lcom/kannova/app/AirInput;->pendingX:F

    .line 107
    iget-object v1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v1, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/kannova/app/AirInput;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 108
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/kannova/app/AirInput;->lastHover:J

    iput-wide v1, p0, Lcom/kannova/app/AirInput;->hideAt:J

    .line 109
    invoke-direct {p0}, Lcom/kannova/app/AirInput;->stopHover()V

    .line 110
    iget-object v1, p0, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    .line 111
    iput-object v0, p0, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    .line 112
    if-eqz v1, :cond_35

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_35

    const/4 v0, 0x3

    invoke-direct {p0, v1, v0}, Lcom/kannova/app/AirInput;->touch(Landroid/view/View;I)V

    .line 113
    :cond_35
    invoke-direct {p0}, Lcom/kannova/app/AirInput;->removeOverlay()V

    .line 114
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/AirInput;->visible:Z

    .line 115
    return-void
.end method

.method synthetic lambda$1$com-kannova-app-AirInput()V
    .registers 2

    .line 19
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/kannova/app/AirInput;->flush(Z)V

    return-void
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 78
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 3

    .line 79
    iget-object v0, p0, Lcom/kannova/app/AirInput;->host:Landroid/view/View;

    if-ne v0, p1, :cond_7

    invoke-virtual {p0}, Lcom/kannova/app/AirInput;->cancel()V

    :cond_7
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .registers 2

    .line 80
    if-nez p1, :cond_5

    invoke-virtual {p0}, Lcom/kannova/app/AirInput;->cancel()V

    :cond_5
    return-void
.end method
