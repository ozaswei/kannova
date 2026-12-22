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

.field private final frame:Ljava/lang/Runnable;

.field private host:Landroid/view/View;

.field private overlayHost:Landroid/view/View;

.field private pending:Landroid/view/View;

.field private pendingX:F

.field private pendingY:F

.field private start:J

.field private final timeout:Ljava/lang/Runnable;

.field visible:Z


# direct methods
.method public static synthetic $r8$lambda$m7fPKzffVmE2Vzh8shA3t17zTSw(Lcom/kannova/app/AirInput;)V
    .registers 1

    invoke-direct {p0}, Lcom/kannova/app/AirInput;->flush()V

    return-void
.end method

.method constructor <init>(Lcom/kannova/app/MainActivity;)V
    .registers 4

    .line 27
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
    new-instance v0, Lcom/kannova/app/AirInput$Cursor;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/kannova/app/AirInput$Cursor;-><init>(Lcom/kannova/app/AirInput$Cursor;)V

    iput-object v0, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    .line 27
    iput-object p1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    return-void
.end method

.method private flush()V
    .registers 11

    .line 123
    iget-object v0, p0, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    .line 124
    if-nez v0, :cond_5

    return-void

    .line 125
    :cond_5
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    .line 126
    iget-object v1, p0, Lcom/kannova/app/AirInput;->frame:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 127
    invoke-direct {p0}, Lcom/kannova/app/AirInput;->target()Landroid/view/View;

    move-result-object v1

    if-ne v0, v1, :cond_7d

    iget-object v1, p0, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-eqz v1, :cond_1c

    iget-object v1, p0, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-eq v1, v0, :cond_1c

    goto :goto_7d

    .line 128
    :cond_1c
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

    .line 129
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

    .line 130
    const/4 v1, 0x0

    iput v1, p0, Lcom/kannova/app/AirInput;->pendingY:F

    iput v1, p0, Lcom/kannova/app/AirInput;->pendingX:F

    .line 131
    iget-object v1, p0, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-eqz v1, :cond_56

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Lcom/kannova/app/AirInput;->touch(Landroid/view/View;I)V

    goto :goto_74

    .line 133
    :cond_56
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 134
    invoke-direct {p0, v0}, Lcom/kannova/app/AirInput;->localX(Landroid/view/View;)F

    move-result v7

    invoke-direct {p0, v0}, Lcom/kannova/app/AirInput;->localY(Landroid/view/View;)F

    move-result v8

    const/4 v9, 0x0

    const/4 v6, 0x7

    move-wide v2, v4

    invoke-static/range {v2 .. v9}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v1

    .line 135
    const/16 v2, 0x2002

    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->setSource(I)V

    .line 136
    :try_start_6e
    invoke-virtual {v0, v1}, Landroid/view/View;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    :try_end_71
    .catchall {:try_start_6e .. :try_end_71} :catchall_78

    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    .line 138
    :goto_74
    invoke-direct {p0, v0}, Lcom/kannova/app/AirInput;->reveal(Landroid/view/View;)V

    .line 139
    return-void

    .line 136
    :catchall_78
    move-exception v0

    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    throw v0

    .line 127
    :cond_7d
    :goto_7d
    invoke-virtual {p0}, Lcom/kannova/app/AirInput;->cancel()V

    return-void
.end method

.method private highlight(Z)V
    .registers 3

    .line 71
    iget-boolean v0, p0, Lcom/kannova/app/AirInput;->edgeHighlighted:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 72
    :cond_5
    iput-boolean p1, p0, Lcom/kannova/app/AirInput;->edgeHighlighted:Z

    .line 73
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    if-eqz v0, :cond_22

    .line 74
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setHovered(Z)V

    .line 77
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setPressed(Z)V

    .line 78
    iget-object p1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->invalidate()V

    .line 80
    :cond_22
    return-void
.end method

.method private key(ILcom/kannova/app/ControlCenter;)V
    .registers 25

    .line 161
    move-object/from16 v0, p0

    move/from16 v14, p1

    move-object/from16 v15, p2

    invoke-static/range {p1 .. p1}, Lcom/kannova/app/InputPolicy;->key(I)Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    .line 162
    :cond_d
    iget-object v1, v0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v1, v14}, Lcom/kannova/app/LegacyDialogs;->key(Lcom/kannova/app/MainActivity;I)Z

    move-result v1

    if-eqz v1, :cond_16

    return-void

    .line 163
    :cond_16
    const/4 v1, 0x4

    if-ne v14, v1, :cond_1f

    iget-object v1, v0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->onBackPressed()V

    return-void

    .line 164
    :cond_1f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v16

    .line 165
    if-eqz v15, :cond_32

    iget-object v1, v15, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_32

    iget-object v1, v15, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->requestFocusFromTouch()Z

    .line 166
    :cond_32
    const/4 v13, 0x0

    move v12, v13

    :goto_34
    const/4 v1, 0x1

    if-le v12, v1, :cond_60

    .line 170
    if-eqz v15, :cond_5f

    iget-object v1, v0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v1, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-ne v15, v1, :cond_5f

    const/16 v1, 0x13

    if-lt v14, v1, :cond_5f

    const/16 v1, 0x16

    if-gt v14, v1, :cond_5f

    .line 171
    iget-object v1, v15, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    .line 172
    if-eqz v1, :cond_5f

    new-instance v2, Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-direct {v2, v13, v13, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v1, v2, v13}, Landroid/view/View;->requestRectangleOnScreen(Landroid/graphics/Rect;Z)Z

    .line 174
    :cond_5f
    return-void

    .line 167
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

    .line 168
    if-eqz v15, :cond_8f

    iget-object v1, v15, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    move-object/from16 v2, v21

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    goto :goto_96

    :cond_8f
    move-object/from16 v2, v21

    iget-object v1, v0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1, v2}, Lcom/kannova/app/MainActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 166
    :goto_96
    add-int/lit8 v12, v20, 0x1

    move/from16 v13, v18

    goto :goto_34
