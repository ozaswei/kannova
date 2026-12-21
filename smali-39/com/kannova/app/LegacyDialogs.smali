.class final Lcom/kannova/app/LegacyDialogs;
.super Ljava/lang/Object;
.source "LegacyDialogs.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/LegacyDialogs$Local;
    }
.end annotation


# static fields
.field private static final dialogs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Dialog;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final locals:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/kannova/app/LegacyDialogs$Local;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kannova/app/LegacyDialogs;->dialogs:Ljava/util/ArrayList;

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/kannova/app/LegacyDialogs;->locals:Ljava/util/ArrayList;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static activity(Landroid/content/Context;)Lcom/kannova/app/MainActivity;
    .registers 4

    .line 76
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x0

    if-eqz p0, :cond_23

    const/16 v2, 0xc

    if-lt v0, v2, :cond_9

    goto :goto_23

    .line 77
    :cond_9
    instance-of v2, p0, Lcom/kannova/app/MainActivity;

    if-eqz v2, :cond_10

    check-cast p0, Lcom/kannova/app/MainActivity;

    return-object p0

    .line 78
    :cond_10
    instance-of v2, p0, Landroid/content/ContextWrapper;

    if-nez v2, :cond_15

    return-object v1

    .line 79
    :cond_15
    move-object v2, p0

    check-cast v2, Landroid/content/ContextWrapper;

    invoke-virtual {v2}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    .line 80
    if-ne v2, p0, :cond_1f

    return-object v1

    .line 76
    :cond_1f
    add-int/lit8 v0, v0, 0x1

    move-object p0, v2

    goto :goto_1

    .line 82
    :cond_23
    :goto_23
    return-object v1
.end method

.method static allowRemoteOp(Ljava/lang/String;)Z
    .registers 3

    .line 168
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 169
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_60

    :goto_b
    goto :goto_5f

    :sswitch_c
    const-string v1, "click"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5d

    goto :goto_b

    :sswitch_15
    const-string v1, "move"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5d

    goto :goto_b

    :sswitch_1e
    const-string v1, "hide"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5d

    goto :goto_b

    :sswitch_27
    const-string v1, "down"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5d

    goto :goto_b

    :sswitch_30
    const-string v1, "key"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5d

    goto :goto_b

    :sswitch_39
    const-string v1, "up"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5d

    goto :goto_b

    :sswitch_42
    const-string v1, "scroll"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5d

    goto :goto_b

    :sswitch_4b
    const-string v1, "center"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5d

    goto :goto_b

    :sswitch_54
    const-string v1, "rightclick"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5d

    goto :goto_b

    .line 173
    :cond_5d
    const/4 p0, 0x1

    return p0

    .line 174
    :goto_5f
    return v0

    :sswitch_data_60
    .sparse-switch
        -0x52810b14 -> :sswitch_54
        -0x514d33ab -> :sswitch_4b
        -0x361a1933 -> :sswitch_42
        0xe9b -> :sswitch_39
        0x19e5f -> :sswitch_30
        0x2f24a2 -> :sswitch_27
        0x30dd42 -> :sswitch_1e
        0x333bd1 -> :sswitch_15
        0x5a5c588 -> :sswitch_c
    .end sparse-switch
.end method

.method static blocksRemote(Lcom/kannova/app/MainActivity;)Z
    .registers 6

    .line 66
    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    .line 67
    :cond_4
    nop

    .line 68
    sget-object v1, Lcom/kannova/app/LegacyDialogs;->locals:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v0

    const/4 v2, 0x0

    :goto_d
    if-gez v1, :cond_10

    .line 73
    return v2

    .line 69
    :cond_10
    sget-object v3, Lcom/kannova/app/LegacyDialogs;->locals:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/kannova/app/LegacyDialogs$Local;

    iget-object v4, v3, Lcom/kannova/app/LegacyDialogs$Local;->dialog:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/Dialog;

    .line 70
    invoke-static {v3}, Lcom/kannova/app/LegacyDialogs;->live(Lcom/kannova/app/LegacyDialogs$Local;)Z

    move-result v3

    if-eqz v3, :cond_35

    if-nez v4, :cond_29

    goto :goto_35

    .line 71
    :cond_29
    invoke-virtual {v4}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, p0}, Lcom/kannova/app/LegacyDialogs;->ownedBy(Landroid/content/Context;Lcom/kannova/app/MainActivity;)Z

    move-result v3

    if-eqz v3, :cond_3a

    move v2, v0

    goto :goto_3a

    .line 70
    :cond_35
    :goto_35
    sget-object v3, Lcom/kannova/app/LegacyDialogs;->locals:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 68
    :cond_3a
    :goto_3a
    add-int/lit8 v1, v1, -0x1

    goto :goto_d
