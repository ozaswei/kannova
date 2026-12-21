.class final Lcom/kannova/app/LaunchNova;
.super Landroid/view/View;
.source "LaunchNova.java"


# static fields
.field static final DURATION_MS:J = 0x708L

.field private static shown:Z


# instance fields
.field private animator:Landroid/animation/ValueAnimator;

.field private final background:I

.field private final bandsMatrix:Landroid/graphics/Matrix;

.field private finished:Z

.field private final glow:Landroid/graphics/RadialGradient;

.field private final host:Lcom/kannova/app/MainActivity;

.field private millis:F

.field private final p:Landroid/graphics/Paint;

.field private final planetBands:Landroid/graphics/LinearGradient;

.field private final planetClip:Landroid/graphics/Path;

.field private final planetShade:Landroid/graphics/RadialGradient;

.field private final root:Landroid/widget/FrameLayout;

.field private final sparkGlow:Landroid/graphics/RadialGradient;

.field private final star:Landroid/graphics/Path;

.field private final starPaint:Landroid/graphics/RadialGradient;

.field private final wordFont:Landroid/graphics/Typeface;


# direct methods
.method constructor <init>(Lcom/kannova/app/MainActivity;Landroid/widget/FrameLayout;)V
    .registers 19

    move-object/from16 v0, p0

    .line 31
    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 17
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    .line 18
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, v0, Lcom/kannova/app/LaunchNova;->star:Landroid/graphics/Path;

    .line 19
    const-string v3, "sans-serif-medium"

    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    iput-object v3, v0, Lcom/kannova/app/LaunchNova;->wordFont:Landroid/graphics/Typeface;

    .line 20
    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    iput-object v3, v0, Lcom/kannova/app/LaunchNova;->bandsMatrix:Landroid/graphics/Matrix;

    .line 21
    new-instance v5, Landroid/graphics/RadialGradient;

    const v3, 0x117c45e6

    const v6, 0x7c45e6

    const v7, 0x329c60f8

    filled-new-array {v7, v3, v6}, [I

    move-result-object v9

    const/4 v3, 0x3

    new-array v10, v3, [F

    fill-array-data v10, :array_112

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const v8, 0x40333333    # 2.8f

    invoke-direct/range {v5 .. v11}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v5, v0, Lcom/kannova/app/LaunchNova;->glow:Landroid/graphics/RadialGradient;

    .line 22
    new-instance v6, Landroid/graphics/RadialGradient;

    const v5, -0x3d5701

    const v7, -0x709c12

    const v8, -0x70d01

    filled-new-array {v8, v5, v7}, [I

    move-result-object v10

    new-array v11, v3, [F

    fill-array-data v11, :array_11c

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct/range {v6 .. v12}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v6, v0, Lcom/kannova/app/LaunchNova;->starPaint:Landroid/graphics/RadialGradient;

    .line 23
    new-instance v7, Landroid/graphics/LinearGradient;

    const/4 v5, 0x7

    new-array v12, v5, [I

    fill-array-data v12, :array_126

    const/4 v13, 0x0

    sget-object v14, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    const v8, -0x41e66666    # -0.15f

    const v9, -0x41f0a3d7    # -0.14f

    const v10, 0x3e19999a    # 0.15f

    const v11, 0x3e0f5c29    # 0.14f

    invoke-direct/range {v7 .. v14}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v7, v0, Lcom/kannova/app/LaunchNova;->planetBands:Landroid/graphics/LinearGradient;

    .line 24
    new-instance v8, Landroid/graphics/RadialGradient;

    const v5, 0xffffff

    const v6, -0x76e5f5cf

    const v7, 0x50ffffff

    filled-new-array {v7, v5, v6}, [I

    move-result-object v12

    new-array v13, v3, [F

    fill-array-data v13, :array_138

    sget-object v14, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v9, -0x42c7ae14    # -0.045f

    const v10, -0x42b33333    # -0.05f

    const v11, 0x3e428f5c    # 0.19f

    invoke-direct/range {v8 .. v14}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v8, v0, Lcom/kannova/app/LaunchNova;->planetShade:Landroid/graphics/RadialGradient;

    .line 25
    new-instance v9, Landroid/graphics/RadialGradient;

    const v5, 0x28c09afa

    const v6, 0xc09afa

    const v7, -0x66182e01

    filled-new-array {v7, v5, v6}, [I

    move-result-object v13

    new-array v14, v3, [F

    fill-array-data v14, :array_142

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const v12, 0x3ea8f5c3    # 0.33f

    invoke-direct/range {v9 .. v15}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v9, v0, Lcom/kannova/app/LaunchNova;->sparkGlow:Landroid/graphics/RadialGradient;

    .line 26
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    iput-object v3, v0, Lcom/kannova/app/LaunchNova;->planetClip:Landroid/graphics/Path;

    move-object/from16 v5, p1

    .line 31
    iput-object v5, v0, Lcom/kannova/app/LaunchNova;->host:Lcom/kannova/app/MainActivity;

    move-object/from16 v6, p2

    iput-object v6, v0, Lcom/kannova/app/LaunchNova;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Lcom/kannova/app/MainActivity;->launchBackground()I

    move-result v5

    iput v5, v0, Lcom/kannova/app/LaunchNova;->background:I

    const/4 v5, 0x2

    .line 32
    invoke-virtual {v0, v5}, Lcom/kannova/app/LaunchNova;->setImportantForAccessibility(I)V

    invoke-virtual {v0, v2}, Lcom/kannova/app/LaunchNova;->setClickable(Z)V

    invoke-virtual {v0, v4}, Lcom/kannova/app/LaunchNova;->setFocusable(Z)V

    const/4 v2, 0x0

    const/high16 v4, -0x40800000    # -1.0f

    .line 33
    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    const v5, 0x3e3851ec    # 0.18f

    const v6, -0x41c7ae14    # -0.18f

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual {v1, v7, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v5, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v2, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v6, v6}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    const v1, 0x3e2e147b    # 0.17f

    .line 34
    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v3, v2, v2, v1, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    return-void

    :array_112
    .array-data 4
        0x0
        0x3ec7ae14    # 0.39f
        0x3f800000    # 1.0f
    .end array-data

    :array_11c
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f800000    # 1.0f
    .end array-data

    :array_126
    .array-data 4
        -0x557e11
        -0x8cb953
        -0x274607
        -0x749f38
        -0x567a1a
        -0x8ab54e
        -0x314f01
    .end array-data

    :array_138
    .array-data 4
        0x0
        0x3ebd70a4    # 0.37f
        0x3f800000    # 1.0f
    .end array-data

    :array_142
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic access$000(Lcom/kannova/app/LaunchNova;)V
    .registers 1

    .line 11
    invoke-direct {p0}, Lcom/kannova/app/LaunchNova;->finish()V

    return-void
.end method

.method private begin()V
    .registers 4

    .line 47
    iget-boolean v0, p0, Lcom/kannova/app/LaunchNova;->finished:Z

    if-nez v0, :cond_48

    invoke-virtual {p0}, Lcom/kannova/app/LaunchNova;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_48

    iget-object v0, p0, Lcom/kannova/app/LaunchNova;->host:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_48

    :cond_13
    const/4 v0, 0x2

    .line 48
    new-array v0, v0, [F

    fill-array-data v0, :array_4c

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/kannova/app/LaunchNova;->animator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object v0, p0, Lcom/kannova/app/LaunchNova;->animator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x708

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 49
    iget-object v0, p0, Lcom/kannova/app/LaunchNova;->animator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/kannova/app/LaunchNova$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/kannova/app/LaunchNova$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/LaunchNova;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 50
    iget-object v0, p0, Lcom/kannova/app/LaunchNova;->animator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/kannova/app/LaunchNova$1;

    invoke-direct {v1, p0}, Lcom/kannova/app/LaunchNova$1;-><init>(Lcom/kannova/app/LaunchNova;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 51
    iget-object v0, p0, Lcom/kannova/app/LaunchNova;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    .line 47
    :cond_48
    :goto_48
    invoke-direct {p0}, Lcom/kannova/app/LaunchNova;->finish()V

    return-void

    :array_4c
    .array-data 4
        0x0
        0x44e10000    # 1800.0f
    .end array-data
.end method

.method private finish()V
    .registers 3

    .line 54
    iget-boolean v0, p0, Lcom/kannova/app/LaunchNova;->finished:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/LaunchNova;->finished:Z

    .line 55
    iget-object v0, p0, Lcom/kannova/app/LaunchNova;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_21

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllListeners()V

    iget-object v0, p0, Lcom/kannova/app/LaunchNova;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    iget-object v0, p0, Lcom/kannova/app/LaunchNova;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/kannova/app/LaunchNova;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 56
    :cond_21
    invoke-virtual {p0}, Lcom/kannova/app/LaunchNova;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/LaunchNova;->root:Landroid/widget/FrameLayout;

    if-ne v0, v1, :cond_2c

    invoke-virtual {v1, p0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_2c
    iget-object v0, p0, Lcom/kannova/app/LaunchNova;->host:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->finishLaunch()V

    return-void
.end method

.method static synthetic lambda$show$0(Lcom/kannova/app/LaunchNova;)V
    .registers 1

    .line 44
    invoke-direct {p0}, Lcom/kannova/app/LaunchNova;->begin()V

    return-void
.end method

.method static reset()V
    .registers 1

    const/4 v0, 0x0

    .line 36
    sput-boolean v0, Lcom/kannova/app/LaunchNova;->shown:Z

    return-void
.end method

.method static show(Lcom/kannova/app/MainActivity;Landroid/widget/FrameLayout;)V
    .registers 6

    .line 38
    sget-boolean v0, Lcom/kannova/app/LaunchNova;->shown:Z

    if-eqz v0, :cond_5

    goto :goto_49

    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lcom/kannova/app/LaunchNova;->shown:Z

    .line 39
    const-class v1, Landroid/os/PowerManager;

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    .line 40
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v2

    if-eqz v2, :cond_49

    iget v2, p0, Lcom/kannova/app/MainActivity;->performance:I

    const/4 v3, 0x3

    if-eq v2, v3, :cond_49

    if-eqz v1, :cond_24

    invoke-virtual {v1}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result v1

    if-eqz v1, :cond_24

    goto :goto_49

    .line 41
    :cond_24
    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    if-eqz v0, :cond_30

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 42
    :cond_30
    new-instance v0, Lcom/kannova/app/LaunchNova;

    invoke-direct {v0, p0, p1}, Lcom/kannova/app/LaunchNova;-><init>(Lcom/kannova/app/MainActivity;Landroid/widget/FrameLayout;)V

    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0}, Lcom/kannova/app/LaunchNova;->bringToFront()V

    .line 44
    new-instance p0, Lcom/kannova/app/LaunchNova$$ExternalSyntheticLambda1;

    invoke-direct {p0, v0}, Lcom/kannova/app/LaunchNova$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/LaunchNova;)V

    invoke-virtual {v0, p0}, Lcom/kannova/app/LaunchNova;->post(Ljava/lang/Runnable;)Z

    :cond_49
    :goto_49
    return-void
.end method


# virtual methods
.method synthetic lambda$begin$1$com-kannova-app-LaunchNova(Landroid/animation/ValueAnimator;)V
    .registers 2

    .line 49
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/kannova/app/LaunchNova;->millis:F

    invoke-virtual {p0}, Lcom/kannova/app/LaunchNova;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 59
    iget-object v0, p0, Lcom/kannova/app/LaunchNova;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllListeners()V

    iget-object v0, p0, Lcom/kannova/app/LaunchNova;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    iget-object v0, p0, Lcom/kannova/app/LaunchNova;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/kannova/app/LaunchNova;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 60
    :cond_19
    iget-boolean v0, p0, Lcom/kannova/app/LaunchNova;->finished:Z

    if-nez v0, :cond_25

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/LaunchNova;->finished:Z

    iget-object v0, p0, Lcom/kannova/app/LaunchNova;->host:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->finishLaunch()V

    .line 61
    :cond_25
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 65
    iget v2, v0, Lcom/kannova/app/LaunchNova;->background:I

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 66
    invoke-virtual {v0}, Lcom/kannova/app/LaunchNova;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lcom/kannova/app/LaunchNova;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v10, 0x0

    cmpg-float v4, v2, v10

    if-lez v4, :cond_366

    cmpg-float v4, v3, v10

    if-gtz v4, :cond_1e

    goto/16 :goto_366

    :cond_1e
    cmpg-float v4, v2, v3

    if-gez v4, :cond_26

    const v4, 0x3e2e147b    # 0.17f

    goto :goto_29

    :cond_26
    const v4, 0x3d99999a    # 0.075f

    :goto_29
    mul-float/2addr v4, v2

    const v5, 0x3e0f5c29    # 0.14f

    mul-float/2addr v5, v3

    .line 67
    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/high16 v12, 0x3f000000    # 0.5f

    mul-float v13, v2, v12

    const v2, 0x3ee147ae    # 0.44f

    mul-float v14, v3, v2

    .line 68
    iget v15, v0, Lcom/kannova/app/LaunchNova;->millis:F

    .line 69
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v1, v13, v14}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-static {v15}, Lcom/kannova/app/NovaMotion;->compositionScale(F)F

    move-result v2

    mul-float/2addr v2, v4

    invoke-virtual {v1, v2, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 70
    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    iget-object v4, v0, Lcom/kannova/app/LaunchNova;->glow:Landroid/graphics/RadialGradient;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x43d20000    # 420.0f

    div-float v4, v15, v4

    invoke-static {v4}, Lcom/kannova/app/NovaMotion;->ease(F)F

    move-result v4

    const/high16 v16, 0x437f0000    # 255.0f

    mul-float v4, v4, v16

    float-to-int v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    const v3, 0x40333333    # 2.8f

    iget-object v4, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v10, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v3, 0x430c0000    # 140.0f

    sub-float v6, v15, v3

    const v7, 0x44834000    # 1050.0f

    div-float/2addr v6, v7

    .line 71
    invoke-static {v6}, Lcom/kannova/app/NovaMotion;->clamp(F)F

    move-result v6

    cmpl-float v3, v15, v3

    const/high16 v17, 0x3f800000    # 1.0f

    if-ltz v3, :cond_ca

    cmpg-float v3, v6, v17

    if-gez v3, :cond_ca

    .line 72
    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const v7, 0x3c54fdf4    # 0.013f

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const/high16 v7, 0x42d20000    # 105.0f

    sub-float v8, v17, v6

    mul-float/2addr v8, v7

    float-to-int v7, v8

    const/16 v8, 0x8d

    const/16 v9, 0xf5

    move/from16 v18, v12

    const/16 v12, 0xae

    invoke-static {v7, v12, v8, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x40066666    # 2.1f

    mul-float/2addr v6, v3

    const v3, 0x3ecccccd    # 0.4f

    add-float/2addr v6, v3

    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v10, v6, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_cc

    :cond_ca
    move/from16 v18, v12

    .line 73
    :goto_cc
    invoke-static {v15}, Lcom/kannova/app/NovaMotion;->sweep(F)F

    move-result v12

    invoke-static {v15}, Lcom/kannova/app/NovaMotion;->trailFade(F)F

    move-result v19

    invoke-static {v15}, Lcom/kannova/app/NovaMotion;->trailWidth(F)F

    move-result v20

    cmpl-float v3, v12, v10

    const v21, 0x3df5c28f    # 0.12f

    if-lez v3, :cond_1a5

    cmpl-float v3, v19, v10

    if-lez v3, :cond_1a5

    .line 75
    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v3, 0x40400000    # 3.0f

    div-float v3, v12, v3

    float-to-double v6, v3

    .line 76
    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v3, v6

    const/4 v6, 0x2

    invoke-static {v6, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v6, 0x0

    :goto_106
    if-ge v6, v3, :cond_1a5

    int-to-float v7, v6

    add-float v8, v7, v18

    int-to-float v9, v3

    div-float/2addr v8, v9

    move/from16 v22, v12

    float-to-double v11, v8

    const-wide v4, 0x3feccccccccccccdL    # 0.9

    .line 79
    invoke-static {v11, v12, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-float v11, v4

    mul-float v12, v22, v7

    div-float/2addr v12, v9

    const/high16 v4, -0x3d4c0000    # -90.0f

    add-float/2addr v12, v4

    div-float v4, v22, v9

    add-float v7, v4, v21

    .line 80
    iget-object v4, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    mul-float v5, v20, v11

    const v9, 0x400ccccd    # 2.2f

    mul-float/2addr v9, v5

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v4, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const/high16 v9, 0x41f00000    # 30.0f

    mul-float v9, v9, v19

    mul-float/2addr v9, v11

    float-to-int v9, v9

    const/16 v8, 0xa0

    const/16 v10, 0x72

    const/16 v1, 0xff

    invoke-static {v9, v8, v10, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v8, 0x0

    .line 81
    iget-object v9, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    move v4, v2

    const v2, -0x404ccccd    # -1.4f

    move v10, v3

    const v3, -0x404ccccd    # -1.4f

    move/from16 v23, v4

    const v4, 0x3fb33333    # 1.4f

    move/from16 v25, v5

    const v5, 0x3fb33333    # 1.4f

    move/from16 v24, v12

    move v12, v6

    move/from16 v6, v24

    move/from16 v24, v10

    move/from16 v10, v25

    move/from16 v25, v11

    move v11, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v9}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    .line 82
    iget-object v1, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const v2, 0x3a83126f    # 0.001f

    invoke-static {v2, v10}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    mul-float v2, v19, v16

    mul-float v2, v2, v25

    float-to-int v2, v2

    const/16 v3, 0xc5

    const/16 v4, 0xa4

    invoke-static {v2, v3, v4, v11}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 83
    iget-object v9, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const v2, -0x404ccccd    # -1.4f

    const v3, -0x404ccccd    # -1.4f

    const v4, 0x3fb33333    # 1.4f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v9}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    add-int/lit8 v6, v12, 0x1

    move v5, v11

    move/from16 v12, v22

    move/from16 v2, v23

    move/from16 v3, v24

    const/4 v4, 0x0

    const/4 v10, 0x0

    goto/16 :goto_106

    :cond_1a5
    move/from16 v23, v2

    move v11, v5

    .line 86
    invoke-static {v15}, Lcom/kannova/app/NovaMotion;->starScale(F)F

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v1, v2, v2}, Landroid/graphics/Canvas;->scale(FF)V

    const v2, 0x44228000    # 650.0f

    div-float v2, v15, v2

    invoke-static {v2}, Lcom/kannova/app/NovaMotion;->ease(F)F

    move-result v2

    sub-float v2, v17, v2

    const/high16 v3, -0x3e700000    # -18.0f

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->rotate(F)V

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->starPaint:Landroid/graphics/RadialGradient;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x43480000    # 200.0f

    div-float v3, v15, v3

    invoke-static {v3}, Lcom/kannova/app/NovaMotion;->clamp(F)F

    move-result v4

    mul-float v4, v4, v16

    float-to-int v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->star:Landroid/graphics/Path;

    iget-object v4, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const v4, -0x50a01

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3d3851ec    # 0.045f

    iget-object v4, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v5, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 88
    invoke-static {v15}, Lcom/kannova/app/NovaMotion;->planetX(F)F

    move-result v2

    const v4, 0x3fb33333    # 1.4f

    mul-float/2addr v2, v4

    invoke-static {v15}, Lcom/kannova/app/NovaMotion;->planetY(F)F

    move-result v5

    mul-float/2addr v5, v4

    const v4, 0x3f6147ae    # 0.88f

    invoke-static {v15}, Lcom/kannova/app/NovaMotion;->orbitRadius(F)F

    move-result v6

    mul-float/2addr v6, v4

    add-float v6, v6, v21

    .line 89
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v1, v6, v6}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const v4, 0x359f72fa

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3e51eb85    # 0.205f

    iget-object v4, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v5, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 90
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->planetClip:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->bandsMatrix:Landroid/graphics/Matrix;

    invoke-static {v15}, Lcom/kannova/app/NovaMotion;->angle(F)F

    move-result v4

    const v6, 0x3b23d70a    # 0.0025f

    mul-float/2addr v4, v6

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Matrix;->setTranslate(FF)V

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->planetBands:Landroid/graphics/LinearGradient;

    iget-object v4, v0, Lcom/kannova/app/LaunchNova;->bandsMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v4}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    iget-object v4, v0, Lcom/kannova/app/LaunchNova;->planetBands:Landroid/graphics/LinearGradient;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x42b40000    # 90.0f

    div-float v4, v15, v4

    invoke-static {v4}, Lcom/kannova/app/NovaMotion;->clamp(F)F

    move-result v4

    mul-float v4, v4, v16

    float-to-int v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const v4, 0x3e2e147b    # 0.17f

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v5, v4, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    iget-object v6, v0, Lcom/kannova/app/LaunchNova;->planetShade:Landroid/graphics/RadialGradient;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v5, v4, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const v4, 0x3c449ba6    # 0.012f

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const v4, -0x551a3501

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const v4, 0x3e2e147b    # 0.17f

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v5, v4, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 92
    invoke-static {v15}, Lcom/kannova/app/NovaMotion;->sparkIntensity(F)F

    move-result v2

    invoke-static {v15}, Lcom/kannova/app/NovaMotion;->sparkScale(F)F

    move-result v4

    cmpl-float v6, v2, v5

    if-lez v6, :cond_31e

    .line 94
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    const v5, 0x3f4ccccd    # 0.8f

    const v6, -0x404ccccd    # -1.4f

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v1, v4, v4}, Landroid/graphics/Canvas;->scale(FF)V

    .line 95
    iget-object v4, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v4, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    iget-object v5, v0, Lcom/kannova/app/LaunchNova;->sparkGlow:Landroid/graphics/RadialGradient;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v4, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    mul-float v5, v2, v16

    float-to-int v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    const v4, 0x3ea8f5c3    # 0.33f

    iget-object v5, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v6, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v4, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v4, 0x420c0000    # 35.0f

    mul-float/2addr v4, v2

    float-to-int v4, v4

    .line 96
    iget-object v5, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    invoke-static {v3}, Lcom/kannova/app/NovaMotion;->clamp(F)F

    move-result v3

    mul-float v3, v3, v16

    float-to-int v3, v3

    add-int/lit16 v4, v4, 0xd6

    const/high16 v6, 0x42400000    # 48.0f

    mul-float/2addr v2, v6

    float-to-int v2, v2

    add-int/lit16 v2, v2, 0xc0

    invoke-static {v3, v4, v2, v11}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3d4ccccd    # 0.05f

    .line 97
    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v5, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 99
    :cond_31e
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 102
    invoke-static {v15}, Lcom/kannova/app/NovaMotion;->wordOpacity(F)F

    move-result v2

    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    mul-float v4, v2, v16

    float-to-int v4, v4

    const/16 v5, 0xde

    const/16 v6, 0xfb

    const/16 v7, 0xe8

    invoke-static {v4, v7, v5, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    iget-object v4, v0, Lcom/kannova/app/LaunchNova;->wordFont:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v3, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const v4, 0x3edc28f6    # 0.43f

    mul-float v4, v4, v23

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    const v3, 0x3e051eb8    # 0.13f

    sub-float v17, v17, v2

    mul-float v17, v17, v3

    const v2, 0x3ff47ae1    # 1.91f

    add-float v17, v17, v2

    mul-float v17, v17, v23

    add-float v14, v14, v17

    iget-object v2, v0, Lcom/kannova/app/LaunchNova;->p:Landroid/graphics/Paint;

    const-string v3, "Kannova"

    invoke-virtual {v1, v3, v13, v14, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_366
    :goto_366
    return-void
.end method