.end method

.method private localX(Landroid/view/View;)F
    .registers 4

    .line 93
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

    .line 94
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

    .line 60
    iget-object v0, p0, Lcom/kannova/app/AirInput;->host:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 61
    :cond_5
    iget-object v0, p0, Lcom/kannova/app/AirInput;->host:Landroid/view/View;

    .line 62
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/kannova/app/AirInput;->host:Landroid/view/View;

    .line 63
    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 64
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 65
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnWindowFocusChangeListener(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V

    .line 66
    :cond_1e
    iget-object v0, p0, Lcom/kannova/app/AirInput;->overlayHost:Landroid/view/View;

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/kannova/app/AirInput;->overlayHost:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object v0

    iget-object v2, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    invoke-virtual {v0, v2}, Landroid/view/ViewOverlay;->remove(Landroid/graphics/drawable/Drawable;)V

    .line 67
    :cond_2d
    iput-object v1, p0, Lcom/kannova/app/AirInput;->overlayHost:Landroid/view/View;

    .line 68
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/kannova/app/AirInput;->highlight(Z)V

    .line 69
    return-void
.end method

.method private reveal(Landroid/view/View;)V
    .registers 7

    .line 96
    invoke-direct {p0}, Lcom/kannova/app/AirInput;->target()Landroid/view/View;

    move-result-object v0

    if-ne v0, p1, :cond_102

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_102

    .line 97
    :cond_e
    iget-object v0, p0, Lcom/kannova/app/AirInput;->host:Landroid/view/View;

    const/4 v1, 0x0

    if-eq v0, p1, :cond_66

    .line 98
    invoke-direct {p0}, Lcom/kannova/app/AirInput;->removeOverlay()V

    .line 99
    iput-object p1, p0, Lcom/kannova/app/AirInput;->host:Landroid/view/View;

    .line 100
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->hidePointer()V

    .line 101
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->hidePointer:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 102
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    const-string v2, "clear"

    invoke-virtual {v0, v2, v1}, Lcom/kannova/app/GeckoBrowser;->navigate(Ljava/lang/String;I)Z

    .line 103
    :cond_37
    invoke-virtual {p1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 104
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnWindowFocusChangeListener(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V

    .line 105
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

    .line 106
    iget-object p1, p0, Lcom/kannova/app/AirInput;->overlayHost:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object p1

    iget-object v0, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    invoke-virtual {p1, v0}, Landroid/view/ViewOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    .line 108
    :cond_66
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/kannova/app/AirInput;->visible:Z

    .line 109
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

    .line 110
    iget-object v0, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    iget-object v2, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v2, v3}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v2

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lcom/kannova/app/AirInput$Cursor;->border:I

    .line 111
    iget-object v0, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    iget-object v2, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget v2, v2, Lcom/kannova/app/MainActivity;->cursorColor:I

    iput v2, v0, Lcom/kannova/app/AirInput$Cursor;->color:I

    .line 112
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

    .line 113
    iget-object v0, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    iget-boolean v1, p0, Lcom/kannova/app/AirInput;->edgeHighlighted:Z

    iput-boolean v1, v0, Lcom/kannova/app/AirInput$Cursor;->halo:Z

    .line 114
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

    .line 115
    iget-object p1, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    sub-int v3, v0, v2

    sub-int v4, v1, v2

    add-int/2addr v0, v2

    add-int/2addr v1, v2

    invoke-virtual {p1, v3, v4, v0, v1}, Lcom/kannova/app/AirInput$Cursor;->setBounds(IIII)V

    .line 116
    iget-object p1, p0, Lcom/kannova/app/AirInput;->cursor:Lcom/kannova/app/AirInput$Cursor;

    invoke-virtual {p1}, Lcom/kannova/app/AirInput$Cursor;->invalidateSelf()V

    .line 119
    iget-object p1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/kannova/app/AirInput;->timeout:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 120
    iget-object p1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/kannova/app/AirInput;->timeout:Ljava/lang/Runnable;

    const-wide/16 v1, 0x2904

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 121
    return-void

    .line 96
    :cond_102
    :goto_102
    invoke-virtual {p0}, Lcom/kannova/app/AirInput;->cancel()V

    return-void
.end method

.method private rightClick(Landroid/view/View;)V
    .registers 27

    .line 148
    move-object/from16 v0, p1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v17

    .line 149
    new-instance v15, Landroid/view/MotionEvent$PointerProperties;

    invoke-direct {v15}, Landroid/view/MotionEvent$PointerProperties;-><init>()V

    .line 150
    const/4 v14, 0x0

    iput v14, v15, Landroid/view/MotionEvent$PointerProperties;->id:I

    const/4 v1, 0x3

    iput v1, v15, Landroid/view/MotionEvent$PointerProperties;->toolType:I

    .line 151
    new-instance v13, Landroid/view/MotionEvent$PointerCoords;

    invoke-direct {v13}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    .line 152
    invoke-direct/range {p0 .. p1}, Lcom/kannova/app/AirInput;->localX(Landroid/view/View;)F

    move-result v1

    iput v1, v13, Landroid/view/MotionEvent$PointerCoords;->x:F

    invoke-direct/range {p0 .. p1}, Lcom/kannova/app/AirInput;->localY(Landroid/view/View;)F

    move-result v1

    iput v1, v13, Landroid/view/MotionEvent$PointerCoords;->y:F

    .line 153
    move v12, v14

    :goto_23
    const/4 v1, 0x1

    if-gt v12, v1, :cond_7b

    invoke-direct/range {p0 .. p0}, Lcom/kannova/app/AirInput;->target()Landroid/view/View;

    move-result-object v1

    if-eq v0, v1, :cond_2d

    goto :goto_7b

    .line 154
    :cond_2d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 155
    filled-new-array {v15}, [Landroid/view/MotionEvent$PointerProperties;

    move-result-object v7

    filled-new-array {v13}, [Landroid/view/MotionEvent$PointerCoords;

    move-result-object v8

    .line 156
    if-nez v12, :cond_3e

    const/4 v1, 0x2

    move v10, v1

    goto :goto_3f

    :cond_3e
    move v10, v14

    .line 154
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

    .line 157
    :try_start_66
    invoke-virtual {v0, v1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_75

    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    .line 153
    add-int/lit8 v12, v23, 0x1

    move/from16 v14, v19

    move-object/from16 v15, v20

    move-object/from16 v13, v24

    goto :goto_23

    .line 157
    :catchall_75
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    throw v2

    .line 159
    :cond_7b
    :goto_7b
    return-void
.end method

.method private scrollNative(Landroid/view/View;FF)Z
    .registers 21

    .line 191
    move/from16 v0, p2

    move/from16 v1, p3

    const/4 v2, 0x0

    cmpl-float v3, v0, v2

    if-nez v3, :cond_f

    cmpl-float v2, v1, v2

    if-nez v2, :cond_f

    const/4 v0, 0x1

    return v0

    .line 192
    :cond_f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 193
    new-instance v2, Landroid/view/MotionEvent$PointerProperties;

    invoke-direct {v2}, Landroid/view/MotionEvent$PointerProperties;-><init>()V

    .line 194
    const/4 v5, 0x0

    iput v5, v2, Landroid/view/MotionEvent$PointerProperties;->id:I

    const/4 v5, 0x3

    iput v5, v2, Landroid/view/MotionEvent$PointerProperties;->toolType:I

    .line 195
    new-instance v5, Landroid/view/MotionEvent$PointerCoords;

    invoke-direct {v5}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    .line 196
    invoke-direct/range {p0 .. p1}, Lcom/kannova/app/AirInput;->localX(Landroid/view/View;)F

    move-result v6

    iput v6, v5, Landroid/view/MotionEvent$PointerCoords;->x:F

    invoke-direct/range {p0 .. p1}, Lcom/kannova/app/AirInput;->localY(Landroid/view/View;)F

    move-result v6

    iput v6, v5, Landroid/view/MotionEvent$PointerCoords;->y:F

    .line 197
    move-object/from16 v15, p0

    iget-object v6, v15, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v6}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v6

    .line 198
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

    .line 199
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

    .line 200
    nop

    .line 201
    filled-new-array {v2}, [Landroid/view/MotionEvent$PointerProperties;

    move-result-object v7

    filled-new-array {v5}, [Landroid/view/MotionEvent$PointerCoords;

    move-result-object v8

    .line 202
    nop

    .line 200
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

    .line 203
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

    .line 206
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

    .line 207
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

    .line 208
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

    .line 209
    iget-object v2, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2, p1, p2, v0, v1}, Lcom/kannova/app/GeckoBrowser;->panelScroll(FFFF)Z

    move-result v0

    if-nez v0, :cond_6d

    .line 210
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

    .line 212
    :cond_6d
    return-void

    .line 206
    :cond_6e
    :goto_6e
    return-void
.end method

.method private target()Landroid/view/View;
    .registers 4

    .line 46
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->blocksRemote(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return-object v1

    .line 47
    :cond_a
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->target(Lcom/kannova/app/MainActivity;)Landroid/view/View;

    move-result-object v0

    .line 48
    if-eqz v0, :cond_13

    return-object v0

    .line 49
    :cond_13
    iget-object v0, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    .line 50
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

    .line 51
    :cond_2e
    iget-object v0, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    .line 52
    if-eqz v0, :cond_4f

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_4f

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-nez v2, :cond_3f

    goto :goto_4f

    .line 53
    :cond_3f
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 54
    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    move-result v2

    if-eqz v2, :cond_4e

    move-object v1, v0

    :cond_4e
    return-object v1

    .line 52
    :cond_4f
    :goto_4f
    return-object v1
.end method

.method private text(Ljava/lang/String;Lcom/kannova/app/ControlCenter;)V
    .registers 6

    .line 176
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x1000

    if-le v0, v1, :cond_9

    return-void

    .line 177
    :cond_9
    if-nez p2, :cond_1d

    .line 178
    iget-object p2, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object p2, p2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p2, p1}, Lcom/kannova/app/GeckoBrowser;->insertText(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1c

    iget-object p1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    const-string p2, "Select a website text field first."

    invoke-virtual {p1, p2}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 179
    :cond_1c
    return-void

    .line 181
    :cond_1d
    iget-object p2, p2, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {p2}, Landroid/app/Dialog;->getCurrentFocus()Landroid/view/View;

    move-result-object p2

    .line 182
    instance-of v0, p2, Landroid/widget/EditText;

    if-eqz v0, :cond_50

    invoke-virtual {p2}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_2e

    goto :goto_50

    .line 183
    :cond_2e
    check-cast p2, Landroid/widget/EditText;

    .line 184
    invoke-virtual {p2}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v0

    invoke-virtual {p2}, Landroid/widget/EditText;->getSelectionEnd()I

    move-result v1

    .line 185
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

    .line 186
    :cond_4c
    invoke-virtual {p2, p1}, Landroid/widget/EditText;->append(Ljava/lang/CharSequence;)V

    .line 187
    :goto_4f
    return-void

    .line 182
    :cond_50
    :goto_50
    return-void
.end method

.method private touch(Landroid/view/View;I)V
    .registers 11

    .line 141
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 142
    if-nez p2, :cond_8

    iput-wide v2, p0, Lcom/kannova/app/AirInput;->start:J

    .line 143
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

    .line 144
    const/16 v0, 0x1002

    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->setSource(I)V

    .line 145
    :try_start_1d
    invoke-virtual {p1, p2}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_24

    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    .line 146
    return-void

    .line 145
    :catchall_24
    move-exception p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    throw p1
.end method


# virtual methods
.method accept(Ljava/lang/String;)V
    .registers 20

    .line 214
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "fullscreen"

    const-string v4, "text"

    const-string v5, "move"

    if-eqz v2, :cond_4b4

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x2000

    if-le v6, v7, :cond_16

    goto/16 :goto_4b4

    .line 216
    :cond_16
    :try_start_16
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 217
    const-string v2, "op"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 218
    const-string v7, "hide"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4a9

    iget-object v7, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v7}, Lcom/kannova/app/LegacyDialogs;->blocksRemote(Lcom/kannova/app/MainActivity;)Z

    move-result v7

    if-eqz v7, :cond_33

    goto/16 :goto_4a9

    .line 219
    :cond_33
    invoke-direct/range {p0 .. p0}, Lcom/kannova/app/AirInput;->target()Landroid/view/View;

    move-result-object v7

    .line 220
    if-nez v7, :cond_3d

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    return-void

    .line 221
    :cond_3d
    iget-object v8, v1, Lcom/kannova/app/AirInput;->host:Landroid/view/View;

    if-eqz v8, :cond_45

    iget-object v8, v1, Lcom/kannova/app/AirInput;->host:Landroid/view/View;

    if-ne v8, v7, :cond_55

    :cond_45
    iget-object v8, v1, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    if-eqz v8, :cond_4d

    iget-object v8, v1, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    if-ne v8, v7, :cond_55

    :cond_4d
    iget-object v8, v1, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-eqz v8, :cond_58

    iget-object v8, v1, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-eq v8, v7, :cond_58

    :cond_55
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    .line 222
    :cond_58
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_61

    invoke-direct/range {p0 .. p0}, Lcom/kannova/app/AirInput;->flush()V

    .line 223
    :cond_61
    invoke-direct/range {p0 .. p0}, Lcom/kannova/app/AirInput;->target()Landroid/view/View;

    move-result-object v8

    if-eq v7, v8, :cond_68

    return-void

    .line 224
    :cond_68
    iget-object v8, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v8, v8, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    .line 225
    iget-object v9, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v9}, Lcom/kannova/app/LegacyDialogs;->focused(Lcom/kannova/app/MainActivity;)Landroid/app/Dialog;

    move-result-object v9

    if-eqz v9, :cond_76

    const/4 v9, 0x1

    goto :goto_77

    :cond_76
    const/4 v9, 0x0

    .line 226
    :goto_77
    if-eqz v9, :cond_80

    invoke-static {v2}, Lcom/kannova/app/LegacyDialogs;->allowRemoteOp(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_80

    return-void

    .line 227
    :cond_80
    if-nez v9, :cond_94

    if-nez v8, :cond_94

    iget-object v12, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v12, v12, Lcom/kannova/app/MainActivity;->inMenu:Z

    if-nez v12, :cond_94

    iget-object v12, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v12}, Lcom/kannova/app/MainActivity;->hasWindowFocus()Z

    move-result v12

    if-eqz v12, :cond_94

    const/4 v12, 0x1

    goto :goto_95

    :cond_94
    const/4 v12, 0x0

    .line 228
    :goto_95
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v13
    :try_end_99
    .catch Lorg/json/JSONException; {:try_start_16 .. :try_end_99} :catch_4af
    .catch Ljava/lang/SecurityException; {:try_start_16 .. :try_end_99} :catch_4ad

    const-string v15, "main"

    const-string v10, "amount"

    const-string v11, "url"

    const-string v14, "top"

    move-object/from16 v16, v5

    const-string v5, "zoomIn"

    move-object/from16 v17, v7

    const/4 v7, 0x3

    sparse-switch v13, :sswitch_data_4b6

    move-object/from16 v3, v17

    goto/16 :goto_3a5

    :sswitch_af
    :try_start_af
    const-string v3, "historyBack"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b9

    goto/16 :goto_263

    .line 296
    :cond_b9
    if-eqz v12, :cond_e1

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v2, :cond_e1

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v2, :cond_e1

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v2, :cond_e1

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2}, Lcom/kannova/app/GeckoBrowser;->canGoBack()Z

    move-result v2

    if-eqz v2, :cond_e1

    .line 297
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2}, Lcom/kannova/app/GeckoBrowser;->goBack()V

    .line 299
    :cond_e1
    return-void

    .line 228
    :sswitch_e2
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_ea

    goto/16 :goto_263

    .line 279
    :cond_ea
    if-eqz v12, :cond_10e

    .line 280
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    .line 281
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-eqz v2, :cond_fd

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    const-string v3, "The native player is already fullscreen."

    invoke-virtual {v2, v3}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_10e

    .line 282
    :cond_fd
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-eqz v2, :cond_109

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->exitWebFullscreen()V

    goto :goto_10e

    .line 283
    :cond_109
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2, v3}, Lcom/kannova/app/MainActivity;->videoAction(Ljava/lang/String;)V

    .line 285
    :cond_10e
    :goto_10e
    return-void

    .line 228
    :sswitch_10f
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_117

    goto/16 :goto_263

    .line 244
    :cond_117
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v2}, Lcom/kannova/app/AirUi39a;->remoteTyping(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v8}, Lcom/kannova/app/AirInput;->text(Ljava/lang/String;Lcom/kannova/app/ControlCenter;)V

    return-void

    .line 228
    :sswitch_124
    const-string v3, "tabs"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12e

    goto/16 :goto_263

    .line 316
    :cond_12e
    if-eqz v12, :cond_138

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->tabsMenu()V

    .line 317
    :cond_138
    return-void

    .line 228
    :sswitch_139
    const-string v3, "menu"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_143

    goto/16 :goto_263

    .line 230
    :cond_143
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    .line 231
    if-nez v8, :cond_14e

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->master()V

    goto :goto_15e

    .line 233
    :cond_14e
    iget-object v2, v8, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 234
    invoke-virtual {v8}, Lcom/kannova/app/ControlCenter;->closeAll()V

    .line 235
    if-nez v2, :cond_15e

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->master()V

    .line 237
    :cond_15e
    :goto_15e
    return-void

    .line 228
    :sswitch_15f
    const-string v3, "home"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_169

    goto/16 :goto_263

    .line 249
    :cond_169
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_176

    const-string v2, "https://www.amazon.ca/"

    goto :goto_17a

    :cond_176
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    .line 250
    :goto_17a
    if-eqz v2, :cond_189

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    if-eqz v8, :cond_184

    invoke-virtual {v8}, Lcom/kannova/app/ControlCenter;->closeAll()V

    :cond_184
    iget-object v3, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v3, v2}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    .line 251
    :cond_189
    return-void

    .line 228
    :sswitch_18a
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_30a

    goto/16 :goto_263

    :sswitch_192
    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_328

    goto :goto_1f0

    :sswitch_199
    const-string v3, "key"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a3

    goto/16 :goto_263

    .line 239
    :cond_1a3
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v2}, Lcom/kannova/app/AirUi39a;->remoteTyping(Lcom/kannova/app/MainActivity;)V

    .line 240
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    .line 241
    const-string v2, "code"

    const/4 v3, -0x1

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-direct {v1, v2, v8}, Lcom/kannova/app/AirInput;->key(ILcom/kannova/app/ControlCenter;)V

    .line 242
    return-void

    .line 228
    :sswitch_1b6
    const-string v3, "zoomOut"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_20d

    goto/16 :goto_263

    :sswitch_1c0
    const-string v3, "menuOpen"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1ca

    goto/16 :goto_263

    .line 306
    :cond_1ca
    if-nez v9, :cond_1e7

    .line 307
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    .line 308
    if-nez v8, :cond_1d7

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->master()V

    goto :goto_1e7

    .line 309
    :cond_1d7
    iget-object v2, v8, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e7

    invoke-virtual {v8}, Lcom/kannova/app/ControlCenter;->closeAll()V

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->master()V

    .line 311
    :cond_1e7
    :goto_1e7
    return-void

    .line 228
    :sswitch_1e8
    const-string v3, "panelDismiss"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1f2

    :goto_1f0
    goto/16 :goto_263

    .line 313
    :cond_1f2
    if-nez v9, :cond_1fc

    if-eqz v8, :cond_1fc

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    invoke-virtual {v8}, Lcom/kannova/app/ControlCenter;->closeAll()V

    .line 314
    :cond_1fc
    return-void

    .line 228
    :sswitch_1fd
    const-string v3, "forward"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2f3

    goto :goto_263

    :sswitch_206
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_20d

    goto :goto_263

    .line 291
    :cond_20d
    if-eqz v12, :cond_236

    iget-object v3, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v3, v3, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v3, :cond_236

    iget-object v3, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v3, v3, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v3, :cond_236

    iget-object v3, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v3, v3, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v3, :cond_236

    .line 292
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22f

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2}, Lcom/kannova/app/GeckoBrowser;->zoomIn()V

    goto :goto_236

    :cond_22f
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2}, Lcom/kannova/app/GeckoBrowser;->zoomOut()V

    .line 294
    :cond_236
    :goto_236
    return-void

    .line 228
    :sswitch_237
    const/4 v3, -0x1

    const-string v4, "volume"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_241

    goto :goto_263

    .line 253
    :cond_241
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    const-class v4, Landroid/media/AudioManager;

    invoke-virtual {v2, v4}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/AudioManager;

    .line 254
    if-eqz v2, :cond_25a

    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_255

    const/4 v14, 0x1

    goto :goto_256

    :cond_255
    move v14, v3

    :goto_256
    const/4 v3, 0x1

    invoke-virtual {v2, v7, v14, v3}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    .line 255
    :cond_25a
    return-void

    .line 228
    :sswitch_25b
    const-string v3, "scroll"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_267

    :goto_263
    move-object/from16 v3, v17

    goto/16 :goto_3a5

    .line 257
    :cond_267
    const-wide/16 v2, 0x0

    invoke-virtual {v6, v10, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    const v7, 0x3e19999a    # 0.15f

    invoke-static {v4, v5, v7}, Lcom/kannova/app/InputPolicy;->fraction(DF)F

    move-result v4

    .line 258
    const-string v5, "horizontal"

    invoke-virtual {v6, v5, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    invoke-static {v2, v3, v7}, Lcom/kannova/app/InputPolicy;->fraction(DF)F

    move-result v2

    .line 259
    if-nez v9, :cond_289

    if-eqz v8, :cond_283

    goto :goto_289

    .line 262
    :cond_283
    if-eqz v12, :cond_288

    invoke-direct {v1, v2, v4}, Lcom/kannova/app/AirInput;->scrollWebsite(FF)V

    :cond_288
    :goto_288
    goto :goto_2b1

    .line 260
    :cond_289
    :goto_289
    move-object/from16 v3, v17

    invoke-direct {v1, v3, v2, v4}, Lcom/kannova/app/AirInput;->scrollNative(Landroid/view/View;FF)Z

    move-result v2

    if-nez v2, :cond_2b1

    if-nez v9, :cond_2b1

    if-eqz v8, :cond_2b1

    iget-object v2, v8, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    if-eqz v2, :cond_2b1

    const/4 v2, 0x0

    cmpl-float v2, v4, v2

    if-eqz v2, :cond_2b1

    .line 261
    iget-object v2, v8, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    iget-object v3, v8, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    invoke-virtual {v3}, Lcom/kannova/app/ControlCenter$CappedScroll;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Lcom/kannova/app/ControlCenter$CappedScroll;->smoothScrollBy(II)V

    goto :goto_288

    .line 263
    :cond_2b1
    :goto_2b1
    return-void

    .line 228
    :sswitch_2b2
    move-object/from16 v3, v17

    const-string v4, "historyForward"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2be

    goto/16 :goto_398

    .line 301
    :cond_2be
    if-eqz v12, :cond_2e6

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v2, :cond_2e6

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v2, :cond_2e6

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v2, :cond_2e6

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2}, Lcom/kannova/app/GeckoBrowser;->canGoForward()Z

    move-result v2

    if-eqz v2, :cond_2e6

    .line 302
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2}, Lcom/kannova/app/GeckoBrowser;->goForward()V

    .line 304
    :cond_2e6
    return-void

    .line 228
    :sswitch_2e7
    move-object/from16 v3, v17

    const-string v4, "rewind"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2f3

    goto/16 :goto_398

    .line 276
    :cond_2f3
    if-eqz v12, :cond_2fd

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    iget-object v3, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v3, v2}, Lcom/kannova/app/MainActivity;->videoAction(Ljava/lang/String;)V

    .line 277
    :cond_2fd
    return-void

    .line 228
    :sswitch_2fe
    move-object/from16 v3, v17

    const-string v4, "urlField"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_30a

    goto/16 :goto_398

    .line 246
    :cond_30a
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v2}, Lcom/kannova/app/AirUi39a;->remoteTyping(Lcom/kannova/app/MainActivity;)V

    .line 247
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/kannova/app/AirUi39a;->stageUrl(Lcom/kannova/app/MainActivity;Ljava/lang/String;)Z

    return-void

    .line 228
    :sswitch_31c
    move-object/from16 v3, v17

    const-string v4, "bottom"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_328

    goto/16 :goto_398

    .line 266
    :cond_328
    if-eqz v9, :cond_32b

    return-void

    .line 267
    :cond_32b
    if-eqz v8, :cond_342

    iget-object v3, v8, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    if-eqz v3, :cond_342

    .line 268
    iget-object v3, v8, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33c

    const/16 v2, 0x21

    goto :goto_33e

    :cond_33c
    const/16 v2, 0x82

    :goto_33e
    invoke-virtual {v3, v2}, Lcom/kannova/app/ControlCenter$CappedScroll;->fullScroll(I)Z

    goto :goto_38c

    .line 269
    :cond_342
    if-eqz v12, :cond_38c

    iget-object v3, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v3, v3, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v3, :cond_38c

    iget-object v3, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v3, v3, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v3, :cond_38c

    iget-object v3, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v3, v3, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v3, :cond_38c

    .line 270
    iget-object v3, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v3, v3, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v4, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v4, v4, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-direct {v1, v4}, Lcom/kannova/app/AirInput;->localX(Landroid/view/View;)F

    move-result v4

    iget-object v5, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v5, v5, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v5

    const/4 v6, 0x1

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 271
    iget-object v5, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v5, v5, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-direct {v1, v5}, Lcom/kannova/app/AirInput;->localY(Landroid/view/View;)F

    move-result v5

    iget-object v6, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v6, v6, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v6}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v6

    const/4 v7, 0x1

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    .line 270
    # Optional scope bit. Receivers still accept older pane commands.
    move-object/from16 v6, p1
    invoke-virtual {v3,v2,v4,v5,v6}, Lcom/kannova/app/GeckoBrowser;->panelBoundary(Ljava/lang/String;FFLjava/lang/String;)Z

    goto :goto_38d

    .line 269
    :cond_38c
    :goto_38c
    nop

    .line 273
    :goto_38d
    return-void

    .line 228
    :sswitch_38e
    move-object/from16 v3, v17

    const-string v4, "playpause"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_399

    :goto_398
    goto :goto_3a5

    .line 287
    :cond_399
    if-eqz v12, :cond_3a4

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    const/16 v2, 0x55

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/kannova/app/AirInput;->key(ILcom/kannova/app/ControlCenter;)V

    .line 288
    :cond_3a4
    return-void

    .line 321
    :goto_3a5
    iget-object v4, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget v4, v4, Lcom/kannova/app/MainActivity;->mode:I

    if-lt v4, v7, :cond_3af

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    return-void

    .line 322
    :cond_3af
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_50c

    :goto_3b6
    goto/16 :goto_4a8

    :sswitch_3b8
    const-string v4, "click"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3c1

    goto :goto_3b6

    .line 343
    :cond_3c1
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v2}, Lcom/kannova/app/AirUi39a;->remoteTyping(Lcom/kannova/app/MainActivity;)V

    .line 344
    iget-object v2, v1, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-eqz v2, :cond_3cb

    return-void

    .line 345
    :cond_3cb
    if-nez v8, :cond_3e0

    if-nez v9, :cond_3e0

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->overEdge()Z

    move-result v2

    if-eqz v2, :cond_3e0

    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->master()V

    return-void

    .line 346
    :cond_3e0
    const/4 v2, 0x0

    invoke-direct {v1, v3, v2}, Lcom/kannova/app/AirInput;->touch(Landroid/view/View;I)V

    .line 347
    invoke-direct/range {p0 .. p0}, Lcom/kannova/app/AirInput;->target()Landroid/view/View;

    move-result-object v2

    if-ne v2, v3, :cond_3f0

    const/4 v2, 0x1

    invoke-direct {v1, v3, v2}, Lcom/kannova/app/AirInput;->touch(Landroid/view/View;I)V

    goto/16 :goto_4a4

    .line 348
    :cond_3f0
    invoke-virtual {v3}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_4a4

    invoke-direct {v1, v3, v7}, Lcom/kannova/app/AirInput;->touch(Landroid/view/View;I)V

    .line 349
    goto/16 :goto_4a4

    .line 322
    :sswitch_3fb
    move-object/from16 v4, v16

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_404

    goto :goto_3b6

    .line 324
    :cond_404
    const-string v2, "x"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v4

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v4, v5, v2}, Lcom/kannova/app/InputPolicy;->fraction(DF)F

    move-result v4

    .line 325
    const-string v5, "y"

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-static {v5, v6, v2}, Lcom/kannova/app/InputPolicy;->fraction(DF)F

    move-result v2

    .line 326
    iget v5, v1, Lcom/kannova/app/AirInput;->pendingX:F

    add-float/2addr v5, v4

    iput v5, v1, Lcom/kannova/app/AirInput;->pendingX:F

    iget v4, v1, Lcom/kannova/app/AirInput;->pendingY:F

    add-float/2addr v4, v2

    iput v4, v1, Lcom/kannova/app/AirInput;->pendingY:F

    .line 327
    iget-object v2, v1, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    if-nez v2, :cond_42f

    iput-object v3, v1, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    iget-object v2, v1, Lcom/kannova/app/AirInput;->frame:Ljava/lang/Runnable;

    invoke-virtual {v3, v2}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 328
    :cond_42f
    return-void

    .line 322
    :sswitch_430
    const-string v4, "down"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_43a

    goto/16 :goto_3b6

    .line 334
    :cond_43a
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v2}, Lcom/kannova/app/AirUi39a;->remoteTyping(Lcom/kannova/app/MainActivity;)V

    .line 335
    iget-object v2, v1, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-nez v2, :cond_4a4

    iput-object v3, v1, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    const/4 v2, 0x0

    invoke-direct {v1, v3, v2}, Lcom/kannova/app/AirInput;->touch(Landroid/view/View;I)V

    .line 336
    goto :goto_4a4

    .line 322
    :sswitch_44a
    const-string v4, "up"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_454

    goto/16 :goto_3b6

    .line 338
    :cond_454
    iget-object v2, v1, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-nez v2, :cond_459

    return-void

    .line 339
    :cond_459
    const/4 v2, 0x0

    iput-object v2, v1, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    .line 340
    const/4 v2, 0x1

    invoke-direct {v1, v3, v2}, Lcom/kannova/app/AirInput;->touch(Landroid/view/View;I)V

    .line 341
    goto :goto_4a4

    .line 322
    :sswitch_461
    const-string v4, "center"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_46b

    goto/16 :goto_3b6

    .line 330
    :cond_46b
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    .line 331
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

    .line 332
    goto :goto_4a4

    .line 322
    :sswitch_48d
    const-string v4, "rightclick"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_497

    goto/16 :goto_3b6

    .line 351
    :cond_497
    iget-object v2, v1, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v2}, Lcom/kannova/app/AirUi39a;->remoteTyping(Lcom/kannova/app/MainActivity;)V

    .line 352
    iget-object v2, v1, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    if-nez v2, :cond_4a4

    invoke-direct {v1, v3}, Lcom/kannova/app/AirInput;->rightClick(Landroid/view/View;)V

    .line 353
    nop

    .line 356
    :cond_4a4
    :goto_4a4
    invoke-direct {v1, v3}, Lcom/kannova/app/AirInput;->reveal(Landroid/view/View;)V

    .line 357
    goto :goto_4b3

    .line 354
    :goto_4a8
    return-void

    .line 218
    :cond_4a9
    :goto_4a9
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V
    :try_end_4ac
    .catch Lorg/json/JSONException; {:try_start_af .. :try_end_4ac} :catch_4af
    .catch Ljava/lang/SecurityException; {:try_start_af .. :try_end_4ac} :catch_4ad

    return-void

    .line 357
    :catch_4ad
    move-exception v0

    goto :goto_4b0

    :catch_4af
    move-exception v0

    :goto_4b0
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirInput;->cancel()V

    .line 358
    :goto_4b3
    return-void

    .line 214
    :cond_4b4
    :goto_4b4
    return-void

    nop

    :sswitch_data_4b6
    .sparse-switch
        -0x6f0184be -> :sswitch_38e
        -0x527265d5 -> :sswitch_31c
        -0x3b390735 -> :sswitch_2fe
        -0x37b09345 -> :sswitch_2e7
        -0x371e486f -> :sswitch_2b2
        -0x361a1933 -> :sswitch_25b
        -0x305518e6 -> :sswitch_237
        -0x29807ba8 -> :sswitch_206
        -0x285c6d3b -> :sswitch_1fd
        -0x27364c1a -> :sswitch_1e8
        -0x23ff17b7 -> :sswitch_1c0
        -0x68ee185 -> :sswitch_1b6
        0x19e5f -> :sswitch_199
        0x1c155 -> :sswitch_192
        0x1c56f -> :sswitch_18a
        0x30f4df -> :sswitch_15f
        0x33155f -> :sswitch_139
        0x36337e -> :sswitch_124
        0x36452d -> :sswitch_10f
        0x68f7bbb -> :sswitch_e2
        0x14f2f39b -> :sswitch_af
    .end sparse-switch

    :sswitch_data_50c
    .sparse-switch
        -0x52810b14 -> :sswitch_48d
        -0x514d33ab -> :sswitch_461
        0xe9b -> :sswitch_44a
        0x2f24a2 -> :sswitch_430
        0x333bd1 -> :sswitch_3fb
        0x5a5c588 -> :sswitch_3b8
    .end sparse-switch
