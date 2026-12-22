.class final Lcom/kannova/app/ControlCenter;
.super Ljava/lang/Object;
.source "ControlCenter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/ControlCenter$CappedScroll;,
        Lcom/kannova/app/ControlCenter$Glyph;
    }
.end annotation


# instance fields
.field final a:Lcom/kannova/app/MainActivity;

.field final accent:I

.field address:Landroid/widget/EditText;

.field addressLayout:Ljava/lang/Runnable;

.field final bg:I

.field columns:I

.field content:Landroid/widget/LinearLayout;

.field dialog:Landroid/app/Dialog;

.field draftAddress:Ljava/lang/String;

.field final fg:I

.field focusKey:Ljava/lang/String;

.field final gridLayouts:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field hasSubtitle:Z

.field kind:Ljava/lang/String;

.field mainTitle:Landroid/widget/TextView;

.field outer:Landroid/widget/LinearLayout;

.field final panel:I

.field panelDp:I

.field parent:Lcom/kannova/app/ControlCenter;

.field replace:Z

.field scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

.field scrollPosition:I


# direct methods
.method constructor <init>(Lcom/kannova/app/MainActivity;)V
    .registers 3

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/ControlCenter;->gridLayouts:Ljava/util/ArrayList;

    .line 37
    const-string v0, ""

    iput-object v0, p0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    .line 72
    iput-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    sget-object v0, Lcom/kannova/app/Palettes;->COLORS:[[Ljava/lang/String;

    iget p1, p1, Lcom/kannova/app/MainActivity;->uiTheme:I

    aget-object p1, v0, p1

    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/ControlCenter;->bg:I

    const/4 v0, 0x1

    aget-object v0, p1, v0

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/ControlCenter;->panel:I

    const/4 v0, 0x2

    aget-object v0, p1, v0

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/ControlCenter;->fg:I

    const/4 v0, 0x3

    aget-object p1, p1, v0

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/kannova/app/ControlCenter;->accent:I

    return-void
.end method

.method static synthetic lambda$actionLabel$1(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 66
    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_9
    return-void
.end method

.method static synthetic lambda$checkbox$25(Lcom/kannova/app/MainActivity$IntAction;Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 302
    invoke-interface {p0, p2}, Lcom/kannova/app/MainActivity$IntAction;->accept(I)V

    return-void
.end method

.method static synthetic lambda$grid$7(Lcom/kannova/app/MainActivity$Choice;I)V
    .registers 2

    .line 184
    invoke-interface {p0, p1}, Lcom/kannova/app/MainActivity$Choice;->pick(I)V

    return-void
.end method

.method static synthetic lambda$iconButton$2(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 70
    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_9
    return-void
.end method

.method static synthetic lambda$main$10(Ljava/lang/Runnable;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 5

    const/4 p1, 0x2

    const/4 v0, 0x1

    if-eq p2, p1, :cond_17

    if-eqz p3, :cond_15

    .line 205
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 p2, 0x42

    if-ne p1, p2, :cond_15

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 p0, 0x0

    return p0

    :cond_17
    :goto_17
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return v0
.end method

.method static synthetic lambda$radio$24(Lcom/kannova/app/MainActivity$IntAction;Landroid/widget/RadioGroup;I)V
    .registers 5

    const/4 v0, 0x0

    .line 291
    :goto_1
    invoke-virtual {p1}, Landroid/widget/RadioGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_18

    invoke-virtual {p1, v0}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v1

    if-ne v1, p2, :cond_15

    invoke-interface {p0, v0}, Lcom/kannova/app/MainActivity$IntAction;->accept(I)V

    return-void

    :cond_15
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_18
    return-void
.end method

.method static synthetic lambda$slider$26([II)V
    .registers 3

    const/4 v0, 0x0

    .line 303
    aput p1, p0, v0

    return-void
.end method

.method static synthetic lambda$toggle$23(Lcom/kannova/app/MainActivity$IntAction;Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 290
    invoke-interface {p0, p2}, Lcom/kannova/app/MainActivity$IntAction;->accept(I)V

    return-void
.end method

.method private rememberPosition()V
    .registers 3

    .line 19
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter$CappedScroll;->getScrollY()I

    move-result v0

    iput v0, p0, Lcom/kannova/app/ControlCenter;->scrollPosition:I

    .line 20
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->findFocus()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_20

    .line 21
    invoke-virtual {v0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_20

    invoke-virtual {v0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/kannova/app/ControlCenter;->focusKey:Ljava/lang/String;

    :cond_20
    return-void
.end method

.method private restorePosition()V
    .registers 3

    .line 24
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda32;-><init>(Lcom/kannova/app/ControlCenter;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method actionLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .registers 9

    .line 66
    iget v0, p0, Lcom/kannova/app/ControlCenter;->accent:I

    const/16 v1, 0xe

    const/4 v2, 0x1

    invoke-virtual {p0, p1, v1, v0, v2}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v0, :cond_17

    const/high16 v0, 0x42200000    # 40.0f

    goto :goto_19

    :cond_17
    const/high16 v0, 0x42400000    # 48.0f

    :goto_19
    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 v0, 0x41200000    # 10.0f

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v1

    const/high16 v3, 0x40800000    # 4.0f

    invoke-virtual {p0, v3}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v4

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v0

    invoke-virtual {p0, v3}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v3

    invoke-virtual {p1, v1, v4, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setClickable(Z)V

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->tileBackground()Landroid/graphics/drawable/StateListDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p2, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda0;

    invoke-direct {p2, p3}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method addBookmark()V
    .registers 4

    .line 263
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_50

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->rememberable(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_50

    .line 264
    :cond_11
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->bookmarkIndex(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_23

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Already bookmarked."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 265
    :cond_23
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v1, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-nez v2, :cond_32

    invoke-static {v0}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_3a

    :cond_32
    iget-object v2, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2}, Lcom/kannova/app/GeckoBrowser;->getTitle()Ljava/lang/String;

    move-result-object v2

    :goto_3a
    invoke-virtual {v1, v2, v0}, Lcom/kannova/app/MainActivity;->saveFavorite(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v1, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz v1, :cond_4a

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v1, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    invoke-virtual {v1}, Lcom/kannova/app/ControlCenter;->refresh()V

    .line 267
    :cond_4a
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1, v0}, Lcom/kannova/app/MainActivity;->captureBookmarkIcon(Ljava/lang/String;)V

    return-void

    .line 263
    :cond_50
    :goto_50
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Open a normal website first."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method addSetting(Landroid/view/View;I)V
    .registers 11

    .line 80
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    const/4 v6, 0x0

    const/4 v7, 0x6

    const/4 v2, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x4

    move-object v1, p0

    move v3, p2

    invoke-virtual/range {v1 .. v7}, Lcom/kannova/app/ControlCenter;->spaced(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method appearance()V
    .registers 16

    .line 335
    const-string v0, "appearance"

    iput-object v0, p0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    const-string v0, "Appearance"

    const-string v1, "Website and interface themes"

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/ControlCenter;->start(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    return-void

    .line 336
    :cond_f
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->desktop:Z

    new-instance v1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda13;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v2, "Desktop layout for this site"

    invoke-virtual {p0, v2, v0, v1}, Lcom/kannova/app/ControlCenter;->toggle(Ljava/lang/String;ZLcom/kannova/app/MainActivity$IntAction;)V

    .line 337
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->pageScale()I

    move-result v0

    .line 338
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0x3c

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v5, 0x46

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v6, 0x4b

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v7, 0x50

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v8, 0x55

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v9, 0x5a

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v10, 0x5f

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v11, 0x64

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v12, 0x6e

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v13, 0x7d

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/16 v14, 0x96

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array/range {v3 .. v14}, [Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-lez v0, :cond_8d

    .line 339
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8d

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 340
    :cond_8d
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-array v4, v3, [Ljava/lang/String;

    move v5, v2

    :goto_94
    if-ge v5, v3, :cond_b5

    if-nez v5, :cond_9b

    .line 341
    const-string v6, "Automatic"

    goto :goto_b0

    :cond_9b
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, "%"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_b0
    aput-object v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_94

    .line 342
    :cond_b5
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    new-instance v3, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda14;

    invoke-direct {v3, p0, v1}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda14;-><init>(Lcom/kannova/app/ControlCenter;Ljava/util/ArrayList;)V

    const-string v1, "Page size for this site"

    invoke-virtual {p0, v1, v4, v0, v3}, Lcom/kannova/app/ControlCenter;->selector(Ljava/lang/String;[Ljava/lang/String;ILcom/kannova/app/MainActivity$IntAction;)V

    .line 343
    const-string v0, "Default website theme"

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    sget-object v0, Lcom/kannova/app/Palettes;->NAMES:[Ljava/lang/String;

    .line 344
    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    iget-object v3, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget v3, v3, Lcom/kannova/app/MainActivity;->theme:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u2713 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget v5, v5, Lcom/kannova/app/MainActivity;->theme:I

    aget-object v5, v1, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v3

    .line 345
    const-string v12, "swatch:7"

    const-string v13, "swatch:8"

    const-string v5, "swatch:0"

    const-string v6, "swatch:1"

    const-string v7, "swatch:2"

    const-string v8, "swatch:3"

    const-string v9, "globe"

    const-string v10, "swatch:5"

    const-string v11, "swatch:6"

    filled-new-array/range {v5 .. v13}, [Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda15;

    invoke-direct {v4, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda15;-><init>(Lcom/kannova/app/ControlCenter;)V

    const/4 v5, 0x0

    invoke-virtual {p0, v1, v5, v3, v4}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    .line 346
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Current default: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget v3, v3, Lcom/kannova/app/MainActivity;->theme:I

    aget-object v3, v0, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "  \u00b7  This site: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v3}, Lcom/kannova/app/MainActivity;->pageTheme()I

    move-result v3

    aget-object v0, v0, v3

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xd

    iget v3, p0, Lcom/kannova/app/ControlCenter;->accent:I

    invoke-virtual {p0, v0, v1, v3, v2}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v3

    invoke-virtual {p0, v1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 347
    sget-object v0, Lcom/kannova/app/MainActivity;->ENGINES:[Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget v1, v1, Lcom/kannova/app/MainActivity;->themeEngine:I

    new-instance v2, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda16;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v3, "Theme rendering strategy"

    invoke-virtual {p0, v3, v0, v1, v2}, Lcom/kannova/app/ControlCenter;->selector(Ljava/lang/String;[Ljava/lang/String;ILcom/kannova/app/MainActivity$IntAction;)V

    .line 348
    const-string v0, "Additional controls"

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    const-string v0, "Advanced display"

    const-string v1, "Interface color"

    const-string v2, "Theme for this site"

    const-string v3, "Restore Original"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda17;-><init>(Lcom/kannova/app/ControlCenter;)V

    invoke-virtual {p0, v0, v5, v5, v1}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method bookmarks()V
    .registers 11

    .line 270
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Bookmarks are unavailable in private mode."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 271
    :cond_e
    const-string v0, "bookmarks"

    iput-object v0, p0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    .line 272
    const-string v0, "Bookmarks"

    const-string v1, "Manage saved websites"

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/ControlCenter;->start(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1d

    return-void

    .line 273
    :cond_1d
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->undoBookmark:Lorg/json/JSONObject;

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda42;

    invoke-direct {v1, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda42;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v2, "Undo last removal"

    const-string v3, "Restore removed bookmark"

    invoke-virtual {p0, v2, v3, v1}, Lcom/kannova/app/ControlCenter;->actionLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 274
    :cond_35
    const-string v0, "Saved websites"

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "favorites"

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->list(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    move v6, v5

    .line 275
    :goto_58
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_a5

    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_a2

    const-string v8, "url"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_a2

    const-string v9, "name"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "site:"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, "icon"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a2
    add-int/lit8 v6, v6, 0x1

    goto :goto_58

    .line 276
    :cond_a5
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_bb

    const/16 v0, 0xe

    iget v1, p0, Lcom/kannova/app/ControlCenter;->fg:I

    const-string v2, "No saved websites."

    invoke-virtual {p0, v2, v0, v1, v5}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_db

    :cond_bb
    new-array v0, v5, [Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    new-array v1, v5, [Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    new-array v2, v5, [Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    new-instance v4, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda43;

    invoke-direct {v4, p0, v3}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda43;-><init>(Lcom/kannova/app/ControlCenter;Ljava/util/ArrayList;)V

    invoke-virtual {p0, v0, v1, v2, v4}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    .line 277
    :goto_db
    const-string v0, "Manage"

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    const-string v0, "Rename / reorder / remove"

    const-string v1, "Pin shortcut"

    const-string v2, "Add another website"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "tools"

    const-string v2, "home"

    const-string v3, "globe"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda44;

    invoke-direct {v2, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda44;-><init>(Lcom/kannova/app/ControlCenter;)V

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v3, v1, v2}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method brightness()V
    .registers 3

    .line 314
    const-string v0, "brightness"

    iput-object v0, p0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    const-string v0, "Screen brightness"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/ControlCenter;->start(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    return-void

    .line 315
    :cond_e
    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->brightnessControls()V

    return-void
.end method

.method brightnessControls()V
    .registers 11

    .line 318
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->tv:Z

    const/4 v1, 0x0

    const/high16 v2, 0x41000000    # 8.0f

    if-eqz v0, :cond_2d

    const/16 v0, 0xd

    iget v3, p0, Lcom/kannova/app/ControlCenter;->accent:I

    const-string v4, "TV panel brightness is controlled by the TV. This setting applies only where Android supports app brightness."

    invoke-virtual {p0, v4, v0, v3, v1}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-virtual {p0, v3}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v4

    invoke-virtual {p0, v3}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v5

    invoke-virtual {p0, v3}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v3

    invoke-virtual {p0, v2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v6

    invoke-virtual {v0, v4, v5, v3, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v3, p0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_2d
    const/16 v0, 0xf

    .line 319
    iget v3, p0, Lcom/kannova/app/ControlCenter;->fg:I

    const-string v4, ""

    const/4 v5, 0x1

    invoke-virtual {p0, v4, v0, v3, v5}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 320
    new-instance v3, Landroid/widget/SeekBar;

    iget-object v4, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v3, v4}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const-string v4, "Manual brightness percentage"

    invoke-virtual {v3, v4}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    const/16 v4, 0x5a

    .line 321
    invoke-virtual {v3, v4}, Landroid/widget/SeekBar;->setMax(I)V

    iget-object v4, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget v4, v4, Lcom/kannova/app/MainActivity;->screenBrightness:I

    add-int/lit8 v4, v4, -0xa

    invoke-virtual {v3, v4}, Landroid/widget/SeekBar;->setProgress(I)V

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Landroid/widget/SeekBar;->setKeyProgressIncrement(I)V

    .line 322
    iget v4, p0, Lcom/kannova/app/ControlCenter;->accent:I

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    iget v4, p0, Lcom/kannova/app/ControlCenter;->accent:I

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 323
    new-instance v4, Landroid/widget/Switch;

    iget-object v6, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v4, v6}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    const-string v6, "Automatic (system brightness)"

    invoke-virtual {v4, v6}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v4, v6}, Landroid/widget/Switch;->setTextSize(F)V

    .line 324
    iget v6, p0, Lcom/kannova/app/ControlCenter;->fg:I

    invoke-virtual {v4, v6}, Landroid/widget/Switch;->setTextColor(I)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {p0, v6}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v7

    const/high16 v8, 0x41200000    # 10.0f

    invoke-virtual {p0, v8}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v9

    invoke-virtual {p0, v6}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v6

    invoke-virtual {p0, v8}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v8

    invoke-virtual {v4, v7, v9, v6, v8}, Landroid/widget/Switch;->setPadding(IIII)V

    iget-object v6, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v6, v6, Lcom/kannova/app/MainActivity;->tv:Z

    const/high16 v7, 0x42600000    # 56.0f

    if-eqz v6, :cond_a0

    const/high16 v6, 0x42280000    # 42.0f

    goto :goto_a1

    :cond_a0
    move v6, v7

    :goto_a1
    invoke-virtual {p0, v6}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/Switch;->setMinHeight(I)V

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->tileBackground()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/Switch;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v6, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v6, v6, Lcom/kannova/app/MainActivity;->screenBrightnessAuto:Z

    invoke-virtual {v4, v6}, Landroid/widget/Switch;->setChecked(Z)V

    invoke-virtual {v4, v5}, Landroid/widget/Switch;->setFocusable(Z)V

    .line 325
    new-instance v5, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0, v3, v0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/ControlCenter;Landroid/widget/SeekBar;Landroid/widget/TextView;)V

    .line 326
    new-instance v6, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda3;

    invoke-direct {v6, p0, v5}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/ControlCenter;Ljava/lang/Runnable;)V

    invoke-virtual {v4, v6}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 327
    new-instance v6, Lcom/kannova/app/ControlCenter$6;

    invoke-direct {v6, p0, v5}, Lcom/kannova/app/ControlCenter$6;-><init>(Lcom/kannova/app/ControlCenter;Ljava/lang/Runnable;)V

    invoke-virtual {v3, v6}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const/4 v6, -0x2

    .line 332
    invoke-virtual {p0, v4, v6}, Lcom/kannova/app/ControlCenter;->addSetting(Landroid/view/View;I)V

    invoke-virtual {p0, v2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v4

    invoke-virtual {p0, v2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v8

    invoke-virtual {p0, v2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v2

    invoke-virtual {v0, v4, v8, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p0, v0, v6}, Lcom/kannova/app/ControlCenter;->addSetting(Landroid/view/View;I)V

    invoke-virtual {p0, v7}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v0

    invoke-virtual {p0, v3, v0}, Lcom/kannova/app/ControlCenter;->addSetting(Landroid/view/View;I)V

    invoke-interface {v5}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method checkbox(Ljava/lang/String;ZLcom/kannova/app/MainActivity$IntAction;)V
    .registers 8

    .line 302
    new-instance v0, Landroid/widget/CheckBox;

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    iget p1, p0, Lcom/kannova/app/ControlCenter;->fg:I

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setTextColor(I)V

    const-string p1, "sans-serif"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setTypeface(Landroid/graphics/Typeface;)V

    iget p1, p0, Lcom/kannova/app/ControlCenter;->accent:I

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p1, p1, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz p1, :cond_2b

    const/high16 p1, 0x42280000    # 42.0f

    goto :goto_2d

    :cond_2b
    const/high16 p1, 0x42480000    # 50.0f

    :goto_2d
    invoke-virtual {p0, p1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setMinHeight(I)V

    const/high16 p1, 0x41200000    # 10.0f

    invoke-virtual {p0, p1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-virtual {p0, v2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v3

    invoke-virtual {p0, p1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result p1

    invoke-virtual {p0, v2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/CheckBox;->setPadding(IIII)V

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->tileBackground()Landroid/graphics/drawable/StateListDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setFocusable(Z)V

    invoke-virtual {v0, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    new-instance p1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda9;

    invoke-direct {p1, p3}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda9;-><init>(Lcom/kannova/app/MainActivity$IntAction;)V

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const/4 p1, -0x2

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/ControlCenter;->addSetting(Landroid/view/View;I)V

    return-void
.end method

.method choices(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V
    .registers 6

    .line 189
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-ne v0, p0, :cond_11

    new-instance v0, Lcom/kannova/app/ControlCenter;

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Lcom/kannova/app/ControlCenter;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v0, p1, p2, p3}, Lcom/kannova/app/ControlCenter;->choices(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    :cond_11
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/ControlCenter;->start(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1b

    invoke-virtual {p0, p2, v0, v0, p3}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    :cond_1b
    return-void
.end method

.method closeAll()V
    .registers 3

    .line 48
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_28

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    iget-object v0, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    if-ne v0, v1, :cond_1e

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/kannova/app/MainActivity;->inMenu:Z

    :cond_1e
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->immersive()V

    :cond_28
    return-void
.end method

.method controls()V
    .registers 9

    .line 351
    const-string v0, "controls"

    iput-object v0, p0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    const-string v0, "Input & floating menu"

    const-string v1, "Touch, remote and controller"

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/ControlCenter;->start(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    return-void

    .line 352
    :cond_f
    const-string v0, "Touch only"

    const-string v1, "Cursor disabled"

    const-string v2, "Automatic"

    const-string v3, "Remote cursor"

    const-string v4, "Focus navigation"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget v1, v1, Lcom/kannova/app/MainActivity;->mode:I

    new-instance v2, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda19;

    invoke-direct {v2, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda19;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v3, "Cursor mode"

    invoke-virtual {p0, v3, v0, v1, v2}, Lcom/kannova/app/ControlCenter;->radio(Ljava/lang/String;[Ljava/lang/String;ILcom/kannova/app/MainActivity$IntAction;)V

    .line 353
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->smartFocus()Z

    move-result v0

    new-instance v1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda20;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v2, "Smart focus in Automatic mode"

    invoke-virtual {p0, v2, v0, v1}, Lcom/kannova/app/ControlCenter;->toggle(Ljava/lang/String;ZLcom/kannova/app/MainActivity$IntAction;)V

    .line 354
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "controllerNav"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    new-instance v1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda21;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v3, "Controller navigation"

    invoke-virtual {p0, v3, v0, v1}, Lcom/kannova/app/ControlCenter;->toggle(Ljava/lang/String;ZLcom/kannova/app/MainActivity$IntAction;)V

    .line 355
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->tv:Z

    if-nez v0, :cond_6e

    const-string v0, "Portrait"

    const-string v1, "Landscape"

    const-string v3, "Follow device"

    filled-new-array {v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget v1, v1, Lcom/kannova/app/MainActivity;->orientation:I

    new-instance v3, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda22;

    invoke-direct {v3, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda22;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v4, "Rotation"

    invoke-virtual {p0, v4, v0, v1, v3}, Lcom/kannova/app/ControlCenter;->radio(Ljava/lang/String;[Ljava/lang/String;ILcom/kannova/app/MainActivity$IntAction;)V

    .line 356
    :cond_6e
    const-string v0, "Bottom"

    const-string v1, "Top"

    const-string v3, "Right"

    const-string v4, "Left"

    filled-new-array {v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget v1, v1, Lcom/kannova/app/MainActivity;->edgePosition:I

    if-nez v1, :cond_82

    const/4 v2, 0x0

    goto :goto_93

    :cond_82
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget v1, v1, Lcom/kannova/app/MainActivity;->edgePosition:I

    if-ne v1, v2, :cond_89

    goto :goto_93

    :cond_89
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget v1, v1, Lcom/kannova/app/MainActivity;->edgePosition:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_92

    const/4 v2, 0x3

    goto :goto_93

    :cond_92
    const/4 v2, 0x2

    :goto_93
    new-instance v1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda23;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v3, "Floating menu edge"

    invoke-virtual {p0, v3, v0, v2, v1}, Lcom/kannova/app/ControlCenter;->selector(Ljava/lang/String;[Ljava/lang/String;ILcom/kannova/app/MainActivity$IntAction;)V

    .line 357
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget v3, v0, Lcom/kannova/app/MainActivity;->edgeOpacity:I

    new-instance v7, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda24;

    invoke-direct {v7, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda24;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v2, "Floating button opacity"

    const/16 v4, 0x14

    const/16 v5, 0x64

    const/4 v6, 0x5

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lcom/kannova/app/ControlCenter;->seek(Ljava/lang/String;IIIILcom/kannova/app/MainActivity$IntAction;)V

    .line 358
    const-string v0, "More input settings"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda25;-><init>(Lcom/kannova/app/ControlCenter;)V

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v3, v3, v2}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method dp(F)I
    .registers 3

    .line 73
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result p1

    return p1
.end method

.method editBookmarks()V
    .registers 8

    .line 280
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "favorites"

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->list(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    .line 281
    :goto_f
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_48

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_1e

    const-string v4, "Unknown"

    goto :goto_42

    :cond_1e
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "name"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "url"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_42
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    .line 282
    :cond_48
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_56

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "No bookmarks."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 283
    :cond_56
    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    new-instance v2, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/ControlCenter;Lorg/json/JSONArray;)V

    const-string v0, "Edit bookmark"

    invoke-virtual {p0, v0, v1, v2}, Lcom/kannova/app/ControlCenter;->choices(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method goBack()V
    .registers 4

    .line 50
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->parent:Lcom/kannova/app/ControlCenter;

    if-nez v0, :cond_8

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->closeAll()V

    return-void

    .line 51
    :cond_8
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iput-object v0, v1, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    .line 52
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    const-string v2, "main"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    const-string v2, "bookmarks"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    const-string v2, "appearance"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    const-string v2, "settings"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    goto :goto_43

    .line 53
    :cond_35
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->relayout()V

    invoke-direct {v0}, Lcom/kannova/app/ControlCenter;->restorePosition()V

    return-void

    .line 52
    :cond_43
    :goto_43
    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->refresh()V

    return-void
.end method

.method grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V
    .registers 12

    .line 181
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    new-instance v0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda34;

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda34;-><init>(Lcom/kannova/app/ControlCenter;Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    .line 186
    iget-object p1, v1, Lcom/kannova/app/ControlCenter;->gridLayouts:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method iconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/FrameLayout;
    .registers 8

    .line 69
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->tileBackground()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, p2}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    invoke-virtual {v0, p2}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 70
    new-instance p2, Lcom/kannova/app/ControlCenter$Glyph;

    invoke-direct {p2, p0, p1}, Lcom/kannova/app/ControlCenter$Glyph;-><init>(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v1, 0x41c80000    # 25.0f

    invoke-virtual {p0, v1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v1

    const/16 v3, 0x11

    invoke-direct {p1, v2, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, p2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda36;

    invoke-direct {p1, p3}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda36;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method iconFor(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 188
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "video"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "play"

    if-nez v0, :cond_110

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_110

    const-string v0, "media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_20

    goto/16 :goto_110

    :cond_20
    const-string v0, "theme"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10d

    const-string v0, "color"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10d

    const-string v0, "display"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3a

    goto/16 :goto_10d

    :cond_3a
    const-string v0, "privacy"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10a

    const-string v0, "protect"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10a

    const-string v0, "cookie"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_54

    goto/16 :goto_10a

    :cond_54
    const-string v0, "download"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_109

    const-string v1, "export"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_66

    goto/16 :goto_109

    :cond_66
    const-string v0, "home"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6f

    return-object v0

    :cond_6f
    const-string v0, "site"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_106

    const-string v0, "url"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_106

    const-string v0, "search"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_89

    goto/16 :goto_106

    :cond_89
    const-string v0, "favorite"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_103

    const-string v0, "bookmark"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9b

    goto/16 :goto_103

    :cond_9b
    const-string v0, "reload"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_100

    const-string v0, "retry"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_ac

    goto :goto_100

    :cond_ac
    const-string v0, "history"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_fd

    const-string v0, "tab"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_bd

    goto :goto_fd

    :cond_bd
    const-string v0, "cursor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_fc

    const-string v1, "input"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_fc

    const-string v1, "control"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_d6

    goto :goto_fc

    :cond_d6
    const-string v0, "exit"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_fc

    const-string v1, "close"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_e7

    goto :goto_fc

    :cond_e7
    const-string v0, "guide"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "help"

    if-nez v0, :cond_fb

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_f8

    goto :goto_fb

    :cond_f8
    const-string p1, "settings"

    return-object p1

    :cond_fb
    :goto_fb
    return-object v1

    :cond_fc
    :goto_fc
    return-object v0

    :cond_fd
    :goto_fd
    const-string p1, "clock"

    return-object p1

    :cond_100
    :goto_100
    const-string p1, "refresh"

    return-object p1

    :cond_103
    :goto_103
    const-string p1, "star"

    return-object p1

    :cond_106
    :goto_106
    const-string p1, "globe"

    return-object p1

    :cond_109
    :goto_109
    return-object v0

    :cond_10a
    :goto_10a
    const-string p1, "shield"

    return-object p1

    :cond_10d
    :goto_10d
    const-string p1, "palette"

    return-object p1

    :cond_110
    :goto_110
    return-object v1
.end method

.method synthetic lambda$appearance$38$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 336
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->setSiteDesktop(Z)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->reloadAppearance()V

    return-void
.end method

.method synthetic lambda$appearance$39$com-kannova-app-ControlCenter(Ljava/util/ArrayList;I)V
    .registers 4

    .line 342
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->setPageScale(I)V

    return-void
.end method

.method synthetic lambda$appearance$40$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 345
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iput p1, v0, Lcom/kannova/app/MainActivity;->theme:I

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "theme"

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->setLocalTheme(I)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->reloadAppearance()V

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->refresh()V

    return-void
.end method

.method synthetic lambda$appearance$41$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 347
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iput p1, v0, Lcom/kannova/app/MainActivity;->themeEngine:I

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "themeEngine"

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->reloadAppearance()V

    return-void
.end method

.method synthetic lambda$appearance$42$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 348
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    sget-object v1, Lcom/kannova/app/Palettes;->NAMES:[Ljava/lang/String;

    array-length v1, v1

    if-ne p1, v1, :cond_8

    const/4 p1, -0x1

    :cond_8
    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->setLocalTheme(I)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->reloadAppearance()V

    return-void
.end method

.method synthetic lambda$appearance$43$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 348
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x6

    new-array v1, v1, [I

    fill-array-data v1, :array_e

    aget p1, v1, p1

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->applyInterfaceTheme(I)V

    return-void

    :array_e
    .array-data 4
        0x5
        0x6
        0x7
        0x8
        0x2
        0x3
    .end array-data
.end method

.method synthetic lambda$appearance$44$com-kannova-app-ControlCenter(I)V
    .registers 8

    .line 0
    const/4 v0, 0x1

    if-nez p1, :cond_14

    .line 348
    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->themeOptions(Z)[Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda37;

    invoke-direct {v0, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda37;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v1, "Theme for this site"

    invoke-virtual {p0, v1, p1, v0}, Lcom/kannova/app/ControlCenter;->choices(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    :cond_14
    if-ne p1, v0, :cond_22

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->setLocalTheme(I)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->reloadAppearance()V

    return-void

    :cond_22
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2b

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->displayAdvanced()V

    return-void

    :cond_2b
    const-string v4, "Midnight Dark"

    const-string v5, "AMOLED Black"

    const-string v0, "Matte Purple"

    const-string v1, "Matte Gold"

    const-string v2, "Matte Red"

    const-string v3, "Matte Green"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda38;

    invoke-direct {v0, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda38;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v1, "Interface color"

    invoke-virtual {p0, v1, p1, v0}, Lcom/kannova/app/ControlCenter;->choices(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method synthetic lambda$bookmarks$15$com-kannova-app-ControlCenter()V
    .registers 2

    .line 273
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->restoreBookmark()V

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->refresh()V

    return-void
.end method

.method synthetic lambda$bookmarks$16$com-kannova-app-ControlCenter(Ljava/util/ArrayList;I)V
    .registers 4

    .line 276
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$bookmarks$17$com-kannova-app-ControlCenter(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 277
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p2, p1}, Lcom/kannova/app/MainActivity;->saveFavorite(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->refresh()V

    return-void
.end method

.method synthetic lambda$bookmarks$18$com-kannova-app-ControlCenter(Ljava/lang/String;)V
    .registers 8

    .line 277
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda18;

    invoke-direct {v5, p0, p1}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda18;-><init>(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V

    const-string v1, "Bookmark name"

    const-string v3, "Name"

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/kannova/app/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/kannova/app/MainActivity$TextAction;)V

    return-void
.end method

.method synthetic lambda$bookmarks$19$com-kannova-app-ControlCenter(I)V
    .registers 8

    .line 0
    if-nez p1, :cond_14

    .line 277
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    new-instance v5, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda33;

    invoke-direct {v5, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda33;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v1, "Bookmark address"

    const-string v2, "https://"

    const-string v3, "https://example.com"

    const/4 v4, 0x1

    invoke-virtual/range {v0 .. v5}, Lcom/kannova/app/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/kannova/app/MainActivity$TextAction;)V

    return-void

    :cond_14
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1b

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->editBookmarks()V

    return-void

    :cond_1b
    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->pinShortcut()V

    return-void
.end method

.method synthetic lambda$brightnessControls$36$com-kannova-app-ControlCenter(Landroid/widget/SeekBar;Landroid/widget/TextView;)V
    .registers 5

    .line 325
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->screenBrightnessAuto:Z

    xor-int/lit8 v1, v0, 0x1

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    if-eqz v0, :cond_f

    const v1, 0x3ee66666    # 0.45f

    goto :goto_11

    :cond_f
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_11
    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setAlpha(F)V

    const-string p1, "Manual brightness \u00b7 "

    if-eqz v0, :cond_27

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget p1, p1, Lcom/kannova/app/MainActivity;->screenBrightness:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "% (Auto on)"

    goto :goto_35

    :cond_27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget p1, p1, Lcom/kannova/app/MainActivity;->screenBrightness:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "%"

    :goto_35
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$brightnessControls$37$com-kannova-app-ControlCenter(Ljava/lang/Runnable;Landroid/widget/CompoundButton;Z)V
    .registers 5

    .line 326
    iget-object p2, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget v0, p2, Lcom/kannova/app/MainActivity;->screenBrightness:I

    invoke-virtual {p2, p3, v0}, Lcom/kannova/app/MainActivity;->setScreenBrightness(ZI)V

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$controls$45$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 352
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iput p1, v0, Lcom/kannova/app/MainActivity;->mode:I

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "cursorMode"

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->hidePointer()V

    return-void
.end method

.method synthetic lambda$controls$46$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 353
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->setSmartFocus(Z)V

    return-void
.end method

.method synthetic lambda$controls$47$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 354
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    const-string p1, "controllerNav"

    invoke-virtual {v0, p1, v1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$controls$48$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 355
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iput p1, v0, Lcom/kannova/app/MainActivity;->orientation:I

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "orientation"

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->applyOrientation()V

    return-void
.end method

.method synthetic lambda$controls$49$com-kannova-app-ControlCenter(I)V
    .registers 7

    .line 356
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x3

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x1

    filled-new-array {v3, v4, v1, v2}, [I

    move-result-object v1

    aget p1, v1, p1

    iput p1, v0, Lcom/kannova/app/MainActivity;->edgePosition:I

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p1, Lcom/kannova/app/MainActivity;->edgeFraction:F

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "edgePosition"

    iget v1, p1, Lcom/kannova/app/MainActivity;->edgePosition:I

    invoke-virtual {p1, v0, v1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "edgeFraction"

    const/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->edgeParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method synthetic lambda$controls$50$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 357
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iput p1, v0, Lcom/kannova/app/MainActivity;->edgeOpacity:I

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "edgeOpacity"

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    int-to-float p1, p1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setAlpha(F)V

    return-void
.end method

.method synthetic lambda$controls$51$com-kannova-app-ControlCenter(I)V
    .registers 2

    .line 358
    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->controlsAdvanced()V

    return-void
.end method

.method synthetic lambda$editBookmarks$20$com-kannova-app-ControlCenter(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 5

    .line 285
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "url"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1, v1}, Lcom/kannova/app/MainActivity;->editBookmark(Ljava/lang/String;Ljava/lang/String;IZ)V

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->returnToBookmarks()V

    return-void
.end method

.method synthetic lambda$editBookmarks$21$com-kannova-app-ControlCenter(Lorg/json/JSONObject;I)V
    .registers 9

    .line 0
    if-nez p2, :cond_18

    .line 285
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string p2, "name"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda12;

    invoke-direct {v5, p0, p1}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda12;-><init>(Lcom/kannova/app/ControlCenter;Lorg/json/JSONObject;)V

    const-string v1, "Bookmark name"

    const-string v3, "Name"

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/kannova/app/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/kannova/app/MainActivity$TextAction;)V

    return-void

    .line 286
    :cond_18
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "url"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p2, v2, :cond_26

    const/4 v3, -0x1

    goto :goto_2c

    :cond_26
    const/4 v3, 0x2

    if-ne p2, v3, :cond_2b

    move v3, v2

    goto :goto_2c

    :cond_2b
    move v3, v1

    :goto_2c
    const/4 v4, 0x3

    if-ne p2, v4, :cond_30

    move v1, v2

    :cond_30
    const/4 p2, 0x0

    invoke-virtual {v0, p1, p2, v3, v1}, Lcom/kannova/app/MainActivity;->editBookmark(Ljava/lang/String;Ljava/lang/String;IZ)V

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->returnToBookmarks()V

    return-void
.end method

.method synthetic lambda$editBookmarks$22$com-kannova-app-ControlCenter(Lorg/json/JSONArray;I)V
    .registers 8

    .line 283
    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_7

    return-void

    .line 284
    :cond_7
    new-instance p2, Lcom/kannova/app/ControlCenter;

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {p2, v0}, Lcom/kannova/app/ControlCenter;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v0, "name"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Move down"

    const-string v2, "Remove"

    const-string v3, "Rename"

    const-string v4, "Move up"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda39;

    invoke-direct {v2, p0, p1}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda39;-><init>(Lcom/kannova/app/ControlCenter;Lorg/json/JSONObject;)V

    invoke-virtual {p2, v0, v1, v2}, Lcom/kannova/app/ControlCenter;->choices(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method synthetic lambda$grid$8$com-kannova-app-ControlCenter(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V
    .registers 15

    .line 182
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v0, 0x0

    move v1, v0

    .line 183
    :goto_5
    array-length v2, p2

    if-ge v1, v2, :cond_63

    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v8, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v2, v0

    .line 184
    :goto_20
    iget v3, p0, Lcom/kannova/app/ControlCenter;->columns:I

    const/4 v4, 0x1

    if-ge v2, v3, :cond_5c

    add-int v3, v1, v2

    array-length v5, p2

    if-ge v3, v5, :cond_47

    aget-object v4, p2, v3

    if-nez p3, :cond_31

    const-string v5, ""

    goto :goto_33

    :cond_31
    aget-object v5, p3, v3

    :goto_33
    if-nez p4, :cond_3a

    invoke-virtual {p0, v4}, Lcom/kannova/app/ControlCenter;->iconFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_3c

    :cond_3a
    aget-object v6, p4, v3

    :goto_3c
    new-instance v7, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda11;

    invoke-direct {v7, p5, v3}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda11;-><init>(Lcom/kannova/app/MainActivity$Choice;I)V

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Lcom/kannova/app/ControlCenter;->tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Landroid/widget/LinearLayout;)V

    move-object v5, v3

    goto :goto_59

    :cond_47
    move-object v5, p0

    new-instance v3, Landroid/view/View;

    iget-object v6, v5, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v3, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v0, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_59
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    :cond_5c
    move-object v5, p0

    .line 183
    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_5

    :cond_63
    move-object v5, p0

    return-void
.end method

.method synthetic lambda$main$11$com-kannova-app-ControlCenter(Landroid/widget/LinearLayout;)V
    .registers 4

    .line 211
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 212
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1, v0}, Lcom/kannova/app/MainActivity;->rememberable(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1e

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    const-string v0, "Enter a normal HTTPS website"

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    .line 213
    :cond_1e
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1, v0}, Lcom/kannova/app/MainActivity;->setStartupPage(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    const-string v0, "start-page"

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lcom/kannova/app/ControlCenter;->updateStartPageButton(Landroid/widget/TextView;)V

    :cond_37
    return-void
.end method

.method synthetic lambda$main$12$com-kannova-app-ControlCenter([Z[ZLandroid/widget/TextView;Landroid/widget/LinearLayout;ILandroid/widget/LinearLayout;)V
    .registers 16

    .line 219
    iget v1, p0, Lcom/kannova/app/ControlCenter;->panelDp:I

    invoke-static {v1}, Lcom/kannova/app/UiPolicy;->inlineStartPage(I)Z

    move-result v7

    const/4 v8, 0x0

    .line 220
    aget-boolean v1, p1, v8

    if-eqz v1, :cond_10

    aget-boolean v1, p2, v8

    if-ne v1, v7, :cond_10

    return-void

    .line 221
    :cond_10
    invoke-virtual {p3}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_1f

    invoke-virtual {p3}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1f
    if-eqz v7, :cond_31

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, -0x2

    const/16 v3, 0xa

    const/4 v4, 0x0

    move-object v0, p0

    move v2, p5

    .line 222
    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/ControlCenter;->spaced(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p4, p3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4b

    :cond_31
    const/high16 v1, 0x42400000    # 48.0f

    .line 223
    invoke-virtual {p0, v1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, -0x2

    const/4 v3, 0x0

    const/16 v4, 0xa

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/ControlCenter;->spaced(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const v0, 0x800005

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    move-object v0, p6

    invoke-virtual {p6, p3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    :goto_4b
    aput-boolean v7, p2, v8

    const/4 v0, 0x1

    aput-boolean v0, p1, v8

    return-void
.end method

.method synthetic lambda$main$13$com-kannova-app-ControlCenter(Ljava/util/ArrayList;I)V
    .registers 4

    .line 249
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$main$14$com-kannova-app-ControlCenter(I)V
    .registers 4

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;
    packed-switch p1, :quick_data
    return-void

    :quick_pip
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->pip()V
    return-void

    :quick_downloadCurrentMedia
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->downloadCurrentMedia()V
    return-void

    :quick_library
    iget-object v1, v0, Lcom/kannova/app/MainActivity;->downloads:Lcom/kannova/app/Downloads;
    invoke-virtual {v1}, Lcom/kannova/app/Downloads;->show()V
    return-void

    :quick_openAirControl
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->openAirControl()V
    return-void

    :quick_displayMenu
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->displayMenu()V
    return-void

    :quick_controlsMenu
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->controlsMenu()V
    return-void

    :quick_privacyMenu
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->privacyMenu()V
    return-void

    :quick_tabsMenu
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->tabsMenu()V
    return-void

    :quick_toolsMenu
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->toolsMenu()V
    return-void

    :quick_settingsMenu
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->settingsMenu()V
    return-void

    :quick_guide
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->guide(I)V
    return-void

    :quick_updates
    new-instance v1, Lcom/kannova/app/ControlCenter;
    invoke-direct {v1, v0}, Lcom/kannova/app/ControlCenter;-><init>(Lcom/kannova/app/MainActivity;)V
    invoke-direct {v1}, Lcom/kannova/app/ControlCenter;->updates()V
    return-void

    :quick_data
    .packed-switch 0x0
        :quick_pip
        :quick_downloadCurrentMedia
        :quick_library
        :quick_openAirControl
        :quick_displayMenu
        :quick_controlsMenu
        :quick_privacyMenu
        :quick_tabsMenu
        :quick_toolsMenu
        :quick_settingsMenu
        :quick_guide
        :quick_updates
    .end packed-switch
.end method

.method synthetic lambda$main$9$com-kannova-app-ControlCenter()V
    .registers 5

    .line 204
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    const-string v1, "Enter a valid HTTPS address"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    :cond_18
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    iget-object v2, p0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1, v0}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$privacy$52$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 362
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iput p1, v0, Lcom/kannova/app/MainActivity;->level:I

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "level"

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->applyCookies()V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->reload()V

    return-void
.end method

.method synthetic lambda$privacy$53$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 363
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    iput-boolean v1, v0, Lcom/kannova/app/MainActivity;->thirdCookies:Z

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "thirdCookies"

    iget-boolean v1, p1, Lcom/kannova/app/MainActivity;->thirdCookies:Z

    invoke-virtual {p1, v0, v1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->applyCookies()V

    return-void
.end method

.method synthetic lambda$privacy$54$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 364
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    iput-boolean v1, v0, Lcom/kannova/app/MainActivity;->stripTracking:Z

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "strip"

    iget-boolean v1, p1, Lcom/kannova/app/MainActivity;->stripTracking:Z

    invoke-virtual {p1, v0, v1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->applyCookies()V

    return-void
.end method

.method synthetic lambda$privacy$55$com-kannova-app-ControlCenter(I)V
    .registers 2

    .line 0
    if-nez p1, :cond_8

    .line 365
    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->privacyAdvanced()V

    return-void

    :cond_8
    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->clearData()V

    return-void
.end method

.method synthetic lambda$restorePosition$0$com-kannova-app-ControlCenter()V
    .registers 6

    .line 25
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-ne v0, p0, :cond_7d

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_7d

    .line 26
    :cond_10
    iget v0, p0, Lcom/kannova/app/ControlCenter;->scrollPosition:I

    if-lez v0, :cond_1a

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Lcom/kannova/app/ControlCenter$CappedScroll;->scrollTo(II)V

    .line 27
    :cond_1a
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->tv:Z

    if-nez v0, :cond_29

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->isInTouchMode()Z

    move-result v0

    if-eqz v0, :cond_29

    goto :goto_7d

    .line 28
    :cond_29
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getFocusables(I)Ljava/util/ArrayList;

    move-result-object v0

    .line 29
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->focusKey:Ljava/lang/String;

    if-eqz v1, :cond_57

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_38
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_57

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 30
    iget-object v3, p0, Lcom/kannova/app/ControlCenter;->focusKey:Ljava/lang/String;

    invoke-virtual {v2}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_38

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    move-result v2

    if-eqz v2, :cond_38

    goto :goto_7d

    .line 32
    :cond_57
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v1, v1, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v1, :cond_7d

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_61
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget-object v2, p0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    if-eq v1, v2, :cond_61

    invoke-virtual {v1}, Landroid/view/View;->isClickable()Z

    move-result v2

    if-eqz v2, :cond_61

    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    move-result v1

    if-eqz v1, :cond_61

    :cond_7d
    :goto_7d
    return-void
.end method

.method synthetic lambda$settings$28$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 307
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iput p1, v0, Lcom/kannova/app/MainActivity;->performance:I

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "performance"

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->applyPerformance()V

    return-void
.end method

.method synthetic lambda$settings$29$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 308
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    const-string p1, "desktop"

    invoke-virtual {v0, p1, v1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, p1, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->applyDesktopFor(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->reloadAppearance()V

    return-void
.end method

.method synthetic lambda$settings$30$com-kannova-app-ControlCenter(Ljava/lang/String;)V
    .registers 3

    .line 308
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->setStartupPage(Ljava/lang/String;)Z

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->refresh()V

    return-void
.end method

.method synthetic lambda$settings$31$com-kannova-app-ControlCenter(I)V
    .registers 8

    .line 308
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, v0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_d

    const-string p1, "https://www.amazon.ca/"

    goto :goto_11

    :cond_d
    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    :goto_11
    move-object v2, p1

    new-instance v5, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda10;

    invoke-direct {v5, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda10;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v1, "Startup website"

    const-string v3, "https://example.com"

    const/4 v4, 0x1

    invoke-virtual/range {v0 .. v5}, Lcom/kannova/app/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/kannova/app/MainActivity$TextAction;)V

    return-void
.end method

.method synthetic lambda$settings$32$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 308
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    const-string p1, "awake"

    invoke-virtual {v0, p1, v1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->applyPerformance()V

    return-void
.end method

.method synthetic lambda$settings$33$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 309
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    const-string p1, "restore"

    invoke-virtual {v0, p1, v1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$settings$34$com-kannova-app-ControlCenter(I)V
    .registers 4

    .line 309
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    const-string p1, "historyEnabled"

    invoke-virtual {v0, p1, v1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$settings$35$com-kannova-app-ControlCenter(I)V
    .registers 3

    .line 0
    if-nez p1, :cond_8

    .line 311
    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->settingsAdvanced()V

    return-void

    :cond_8
    const/4 v0, 0x1

    if-ne p1, v0, :cond_11

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->diagnostic()V

    return-void

    :cond_11
    const/4 v0, 0x3
    if-ne p1, v0, :settings_clear
    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;
    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->videoMenu()V
    return-void

    :settings_clear
    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->clearData()V

    return-void
.end method

.method synthetic lambda$slider$27$com-kannova-app-ControlCenter(Lcom/kannova/app/MainActivity$IntAction;[II)V
    .registers 4

    .line 0
    const/4 p3, 0x0

    .line 303
    aget p2, p2, p3

    invoke-interface {p1, p2}, Lcom/kannova/app/MainActivity$IntAction;->accept(I)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-ne p1, p0, :cond_f

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->goBack()V

    :cond_f
    return-void
.end method

.method synthetic lambda$start$3$com-kannova-app-ControlCenter(Landroid/content/DialogInterface;)V
    .registers 3

    .line 120
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    iget-object v0, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    if-ne v0, p1, :cond_1d

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/kannova/app/MainActivity;->inMenu:Z

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->immersive()V

    :cond_1d
    return-void
.end method

.method synthetic lambda$start$4$com-kannova-app-ControlCenter()V
    .registers 3

    .line 129
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    const-string v1, "https://www.amazon.ca/"

    goto :goto_11

    :cond_d
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v1, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    :goto_11
    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$start$5$com-kannova-app-ControlCenter()V
    .registers 2

    .line 130
    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->closeAll()V

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->closeVideo()V

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->reload()V

    return-void
.end method

.method synthetic lambda$tile$6$com-kannova-app-ControlCenter(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 3

    .line 178
    invoke-virtual {p2}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/kannova/app/ControlCenter;->focusKey:Ljava/lang/String;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method main()V
    .registers 18

    move-object/from16 v0, p0

    .line 191
    const-string v1, "main"

    iput-object v1, v0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    .line 192
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v1, v1, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v1, :cond_f

    const-string v1, "Private session"

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    const-string v2, "Main Control"

    invoke-virtual {v0, v2, v1}, Lcom/kannova/app/ControlCenter;->start(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_19

    return-void

    .line 193
    :cond_19
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v1, v1, Lcom/kannova/app/MainActivity;->tv:Z

    const-string v2, "Website address"

    if-nez v1, :cond_24

    invoke-virtual {v0, v2}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    .line 194
    :cond_24
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v8, 0x10

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 195
    new-instance v1, Landroid/widget/EditText;

    iget-object v3, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v1, v3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;
    invoke-static {v3, v1}, Lcom/kannova/app/AirUi39a;->configureEditor(Lcom/kannova/app/MainActivity;Landroid/widget/EditText;)V

    const/4 v9, 0x1

    invoke-virtual {v1, v9}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setTextSize(F)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    iget v2, v0, Lcom/kannova/app/ControlCenter;->fg:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    iget v2, v0, Lcom/kannova/app/ControlCenter;->accent:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 196
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextDirection(I)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    const-string v2, "https://example.com"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v0, v10}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v2

    const/high16 v11, 0x41000000    # 8.0f

    invoke-virtual {v0, v11}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v3

    invoke-virtual {v0, v10}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v4

    invoke-virtual {v0, v11}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 197
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->tileBackground()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 198
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 201
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->draftAddress:Ljava/lang/String;

    .line 202
    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, v2, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    iget-object v3, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v3, v3, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/kannova/app/UiPolicy;->displayAddress(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/kannova/app/ControlCenter;->draftAddress:Ljava/lang/String;

    .line 203
    iget-object v3, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    if-nez v1, :cond_a8

    move-object v1, v2

    :cond_a8
    invoke-virtual {v3, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    const/4 v12, 0x0

    invoke-virtual {v1, v12}, Landroid/widget/EditText;->setSelection(I)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    invoke-virtual {v1, v9}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 204
    new-instance v1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda45;

    invoke-direct {v1, v0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda45;-><init>(Lcom/kannova/app/ControlCenter;)V

    .line 205
    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    new-instance v3, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda46;

    invoke-direct {v3, v1}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda46;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 206
    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v2, v2, Lcom/kannova/app/MainActivity;->tv:Z

    const/high16 v13, 0x42300000    # 44.0f

    if-eqz v2, :cond_cf

    move v2, v13

    goto :goto_d1

    :cond_cf
    const/high16 v2, 0x42500000    # 52.0f

    :goto_d1
    invoke-virtual {v0, v2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v2

    iget-object v3, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v4, v12, v2, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "Go  \u2192"

    const-string v4, "Go to website"

    invoke-virtual {v0, v3, v4, v1}, Lcom/kannova/app/ControlCenter;->actionLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v15

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, -0x2

    const/16 v3, 0xa

    const/4 v4, 0x0

    .line 207
    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/ControlCenter;->spaced(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v7, v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v15, -0x2

    invoke-direct {v3, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, v0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 209
    iget-object v3, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v3, v3, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v3, :cond_156

    .line 210
    new-instance v3, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda47;

    invoke-direct {v3, v0, v1}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda47;-><init>(Lcom/kannova/app/ControlCenter;Landroid/widget/LinearLayout;)V

    const-string v4, "Set start page"

    invoke-virtual {v0, v4, v4, v3}, Lcom/kannova/app/ControlCenter;->actionLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    .line 215
    const-string v3, "start-page"

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 217
    new-array v3, v9, [Z

    aput-boolean v12, v3, v12

    move v6, v2

    new-array v2, v9, [Z

    aput-boolean v12, v2, v12

    .line 218
    new-instance v0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda48;

    move-object v5, v7

    move-object v7, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v7}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda48;-><init>(Lcom/kannova/app/ControlCenter;[Z[ZLandroid/widget/TextView;Landroid/widget/LinearLayout;ILandroid/widget/LinearLayout;)V

    move-object/from16 v16, v1

    move-object v1, v0

    move-object/from16 v0, v16

    iput-object v1, v0, Lcom/kannova/app/ControlCenter;->addressLayout:Ljava/lang/Runnable;

    .line 226
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    invoke-virtual {v0, v4}, Lcom/kannova/app/ControlCenter;->updateStartPageButton(Landroid/widget/TextView;)V

    .line 227
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    new-instance v2, Lcom/kannova/app/ControlCenter$2;

    invoke-direct {v2, v0, v4}, Lcom/kannova/app/ControlCenter$2;-><init>(Lcom/kannova/app/ControlCenter;Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 233
    :cond_156
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v2, v2, Lcom/kannova/app/MainActivity;->tv:Z

    const/high16 v3, 0x41200000    # 10.0f

    if-eqz v2, :cond_16a

    move v2, v3

    goto :goto_16c

    :cond_16a
    const/high16 v2, 0x41900000    # 18.0f

    :goto_16c
    invoke-virtual {v0, v2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v2

    iget-object v4, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v4, v4, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v4, :cond_178

    const/high16 v11, 0x40800000    # 4.0f

    :cond_178
    invoke-virtual {v0, v11}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v4

    invoke-virtual {v1, v12, v2, v12, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v2, 0xf

    .line 234
    iget v4, v0, Lcom/kannova/app/ControlCenter;->accent:I

    const-string v5, "Bookmarks"

    invoke-virtual {v0, v5, v2, v4, v9}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 235
    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v4, v2, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {v2, v4}, Lcom/kannova/app/MainActivity;->bookmarkIndex(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_19b

    move v2, v9

    goto :goto_19c

    :cond_19b
    move v2, v12

    .line 236
    :goto_19c
    iget-object v4, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v4, v4, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v4, :cond_212

    if-eqz v2, :cond_1a7

    .line 237
    const-string v4, "\u2713 Already Bookmarked"

    goto :goto_1a9

    :cond_1a7
    const-string v4, "+ Add bookmark"

    :goto_1a9
    if-eqz v2, :cond_1ae

    const-string v5, "Already bookmarked"

    goto :goto_1b0

    :cond_1ae
    const-string v5, "Bookmark current page"

    :goto_1b0
    new-instance v6, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda49;

    invoke-direct {v6, v0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda49;-><init>(Lcom/kannova/app/ControlCenter;)V

    invoke-virtual {v0, v4, v5, v6}, Lcom/kannova/app/ControlCenter;->actionLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    .line 238
    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v5, 0x43250000    # 165.0f

    invoke-virtual {v0, v5}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMaxWidth(I)V

    if-nez v2, :cond_1d3

    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v5, v2, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {v2, v5}, Lcom/kannova/app/MainActivity;->rememberable(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1d3

    move v2, v9

    goto :goto_1d4

    :cond_1d3
    move v2, v12

    :goto_1d4
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    invoke-virtual {v4}, Landroid/widget/TextView;->isEnabled()Z

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    invoke-virtual {v4}, Landroid/widget/TextView;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_1e6

    move v2, v14

    goto :goto_1e9

    :cond_1e6
    const v2, 0x3f19999a    # 0.6f

    :goto_1e9
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 239
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v5, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v2, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v3}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v3

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-virtual {v0, v5}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v5

    invoke-virtual {v2, v3, v12, v5, v12}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 240
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x13

    invoke-direct {v3, v15, v15, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v4, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v12, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 243
    :cond_212
    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v2, v2, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v2, :cond_227

    new-instance v2, Landroid/view/View;

    iget-object v3, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v12, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    :cond_227
    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v2, v2, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v2, :cond_25a

    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda50;

    invoke-direct {v3, v2}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda50;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v2, "settings"

    const-string v4, "Manage bookmarks"

    invoke-virtual {v0, v2, v4, v3}, Lcom/kannova/app/ControlCenter;->iconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/FrameLayout;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v13}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v4

    iget-object v5, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v5, v5, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v5, :cond_24e

    const/high16 v5, 0x42200000    # 40.0f

    goto :goto_250

    :cond_24e
    const/high16 v5, 0x42400000    # 48.0f

    :goto_250
    invoke-virtual {v0, v5}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    :cond_25a
    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 246
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v1, v1, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v1, :cond_26b

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    goto :goto_273

    :cond_26b
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const-string v2, "favorites"

    invoke-virtual {v1, v2}, Lcom/kannova/app/MainActivity;->list(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    :goto_273
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move v6, v12

    .line 247
    :goto_288
    iget-object v7, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v7, v7, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v7, :cond_291

    iget v7, v0, Lcom/kannova/app/ControlCenter;->columns:I

    goto :goto_292

    :cond_291
    const/4 v7, 0x6

    :goto_292
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    if-ge v6, v7, :cond_2eb

    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_2e8

    const-string v8, "url"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_2e8

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "name"

    invoke-virtual {v7, v10, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "site:"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, "icon"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2e8
    add-int/lit8 v6, v6, 0x1

    goto :goto_288

    .line 248
    :cond_2eb
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_31d

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v1, v1, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v1, :cond_2fa

    const-string v1, "Bookmarks are unavailable in private mode."

    goto :goto_2fc

    :cond_2fa
    const-string v1, "No bookmarks yet. Save your current website."

    :goto_2fc
    const/16 v2, 0xd

    iget v3, v0, Lcom/kannova/app/ControlCenter;->accent:I

    invoke-virtual {v0, v1, v2, v3, v12}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-virtual {v0, v2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v2

    const/high16 v4, 0x41100000    # 9.0f

    invoke-virtual {v0, v4}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v4

    invoke-virtual {v1, v3, v2, v12, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_33d

    .line 249
    :cond_31d
    new-array v1, v12, [Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    new-array v2, v12, [Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    new-array v3, v12, [Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    new-instance v5, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda51;

    invoke-direct {v5, v0, v4}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda51;-><init>(Lcom/kannova/app/ControlCenter;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v1, v2, v3, v5}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    .line 250
    :goto_33d
    invoke-direct {v0}, Lcom/kannova/app/ControlCenter;->quickControls()V

    invoke-static/range {p0 .. p0}, Lcom/kannova/app/CloseAppAction;->appendFooter(Lcom/kannova/app/ControlCenter;)V

    return-void
.end method


.method private quickControls()V
    .registers 16

    const-string v0, "Quick controls"
    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    const-string v3, "Picture-in-picture"
    const-string v4, "Download video"
    const-string v5, "Download library"
    const-string v6, "Air Remote"
    const-string v7, "Theme"
    const-string v8, "Input"
    const-string v9, "Privacy"
    const-string v10, "Tabs & history"
    const-string v11, "Tools"
    const-string v12, "Settings"
    const-string v13, "Guide"
    invoke-static {}, Lcom/kannova/app/updates/Updates;->title()Ljava/lang/String;
    move-result-object v14
    filled-new-array/range {v3 .. v14}, [Ljava/lang/String;
    move-result-object v0

    const-string v3, "Float the video"
    const-string v4, "Save current media"
    const-string v5, "Offline files"
    const-string v6, "Pair a display"
    const-string v7, "Original website"
    const-string v8, "Remote & touch"
    const-string v9, "Trackers & safety"
    const-string v10, "Recent pages"
    const-string v11, "Find & share"
    const-string v12, "Performance"
    const-string v13, "Learn Kannova"
    const-string v14, "Check for updates"
    filled-new-array/range {v3 .. v14}, [Ljava/lang/String;
    move-result-object v1

    iget-object v3, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;
    iget-boolean v4, v3, Lcom/kannova/app/MainActivity;->tv:Z
    if-eqz v4, :quick_theme
    const/4 v4, 0x3
    const-string v5, "Pair a phone"
    aput-object v5, v1, v4
    :quick_theme
    invoke-virtual {v3}, Lcom/kannova/app/MainActivity;->pageTheme()I
    move-result v4
    sget-object v5, Lcom/kannova/app/Palettes;->NAMES:[Ljava/lang/String;
    aget-object v4, v5, v4
    const/4 v5, 0x4
    aput-object v4, v1, v5

    const-string v3, "play"
    const-string v4, "download"
    const-string v5, "tools"
    const-string v6, "air"
    const-string v7, "palette"
    const-string v8, "cursor"
    const-string v9, "shield"
    const-string v10, "clock"
    const-string v11, "globe"
    const-string v12, "settings"
    const-string v13, "help"
    const-string v14, "refresh"
    filled-new-array/range {v3 .. v14}, [Ljava/lang/String;
    move-result-object v2

    new-instance v3, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda52;
    invoke-direct {v3, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda52;-><init>(Lcom/kannova/app/ControlCenter;)V
    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V
    return-void
.end method

.method privacy()V
    .registers 5

    .line 361
    const-string v0, "privacy"

    iput-object v0, p0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    const-string v0, "Privacy"

    const-string v1, "Gecko tracking protection and website filtering"

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/ControlCenter;->start(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    return-void

    .line 362
    :cond_f
    const-string v0, "Strict"

    const-string v1, "Maximum"

    const-string v2, "Off (safe browsing stays on)"

    const-string v3, "Balanced"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget v1, v1, Lcom/kannova/app/MainActivity;->level:I

    new-instance v2, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda28;

    invoke-direct {v2, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda28;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v3, "Protection level"

    invoke-virtual {p0, v3, v0, v1, v2}, Lcom/kannova/app/ControlCenter;->radio(Ljava/lang/String;[Ljava/lang/String;ILcom/kannova/app/MainActivity$IntAction;)V

    .line 363
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->thirdCookies:Z

    new-instance v1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda29;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v2, "Allow third-party cookies"

    invoke-virtual {p0, v2, v0, v1}, Lcom/kannova/app/ControlCenter;->toggle(Ljava/lang/String;ZLcom/kannova/app/MainActivity$IntAction;)V

    .line 364
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->stripTracking:Z

    new-instance v1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda30;

    invoke-direct {v1, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda30;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v2, "Strip tracking parameters"

    invoke-virtual {p0, v2, v0, v1}, Lcom/kannova/app/ControlCenter;->checkbox(Ljava/lang/String;ZLcom/kannova/app/MainActivity$IntAction;)V

    .line 365
    const-string v0, "Website controls"

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    const-string v0, "Compatibility & filters"

    const-string v1, "Clear browsing data"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda31;

    invoke-direct {v1, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda31;-><init>(Lcom/kannova/app/ControlCenter;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v2, v1}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    invoke-static {p0}, Lcom/kannova/app/Upstream399;->appendPrivacy(Lcom/kannova/app/ControlCenter;)V

    return-void
.end method

.method radio(Ljava/lang/String;[Ljava/lang/String;ILcom/kannova/app/MainActivity$IntAction;)V
    .registers 14

    .line 291
    invoke-virtual {p0, p1}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    new-instance p1, Landroid/widget/RadioGroup;

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {p1, v0}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/RadioGroup;->setOrientation(I)V

    const/4 v1, 0x0

    move v2, v1

    :goto_10
    array-length v3, p2

    if-ge v2, v3, :cond_94

    new-instance v3, Landroid/widget/RadioButton;

    iget-object v4, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v3, v4}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setId(I)V

    aget-object v4, p2, v2

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    iget v4, p0, Lcom/kannova/app/ControlCenter;->fg:I

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setTextColor(I)V

    const-string v4, "sans-serif"

    invoke-static {v4, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setTypeface(Landroid/graphics/Typeface;)V

    iget v4, p0, Lcom/kannova/app/ControlCenter;->accent:I

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    iget-object v4, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v4, v4, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v4, :cond_46

    const/high16 v4, 0x42280000    # 42.0f

    goto :goto_48

    :cond_46
    const/high16 v4, 0x42480000    # 50.0f

    :goto_48
    invoke-virtual {p0, v4}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setMinHeight(I)V

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {p0, v4}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v5

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-virtual {p0, v6}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v7

    invoke-virtual {p0, v4}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v4

    invoke-virtual {p0, v6}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v8

    invoke-virtual {v3, v5, v7, v4, v8}, Landroid/widget/RadioButton;->setPadding(IIII)V

    invoke-virtual {v3, v0}, Landroid/widget/RadioButton;->setFocusable(Z)V

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->tileBackground()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Landroid/widget/RadioGroup$LayoutParams;

    const/4 v5, -0x1

    const/4 v7, -0x2

    invoke-direct {v4, v5, v7}, Landroid/widget/RadioGroup$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual {p0, v5}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v5

    invoke-virtual {p0, v6}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v6

    invoke-virtual {v4, v1, v5, v1, v6}, Landroid/widget/RadioGroup$LayoutParams;->setMargins(IIII)V

    invoke-virtual {p1, v3, v4}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-ne v2, p3, :cond_90

    invoke-virtual {v3}, Landroid/widget/RadioButton;->getId()I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/widget/RadioGroup;->check(I)V

    :cond_90
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_10

    :cond_94
    new-instance p2, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda27;

    invoke-direct {p2, p4}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda27;-><init>(Lcom/kannova/app/MainActivity$IntAction;)V

    invoke-virtual {p1, p2}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    iget-object p2, p0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method refresh()V
    .registers 5

    .line 56
    new-instance v0, Lcom/kannova/app/ControlCenter;

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Lcom/kannova/app/ControlCenter;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->replacing()Lcom/kannova/app/ControlCenter;

    move-result-object v0

    const-string v1, "updates"
    iget-object v2, p0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :refresh_others
    invoke-direct {v0}, Lcom/kannova/app/ControlCenter;->updates()V
    return-void

    :refresh_others
    .line 57
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    if-eqz v1, :cond_2d

    iget-object v2, p0, Lcom/kannova/app/ControlCenter;->draftAddress:Ljava/lang/String;

    if-eqz v2, :cond_2d

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/kannova/app/ControlCenter;->draftAddress:Ljava/lang/String;

    .line 58
    :cond_2d
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, -0x1

    sparse-switch v2, :sswitch_data_98

    goto :goto_7c

    :sswitch_3b
    const-string v2, "bookmarks"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_44

    goto :goto_7c

    :cond_44
    const/4 v3, 0x5

    goto :goto_7c

    :sswitch_46
    const-string v2, "appearance"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4f

    goto :goto_7c

    :cond_4f
    const/4 v3, 0x4

    goto :goto_7c

    :sswitch_51
    const-string v2, "settings"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5a

    goto :goto_7c

    :cond_5a
    const/4 v3, 0x3

    goto :goto_7c

    :sswitch_5c
    const-string v2, "main"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_65

    goto :goto_7c

    :cond_65
    const/4 v3, 0x2

    goto :goto_7c

    :sswitch_67
    const-string v2, "privacy"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_70

    goto :goto_7c

    :cond_70
    const/4 v3, 0x1

    goto :goto_7c

    :sswitch_72
    const-string v2, "controls"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7b

    goto :goto_7c

    :cond_7b
    const/4 v3, 0x0

    :goto_7c
    packed-switch v3, :pswitch_data_b2

    return-void

    :pswitch_80
    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->bookmarks()V

    return-void

    :pswitch_84
    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->appearance()V

    return-void

    :pswitch_88
    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->settings()V

    return-void

    :pswitch_8c
    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->main()V

    return-void

    :pswitch_90
    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->privacy()V

    return-void

    :pswitch_94
    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->controls()V

    return-void

    :sswitch_data_98
    .sparse-switch
        -0x21cab94a -> :sswitch_72
        -0x12bedc78 -> :sswitch_67
        0x3305b9 -> :sswitch_5c
        0x5582bc23 -> :sswitch_51
        0x6b17bc64 -> :sswitch_46
        0x796d01fd -> :sswitch_3b
    .end sparse-switch

    :pswitch_data_b2
    .packed-switch 0x0
        :pswitch_94
        :pswitch_90
        :pswitch_8c
        :pswitch_88
        :pswitch_84
        :pswitch_80
    .end packed-switch
.end method

.method relayout()V
    .registers 9

    .line 145
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_ec

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_ec

    .line 146
    :cond_c
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 147
    iget-object v2, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    # Fit TV controls to the measured app window, even when the display
    # advertises larger bounds. Keep metrics until the window is laid out.
    iget-object v3, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;
    iget-boolean v4, v3, Lcom/kannova/app/MainActivity;->tv:Z
    if-eqz v4, :use_metrics
    iget-object v3, v3, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;
    if-eqz v3, :use_metrics
    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getWidth()I
    move-result v4
    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getHeight()I
    move-result v5
    if-lez v4, :use_metrics
    if-lez v5, :use_metrics
    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I
    move-result v1
    :use_metrics

    int-to-float v0, v0

    div-float/2addr v0, v2

    .line 148
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget-object v3, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v3, v3, Lcom/kannova/app/MainActivity;->tv:Z

    invoke-static {v0, v3}, Lcom/kannova/app/UiPolicy;->panelWidth(IZ)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/ControlCenter;->panelDp:I

    int-to-float v0, v0

    .line 149
    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v0

    iget v3, p0, Lcom/kannova/app/ControlCenter;->columns:I

    .line 151
    iget-object v4, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v4}, Lcom/kannova/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->fontScale:F

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 152
    iget v5, p0, Lcom/kannova/app/ControlCenter;->panelDp:I

    int-to-float v5, v5

    div-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget-object v5, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v5, v5, Lcom/kannova/app/MainActivity;->tv:Z

    # A 760dp panel accommodates five 152dp cells, with two-line
    # labels when necessary. v4 has already accounted for font scale.
    if-eqz v5, :default_columns
    const/16 v6, 0x2f8
    if-lt v4, v6, :default_columns
    const/4 v4, 0x5
    goto :columns_ready
    :default_columns
    invoke-static {v4, v5}, Lcom/kannova/app/UiPolicy;->columns(IZ)I

    move-result v4
    :columns_ready

    iput v4, p0, Lcom/kannova/app/ControlCenter;->columns:I

    .line 153
    iget-object v4, p0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    const-string v5, "main"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7e

    const/4 v4, 0x4

    iget v5, p0, Lcom/kannova/app/ControlCenter;->columns:I

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    iput v4, p0, Lcom/kannova/app/ControlCenter;->columns:I

    .line 154
    :cond_7e
    iget-object v4, p0, Lcom/kannova/app/ControlCenter;->mainTitle:Landroid/widget/TextView;

    if-eqz v4, :cond_a1

    const/high16 v5, 0x437a0000    # 250.0f

    invoke-virtual {p0, v5}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v5

    const/high16 v6, 0x42800000    # 64.0f

    invoke-virtual {p0, v6}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v6

    const/high16 v7, 0x43520000    # 210.0f

    invoke-virtual {p0, v7}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v7

    sub-int v7, v0, v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 155
    :cond_a1
    iget-object v4, p0, Lcom/kannova/app/ControlCenter;->addressLayout:Ljava/lang/Runnable;

    if-eqz v4, :cond_a8

    invoke-interface {v4}, Ljava/lang/Runnable;->run()V

    .line 156
    :cond_a8
    iget-object v4, p0, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    int-to-float v1, v1

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget-object v2, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v2, v2, Lcom/kannova/app/MainActivity;->tv:Z

    iget-boolean v5, p0, Lcom/kannova/app/ControlCenter;->hasSubtitle:Z

    invoke-static {v1, v2, v5}, Lcom/kannova/app/UiPolicy;->scrollHeight(IZZ)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0, v1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v1

    iput v1, v4, Lcom/kannova/app/ControlCenter$CappedScroll;->cap:I

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    invoke-virtual {v1}, Lcom/kannova/app/ControlCenter$CappedScroll;->requestLayout()V

    .line 157
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_d2

    const/4 v2, -0x2

    invoke-virtual {v1, v0, v2}, Landroid/view/Window;->setLayout(II)V

    .line 158
    :cond_d2
    iget v0, p0, Lcom/kannova/app/ControlCenter;->columns:I

    if-eq v0, v3, :cond_ec

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->gridLayouts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_dc
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_ec

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_dc

    :cond_ec
    :goto_ec
    return-void
.end method

.method replacing()Lcom/kannova/app/ControlCenter;
    .registers 2

    const/4 v0, 0x1

    .line 47
    iput-boolean v0, p0, Lcom/kannova/app/ControlCenter;->replace:Z

    return-object p0
.end method

.method returnToBookmarks()V
    .registers 4

    .line 61
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    :goto_4
    if-eqz v0, :cond_1d

    .line 62
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    const-string v2, "bookmarks"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    const-string v2, "main"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d

    iget-object v0, v0, Lcom/kannova/app/ControlCenter;->parent:Lcom/kannova/app/ControlCenter;

    goto :goto_4

    :cond_1d
    if-eqz v0, :cond_26

    .line 63
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iput-object v0, v1, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->refresh()V

    :cond_26
    return-void
.end method

.method rounded(III)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 74
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p3

    invoke-virtual {p0, p1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_1c

    const/high16 p1, 0x40000000    # 2.0f

    invoke-virtual {p0, p1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_1c
    return-object v0
.end method

.method section(Ljava/lang/String;)V
    .registers 6

    .line 160
    iget v0, p0, Lcom/kannova/app/ControlCenter;->accent:I

    const/4 v1, 0x1

    const/16 v2, 0xf

    invoke-virtual {p0, p1, v2, v0, v1}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x40400000    # 3.0f

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v0

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v1, v1, Lcom/kannova/app/MainActivity;->tv:Z

    const/high16 v2, 0x41200000    # 10.0f

    if-eqz v1, :cond_19

    move v1, v2

    goto :goto_1b

    :cond_19
    const/high16 v1, 0x41900000    # 18.0f

    :goto_1b
    invoke-virtual {p0, v1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v1

    iget-object v3, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v3, v3, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v3, :cond_27

    const/high16 v2, 0x40a00000    # 5.0f

    :cond_27
    invoke-virtual {p0, v2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v1, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method seek(Ljava/lang/String;IIIILcom/kannova/app/MainActivity$IntAction;)V
    .registers 16

    .line 304
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  \u00b7  "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v4, p0, Lcom/kannova/app/ControlCenter;->fg:I

    const/16 v5, 0x10

    const/4 v6, 0x1

    invoke-virtual {p0, v2, v5, v4, v6}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {p0, v4}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-virtual {p0, v5}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v5

    const/4 v7, 0x0

    invoke-virtual {v2, v7, v4, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v4, p0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v8, Landroid/widget/SeekBar;

    iget-object v4, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v8, v4}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    sub-int v4, p4, p3

    div-int/2addr v4, p5

    invoke-virtual {v8, v4}, Landroid/widget/SeekBar;->setMax(I)V

    invoke-virtual {v8}, Landroid/widget/SeekBar;->getMax()I

    move-result v4

    sub-int v0, p2, p3

    div-int/2addr v0, p5

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v8, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    iget v0, p0, Lcom/kannova/app/ControlCenter;->accent:I

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    iget v0, p0, Lcom/kannova/app/ControlCenter;->accent:I

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    invoke-virtual {v8, v6}, Landroid/widget/SeekBar;->setKeyProgressIncrement(I)V

    new-instance v0, Lcom/kannova/app/ControlCenter$5;

    move-object v1, p0

    move-object v3, p1

    move v4, p3

    move v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/ControlCenter$5;-><init>(Lcom/kannova/app/ControlCenter;Landroid/widget/TextView;Ljava/lang/String;IILcom/kannova/app/MainActivity$IntAction;)V

    invoke-virtual {v8, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const/high16 v0, 0x42500000    # 52.0f

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v0

    invoke-virtual {p0, v8, v0}, Lcom/kannova/app/ControlCenter;->addSetting(Landroid/view/View;I)V

    return-void
.end method

.method selector(Ljava/lang/String;[Ljava/lang/String;ILcom/kannova/app/MainActivity$IntAction;)V
    .registers 10

    .line 293
    invoke-virtual {p0, p1}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    new-instance p1, Landroid/widget/Spinner;

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x1

    invoke-direct {p1, v0, v1}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->tileBackground()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x41200000    # 10.0f

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v2

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-virtual {p0, v3}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v4

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v0

    invoke-virtual {p0, v3}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v3

    invoke-virtual {p1, v2, v4, v0, v3}, Landroid/widget/Spinner;->setPadding(IIII)V

    .line 294
    new-instance v0, Lcom/kannova/app/ControlCenter$3;

    iget-object v2, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const v3, 0x1090008

    invoke-direct {v0, p0, v2, v3, p2}, Lcom/kannova/app/ControlCenter$3;-><init>(Lcom/kannova/app/ControlCenter;Landroid/content/Context;I[Ljava/lang/String;)V

    .line 298
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    array-length p2, p2

    sub-int/2addr p2, v1

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 p3, 0x0

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/Spinner;->setSelection(I)V

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    filled-new-array {p2}, [I

    move-result-object p2

    .line 299
    new-instance p3, Lcom/kannova/app/ControlCenter$4;

    invoke-direct {p3, p0, p2, p4}, Lcom/kannova/app/ControlCenter$4;-><init>(Lcom/kannova/app/ControlCenter;[ILcom/kannova/app/MainActivity$IntAction;)V

    invoke-virtual {p1, p3}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 300
    iget-object p2, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p2, p2, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz p2, :cond_5d

    const/high16 p2, 0x42480000    # 50.0f

    goto :goto_5f

    :cond_5d
    const/high16 p2, 0x42600000    # 56.0f

    :goto_5f
    invoke-virtual {p0, p2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/kannova/app/ControlCenter;->addSetting(Landroid/view/View;I)V

    return-void
.end method

.method settings()V
    .registers 6

    .line 306
    const-string v0, "settings"

    iput-object v0, p0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    const-string v0, "Settings"

    const-string v1, "Performance and preferences"

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/ControlCenter;->start(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    return-void

    .line 307
    :cond_f
    const-string v0, "Cinema"

    const-string v1, "Battery saver"

    const-string v2, "Balanced"

    const-string v3, "Performance"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget v1, v1, Lcom/kannova/app/MainActivity;->performance:I

    new-instance v2, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda53;

    invoke-direct {v2, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda53;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v3, "Performance profile"

    invoke-virtual {p0, v3, v0, v1, v2}, Lcom/kannova/app/ControlCenter;->radio(Ljava/lang/String;[Ljava/lang/String;ILcom/kannova/app/MainActivity$IntAction;)V

    .line 308
    const-string v0, "Session"

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "desktop"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    new-instance v1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda54;

    invoke-direct {v1, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda54;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v3, "Default desktop layout for new sites"

    invoke-virtual {p0, v3, v0, v1}, Lcom/kannova/app/ControlCenter;->toggle(Ljava/lang/String;ZLcom/kannova/app/MainActivity$IntAction;)V

    const-string v0, "Startup website"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "home"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda55;

    invoke-direct {v3, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda55;-><init>(Lcom/kannova/app/ControlCenter;)V

    const/4 v4, 0x0

    invoke-virtual {p0, v0, v4, v1, v3}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "awake"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    new-instance v1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda56;

    invoke-direct {v1, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda56;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v3, "Keep screen awake"

    invoke-virtual {p0, v3, v0, v1}, Lcom/kannova/app/ControlCenter;->toggle(Ljava/lang/String;ZLcom/kannova/app/MainActivity$IntAction;)V

    .line 309
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "restore"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    new-instance v1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda57;

    invoke-direct {v1, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda57;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v3, "Restore last page"

    invoke-virtual {p0, v3, v0, v1}, Lcom/kannova/app/ControlCenter;->checkbox(Ljava/lang/String;ZLcom/kannova/app/MainActivity$IntAction;)V

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "historyEnabled"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    new-instance v1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda58;

    invoke-direct {v1, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda58;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v2, "Save browsing history"

    invoke-virtual {p0, v2, v0, v1}, Lcom/kannova/app/ControlCenter;->checkbox(Ljava/lang/String;ZLcom/kannova/app/MainActivity$IntAction;)V

    .line 310
    const-string v0, "Display"

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->brightnessControls()V

    .line 311
    const-string v0, "Maintenance"

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    const-string v0, "Troubleshooting"
    const-string v1, "Clear / reset"
    const-string v2, "Advanced settings"
    const-string v3, "Playback settings"

    filled-new-array {v2, v0, v1, v3}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda59;

    invoke-direct {v1, p0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda59;-><init>(Lcom/kannova/app/ControlCenter;)V

    invoke-virtual {p0, v0, v4, v4, v1}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method slider(Ljava/lang/String;IIIILcom/kannova/app/MainActivity$IntAction;)V
    .registers 16

    const/4 v0, 0x0

    .line 303
    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/ControlCenter;->start(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    return-void

    :cond_8
    filled-new-array {p2}, [I

    move-result-object v1

    new-instance v8, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda40;

    invoke-direct {v8, v1}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda40;-><init>([I)V

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-virtual/range {v2 .. v8}, Lcom/kannova/app/ControlCenter;->seek(Ljava/lang/String;IIIILcom/kannova/app/MainActivity$IntAction;)V

    const-string p1, "Apply"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda41;

    invoke-direct {p2, p0, p6, v1}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda41;-><init>(Lcom/kannova/app/ControlCenter;Lcom/kannova/app/MainActivity$IntAction;[I)V

    invoke-virtual {p0, p1, v0, v0, p2}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method spaced(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .registers 8

    .line 78
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p1, p3

    invoke-virtual {p0, p1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result p1

    int-to-float p2, p4

    invoke-virtual {p0, p2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result p2

    int-to-float p3, p5

    invoke-virtual {p0, p3}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result p3

    int-to-float p4, p6

    invoke-virtual {p0, p4}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result p4

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    return-object v0
.end method

.method start(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v7, p2

    .line 82
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v1

    const/4 v8, 0x0

    if-eqz v1, :cond_e

    return v8

    .line 83
    :cond_e
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->hidePointer()V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v9, 0x1

    iput-boolean v9, v1, Lcom/kannova/app/MainActivity;->inMenu:Z

    .line 84
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v1, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz v1, :cond_2b

    iget-object v2, v1, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    if-eqz v2, :cond_2b

    invoke-virtual {v2}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-nez v2, :cond_29

    goto :goto_2b

    :cond_29
    move v10, v8

    goto :goto_2c

    :cond_2b
    :goto_2b
    move v10, v9

    :goto_2c
    if-eqz v10, :cond_30

    const/4 v2, 0x0

    goto :goto_38

    .line 85
    :cond_30
    iget-boolean v2, v0, Lcom/kannova/app/ControlCenter;->replace:Z

    if-eqz v2, :cond_37

    iget-object v2, v1, Lcom/kannova/app/ControlCenter;->parent:Lcom/kannova/app/ControlCenter;

    goto :goto_38

    :cond_37
    move-object v2, v1

    :goto_38
    iput-object v2, v0, Lcom/kannova/app/ControlCenter;->parent:Lcom/kannova/app/ControlCenter;

    if-eqz v7, :cond_44

    .line 86
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_44

    move v2, v9

    goto :goto_45

    :cond_44
    move v2, v8

    :goto_45
    iput-boolean v2, v0, Lcom/kannova/app/ControlCenter;->hasSubtitle:Z

    if-nez v10, :cond_60

    .line 88
    iget-object v2, v1, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_54

    invoke-direct {v1}, Lcom/kannova/app/ControlCenter;->rememberPosition()V

    .line 89
    :cond_54
    iget-boolean v2, v0, Lcom/kannova/app/ControlCenter;->replace:Z

    if-eqz v2, :cond_60

    iget-object v2, v1, Lcom/kannova/app/ControlCenter;->focusKey:Ljava/lang/String;

    iput-object v2, v0, Lcom/kannova/app/ControlCenter;->focusKey:Ljava/lang/String;

    iget v2, v1, Lcom/kannova/app/ControlCenter;->scrollPosition:I

    iput v2, v0, Lcom/kannova/app/ControlCenter;->scrollPosition:I

    :cond_60
    if-eqz v10, :cond_7e

    .line 92
    new-instance v1, Lcom/kannova/app/ControlCenter$1;

    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v1, v0, v2}, Lcom/kannova/app/ControlCenter$1;-><init>(Lcom/kannova/app/ControlCenter;Landroid/content/Context;)V

    iput-object v1, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    .line 118
    invoke-virtual {v1, v9}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 119
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1, v8}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 120
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    new-instance v2, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/ControlCenter;)V

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    goto :goto_82

    .line 121
    :cond_7e
    iget-object v1, v1, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    iput-object v1, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    .line 122
    :goto_82
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iput-object v0, v1, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    .line 123
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v2, v2, Lcom/kannova/app/MainActivity;->tv:Z

    const/high16 v3, 0x41800000    # 16.0f

    const/high16 v4, 0x41400000    # 12.0f

    if-eqz v2, :cond_a0

    move v2, v4

    goto :goto_a1

    :cond_a0
    move v2, v3

    :goto_a1
    invoke-virtual {v0, v2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v2

    iget-object v5, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v5, v5, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v5, :cond_ad

    move v5, v4

    goto :goto_ae

    :cond_ad
    move v5, v3

    :goto_ae
    invoke-virtual {v0, v5}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v5

    iget-object v6, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v6, v6, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v6, :cond_b9

    move v3, v4

    :cond_b9
    invoke-virtual {v0, v3}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v3

    iget-object v6, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v6, v6, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v6, :cond_c4

    goto :goto_c6

    :cond_c4
    const/high16 v4, 0x41900000    # 18.0f

    :goto_c6
    invoke-virtual {v0, v4}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v4

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    iget v2, v0, Lcom/kannova/app/ControlCenter;->bg:I

    const/16 v3, 0x18

    invoke-virtual {v0, v2, v8, v3}, Lcom/kannova/app/ControlCenter;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 124
    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v1, v1, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v1, :cond_ef

    const/high16 v1, 0x42300000    # 44.0f

    goto :goto_f1

    :cond_ef
    const/high16 v1, 0x42400000    # 48.0f

    :goto_f1
    invoke-virtual {v0, v1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v1

    .line 125
    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->parent:Lcom/kannova/app/ControlCenter;

    if-eqz v2, :cond_113

    new-instance v2, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda5;

    invoke-direct {v2, v0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda5;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v3, "back"

    const-string v4, "Back to previous settings"

    invoke-virtual {v0, v3, v4, v2}, Lcom/kannova/app/ControlCenter;->iconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/FrameLayout;

    move-result-object v12

    const/16 v5, 0xe

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v2, v1

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/ControlCenter;->spaced(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v11, v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_113
    const/16 v2, 0x14

    .line 126
    iget v3, v0, Lcom/kannova/app/ControlCenter;->fg:I

    move-object/from16 v4, p1

    invoke-virtual {v0, v4, v2, v3, v9}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    const/4 v12, 0x2

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 127
    iget-object v3, v0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    const-string v4, "main"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    if-eqz v3, :cond_17f

    .line 128
    iput-object v2, v0, Lcom/kannova/app/ControlCenter;->mainTitle:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    new-instance v2, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda6;

    invoke-direct {v2, v0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v3, "home"

    const-string v4, "Startup website"

    invoke-virtual {v0, v3, v4, v2}, Lcom/kannova/app/ControlCenter;->iconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/FrameLayout;

    move-result-object v15

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v3, 0xc

    const/4 v4, 0x0

    move v2, v1

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/ControlCenter;->spaced(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v11, v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    new-instance v2, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda7;

    invoke-direct {v2, v0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda7;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v3, "refresh"

    const-string v4, "Reload current page"

    invoke-virtual {v0, v3, v4, v2}, Lcom/kannova/app/ControlCenter;->iconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/FrameLayout;

    move-result-object v15

    const/16 v3, 0xa

    const/4 v4, 0x0

    move v2, v1

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/ControlCenter;->spaced(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v11, v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    new-instance v2, Landroid/view/View;

    iget-object v3, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v8, v9, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_187

    .line 132
    :cond_17f
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v8, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    :goto_187
    new-instance v2, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda8;

    invoke-direct {v2, v0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda8;-><init>(Lcom/kannova/app/ControlCenter;)V

    const-string v3, "close"

    const-string v4, "Close Main Control"

    invoke-virtual {v0, v3, v4, v2}, Lcom/kannova/app/ControlCenter;->iconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/FrameLayout;

    move-result-object v13

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v3, 0xc

    const/4 v4, 0x0

    move v2, v1

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/ControlCenter;->spaced(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v11, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    iget-boolean v1, v0, Lcom/kannova/app/ControlCenter;->hasSubtitle:Z

    if-eqz v1, :cond_1ca

    const/16 v1, 0xd

    iget v2, v0, Lcom/kannova/app/ControlCenter;->accent:I

    invoke-virtual {v0, v7, v1, v2, v8}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object v11, v0, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/16 v4, 0xa

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/ControlCenter;->spaced(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v11, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    :cond_1ca
    new-instance v1, Lcom/kannova/app/ControlCenter$CappedScroll;

    invoke-direct {v1, v0}, Lcom/kannova/app/ControlCenter$CappedScroll;-><init>(Lcom/kannova/app/ControlCenter;)V

    iput-object v1, v0, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    invoke-virtual {v1, v8}, Lcom/kannova/app/ControlCenter$CappedScroll;->setFillViewport(Z)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    invoke-virtual {v1, v8}, Lcom/kannova/app/ControlCenter$CappedScroll;->setClipToPadding(Z)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {v0, v2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v2

    invoke-virtual {v1, v8, v2, v8, v8}, Lcom/kannova/app/ControlCenter$CappedScroll;->setPadding(IIII)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    const/high16 v2, 0x40000

    invoke-virtual {v1, v2}, Lcom/kannova/app/ControlCenter$CappedScroll;->setDescendantFocusability(I)V

    .line 136
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Lcom/kannova/app/ControlCenter$CappedScroll;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->scroll:Lcom/kannova/app/ControlCenter$CappedScroll;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 138
    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_238

    const v2, 0x106000d

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    invoke-virtual {v1, v12}, Landroid/view/Window;->addFlags(I)V

    const v2, 0x3f23d70a    # 0.64f

    invoke-virtual {v1, v2}, Landroid/view/Window;->setDimAmount(F)V

    const/16 v2, 0x13

    invoke-virtual {v1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    :cond_238
    if-eqz v10, :cond_23f

    .line 139
    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    :cond_23f
    invoke-static {v0}, Lcom/kannova/app/AirUi39a;->configureDialog(Lcom/kannova/app/ControlCenter;)V

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->relayout()V

    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->applyScreenBrightness()V

    if-eqz v1, :cond_25e

    .line 140
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 141
    :cond_25e
    invoke-direct {v0}, Lcom/kannova/app/ControlCenter;->restorePosition()V

    return v9
.end method

.method text(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .registers 7

    .line 76
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_16

    const-string p1, "sans-serif-medium"

    goto :goto_18

    :cond_16
    const-string p1, "sans-serif"

    :goto_18
    const/4 p2, 0x0

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x10

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    return-object v0
.end method

.method tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Landroid/widget/LinearLayout;)V
    .registers 19

    move-object/from16 v1, p3

    .line 162
    iget-object v2, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v2, v2, Lcom/kannova/app/MainActivity;->tv:Z

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_16

    iget-object v2, p0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    const-string v5, "main"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    move v2, v3

    goto :goto_17

    :cond_16
    move v2, v4

    .line 163
    :goto_17
    const-string v5, "site:"

    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    .line 164
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v7, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v7, v7, Lcom/kannova/app/MainActivity;->tv:Z

    const/high16 v8, 0x41500000    # 13.0f

    const/high16 v9, 0x41200000    # 10.0f

    if-eqz v7, :cond_33

    move v7, v9

    goto :goto_34

    :cond_33
    move v7, v8

    :goto_34
    invoke-virtual {p0, v7}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v7

    iget-object v10, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v10, v10, Lcom/kannova/app/MainActivity;->tv:Z

    const/high16 v11, 0x40c00000    # 6.0f

    if-eqz v10, :cond_42

    move v10, v11

    goto :goto_43

    :cond_42
    move v10, v9

    :goto_43
    invoke-virtual {p0, v10}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v10

    iget-object v12, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v12, v12, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v12, :cond_4e

    move v8, v9

    :cond_4e
    invoke-virtual {p0, v8}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v8

    iget-object v12, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v12, v12, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v12, :cond_59

    move v9, v11

    :cond_59
    invoke-virtual {p0, v9}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v9

    invoke-virtual {v6, v7, v10, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v7, 0x10

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->tileBackground()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_83

    const-string v9, ""

    goto :goto_91

    :cond_83
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, ", "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_91
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 165
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v9, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v8, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    if-eqz v5, :cond_e5

    .line 167
    iget-object v7, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    const/4 v9, 0x5

    invoke-virtual {v1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Lcom/kannova/app/MainActivity;->bookmarkBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_c4

    .line 168
    new-instance v7, Landroid/widget/ImageView;

    iget-object v9, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v7, v9}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v7, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    goto :goto_ea

    .line 169
    :cond_c4
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_cd

    const-string v1, "\u2605"

    goto :goto_d7

    :cond_cd
    invoke-virtual {p2, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    :goto_d7
    const/16 v7, 0x14

    iget v9, p0, Lcom/kannova/app/ControlCenter;->accent:I

    invoke-virtual {p0, v1, v7, v9, v3}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v7

    const/16 v1, 0x11

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_ea

    .line 170
    :cond_e5
    new-instance v7, Lcom/kannova/app/ControlCenter$Glyph;

    invoke-direct {v7, p0, v1}, Lcom/kannova/app/ControlCenter$Glyph;-><init>(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V

    .line 171
    :goto_ea
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v1, v1, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v1, :cond_f3

    const/high16 v1, 0x41c00000    # 24.0f

    goto :goto_f5

    :cond_f3
    const/high16 v1, 0x41f00000    # 30.0f

    :goto_f5
    invoke-virtual {p0, v1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v1

    .line 172
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v2, :cond_106

    const/16 v1, 0xe

    goto :goto_108

    :cond_106
    const/16 v1, 0xf

    :goto_108
    iget v7, p0, Lcom/kannova/app/ControlCenter;->fg:I

    invoke-virtual {p0, p1, v1, v7, v3}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 v1, 0x2

    if-eqz v2, :cond_117

    if-eqz v5, :cond_115

    move v7, v3

    goto :goto_118

    :cond_115
    move v7, v1

    goto :goto_118

    :cond_117
    const/4 v7, 0x3

    :goto_118
    invoke-virtual {p1, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v7, 0x41000000    # 8.0f

    invoke-virtual {p0, v7}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v7

    invoke-virtual {p1, v7, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v7, v4, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, p1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_169

    if-eqz v2, :cond_141

    if-eqz v5, :cond_169

    :cond_141
    const/16 p1, 0xc

    .line 174
    iget v5, p0, Lcom/kannova/app/ControlCenter;->accent:I

    invoke-virtual {p0, p2, p1, v5, v4}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    if-eqz v2, :cond_14c

    goto :goto_14d

    :cond_14c
    move v3, v1

    :goto_14d
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 175
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v1, v1, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v1, :cond_15e

    const/high16 v1, 0x40000000    # 2.0f

    goto :goto_15f

    :cond_15e
    move v1, v11

    :goto_15f
    invoke-virtual {p0, v1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v1

    invoke-virtual {p1, v4, v1, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v6, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 177
    :cond_169
    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p1, p1, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz p1, :cond_177

    if-eqz v2, :cond_174

    const/16 p1, 0x32

    goto :goto_182

    :cond_174
    const/16 p1, 0x38

    goto :goto_182

    :cond_177
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_180

    const/16 p1, 0x48

    goto :goto_182

    :cond_180
    const/16 p1, 0x5a

    :goto_182
    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result p1

    invoke-virtual {v6, p1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v4, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v0, 0x40a00000    # 5.0f

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v1

    iget-object v2, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v2, v2, Lcom/kannova/app/MainActivity;->tv:Z

    const/high16 v3, 0x40800000    # 4.0f

    if-eqz v2, :cond_19f

    move v2, v3

    goto :goto_1a0

    :cond_19f
    move v2, v11

    :goto_1a0
    invoke-virtual {p0, v2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v2

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v0

    iget-object v4, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v4, v4, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v4, :cond_1af

    move v11, v3

    :cond_1af
    invoke-virtual {p0, v11}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v3

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    move-object/from16 v0, p5

    invoke-virtual {v0, v6, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    new-instance p1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda35;

    move-object/from16 v0, p4

    invoke-direct {p1, p0, v0}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda35;-><init>(Lcom/kannova/app/ControlCenter;Ljava/lang/Runnable;)V

    invoke-virtual {v6, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method tileBackground()Landroid/graphics/drawable/StateListDrawable;
    .registers 6

    .line 75
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v1, 0x101009c

    filled-new-array {v1}, [I

    move-result-object v1

    iget v2, p0, Lcom/kannova/app/ControlCenter;->panel:I

    iget v3, p0, Lcom/kannova/app/ControlCenter;->accent:I

    const/16 v4, 0xe

    invoke-virtual {p0, v2, v3, v4}, Lcom/kannova/app/ControlCenter;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const v1, 0x10100a7

    filled-new-array {v1}, [I

    move-result-object v1

    iget v2, p0, Lcom/kannova/app/ControlCenter;->panel:I

    iget v3, p0, Lcom/kannova/app/ControlCenter;->accent:I

    invoke-virtual {p0, v2, v3, v4}, Lcom/kannova/app/ControlCenter;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    new-array v2, v1, [I

    iget v3, p0, Lcom/kannova/app/ControlCenter;->panel:I

    invoke-virtual {p0, v3, v1, v4}, Lcom/kannova/app/ControlCenter;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method toggle(Ljava/lang/String;ZLcom/kannova/app/MainActivity$IntAction;)V
    .registers 8

    .line 290
    new-instance v0, Landroid/widget/Switch;

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    iget p1, p0, Lcom/kannova/app/ControlCenter;->fg:I

    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setTextColor(I)V

    const-string p1, "sans-serif"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setTextSize(F)V

    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {p0, p1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v3

    invoke-virtual {p0, p1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result p1

    invoke-virtual {p0, v2}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/Switch;->setPadding(IIII)V

    iget-object p1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p1, p1, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz p1, :cond_3e

    const/high16 p1, 0x42280000    # 42.0f

    goto :goto_40

    :cond_3e
    const/high16 p1, 0x42540000    # 53.0f

    :goto_40
    invoke-virtual {p0, p1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setMinHeight(I)V

    invoke-virtual {v0, p2}, Landroid/widget/Switch;->setChecked(Z)V

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter;->tileBackground()Landroid/graphics/drawable/StateListDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setFocusable(Z)V

    new-instance p1, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda26;

    invoke-direct {p1, p3}, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda26;-><init>(Lcom/kannova/app/MainActivity$IntAction;)V

    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const/4 p1, -0x2

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/ControlCenter;->addSetting(Landroid/view/View;I)V

    return-void
.end method

.method updateStartPageButton(Landroid/widget/TextView;)V
    .registers 5

    if-eqz p1, :cond_40

    .line 257
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    if-nez v0, :cond_7

    goto :goto_40

    .line 258
    :cond_7
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1, v0}, Lcom/kannova/app/MainActivity;->isStartupPage(Ljava/lang/String;)Z

    move-result v0

    .line 259
    const-string v1, "Set start page"

    if-eqz v0, :cond_20

    const-string v2, "\u2713 Start page set"

    goto :goto_21

    :cond_20
    move-object v2, v1

    :goto_21
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v0, :cond_28

    const-string v1, "Start page set"

    :cond_28
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    xor-int/lit8 v1, v0, 0x1

    .line 260
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    xor-int/lit8 v1, v0, 0x1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    if-eqz v0, :cond_3b

    const v0, 0x3f333333    # 0.7f

    goto :goto_3d

    :cond_3b
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_3d
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    :cond_40
    :goto_40
    return-void
.end method

.method private updates()V
    .locals 3
    const-string v0, "updates"
    iput-object v0, p0, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;
    const-string v0, "Updates"
    const-string v1, "Kannova Edition"
    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/ControlCenter;->start(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :updates_done
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0}, Lcom/kannova/app/updates/Updates;->panel(Landroid/app/Activity;)Landroid/view/View;
    move-result-object v1
    const/4 v2, -0x2
    invoke-virtual {p0, v1, v2}, Lcom/kannova/app/ControlCenter;->addSetting(Landroid/view/View;I)V
    :updates_done
    return-void
.end method
