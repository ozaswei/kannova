.class final Lcom/kannova/app/AirPanel;
.super Ljava/lang/Object;
.source "AirPanel.java"


# static fields
.field private static final ACCENT:I = -0x365201

.field private static final BG:I = -0xeaeee0

.field private static final FOCUS:I = -0xaebf88

.field private static final MUTED:I = -0x394526

.field private static final TEXT:I = -0x90e01

.field private static final TILE:I = -0xd3dcc0


# instance fields
.field final a:Lcom/kannova/app/MainActivity;

.field private back:Ljava/lang/Runnable;

.field private bh:I

.field final c:Lcom/kannova/app/AirControl;

.field private dialog:Landroid/app/Dialog;

.field private height:I

.field private isRemote:Z

.field motion:Landroid/widget/TextView;
.field mic415:Landroid/widget/TextView;
.field aiming415:Z

.field pad:Lcom/kannova/app/AirPad;

.field private root:Landroid/widget/LinearLayout;

.field private stack:Landroid/widget/LinearLayout;

.field private width:I


# direct methods
.method public static synthetic $r8$lambda$-TzuOYHJiky4ZJ6_TiAIc0VfhIc(Lcom/kannova/app/AirPanel;)V
    .registers 1

    invoke-direct {p0}, Lcom/kannova/app/AirPanel;->scrolling()V

    return-void
.end method

.method public static synthetic $r8$lambda$c2ve6ojdpMNzJeibXsMGV5x49Lo(Lcom/kannova/app/AirPanel;)V
    .registers 1

    invoke-direct {p0}, Lcom/kannova/app/AirPanel;->paste()V

    return-void
.end method

.method public static synthetic $r8$lambda$ceX9gszOEi7QbZgLRcLew_JUztk(Lcom/kannova/app/AirPanel;)V
    .registers 1

    invoke-direct {p0}, Lcom/kannova/app/AirPanel;->settings()V

    return-void
.end method

.method public static synthetic $r8$lambda$npb1OSbpF8PZNQ0I_PrZ0jdAOgM(Lcom/kannova/app/AirPanel;)V
    .registers 1

    invoke-direct {p0}, Lcom/kannova/app/AirPanel;->keyboard()V

    return-void
.end method

.method constructor <init>(Lcom/kannova/app/MainActivity;Lcom/kannova/app/AirControl;)V
    .registers 3

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    iput-object p2, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    return-void
.end method

.method static synthetic access$000(Lcom/kannova/app/AirPanel;)Ljava/lang/Runnable;
    .registers 1

    .line 22
    iget-object p0, p0, Lcom/kannova/app/AirPanel;->back:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$100(Lcom/kannova/app/AirPanel;)Lcom/kannova/app/AirControl;
    .registers 1

    .line 22
    iget-object p0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    return-object p0
.end method

.method static synthetic access$200(Lcom/kannova/app/AirPanel;)Lcom/kannova/app/MainActivity;
    .registers 1

    .line 22
    iget-object p0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    return-object p0
.end method

.method private action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    .registers 11

    .line 167
    invoke-direct {p0, p1, p2, p3}, Lcom/kannova/app/AirPanel;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 168
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    const/16 p1, 0x32

    invoke-direct {p0, p1}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v3, -0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    return-object v2
.end method