.end method

.method cancel()V
    .registers 4

    .line 82
    iget-object v0, p0, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    iget-object v1, p0, Lcom/kannova/app/AirInput;->frame:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 83
    :cond_b
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/kannova/app/AirInput;->pending:Landroid/view/View;

    .line 84
    const/4 v1, 0x0

    iput v1, p0, Lcom/kannova/app/AirInput;->pendingY:F

    iput v1, p0, Lcom/kannova/app/AirInput;->pendingX:F

    .line 85
    iget-object v1, p0, Lcom/kannova/app/AirInput;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v1, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/kannova/app/AirInput;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 86
    iget-object v1, p0, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    .line 87
    iput-object v0, p0, Lcom/kannova/app/AirInput;->drag:Landroid/view/View;

    .line 88
    if-eqz v1, :cond_2c

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_2c

    const/4 v0, 0x3

    invoke-direct {p0, v1, v0}, Lcom/kannova/app/AirInput;->touch(Landroid/view/View;I)V

    .line 89
    :cond_2c
    invoke-direct {p0}, Lcom/kannova/app/AirInput;->removeOverlay()V

    .line 90
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/AirInput;->visible:Z

    .line 91
    return-void
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 56
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 3

    .line 57
    iget-object v0, p0, Lcom/kannova/app/AirInput;->host:Landroid/view/View;

    if-ne v0, p1, :cond_7

    invoke-virtual {p0}, Lcom/kannova/app/AirInput;->cancel()V

    :cond_7
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .registers 2

    .line 58
    if-nez p1, :cond_5

    invoke-virtual {p0}, Lcom/kannova/app/AirInput;->cancel()V

    :cond_5
    return-void
.end method