.end method

.method private static decorateDownload(Landroid/app/AlertDialog;)V
    .registers 6

    .line 110
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 111
    if-nez v0, :cond_7

    return-void

    .line 112
    :cond_7
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 113
    const/16 v2, 0x19

    const/16 v3, 0x2f

    const/16 v4, 0x20

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 114
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41400000    # 12.0f

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 115
    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 116
    const/4 v0, -0x1

    :goto_31
    const/4 v1, -0x3

    if-ge v0, v1, :cond_35

    .line 120
    return-void

    .line 117
    :cond_35
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    .line 118
    if-eqz v1, :cond_48

    const/16 v2, 0xce

    const/16 v3, 0xff

    const/16 v4, 0xdf

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 116
    :cond_48
    add-int/lit8 v0, v0, -0x1

    goto :goto_31
.end method

.method static downloadBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    .registers 3

    .line 107
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x1030226

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method static downloadContext(Landroid/content/Context;)Landroid/content/Context;
    .registers 3

    .line 104
    new-instance v0, Landroid/view/ContextThemeWrapper;

    const v1, 0x1030226

    invoke-direct {v0, p0, v1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method static focused(Lcom/kannova/app/MainActivity;)Landroid/app/Dialog;
    .registers 6

    .line 142
    const/4 v0, 0x0

    if-eqz p0, :cond_6a

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_6a

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_6a

    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->blocksRemote(Lcom/kannova/app/MainActivity;)Z

    move-result v1

    if-eqz v1, :cond_16

    goto :goto_6a

    .line 143
    :cond_16
    sget-object v1, Lcom/kannova/app/LegacyDialogs;->dialogs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_1e
    if-gez v1, :cond_21

    .line 151
    return-object v0

    .line 144
    :cond_21
    sget-object v2, Lcom/kannova/app/LegacyDialogs;->dialogs:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Dialog;

    .line 145
    if-eqz v2, :cond_62

    invoke-virtual {v2}, Landroid/app/Dialog;->isShowing()Z

    move-result v3

    if-nez v3, :cond_38

    goto :goto_62

    .line 146
    :cond_38
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    .line 147
    if-eqz v3, :cond_67

    invoke-virtual {v2}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, p0}, Lcom/kannova/app/LegacyDialogs;->ownedBy(Landroid/content/Context;Lcom/kannova/app/MainActivity;)Z

    move-result v4

    if-nez v4, :cond_49

    goto :goto_67

    .line 148
    :cond_49
    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    .line 149
    if-eqz v3, :cond_67

    invoke-virtual {v3}, Landroid/view/View;->hasWindowFocus()Z

    move-result v4

    if-eqz v4, :cond_67

    invoke-virtual {v3}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v4

    if-eqz v4, :cond_67

    invoke-virtual {v3}, Landroid/view/View;->isShown()Z

    move-result v3

    if-eqz v3, :cond_67

    return-object v2

    .line 145
    :cond_62
    :goto_62
    sget-object v2, Lcom/kannova/app/LegacyDialogs;->dialogs:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 143
    :cond_67
    :goto_67
    add-int/lit8 v1, v1, -0x1

    goto :goto_1e

    .line 142
    :cond_6a
    :goto_6a
    return-object v0
.end method