.method private add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V
    .registers 8

    .line 58
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p3, p4, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 59
    invoke-direct {p0, p6}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result p3

    invoke-virtual {v0, p3, p3, p3, p3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 60
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    .registers 7

    if-eqz p2, :cond_6

    const v0, -0xeaeee0

    goto :goto_9

    :cond_6
    const v0, -0x90e01

    :goto_9
    const/16 v1, 0xf

    .line 74
    invoke-direct {p0, p1, v1, v0}, Lcom/kannova/app/AirPanel;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 75
    const-string v0, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v0, 0x11

    .line 76
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 77
    invoke-direct {p0, p2}, Lcom/kannova/app/AirPanel;->tile(Z)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 p2, 0x30

    .line 78
    invoke-direct {p0, p2}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMinHeight(I)V

    const/4 p2, 0x5

    invoke-direct {p0, p2}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v0

    const/4 v1, 0x3

    invoke-direct {p0, v1}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v2

    invoke-direct {p0, p2}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result p2

    invoke-direct {p0, v1}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v1

    invoke-virtual {p1, v0, v2, p2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 p2, 0x1

    .line 79
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setFocusable(Z)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setClickable(Z)V

    new-instance v0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda18;

    invoke-direct {v0, p3}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda18;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 80
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    const/16 p3, 0x10

    const/4 v0, 0x2

    const/16 v1, 0xa

    .line 81
    invoke-virtual {p1, v1, p3, p2, v0}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    return-object p1
.end method

.method private cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V
    .registers 14

    .line 63
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_9

    goto :goto_a

    :cond_9
    move v2, v1

    :goto_a
    const/4 v0, -0x1

    if-eqz v2, :cond_f

    move v6, v0

    goto :goto_10

    :cond_f
    move v6, v1

    :goto_10
    if-eqz v2, :cond_14

    move v7, v1

    goto :goto_15

    :cond_14
    move v7, v0

    :goto_15
    const/4 v9, 0x3

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move v8, p3

    .line 64
    invoke-direct/range {v3 .. v9}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    return-void
.end method

.method private dp(I)I
    .registers 3

    .line 37
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result p1

    return p1
.end method

.method private group(Z)Landroid/widget/LinearLayout;
    .registers 4

    .line 52
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 53
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 p1, 0x11

    .line 54
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-object v0
.end method

.method private hideKeyboard(Landroid/widget/EditText;)V
    .registers 5

    .line 236
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_14

    .line 237
    invoke-virtual {p1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 238
    :cond_14
    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;
    .registers 7

    .line 85
    new-instance v0, Lcom/kannova/app/AirPanelIcon;

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    const v2, -0x365201

    invoke-direct {v0, v1, p1, v2}, Lcom/kannova/app/AirPanelIcon;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    const/4 p1, 0x0

    .line 86
    invoke-direct {p0, p1}, Lcom/kannova/app/AirPanel;->tile(Z)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, p2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 87
    invoke-virtual {v0, p1}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setClickable(Z)V

    new-instance p1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda42;

    invoke-direct {p1, p3}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda42;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    invoke-virtual {v0, p2}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private input(Ljava/lang/String;IZ)Landroid/widget/EditText;
    .registers 11

    .line 224
    new-instance v2, Landroid/widget/EditText;

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v2, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    if-eqz p3, :cond_c

    const/16 p3, 0x80

    goto :goto_e

    :cond_c
    const/16 p3, 0x90

    :goto_e
    const v0, 0x80001

    or-int/2addr p3, v0

    .line 225
    invoke-virtual {v2, p3}, Landroid/widget/EditText;->setInputType(I)V

    const/4 p3, 0x1

    .line 227
    new-array v0, p3, [Landroid/text/InputFilter;

    new-instance v1, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {v1, p2}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 p2, 0x0

    aput-object v1, v0, p2

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    const v0, 0x1000004

    .line 228
    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setImeOptions(I)V

    const/16 v0, 0x8

    .line 229
    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setImportantForAutofill(I)V

    .line 230
    invoke-virtual {v2, p2}, Landroid/widget/EditText;->setSaveEnabled(Z)V

    invoke-virtual {v2, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v2, p1}, Landroid/widget/EditText;->setTextSize(F)V

    const p1, -0x90e01

    invoke-virtual {v2, p1}, Landroid/widget/EditText;->setTextColor(I)V

    const p1, -0x394526

    .line 231
    invoke-virtual {v2, p1}, Landroid/widget/EditText;->setHintTextColor(I)V

    const p1, -0xd3dcc0

    const v0, -0x365201

    const/16 v1, 0xc

    invoke-direct {p0, p1, v0, v1}, Lcom/kannova/app/AirPanel;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, p3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 232
    invoke-direct {p0, v1}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result p1

    invoke-direct {p0, v1}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result p3

    invoke-virtual {v2, p1, p2, p3, p2}, Landroid/widget/EditText;->setPadding(IIII)V

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    const/16 p1, 0x34

    invoke-direct {p0, p1}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v3, -0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    return-object v2
.end method

.method private keyboard()V
    .registers 13

    .line 253
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->lock()V

    .line 254
    new-instance v0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda5;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v1, "Keyboard"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v0, v2}, Lcom/kannova/app/AirPanel;->page(Ljava/lang/String;Ljava/lang/Runnable;Z)V

    .line 255
    const-string v0, "Edit the selected field, or send a URL to Main Control. Enter sensitive information locally."

    invoke-direct {p0, v0}, Lcom/kannova/app/AirPanel;->note(Ljava/lang/String;)V

    .line 256
    const-string v0, "Text or website"

    const/16 v1, 0x200

    invoke-direct {p0, v0, v1, v2}, Lcom/kannova/app/AirPanel;->input(Ljava/lang/String;IZ)Landroid/widget/EditText;

    move-result-object v0

    .line 257
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda43;

    invoke-direct {v1, p0, v0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda43;-><init>(Lcom/kannova/app/AirPanel;Landroid/widget/EditText;)V

    .line 263
    const-string v3, "Apply to field"

    const/4 v4, 0x1

    invoke-direct {p0, v3, v4, v1}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 264
    new-instance v3, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda44;

    invoke-direct {v3, p0, v0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda44;-><init>(Lcom/kannova/app/AirPanel;Landroid/widget/EditText;)V

    const-string v4, "Send URL to device"

    invoke-direct {p0, v4, v2, v3}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 270
    invoke-direct {p0, v2}, Lcom/kannova/app/AirPanel;->group(Z)Landroid/widget/LinearLayout;

    move-result-object v7

    iget-object v6, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    const/16 v3, 0x38

    invoke-direct {p0, v3}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, -0x1

    move-object v5, p0

    invoke-direct/range {v5 .. v11}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 271
    new-instance v3, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda45;

    invoke-direct {v3, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda45;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v4, "Backspace"

    invoke-direct {p0, v4, v2, v3}, Lcom/kannova/app/AirPanel;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v7, v3, v4}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 272
    new-instance v3, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda46;

    invoke-direct {v3, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda46;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v6, "Enter"

    invoke-direct {p0, v6, v2, v3}, Lcom/kannova/app/AirPanel;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-direct {p0, v7, v2, v4}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 273
    new-instance v2, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda47;

    invoke-direct {v2, v1}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda47;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 274
    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;
    invoke-static {v1,v0}, Lcom/kannova/app/AirEditor39a;->begin(Lcom/kannova/app/AirControl;Landroid/widget/EditText;)V

    return-void
.end method

.method static synthetic lambda$button$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 79
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$icon$1(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 87
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$keyboard$15(Ljava/lang/Runnable;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 p1, 0x4

    if-ne p2, p1, :cond_8

    .line 273
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$paste$10(Ljava/lang/Runnable;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 p1, 0x4

    if-ne p2, p1, :cond_8

    .line 250
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method private note(Ljava/lang/String;)V
    .registers 11

    const/16 v0, 0xf

    const v1, -0x394526

    .line 163
    invoke-direct {p0, p1, v0, v1}, Lcom/kannova/app/AirPanel;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    const/16 p1, 0x11

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p1, 0xa

    .line 164
    invoke-direct {p0, p1}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v0

    const/4 v1, 0x6

    invoke-direct {p0, v1}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result p1

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v2

    invoke-virtual {v4, v0, v1, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v3, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    const/4 v7, 0x0

    const/4 v8, 0x3

    const/4 v5, -0x1

    const/4 v6, -0x2

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    return-void
.end method

.method private page(Ljava/lang/String;Ljava/lang/Runnable;Z)V
    .registers 14

    .line 118
    invoke-direct {p0}, Lcom/kannova/app/AirPanel;->size()V

    .line 119
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->dialog:Landroid/app/Dialog;

    if-eqz v1, :cond_1a

    invoke-virtual {v1}, Landroid/app/Dialog;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/EditText;

    if-eqz v1, :cond_1a

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    invoke-direct {p0, v1}, Lcom/kannova/app/AirPanel;->hideKeyboard(Landroid/widget/EditText;)V

    .line 120
    :cond_1a
    iput-boolean p3, p0, Lcom/kannova/app/AirPanel;->isRemote:Z

    .line 121
    iput-object p2, p0, Lcom/kannova/app/AirPanel;->back:Ljava/lang/Runnable;

    const/4 v1, 0x0

    .line 122
    iput-object v1, p0, Lcom/kannova/app/AirPanel;->motion:Landroid/widget/TextView;
    iput-object v1, p0, Lcom/kannova/app/AirPanel;->mic415:Landroid/widget/TextView;
    const/4 v1, 0x0
    iput-boolean v1, p0, Lcom/kannova/app/AirPanel;->aiming415:Z

    iput-object v1, p0, Lcom/kannova/app/AirPanel;->pad:Lcom/kannova/app/AirPad;

    .line 123
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->dialog:Landroid/app/Dialog;

    const/4 v8, 0x0

    if-nez v1, :cond_5d

    .line 124
    new-instance v1, Lcom/kannova/app/AirPanel$1;

    iget-object v2, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    const v3, 0x1030228

    invoke-direct {v1, p0, v2, v3}, Lcom/kannova/app/AirPanel$1;-><init>(Lcom/kannova/app/AirPanel;Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/kannova/app/AirPanel;->dialog:Landroid/app/Dialog;

    .line 129
    invoke-virtual {v1, v8}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 130
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->dialog:Landroid/app/Dialog;

    new-instance v2, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda50;

    invoke-direct {v2, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda50;-><init>(Lcom/kannova/app/AirPanel;)V

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 131
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const v2, 0x106000d

    .line 132
    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    const/16 v2, 0x2002

    .line 133
    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    const/16 v2, 0x10

    .line 134
    invoke-virtual {v1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    const v2, 0x3f333333    # 0.7f

    .line 135
    invoke-virtual {v1, v2}, Landroid/view/Window;->setDimAmount(F)V

    :cond_5d
    const/4 v9, 0x1

    .line 137
    invoke-direct {p0, v9}, Lcom/kannova/app/AirPanel;->group(Z)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Lcom/kannova/app/AirPanel;->root:Landroid/widget/LinearLayout;

    const v2, -0xeaeee0

    const/16 v3, 0x16

    .line 138
    invoke-direct {p0, v2, v8, v3}, Lcom/kannova/app/AirPanel;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x9

    .line 139
    invoke-direct {p0, v1}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v1

    .line 140
    iget-object v2, p0, Lcom/kannova/app/AirPanel;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 141
    invoke-direct {p0, v8}, Lcom/kannova/app/AirPanel;->group(Z)Landroid/widget/LinearLayout;

    move-result-object v1

    move-object v2, v1

    .line 142
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->root:Landroid/widget/LinearLayout;

    iget v3, p0, Lcom/kannova/app/AirPanel;->bh:I

    invoke-direct {p0, v3}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, -0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    move-object v1, v2

    if-eqz p2, :cond_a9

    .line 143
    const-string v2, "back"

    const-string v3, "Go back"

    invoke-direct {p0, v2, v3, p2}, Lcom/kannova/app/AirPanel;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v2

    iget v3, p0, Lcom/kannova/app/AirPanel;->bh:I

    add-int/lit8 v3, v3, -0x6

    invoke-direct {p0, v3}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v3

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v4, -0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    :cond_a9
    const/16 v2, 0x14

    const v3, -0x90e01

    .line 144
    invoke-direct {p0, p1, v2, v3}, Lcom/kannova/app/AirPanel;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/16 v7, 0x8

    .line 145
    invoke-direct {p0, v7}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v3

    invoke-virtual {v2, v3, v8, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 146
    invoke-direct {p0, v1, v2, v3}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    if-eqz p3, :cond_e6

    .line 147
    new-instance v2, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda21;

    invoke-direct {v2, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda21;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v3, "settings"

    const-string v4, "Remote settings"

    invoke-direct {p0, v3, v4, v2}, Lcom/kannova/app/AirPanel;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v2

    iget v3, p0, Lcom/kannova/app/AirPanel;->bh:I

    add-int/lit8 v3, v3, -0x6

    invoke-direct {p0, v3}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v3

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v4, -0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 148
    :cond_e6
    iget-object v2, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-boolean v2, v2, Lcom/kannova/app/AirControl;->connected:Z

    if-eqz v2, :cond_f5

    iget-object v2, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-boolean v2, v2, Lcom/kannova/app/AirControl;->receiver:Z

    if-nez v2, :cond_f5

    const-string v2, "Disconnect"

    goto :goto_f7

    :cond_f5
    const-string v2, "Close"

    :goto_f7
    iget-object v3, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda51;

    invoke-direct {v4, v3}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda51;-><init>(Lcom/kannova/app/AirControl;)V

    const-string v3, "close"

    invoke-direct {p0, v3, v2, v4}, Lcom/kannova/app/AirPanel;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v2

    iget v3, p0, Lcom/kannova/app/AirPanel;->bh:I

    add-int/lit8 v3, v3, -0x6

    invoke-direct {p0, v3}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v3

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v4, -0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 149
    invoke-direct {p0, v9}, Lcom/kannova/app/AirPanel;->group(Z)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    if-eqz p3, :cond_12a

    .line 150
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->root:Landroid/widget/LinearLayout;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    goto :goto_161

    .line 152
    :cond_12a
    new-instance v2, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v2, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 153
    invoke-virtual {v2, v9}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 154
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->root:Landroid/widget/LinearLayout;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 156
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    const/4 v2, 0x7

    invoke-direct {p0, v2}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v3

    invoke-direct {p0, v7}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v2

    invoke-direct {p0, v7}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v5

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 158
    :goto_161
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->dialog:Landroid/app/Dialog;

    iget-object v2, p0, Lcom/kannova/app/AirPanel;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 159
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-nez v1, :cond_175

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 160
    :cond_175
    # Register even when the local approval page just became a connected panel.
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;
    iget-boolean v2, v1, Lcom/kannova/app/AirControl;->receiver:Z
    if-eqz v2, :normal417
    iget-boolean v2, v1, Lcom/kannova/app/AirControl;->connected:Z
    if-eqz v2, :normal417
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->dialog:Landroid/app/Dialog;
    invoke-static {v1}, Lcom/kannova/app/LegacyDialogs;->show(Landroid/app/Dialog;)V
    :normal417
    invoke-direct {p0}, Lcom/kannova/app/AirPanel;->resize()V

    return-void
.end method

.method private paste()V
    .registers 5

    .line 241
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda17;

    invoke-direct {v1, v0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda17;-><init>(Lcom/kannova/app/AirControl;)V

    const/4 v0, 0x0

    const-string v2, "Pair by link"

    invoke-direct {p0, v2, v1, v0}, Lcom/kannova/app/AirPanel;->page(Ljava/lang/String;Ljava/lang/Runnable;Z)V

    .line 242
    const-string v0, "Paste a private link from your own screen. Pair & remember replaces your saved device."

    invoke-direct {p0, v0}, Lcom/kannova/app/AirPanel;->note(Ljava/lang/String;)V

    .line 243
    const-string v0, "Pairing link"

    const/16 v1, 0x400

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/kannova/app/AirPanel;->input(Ljava/lang/String;IZ)Landroid/widget/EditText;

    move-result-object v0

    .line 244
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda48;

    invoke-direct {v1, p0, v0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda48;-><init>(Lcom/kannova/app/AirPanel;Landroid/widget/EditText;)V

    .line 249
    const-string v3, "Connect"

    invoke-direct {p0, v3, v2, v1}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 250
    new-instance v2, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda49;

    invoke-direct {v2, v1}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda49;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    return-void
.end method

.method private resize()V
    .registers 4

    .line 103
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 104
    iget v1, p0, Lcom/kannova/app/AirPanel;->width:I

    invoke-direct {p0, v1}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v1

    iget v2, p0, Lcom/kannova/app/AirPanel;->height:I

    invoke-direct {p0, v2}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    .line 105
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private scrollButton(I)Landroid/view/View;
    .registers 5

    if-gez p1, :cond_5

    .line 349
    const-string v0, "scrollUp"

    goto :goto_7

    :cond_5
    const-string v0, "scrollDown"

    :goto_7
    if-gez p1, :cond_c

    const-string v1, "Scroll up"

    goto :goto_e

    :cond_c
    const-string v1, "Scroll down"

    :goto_e
    new-instance v2, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda19;

    invoke-direct {v2, p0, p1}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda19;-><init>(Lcom/kannova/app/AirPanel;I)V

    invoke-direct {p0, v0, v1, v2}, Lcom/kannova/app/AirPanel;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    .line 350
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda20;-><init>(Lcom/kannova/app/AirPanel;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object v0
.end method

.method private scrolling()V
    .registers 11

    .line 404
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda21;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v2, "Scrolling"

    const/4 v7, 0x0

    invoke-direct {p0, v2, v1, v7}, Lcom/kannova/app/AirPanel;->page(Ljava/lang/String;Ljava/lang/Runnable;Z)V

    .line 405
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {v1}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v1

    if-eqz v1, :cond_16

    const-string v1, "Each tap sends one wheel step. Adjust two-finger and hold sensitivity below."

    goto :goto_18

    :cond_16
    const-string v1, "Tap for one small step. Hold for a gradual increase in speed. Release to stop."

    :goto_18
    invoke-direct {p0, v1}, Lcom/kannova/app/AirPanel;->note(Ljava/lang/String;)V

    .line 406
    invoke-direct {p0, v7}, Lcom/kannova/app/AirPanel;->group(Z)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    const/16 v3, 0x38

    invoke-direct {p0, v3}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, -0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    const/4 v1, 0x7

    const/16 v3, 0xc

    const/4 v4, 0x4

    .line 407
    filled-new-array {v4, v1, v3}, [I

    move-result-object v1

    const-string v3, "Balanced"

    const-string v4, "Fast"

    const-string v5, "Fine"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    move v4, v7

    :goto_41
    const/4 v8, 0x1

    const/4 v5, 0x3

    if-ge v4, v5, :cond_62

    .line 409
    aget v5, v1, v4

    .line 410
    aget-object v6, v3, v4

    iget-object v9, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget v9, v9, Lcom/kannova/app/AirControl;->step:I

    if-ne v5, v9, :cond_50

    goto :goto_51

    :cond_50
    move v8, v7

    :goto_51
    new-instance v9, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda22;

    invoke-direct {v9, p0, v5}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda22;-><init>(Lcom/kannova/app/AirPanel;I)V

    invoke-direct {p0, v6, v8, v9}, Lcom/kannova/app/AirPanel;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {p0, v2, v5, v6}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_41

    .line 412
    :cond_62
    iget-object v3, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {v3}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v3

    if-eqz v3, :cond_6d

    const-string v3, "Scroll sensitivity"

    goto :goto_6f

    :cond_6d
    const-string v3, "Panel height per tap"

    :goto_6f
    iget-object v4, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget v5, v4, Lcom/kannova/app/AirControl;->step:I

    new-instance v7, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda23;

    invoke-direct {v7, p0, v1, v2}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda23;-><init>(Lcom/kannova/app/AirPanel;[ILandroid/widget/LinearLayout;)V

    const-string v2, "%"

    move-object v1, v3

    const/4 v3, 0x2

    const/16 v4, 0xf

    const-string v6, "airStep"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/kannova/app/AirPanel;->slider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Ljava/util/function/IntConsumer;)V

    .line 419
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda21;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v2, "Done"

    invoke-direct {p0, v2, v8, v1}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    return-void
.end method

.method private settings()V
    .registers 10

    .line 386
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {v1}, Lcom/kannova/app/AirControl;->lock()V

    .line 387
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda5;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v2, "Remote settings"

    const/4 v8, 0x0

    invoke-direct {p0, v2, v1, v8}, Lcom/kannova/app/AirPanel;->page(Ljava/lang/String;Ljava/lang/Runnable;Z)V

    .line 388
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {v1}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v1

    if-eqz v1, :cond_1b

    const-string v1, "Scrolling"

    goto :goto_32

    :cond_1b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Scrolling  \u00b7  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget v2, v2, Lcom/kannova/app/AirControl;->step:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "% per tap"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_32
    new-instance v2, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/AirPanel;)V

    invoke-direct {p0, v1, v8, v2}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 389
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-object v1, v1, Lcom/kannova/app/AirControl;->motion:Lcom/kannova/app/AirMotion;

    invoke-virtual {v1}, Lcom/kannova/app/AirMotion;->available()Z

    move-result v1

    if-eqz v1, :cond_ba

    .line 390
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget v5, v1, Lcom/kannova/app/AirControl;->sensitivity:I

    new-instance v7, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda7;

    invoke-direct {v7, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda7;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v1, "Motion sensitivity"

    const-string v2, "%"

    const/16 v3, 0x28

    const/16 v4, 0xfa

    const-string v6, "airGain"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/kannova/app/AirPanel;->slider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Ljava/util/function/IntConsumer;)V

    .line 391
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget v5, v1, Lcom/kannova/app/AirControl;->lockDelay:I

    new-instance v7, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda8;

    invoke-direct {v7, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda8;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v1, "Lock idle motion after"

    const-string v2, " seconds"

    const/4 v3, 0x5

    const/16 v4, 0x12c

    const-string v6, "airLock"

    invoke-direct/range {v0 .. v7}, Lcom/kannova/app/AirPanel;->slider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Ljava/util/function/IntConsumer;)V

    .line 392
    new-instance v2, Landroid/widget/CheckBox;

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v2, v1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 393
    const-string v1, "Reduce hand tremor"

    invoke-virtual {v2, v1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const v1, -0x90e01

    invoke-virtual {v2, v1}, Landroid/widget/CheckBox;->setTextColor(I)V

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-boolean v1, v1, Lcom/kannova/app/AirControl;->stabilize:Z

    invoke-virtual {v2, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 394
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda9;-><init>(Lcom/kannova/app/AirPanel;)V

    invoke-virtual {v2, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 395
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    const/16 v3, 0x30

    invoke-direct {p0, v3}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v3, -0x1

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 396
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-object v1, v1, Lcom/kannova/app/AirControl;->motion:Lcom/kannova/app/AirMotion;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda10;

    invoke-direct {v2, v1}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda10;-><init>(Lcom/kannova/app/AirMotion;)V

    const-string v1, "Five-point calibration"

    invoke-direct {p0, v1, v8, v2}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 397
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda11;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v2, "Reset calibration"

    invoke-direct {p0, v2, v8, v1}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 399
    :cond_ba
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {v1}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v1

    if-nez v1, :cond_d8

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget v5, v1, Lcom/kannova/app/AirControl;->hideDelay:I

    new-instance v7, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda12;

    invoke-direct {v7, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda12;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v1, "Hide idle cursor after"

    const-string v2, " seconds"

    const/4 v3, 0x2

    const/16 v4, 0xa

    const-string v6, "airHide"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/kannova/app/AirPanel;->slider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Ljava/util/function/IntConsumer;)V

    .line 400
    :cond_d8
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;
    invoke-virtual {v1}, Lcom/kannova/app/AirControl;->hid()Z
    move-result v1
    if-eqz v1, :lan_gesture_help
    const-string v1, "Tap to select. Hold and move to drag. Two fingers scroll vertically; tap two fingers to right-click. Motion starts locked."
    goto :gesture_help
    :lan_gesture_help
    const-string v1, "Touchpad gestures\n1 finger: tap to click, double tap, hold + move to drag\n2 fingers: scroll in either direction, tap to right-click, pinch to zoom\n3 fingers: right/left to go back/forward, up for Main Control, down to dismiss, tap for playback\n4 fingers: tap for fullscreen, swipe up for tabs & history\nTap Top or Bottom for the page. Hold for the panel under the pointer. Tap Microphone to start or mute. Hold it to stop.\nMotion starts locked."
    :gesture_help

    invoke-direct {p0, v1}, Lcom/kannova/app/AirPanel;->note(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/kannova/app/AirTrustUi;->settings(Lcom/kannova/app/AirPanel;)V
    invoke-static {p0}, Lcom/kannova/app/VoiceCompanion399;->settings(Lcom/kannova/app/AirPanel;)V
    .line 401
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda4;

    invoke-direct {v2, v1}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/AirControl;)V

    const-string v1, "Disconnect"

    invoke-direct {p0, v1, v8, v2}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    return-void
.end method

.method private shape(III)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 39
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 40
    invoke-direct {p0, p3}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz p2, :cond_1a

    const/4 p1, 0x2

    .line 41
    invoke-direct {p0, p1}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_1a
    return-object v0
.end method

.method private size()V
    .registers 4

    .line 92
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 93
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    iget v2, v0, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/lit8 v1, v1, -0x10

    const/16 v2, 0x316

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, p0, Lcom/kannova/app/AirPanel;->width:I

    .line 94
    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v1, v1

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/lit8 v0, v0, -0x10

    const/16 v1, 0x2f8

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/AirPanel;->height:I

    .line 95
    iget v1, p0, Lcom/kannova/app/AirPanel;->width:I

    invoke-static {v1, v0}, Lcom/kannova/app/AirPanelPolicy;->buttonHeight(II)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/AirPanel;->bh:I

    return-void
.end method

.method private slider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Ljava/util/function/IntConsumer;)V
    .registers 18

    move v8, p5

    .line 367
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "   "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xf

    const v3, -0x90e01

    invoke-direct {p0, v1, v2, v3}, Lcom/kannova/app/AirPanel;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 368
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    const/4 v5, 0x0

    const/4 v6, 0x6

    const/4 v3, -0x1

    const/4 v4, -0x2

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 369
    new-instance v9, Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v9, v1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 370
    invoke-virtual {v9, p1}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    sub-int v1, p4, p3

    .line 371
    invoke-virtual {v9, v1}, Landroid/widget/SeekBar;->setMax(I)V

    sub-int v1, v8, p3

    invoke-virtual {v9, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 372
    new-instance v0, Lcom/kannova/app/AirPanel$2;

    move-object v1, p0

    move-object v3, p1

    move-object v5, p2

    move v4, p3

    move-object/from16 v7, p6

    move-object/from16 v6, p7

    invoke-direct/range {v0 .. v7}, Lcom/kannova/app/AirPanel$2;-><init>(Lcom/kannova/app/AirPanel;Landroid/widget/TextView;Ljava/lang/String;ILjava/lang/String;Ljava/util/function/IntConsumer;Ljava/lang/String;)V

    move-object v1, v0

    invoke-virtual {v9, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 383
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    const/16 v2, 0x30

    invoke-direct {p0, v2}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, -0x1

    move-object p1, p0

    move-object p2, v1

    move p5, v2

    move/from16 p6, v3

    move/from16 p7, v4

    move p4, v5

    move-object p3, v9

    invoke-direct/range {p1 .. p7}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    return-void
.end method

.method private text(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 6

    .line 67
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 68
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0x12

    if-lt p2, p1, :cond_18

    .line 69
    const-string p1, "sans-serif-medium"

    goto :goto_1a

    :cond_18
    const-string p1, "sans-serif"

    :goto_1a
    const/4 p2, 0x0

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x10

    .line 70
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    return-object v0
.end method

.method private tile(Z)Landroid/graphics/drawable/StateListDrawable;
    .registers 9

    .line 45
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v1, 0x10100a7

    .line 46
    filled-new-array {v1}, [I

    move-result-object v1

    const v2, -0xaebf88

    if-eqz p1, :cond_15

    const v3, -0x122101

    goto :goto_16

    :cond_15
    move v3, v2

    :goto_16
    const/4 v4, 0x0

    const/16 v5, 0xe

    invoke-direct {p0, v3, v4, v5}, Lcom/kannova/app/AirPanel;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const v1, 0x101009c

    .line 47
    filled-new-array {v1}, [I

    move-result-object v1

    const v3, -0x365201

    if-eqz p1, :cond_2d

    move v2, v3

    :cond_2d
    const v6, -0x90e01

    invoke-direct {p0, v2, v6, v5}, Lcom/kannova/app/AirPanel;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 48
    new-array v1, v4, [I

    if-eqz p1, :cond_3c

    goto :goto_3f

    :cond_3c
    const v3, -0xd3dcc0

    :goto_3f
    invoke-direct {p0, v3, v4, v5}, Lcom/kannova/app/AirPanel;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v0
.end method


# virtual methods
.method approval()V
    .registers 12

    .line 197
    new-instance v0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v1, "Allow remote control?"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v0, v2}, Lcom/kannova/app/AirPanel;->page(Ljava/lang/String;Ljava/lang/Runnable;Z)V

    .line 198
    const-string v0, "Compare the four digits on the remote before allowing control."

    invoke-direct {p0, v0}, Lcom/kannova/app/AirPanel;->note(Ljava/lang/String;)V

    .line 199
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-object v0, v0, Lcom/kannova/app/AirControl;->phone:Ljava/lang/String;

    const/16 v1, 0x17

    const v3, -0x365201

    invoke-direct {p0, v0, v1, v3}, Lcom/kannova/app/AirPanel;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    const/16 v0, 0x11

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 200
    iget-object v5, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    const/4 v9, 0x0

    const/16 v10, 0xa

    const/4 v7, -0x1

    const/4 v8, -0x2

    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 201
    new-instance v0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v1, "Decline"

    invoke-direct {p0, v1, v2, v0}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    .line 202
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v2, "Allow this session"

    const/4 v3, 0x1

    invoke-direct {p0, v2, v3, v1}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    invoke-static {p0}, Lcom/kannova/app/AirTrustUi;->approval(Lcom/kannova/app/AirPanel;)V
    .line 203
    invoke-virtual {v0}, Landroid/widget/TextView;->requestFocus()Z

    return-void
.end method

.method choose()V
    .registers 5

    .line 173
    const-string v0, "Air Remote"

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/kannova/app/AirPanel;->page(Ljava/lang/String;Ljava/lang/Runnable;Z)V


    invoke-static {p0}, Lcom/kannova/app/Pairing419;->roles(Lcom/kannova/app/AirPanel;)V

    .line 178
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_45

    new-instance v0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda16;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v1, "Use as Bluetooth mouse"

    invoke-direct {p0, v1, v2, v0}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    :cond_45
    return-void
.end method

.method controller419()V
    .locals 4
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;
    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->tv:Z
    if-eqz v0, :remote419
    return-void
    :remote419
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda17;
    invoke-direct {v1, v0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda17;-><init>(Lcom/kannova/app/AirControl;)V
    const-string v0, "Use as remote"
    const/4 v2, 0x0
    invoke-direct {p0, v0, v1, v2}, Lcom/kannova/app/AirPanel;->page(Ljava/lang/String;Ljava/lang/Runnable;Z)V
    const-string v0, "On the other device, choose Receive control. On a TV, just open Air Remote. Scan its code or paste its private link here."
    invoke-direct {p0, v0}, Lcom/kannova/app/AirPanel;->note(Ljava/lang/String;)V
    invoke-static {p0}, Lcom/kannova/app/AirTrustUi;->phone(Lcom/kannova/app/AirPanel;)V
    .line 175
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda13;

    invoke-direct {v1, v0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda13;-><init>(Lcom/kannova/app/AirControl;)V

    const-string v0, "Scan pairing code"

    const/4 v3, 0x1

    invoke-direct {p0, v0, v3, v1}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 176
    new-instance v0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda14;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v1, "Paste a pairing link"

    invoke-direct {p0, v1, v2, v0}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    return-void
.end method

.method confirm(Ljava/lang/String;)V
    .registers 5

    .line 206
    const-string v0, "Connect to Kannova?"

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/kannova/app/AirPanel;->page(Ljava/lang/String;Ljava/lang/Runnable;Z)V

    .line 207
    const-string v0, "Check the numbers and only connect to a trusted device. Pair & remember replaces your saved device."

    invoke-direct {p0, v0}, Lcom/kannova/app/AirPanel;->note(Ljava/lang/String;)V

    .line 208
    new-instance v0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/AirPanel;Ljava/lang/String;)V

    const-string p1, "Connect"

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1, v0}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 209
    iget-object p1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda4;

    invoke-direct {v0, p1}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/AirControl;)V

    const-string p1, "Cancel"

    invoke-direct {p0, p1, v2, v0}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    return-void
.end method

.method dismiss()V
    .registers 3

    .line 108
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->dialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 110
    iput-object v1, p0, Lcom/kannova/app/AirPanel;->dialog:Landroid/app/Dialog;

    .line 111
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 113
    :cond_a
    iput-object v1, p0, Lcom/kannova/app/AirPanel;->root:Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    .line 114
    iput-object v1, p0, Lcom/kannova/app/AirPanel;->motion:Landroid/widget/TextView;
    iput-object v1, p0, Lcom/kannova/app/AirPanel;->mic415:Landroid/widget/TextView;
    const/4 v1, 0x0
    iput-boolean v1, p0, Lcom/kannova/app/AirPanel;->aiming415:Z

    iput-object v1, p0, Lcom/kannova/app/AirPanel;->pad:Lcom/kannova/app/AirPad;

    iput-object v1, p0, Lcom/kannova/app/AirPanel;->back:Ljava/lang/Runnable;

    const/4 v0, 0x0

    .line 115
    iput-boolean v0, p0, Lcom/kannova/app/AirPanel;->isRemote:Z

    return-void
.end method

.method failed(Ljava/lang/String;)V
    .registers 5

    .line 212
    const-string v0, "Air Remote"

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/kannova/app/AirPanel;->page(Ljava/lang/String;Ljava/lang/Runnable;Z)V

    .line 213
    invoke-direct {p0, p1}, Lcom/kannova/app/AirPanel;->note(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/kannova/app/AirTrustUi;->retry(Lcom/kannova/app/AirPanel;)V
    .line 214
    iget-object p1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-boolean p1, p1, Lcom/kannova/app/AirControl;->receiver:Z

    if-eqz p1, :cond_13

    const-string p1, "New code"

    goto :goto_15

    :cond_13
    const-string p1, "Scan again"

    :goto_15
    new-instance v0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda41;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda41;-><init>(Lcom/kannova/app/AirPanel;)V

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1, v0}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    .line 215
    iget-object p1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda17;

    invoke-direct {v0, p1}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda17;-><init>(Lcom/kannova/app/AirControl;)V

    iget-object p1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;
    iget-boolean p1, p1, Lcom/kannova/app/MainActivity;->tv:Z
    if-eqz p1, :options419
    return-void
    :options419
    const-string p1, "Connection options"

    invoke-direct {p0, p1, v2, v0}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    return-void
.end method

.method synthetic lambda$approval$4$com-kannova-app-AirPanel()V
    .registers 3

    .line 197
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->approve(Z)V

    return-void
.end method

.method synthetic lambda$approval$5$com-kannova-app-AirPanel()V
    .registers 3

    .line 201
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->approve(Z)V

    return-void
.end method

.method synthetic lambda$approval$6$com-kannova-app-AirPanel()V
    .registers 3

    .line 202
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->approve(Z)V

    return-void
.end method

.method synthetic lambda$choose$3$com-kannova-app-AirPanel()V
    .registers 2

    .line 178
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->close()V

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->openAirHid()V

    return-void
.end method

.method synthetic lambda$confirm$7$com-kannova-app-AirPanel(Ljava/lang/String;)V
    .registers 3

    .line 208
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {v0, p1}, Lcom/kannova/app/AirControl;->connect(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$failed$8$com-kannova-app-AirPanel()V
    .registers 2

    .line 214
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-boolean v0, v0, Lcom/kannova/app/AirControl;->receiver:Z

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->host()V

    return-void

    :cond_c
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->scan()V

    return-void
.end method

.method synthetic lambda$keyboard$11$com-kannova-app-AirPanel(Landroid/widget/EditText;)V
    .registers 3
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;
    invoke-static {v0,p1}, Lcom/kannova/app/AirEditor39a;->apply(Lcom/kannova/app/AirControl;Landroid/widget/EditText;)V
    return-void
.end method

.method synthetic lambda$keyboard$12$com-kannova-app-AirPanel(Landroid/widget/EditText;)V
    .registers 5

    .line 265
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_14

    .line 266
    const-string v0, "Enter a valid HTTPS website."

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    .line 267
    :cond_14
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lcom/kannova/app/AirControl;->type(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-direct {p0, p1}, Lcom/kannova/app/AirPanel;->hideKeyboard(Landroid/widget/EditText;)V

    invoke-virtual {p0}, Lcom/kannova/app/AirPanel;->remote()V

    return-void

    .line 268
    :cond_24
    const-string v0, "Couldn\'t send URL. Check your connection."

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$keyboard$13$com-kannova-app-AirPanel()V
    .registers 3

    .line 271
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    const/16 v1, 0x43

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->key(I)V

    return-void
.end method

.method synthetic lambda$keyboard$14$com-kannova-app-AirPanel()V
    .registers 3

    .line 272
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    const/16 v1, 0x42

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->key(I)V

    return-void
.end method

.method synthetic lambda$page$2$com-kannova-app-AirPanel(Landroid/content/DialogInterface;)V
    .registers 3

    .line 130
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->dialog:Landroid/app/Dialog;

    if-ne v0, p1, :cond_9

    iget-object p1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {p1}, Lcom/kannova/app/AirControl;->close()V

    :cond_9
    return-void
.end method

.method synthetic lambda$paste$9$com-kannova-app-AirPanel(Landroid/widget/EditText;)V
    .registers 4

    .line 245
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 246
    invoke-static {v0}, Lcom/kannova/app/AirLink;->valid(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_18

    const-string v0, "Paste a valid Kannova pairing link."

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    .line 247
    :cond_18
    invoke-direct {p0, p1}, Lcom/kannova/app/AirPanel;->hideKeyboard(Landroid/widget/EditText;)V

    iget-object p1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {p1, v0}, Lcom/kannova/app/AirControl;->connect(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$remote$16$com-kannova-app-AirPanel()V
    .registers 3

    .line 318
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->key(I)V

    return-void
.end method

.method synthetic lambda$remote$17$com-kannova-app-AirPanel()V
    .registers 3

    .line 319
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    const-string v1, "home"

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->op(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$remote$18$com-kannova-app-AirPanel()V
    .registers 3

    .line 320
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    const-string v1, "menu"

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->op(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$remote$19$com-kannova-app-AirPanel()V
    .registers 3

    .line 321
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->volume(I)V

    return-void
.end method

.method synthetic lambda$remote$20$com-kannova-app-AirPanel()V
    .registers 3

    .line 322
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    const/16 v1, 0x55

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->key(I)V

    return-void
.end method

.method synthetic lambda$remote$21$com-kannova-app-AirPanel()V
    .registers 3

    .line 323
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->volume(I)V

    return-void
.end method

.method synthetic lambda$remote$22$com-kannova-app-AirPanel()V
    .registers 3

    .line 329
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    const/16 v1, 0x13

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->key(I)V

    return-void
.end method

.method synthetic lambda$remote$23$com-kannova-app-AirPanel()V
    .registers 3

    .line 331
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->key(I)V

    return-void
.end method

.method synthetic lambda$remote$24$com-kannova-app-AirPanel()V
    .registers 3

    .line 332
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    const/16 v1, 0x17

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->key(I)V

    return-void
.end method

.method synthetic lambda$remote$25$com-kannova-app-AirPanel()V
    .registers 3

    .line 333
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    const/16 v1, 0x16

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->key(I)V

    return-void
.end method

.method synthetic lambda$remote$26$com-kannova-app-AirPanel()V
    .registers 3

    .line 335
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    const/16 v1, 0x14

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->key(I)V

    return-void
.end method

.method synthetic lambda$scrollButton$27$com-kannova-app-AirPanel(I)V
    .registers 3

    .line 349
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {v0, p1}, Lcom/kannova/app/AirControl;->tapScroll(I)V

    return-void
.end method

.method synthetic lambda$scrollButton$28$com-kannova-app-AirPanel(ILandroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 8

    .line 351
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4f

    const/4 p1, 0x0

    if-eq v0, v1, :cond_46

    const/4 v2, 0x2

    if-eq v0, v2, :cond_11

    const/4 p3, 0x3

    if-eq v0, p3, :cond_46

    goto :goto_57

    .line 355
    :cond_11
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_3d

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v0, v0, v3

    if-gez v0, :cond_3d

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_3d

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getY()F

    move-result p3

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpg-float p3, p3, v0

    if-gez p3, :cond_3d

    goto :goto_57

    .line 356
    :cond_3d
    invoke-virtual {p2, p1}, Landroid/view/View;->setPressed(Z)V

    iget-object p1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {p1}, Lcom/kannova/app/AirControl;->stopRepeat()V

    goto :goto_57

    .line 359
    :cond_46
    invoke-virtual {p2, p1}, Landroid/view/View;->setPressed(Z)V

    iget-object p1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {p1}, Lcom/kannova/app/AirControl;->stopRepeat()V

    goto :goto_57

    .line 353
    :cond_4f
    invoke-virtual {p2, v1}, Landroid/view/View;->setPressed(Z)V

    iget-object p2, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {p2, p1}, Lcom/kannova/app/AirControl;->holdScroll(I)V

    :goto_57
    return v1
.end method

.method synthetic lambda$scrolling$34$com-kannova-app-AirPanel(I)V
    .registers 4

    .line 410
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iput p1, v0, Lcom/kannova/app/AirControl;->step:I

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "airStep"

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    invoke-direct {p0}, Lcom/kannova/app/AirPanel;->scrolling()V

    return-void
.end method

.method synthetic lambda$scrolling$35$com-kannova-app-AirPanel([ILandroid/widget/LinearLayout;I)V
    .registers 8

    .line 413
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iput p3, v0, Lcom/kannova/app/AirControl;->step:I

    const/4 v0, 0x0

    move v1, v0

    .line 414
    :goto_6
    array-length v2, p1

    if-ge v1, v2, :cond_2e

    .line 415
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 416
    aget v3, p1, v1

    if-ne v3, p3, :cond_15

    const/4 v3, 0x1

    goto :goto_16

    :cond_15
    move v3, v0

    :goto_16
    invoke-direct {p0, v3}, Lcom/kannova/app/AirPanel;->tile(Z)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    aget v3, p1, v1

    if-ne v3, p3, :cond_25

    const v3, -0xeaeee0

    goto :goto_28

    :cond_25
    const v3, -0x90e01

    :goto_28
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_2e
    return-void
.end method

.method synthetic lambda$settings$29$com-kannova-app-AirPanel(I)V
    .registers 3

    .line 390
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iput p1, v0, Lcom/kannova/app/AirControl;->sensitivity:I

    return-void
.end method

.method synthetic lambda$settings$30$com-kannova-app-AirPanel(I)V
    .registers 3

    .line 391
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iput p1, v0, Lcom/kannova/app/AirControl;->lockDelay:I

    return-void
.end method

.method synthetic lambda$settings$31$com-kannova-app-AirPanel(Landroid/widget/CompoundButton;Z)V
    .registers 4

    .line 394
    iget-object p1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iput-boolean p2, p1, Lcom/kannova/app/AirControl;->stabilize:Z

    iget-object p1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "airStable"

    invoke-virtual {p1, v0, p2}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    iget-object p1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {p1}, Lcom/kannova/app/AirControl;->configure()V

    return-void
.end method

.method synthetic lambda$settings$32$com-kannova-app-AirPanel()V
    .registers 3

    .line 397
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-object v0, v0, Lcom/kannova/app/AirControl;->motion:Lcom/kannova/app/AirMotion;

    invoke-virtual {v0}, Lcom/kannova/app/AirMotion;->resetCalibration()V

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Calibration reset."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$settings$33$com-kannova-app-AirPanel(I)V
    .registers 3

    .line 399
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iput p1, v0, Lcom/kannova/app/AirControl;->hideDelay:I

    return-void
.end method

.method motionChanged()V
    .registers 4

    .line 339
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->motion:Landroid/widget/TextView;

    if-eqz v0, :cond_61

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-object v0, v0, Lcom/kannova/app/AirControl;->motion:Lcom/kannova/app/AirMotion;

    if-nez v0, :cond_b

    goto :goto_61

    .line 340
    :cond_b
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-object v0, v0, Lcom/kannova/app/AirControl;->motion:Lcom/kannova/app/AirMotion;

    invoke-virtual {v0}, Lcom/kannova/app/AirMotion;->available()Z

    move-result v0

    .line 341
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->motion:Landroid/widget/TextView;

    if-nez v0, :cond_1a

    const-string v2, "Touch only"

    goto :goto_25

    :cond_1a
    iget-object v2, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-boolean v2, v2, Lcom/kannova/app/AirControl;->moving:Z

    if-eqz v2, :cond_23

    const-string v2, "Motion on"

    goto :goto_25

    :cond_23
    const-string v2, "Motion off"

    :goto_25
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 342
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->motion:Landroid/widget/TextView;

    if-nez v0, :cond_2f

    const-string v2, "Motion unavailable"

    goto :goto_3a

    .line 343
    :cond_2f
    iget-object v2, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-boolean v2, v2, Lcom/kannova/app/AirControl;->moving:Z

    if-eqz v2, :cond_38

    const-string v2, "Lock motion"

    goto :goto_3a

    :cond_38
    const-string v2, "Enable motion"

    .line 342
    :goto_3a
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 344
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->motion:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 345
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->motion:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-boolean v1, v1, Lcom/kannova/app/AirControl;->moving:Z

    invoke-direct {p0, v1}, Lcom/kannova/app/AirPanel;->tile(Z)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 346
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->motion:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-boolean v1, v1, Lcom/kannova/app/AirControl;->moving:Z

    if-eqz v1, :cond_5b

    const v1, -0xeaeee0

    goto :goto_5e

    :cond_5b
    const v1, -0x90e01

    :goto_5e
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_61
    :goto_61
    return-void
.end method

.method qr(Landroid/graphics/Bitmap;)V
    .registers 12

    .line 186
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda17;

    invoke-direct {v1, v0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda17;-><init>(Lcom/kannova/app/AirControl;)V

    const-string v0, "Receiver"

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/kannova/app/AirPanel;->page(Ljava/lang/String;Ljava/lang/Runnable;Z)V

    .line 188
    iget v0, p0, Lcom/kannova/app/AirPanel;->width:I

    add-int/lit8 v0, v0, -0x3c

    iget v1, p0, Lcom/kannova/app/AirPanel;->height:I

    add-int/lit16 v1, v1, -0xd2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v1, 0x12c

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v1, 0x98

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 189
    new-instance v5, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v5, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 190
    invoke-virtual {v5, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 191
    const-string p1, "One-time pairing code"

    invoke-virtual {v5, p1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 192
    iget-object v4, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v6

    invoke-direct {p0, v0}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x4

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 193
    const-string p1, "This screen will receive control. On the other device, choose Use as remote and scan within 2 minutes."

    invoke-direct {p0, p1}, Lcom/kannova/app/AirPanel;->note(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;
    iget-object v0, v0, Lcom/kannova/app/AirControl;->ticket419:Ljava/lang/String;
    invoke-static {p0, v0}, Lcom/kannova/app/Pairing419;->offerLink(Lcom/kannova/app/AirPanel;Ljava/lang/String;)V
    invoke-static {p0}, Lcom/kannova/app/Menu415;->receiver(Lcom/kannova/app/AirPanel;)V
    invoke-static {p0}, Lcom/kannova/app/AirTrustUi;->tv(Lcom/kannova/app/AirPanel;)V
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;
    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->tv:Z
    if-eqz v0, :switch419
    return-void
    :switch419
    iget-object p1, v3, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda17;

    invoke-direct {v0, p1}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda17;-><init>(Lcom/kannova/app/AirControl;)V

    const-string p1, "Change role"

    invoke-direct {p0, p1, v2, v0}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    return-void
.end method

.method relayout()V
    .registers 2

    .line 98
    invoke-virtual {p0}, Lcom/kannova/app/AirPanel;->visible()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 99
    :cond_7
    iget-boolean v0, p0, Lcom/kannova/app/AirPanel;->isRemote:Z

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcom/kannova/app/AirPanel;->remote()V

    return-void

    .line 100
    :cond_f
    invoke-direct {p0}, Lcom/kannova/app/AirPanel;->size()V

    invoke-direct {p0}, Lcom/kannova/app/AirPanel;->resize()V

    return-void
.end method

.method remote()V
    .registers 14

    .line 278
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-boolean v1, v1, Lcom/kannova/app/AirControl;->connected:Z

    if-eqz v1, :cond_289

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-object v1, v1, Lcom/kannova/app/AirControl;->motion:Lcom/kannova/app/AirMotion;

    if-nez v1, :cond_e

    goto/16 :goto_289

    .line 279
    :cond_e
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {v1}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v1

    if-eqz v1, :cond_19

    const-string v1, "Bluetooth mouse"

    goto :goto_1b

    :cond_19
    const-string v1, "Remote"

    :goto_1b
    const/4 v2, 0x0

    const/4 v7, 0x1

    invoke-direct {p0, v1, v2, v7}, Lcom/kannova/app/AirPanel;->page(Ljava/lang/String;Ljava/lang/Runnable;Z)V

    .line 280
    iget v1, p0, Lcom/kannova/app/AirPanel;->width:I

    iget v2, p0, Lcom/kannova/app/AirPanel;->height:I

    invoke-static {v1, v2}, Lcom/kannova/app/AirPanelPolicy;->landscape(II)Z

    move-result v1

    const/4 v8, 0x0

    if-eqz v1, :cond_35

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {v1}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v1

    if-nez v1, :cond_35

    move v9, v7

    goto :goto_36

    :cond_35
    move v9, v8

    .line 281
    :goto_36
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    xor-int/lit8 v2, v9, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 282
    invoke-direct {p0, v7}, Lcom/kannova/app/AirPanel;->group(Z)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 283
    iget-object v2, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {p0, v2, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 284
    invoke-direct {p0, v8}, Lcom/kannova/app/AirPanel;->group(Z)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 285
    iget v3, p0, Lcom/kannova/app/AirPanel;->bh:I

    invoke-direct {p0, v3}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, -0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 286
    iget-object v3, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda24;

    invoke-direct {v4, v3}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda24;-><init>(Lcom/kannova/app/AirControl;)V

    const-string v3, ""

    invoke-direct {p0, v3, v8, v4}, Lcom/kannova/app/AirPanel;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/kannova/app/AirPanel;->motion:Landroid/widget/TextView;

    const v4, 0x3fa66666    # 1.3f

    .line 287
    invoke-direct {p0, v2, v3, v4}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 288
    invoke-virtual {p0}, Lcom/kannova/app/AirPanel;->motionChanged()V

    .line 289
    iget-object v3, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {v3}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v3

    if-eqz v3, :cond_92
    invoke-static {p0,v2}, Lcom/kannova/app/Remote415;->aim(Lcom/kannova/app/AirPanel;Landroid/widget/LinearLayout;)V
    goto :goto_b3

    .line 292
    :cond_92
    iget-object v3, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda33;

    invoke-direct {v4, v3}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda33;-><init>(Lcom/kannova/app/AirControl;)V

    const-string v3, "Recenter"

    invoke-direct {p0, v3, v8, v4}, Lcom/kannova/app/AirPanel;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    invoke-direct {p0, v2, v3, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 293
    invoke-static {p0,v2}, Lcom/kannova/app/Remote415;->mic(Lcom/kannova/app/AirPanel;Landroid/widget/LinearLayout;)V
    new-instance v3, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda34;

    invoke-direct {v3, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda34;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v4, "Type"

    invoke-direct {p0, v4, v8, v3}, Lcom/kannova/app/AirPanel;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    invoke-direct {p0, v2, v3, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 295
    :goto_b3
    invoke-direct {p0, v8}, Lcom/kannova/app/AirPanel;->group(Z)Landroid/widget/LinearLayout;

    move-result-object v2

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x0

    move-object v0, p0

    .line 296
    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    move-object v1, v2

    .line 297
    new-instance v2, Lcom/kannova/app/AirPad;

    iget-object v3, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    iget-object v4, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-direct {v2, v3, v4}, Lcom/kannova/app/AirPad;-><init>(Landroid/content/Context;Lcom/kannova/app/AirPad$Listener;)V

    iput-object v2, p0, Lcom/kannova/app/AirPanel;->pad:Lcom/kannova/app/AirPad;

    .line 298
    invoke-direct {p0, v1, v2, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 299
    invoke-direct {p0, v7}, Lcom/kannova/app/AirPanel;->group(Z)Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x36

    .line 300
    iget v4, p0, Lcom/kannova/app/AirPanel;->bh:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-direct {p0, v3}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v3

    const/4 v5, 0x0

    const/4 v4, -0x1

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    const/4 v1, -0x1

    .line 301
    const/4 v3, 0x1
    invoke-static {p0,v2,v3}, Lcom/kannova/app/Remote415;->boundary(Lcom/kannova/app/AirPanel;Landroid/widget/LinearLayout;Z)V
    invoke-direct {p0, v1}, Lcom/kannova/app/AirPanel;->scrollButton(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v2, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 302
    invoke-direct {p0, v7}, Lcom/kannova/app/AirPanel;->scrollButton(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v2, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 303
    const/4 v3, 0x0
    invoke-static {p0,v2,v3}, Lcom/kannova/app/Remote415;->boundary(Lcom/kannova/app/AirPanel;Landroid/widget/LinearLayout;Z)V

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {v1}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v1

    if-eqz v1, :cond_135

    .line 304
    invoke-direct {p0, v8}, Lcom/kannova/app/AirPanel;->group(Z)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 305
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    iget v3, p0, Lcom/kannova/app/AirPanel;->bh:I

    invoke-direct {p0, v3}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, -0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 306
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda35;

    invoke-direct {v3, v1}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda35;-><init>(Lcom/kannova/app/AirControl;)V

    const-string v1, "Left click"

    invoke-direct {p0, v1, v7, v3}, Lcom/kannova/app/AirPanel;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {p0, v2, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 307
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda36;

    invoke-direct {v3, v1}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda36;-><init>(Lcom/kannova/app/AirControl;)V

    const-string v1, "Right click"

    invoke-direct {p0, v1, v8, v3}, Lcom/kannova/app/AirPanel;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {p0, v2, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    return-void

    .line 310
    :cond_135
    invoke-direct {p0, v8}, Lcom/kannova/app/AirPanel;->group(Z)Landroid/widget/LinearLayout;

    move-result-object v1

    if-eqz v9, :cond_15b

    .line 311
    iget v2, p0, Lcom/kannova/app/AirPanel;->width:I

    const/16 v3, 0x220

    if-ge v2, v3, :cond_15b

    move-object v3, v1

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    add-int/lit16 v2, v2, -0xc4

    const/16 v4, 0xfa

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, -0x1

    move-object v0, v3

    move v3, v2

    move-object v2, v0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    goto :goto_175

    :cond_15b
    if-eqz v9, :cond_163

    .line 312
    iget-object v2, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    invoke-direct {p0, v2, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    goto :goto_176

    :cond_163
    move-object v2, v1

    .line 313
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->stack:Landroid/widget/LinearLayout;

    iget v3, p0, Lcom/kannova/app/AirPanel;->bh:I

    mul-int/lit8 v3, v3, 0x3

    invoke-direct {p0, v3}, Lcom/kannova/app/AirPanel;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, -0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    :goto_175
    move-object v1, v2

    .line 314
    :goto_176
    invoke-direct {p0, v7}, Lcom/kannova/app/AirPanel;->group(Z)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-direct {p0, v7}, Lcom/kannova/app/AirPanel;->group(Z)Landroid/widget/LinearLayout;

    move-result-object v9

    invoke-direct {p0, v7}, Lcom/kannova/app/AirPanel;->group(Z)Landroid/widget/LinearLayout;

    move-result-object v11

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, -0x1

    move-object v0, p0

    .line 315
    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    move-object v12, v2

    const/high16 v5, 0x40400000    # 3.0f

    move-object v2, v9

    .line 316
    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    const/high16 v5, 0x3f800000    # 1.0f

    move-object v2, v11

    .line 317
    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 318
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda37;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda37;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v3, "back"

    const-string v4, "Go back"

    invoke-direct {p0, v3, v4, v1}, Lcom/kannova/app/AirPanel;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v12, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 319
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda38;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v3, "home"

    const-string v4, "Startup site"

    invoke-direct {p0, v3, v4, v1}, Lcom/kannova/app/AirPanel;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v12, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    invoke-static {p0, v12}, Lcom/kannova/app/Remote415;->reload(Lcom/kannova/app/AirPanel;Landroid/widget/LinearLayout;)V

    .line 320
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda39;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda39;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v3, "menu"

    const-string v4, "Main Control"

    invoke-direct {p0, v3, v4, v1}, Lcom/kannova/app/AirPanel;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v12, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 321
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda40;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda40;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v3, "volume+"

    const-string v4, "Volume up"

    invoke-direct {p0, v3, v4, v1}, Lcom/kannova/app/AirPanel;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v2, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 322
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda25;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v3, "media"

    const-string v4, "Play or pause"

    invoke-direct {p0, v3, v4, v1}, Lcom/kannova/app/AirPanel;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v2, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 323
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda26;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v3, "volume-"

    const-string v4, "Volume down"

    invoke-direct {p0, v3, v4, v1}, Lcom/kannova/app/AirPanel;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v2, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    # Fullscreen joins the same weighted media row — no extra scrolling.
    new-instance v1, Lcom/kannova/app/AirFullscreenAction;
    iget-object v3, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;
    invoke-direct {v1, v3}, Lcom/kannova/app/AirFullscreenAction;-><init>(Lcom/kannova/app/AirControl;)V
    const-string v3, "fullscreen"
    const-string v4, "Toggle video fullscreen"
    invoke-direct {p0, v3, v4, v1}, Lcom/kannova/app/AirPanel;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;
    move-result-object v1
    invoke-direct {p0, v2, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 324
    invoke-direct {p0, v8}, Lcom/kannova/app/AirPanel;->group(Z)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-direct {p0, v8}, Lcom/kannova/app/AirPanel;->group(Z)Landroid/widget/LinearLayout;

    move-result-object v11

    invoke-direct {p0, v8}, Lcom/kannova/app/AirPanel;->group(Z)Landroid/widget/LinearLayout;

    move-result-object v8

    const/4 v3, -0x1

    const/4 v4, 0x0

    move-object v1, v9

    .line 325
    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    move-object v9, v2

    move-object v2, v11

    .line 326
    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    move-object v2, v8

    .line 327
    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/AirPanel;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 328
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda27;-><init>(Lcom/kannova/app/AirPanel;)V

    invoke-static {p0, v9}, Lcom/kannova/app/Remote415;->spacer(Lcom/kannova/app/AirPanel;Landroid/widget/LinearLayout;)V

    const-string v3, "up"

    const-string v4, "Up"

    invoke-direct {p0, v3, v4, v1}, Lcom/kannova/app/AirPanel;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v9, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 330
    new-instance v1, Lcom/kannova/app/AirCommandAction;
    iget-object v3, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;
    const-string v4, "rewind"
    invoke-direct {v1, v3, v4}, Lcom/kannova/app/AirCommandAction;-><init>(Lcom/kannova/app/AirControl;Ljava/lang/String;)V
    const-string v3, "−10s"
    invoke-direct {p0, v3, v7, v1}, Lcom/kannova/app/AirPanel;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    move-result-object v1
    invoke-direct {p0, v9, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 331
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda28;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda28;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v3, "left"

    const-string v4, "Left"

    invoke-direct {p0, v3, v4, v1}, Lcom/kannova/app/AirPanel;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v11, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 332
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda29;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v3, "OK"

    invoke-direct {p0, v3, v7, v1}, Lcom/kannova/app/AirPanel;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {p0, v11, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 333
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda30;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda30;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v3, "right"

    const-string v4, "Right"

    invoke-direct {p0, v3, v4, v1}, Lcom/kannova/app/AirPanel;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v11, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 334
    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda31;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda31;-><init>(Lcom/kannova/app/AirPanel;)V

    invoke-static {p0, v2}, Lcom/kannova/app/Remote415;->spacer(Lcom/kannova/app/AirPanel;Landroid/widget/LinearLayout;)V

    const-string v3, "down"

    const-string v4, "Down"

    invoke-direct {p0, v3, v4, v1}, Lcom/kannova/app/AirPanel;->icon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v2, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 336
    new-instance v1, Lcom/kannova/app/AirCommandAction;
    iget-object v3, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;
    const-string v4, "forward"
    invoke-direct {v1, v3, v4}, Lcom/kannova/app/AirCommandAction;-><init>(Lcom/kannova/app/AirControl;Ljava/lang/String;)V
    const-string v3, "+10s"
    invoke-direct {p0, v3, v7, v1}, Lcom/kannova/app/AirPanel;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    move-result-object v1
    invoke-direct {p0, v2, v1, v10}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V

    :cond_289
    :goto_289
    return-void
.end method

.method status()V
    .registers 4

    .line 218
    const-string v0, "Receiver"

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/kannova/app/AirPanel;->page(Ljava/lang/String;Ljava/lang/Runnable;Z)V

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Controlled by "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-object v1, v1, Lcom/kannova/app/AirControl;->phone:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\nClose this panel to keep controlling Kannova."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/kannova/app/AirPanel;->note(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/kannova/app/Menu415;->receiver(Lcom/kannova/app/AirPanel;)V
    invoke-static {p0}, Lcom/kannova/app/AirTrustUi;->tv(Lcom/kannova/app/AirPanel;)V
    .line 220
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/AirControl;)V

    const-string v0, "Disconnect"

    invoke-direct {p0, v0, v2, v1}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    return-void
.end method

.method visible()Z
    .registers 2

    .line 36
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method waiting(Ljava/lang/String;)V
    .registers 5

    .line 181
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda17;

    invoke-direct {v1, v0}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda17;-><init>(Lcom/kannova/app/AirControl;)V

    const-string v0, "Air Remote"

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/kannova/app/AirPanel;->page(Ljava/lang/String;Ljava/lang/Runnable;Z)V

    .line 182
    invoke-direct {p0, p1}, Lcom/kannova/app/AirPanel;->note(Ljava/lang/String;)V

    .line 183
    iget-object p1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda17;

    invoke-direct {v0, p1}, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda17;-><init>(Lcom/kannova/app/AirControl;)V

    const-string p1, "Cancel"

    invoke-direct {p0, p1, v2, v0}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    return-void
.end method

.method trustAction(Ljava/lang/String;ZLjava/lang/Runnable;)V
    .locals 0
    invoke-direct {p0, p1, p2, p3}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    return-void
.end method

.method trustNote(Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0, p1}, Lcom/kannova/app/AirPanel;->note(Ljava/lang/String;)V
    return-void
.end method

.method button415(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    .registers 4
    invoke-direct {p0,p1,p2,p3}, Lcom/kannova/app/AirPanel;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    move-result-object p1
    return-object p1
.end method

.method cell415(Landroid/widget/LinearLayout;Landroid/view/View;F)V
    .registers 4
    invoke-direct {p0,p1,p2,p3}, Lcom/kannova/app/AirPanel;->cell(Landroid/widget/LinearLayout;Landroid/view/View;F)V
    return-void
.end method

.method action419(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    .locals 1
    invoke-direct {p0, p1, p2, p3}, Lcom/kannova/app/AirPanel;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    move-result-object v0
    return-object v0
.end method