.method static key(Lcom/kannova/app/MainActivity;I)Z
    .registers 20

    .line 158
    invoke-static/range {p0 .. p0}, Lcom/kannova/app/LegacyDialogs;->blocksRemote(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 159
    :cond_8
    invoke-static/range {p0 .. p0}, Lcom/kannova/app/LegacyDialogs;->focused(Lcom/kannova/app/MainActivity;)Landroid/app/Dialog;

    move-result-object v0

    .line 160
    if-nez v0, :cond_10

    const/4 v0, 0x0

    return v0

    .line 161
    :cond_10
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v15

    .line 162
    new-instance v14, Landroid/view/KeyEvent;

    const/4 v13, 0x0

    const/16 v17, 0x201

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, -0x24

    const/4 v12, 0x0

    move-object v2, v14

    move-wide v3, v15

    move-wide v5, v15

    move/from16 v8, p1

    move-object v1, v14

    move/from16 v14, v17

    invoke-direct/range {v2 .. v14}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 164
    invoke-static/range {p0 .. p0}, Lcom/kannova/app/LegacyDialogs;->focused(Lcom/kannova/app/MainActivity;)Landroid/app/Dialog;

    move-result-object v1

    if-ne v1, v0, :cond_4c

    new-instance v1, Landroid/view/KeyEvent;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    const/4 v13, 0x0

    const/16 v14, 0x201

    const/4 v7, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, -0x24

    const/4 v12, 0x0

    move-object v2, v1

    move-wide v3, v15

    move/from16 v8, p1

    invoke-direct/range {v2 .. v14}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 165
    :cond_4c
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic lambda$0(Landroid/app/Dialog;Lcom/kannova/app/LegacyDialogs$Local;)Z
    .registers 2

    .line 62
    iget-object p1, p1, Lcom/kannova/app/LegacyDialogs$Local;->dialog:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private static live(Lcom/kannova/app/LegacyDialogs$Local;)Z
    .registers 8

    .line 36
    iget-object v0, p0, Lcom/kannova/app/LegacyDialogs$Local;->dialog:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Dialog;

    .line 37
    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 38
    :cond_c
    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_16

    iput-boolean v2, p0, Lcom/kannova/app/LegacyDialogs$Local;->showing:Z

    return v2

    .line 39
    :cond_16
    iget-boolean v0, p0, Lcom/kannova/app/LegacyDialogs$Local;->showing:Z

    if-nez v0, :cond_25

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/kannova/app/LegacyDialogs$Local;->until:J

    cmp-long p0, v3, v5

    if-gtz p0, :cond_25

    return v2

    :cond_25
    return v1
.end method

.method private static ownedBy(Landroid/content/Context;Lcom/kannova/app/MainActivity;)Z
    .registers 5

    .line 132
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    if-eqz p0, :cond_21

    const/16 v2, 0xc

    if-lt v1, v2, :cond_9

    goto :goto_21

    .line 133
    :cond_9
    if-ne p0, p1, :cond_d

    const/4 p0, 0x1

    return p0

    .line 134
    :cond_d
    instance-of v2, p0, Landroid/content/ContextWrapper;

    if-nez v2, :cond_12

    return v0

    .line 135
    :cond_12
    move-object v2, p0

    check-cast v2, Landroid/content/ContextWrapper;

    invoke-virtual {v2}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    .line 136
    if-ne v2, p0, :cond_1c

    return v0

    .line 137
    :cond_1c
    nop

    .line 132
    add-int/lit8 v1, v1, 0x1

    move-object p0, v2

    goto :goto_2

    .line 139
    :cond_21
    :goto_21
    return v0
.end method

.method private static register(Landroid/app/Dialog;)V
    .registers 3

    .line 85
    sget-object v0, Lcom/kannova/app/LegacyDialogs;->dialogs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_8
    if-gez v0, :cond_25

    .line 89
    sget-object v0, Lcom/kannova/app/LegacyDialogs;->dialogs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x20

    if-lt v0, v1, :cond_1a

    sget-object v0, Lcom/kannova/app/LegacyDialogs;->dialogs:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 90
    :cond_1a
    sget-object v0, Lcom/kannova/app/LegacyDialogs;->dialogs:Ljava/util/ArrayList;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 91
    return-void

    .line 86
    :cond_25
    sget-object v1, Lcom/kannova/app/LegacyDialogs;->dialogs:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Dialog;

    .line 87
    if-eqz v1, :cond_3d

    if-eq v1, p0, :cond_3d

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-nez v1, :cond_42

    :cond_3d
    sget-object v1, Lcom/kannova/app/LegacyDialogs;->dialogs:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 85
    :cond_42
    add-int/lit8 v0, v0, -0x1

    goto :goto_8
.end method

.method static registerLocal(Landroid/app/Dialog;)V
    .registers 4

    .line 42
    if-nez p0, :cond_3

    return-void

    .line 43
    :cond_3
    sget-object v0, Lcom/kannova/app/LegacyDialogs;->locals:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_b
    if-gez v0, :cond_40

    .line 48
    sget-object v0, Lcom/kannova/app/LegacyDialogs;->locals:Ljava/util/ArrayList;

    new-instance v1, Lcom/kannova/app/LegacyDialogs$Local;

    invoke-direct {v1, p0}, Lcom/kannova/app/LegacyDialogs$Local;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 49
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->activity(Landroid/content/Context;)Lcom/kannova/app/MainActivity;

    move-result-object p0

    .line 50
    if-eqz p0, :cond_3f

    .line 51
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->airInput:Lcom/kannova/app/AirInput;

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->airInput:Lcom/kannova/app/AirInput;

    invoke-virtual {v0}, Lcom/kannova/app/AirInput;->cancel()V

    .line 52
    :cond_2a
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    invoke-static {v0}, Lcom/kannova/app/AirEditor39a;->clear(Lcom/kannova/app/AirControl;)V

    .line 53
    :cond_33
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_3f

    iget-object p0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    const-string v0, "clear"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/GeckoBrowser;->navigate(Ljava/lang/String;I)Z

    .line 55
    :cond_3f
    return-void

    .line 44
    :cond_40
    sget-object v1, Lcom/kannova/app/LegacyDialogs;->locals:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kannova/app/LegacyDialogs$Local;

    .line 45
    iget-object v2, v1, Lcom/kannova/app/LegacyDialogs$Local;->dialog:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_51

    return-void

    .line 46
    :cond_51
    invoke-static {v1}, Lcom/kannova/app/LegacyDialogs;->live(Lcom/kannova/app/LegacyDialogs$Local;)Z

    move-result v1

    if-nez v1, :cond_5c

    sget-object v1, Lcom/kannova/app/LegacyDialogs;->locals:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 43
    :cond_5c
    add-int/lit8 v0, v0, -0x1

    goto :goto_b
.end method

.method static show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    .registers 1

    .line 93
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    .line 94
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->register(Landroid/app/Dialog;)V

    .line 95
    return-object p0
.end method

.method static show(Landroid/app/Dialog;)V
    .registers 1

    .line 98
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    .line 99
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->register(Landroid/app/Dialog;)V

    .line 100
    return-void
.end method

.method static showDownload(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    .registers 1

    .line 122
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    move-result-object p0

    .line 123
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->decorateDownload(Landroid/app/AlertDialog;)V

    .line 124
    return-object p0
.end method

.method static showDownload(Landroid/app/AlertDialog;)V
    .registers 1

    .line 127
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->show(Landroid/app/Dialog;)V

    .line 128
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->decorateDownload(Landroid/app/AlertDialog;)V

    .line 129
    return-void
.end method

.method static showLocal(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    .registers 1

    .line 57
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V

    return-object p0
.end method

.method static showLocal(Landroid/app/Dialog;)V
    .registers 4

    .line 60
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->registerLocal(Landroid/app/Dialog;)V

    .line 61
    :try_start_3
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_6} :catch_28

    .line 63
    sget-object v0, Lcom/kannova/app/LegacyDialogs;->locals:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_13

    .line 64
    return-void

    .line 63
    :cond_13
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kannova/app/LegacyDialogs$Local;

    iget-object v2, v1, Lcom/kannova/app/LegacyDialogs$Local;->dialog:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_c

    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    iput-boolean v2, v1, Lcom/kannova/app/LegacyDialogs$Local;->showing:Z

    goto :goto_c

    .line 62
    :catch_28
    move-exception v0

    sget-object v1, Lcom/kannova/app/LegacyDialogs;->locals:Ljava/util/ArrayList;

    new-instance v2, Lcom/kannova/app/LegacyDialogs$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/kannova/app/LegacyDialogs$$ExternalSyntheticLambda0;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    throw v0
.end method

.method static target(Lcom/kannova/app/MainActivity;)Landroid/view/View;
    .registers 1

    .line 154
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->focused(Lcom/kannova/app/MainActivity;)Landroid/app/Dialog;

    move-result-object p0

    .line 155
    if-nez p0, :cond_8

    const/4 p0, 0x0

    goto :goto_10

    :cond_8
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    :goto_10
    return-object p0
.end method
