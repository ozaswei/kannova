.class final Lcom/kannova/app/MediaLibrary399;
.super Ljava/lang/Object;
.source "MediaLibrary399.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final adapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final d:Lcom/kannova/app/Downloads;

.field private final dialog:Landroid/app/AlertDialog;

.field private final list:Landroid/widget/ListView;

.field private final live:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/kannova/app/Downloads$Item;",
            ">;"
        }
    .end annotation
.end field

.field private pending:Z

.field private final rows:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final status:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Lcom/kannova/app/Downloads;)V
    .registers 8

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/MediaLibrary399;->live:Ljava/util/ArrayList;

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/MediaLibrary399;->rows:Ljava/util/ArrayList;

    .line 22
    iput-object p1, p0, Lcom/kannova/app/MediaLibrary399;->d:Lcom/kannova/app/Downloads;

    .line 23
    iget-object v0, p1, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->downloadContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    .line 24
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 25
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/kannova/app/MediaLibrary399;->status:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/kannova/app/MediaLibrary399;->status:Landroid/widget/TextView;

    const-string v3, "Loading downloads\u2026"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 26
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    float-to-int v2, v2

    .line 27
    iget-object v3, p0, Lcom/kannova/app/MediaLibrary399;->status:Landroid/widget/TextView;

    invoke-virtual {v3, v2, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 28
    iget-object v2, p0, Lcom/kannova/app/MediaLibrary399;->status:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 29
    new-instance v2, Landroid/widget/ListView;

    invoke-direct {v2, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/kannova/app/MediaLibrary399;->list:Landroid/widget/ListView;

    .line 30
    iget-object v2, p0, Lcom/kannova/app/MediaLibrary399;->list:Landroid/widget/ListView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 31
    new-instance v2, Landroid/widget/ArrayAdapter;

    const v3, 0x1090003

    iget-object v4, p0, Lcom/kannova/app/MediaLibrary399;->rows:Ljava/util/ArrayList;

    invoke-direct {v2, v0, v3, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object v2, p0, Lcom/kannova/app/MediaLibrary399;->adapter:Landroid/widget/ArrayAdapter;

    .line 32
    iget-object v0, p0, Lcom/kannova/app/MediaLibrary399;->list:Landroid/widget/ListView;

    iget-object v2, p0, Lcom/kannova/app/MediaLibrary399;->adapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 33
    iget-object v0, p1, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->downloadBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "Download library"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 34
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 35
    const-string v1, "Close"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 36
    new-instance v1, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1}, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/Downloads;)V

    const-string v2, "Direct URL"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 33
    iput-object v0, p0, Lcom/kannova/app/MediaLibrary399;->dialog:Landroid/app/AlertDialog;

    .line 37
    iget-object v0, p0, Lcom/kannova/app/MediaLibrary399;->list:Landroid/widget/ListView;

    new-instance v1, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/MediaLibrary399;Lcom/kannova/app/Downloads;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 42
    iget-object v0, p0, Lcom/kannova/app/MediaLibrary399;->dialog:Landroid/app/AlertDialog;

    new-instance v1, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/MediaLibrary399;Lcom/kannova/app/Downloads;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 43
    return-void
.end method

.method private apply(Ljava/util/ArrayList;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/kannova/app/Downloads$Item;",
            ">;)V"
        }
    .end annotation

    .line 67
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/MediaLibrary399;->pending:Z

    .line 68
    invoke-direct {p0}, Lcom/kannova/app/MediaLibrary399;->isOpen()Z

    move-result v1

    if-nez v1, :cond_17

    iget-object p1, p0, Lcom/kannova/app/MediaLibrary399;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_16

    iget-object p1, p0, Lcom/kannova/app/MediaLibrary399;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_16
    return-void

    .line 69
    :cond_17
    if-nez p1, :cond_27

    .line 70
    iget-object p1, p0, Lcom/kannova/app/MediaLibrary399;->status:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object p1, p0, Lcom/kannova/app/MediaLibrary399;->status:Landroid/widget/TextView;

    const-string v0, "Download list unavailable. Retrying\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    goto/16 :goto_c5

    .line 72
    :cond_27
    iget-object v1, p0, Lcom/kannova/app/MediaLibrary399;->list:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getSelectedItemPosition()I

    move-result v1

    .line 73
    const-wide/high16 v2, -0x8000000000000000L

    if-ltz v1, :cond_44

    iget-object v4, p0, Lcom/kannova/app/MediaLibrary399;->live:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v1, v4, :cond_44

    iget-object v4, p0, Lcom/kannova/app/MediaLibrary399;->live:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kannova/app/Downloads$Item;

    iget-wide v4, v1, Lcom/kannova/app/Downloads$Item;->id:J

    goto :goto_45

    :cond_44
    move-wide v4, v2

    .line 74
    :goto_45
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-direct {v1, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 75
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v6

    iget-object v7, p0, Lcom/kannova/app/MediaLibrary399;->live:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x1

    if-ne v6, v7, :cond_5d

    move v6, v8

    goto :goto_5e

    :cond_5d
    move v6, v0

    .line 76
    :goto_5e
    move v7, v0

    :goto_5f
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-lt v7, v9, :cond_d1

    .line 80
    if-eqz v6, :cond_70

    iget-object v6, p0, Lcom/kannova/app/MediaLibrary399;->rows:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_70

    move v8, v0

    .line 81
    :cond_70
    iget-object v6, p0, Lcom/kannova/app/MediaLibrary399;->live:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    iget-object v6, p0, Lcom/kannova/app/MediaLibrary399;->live:Ljava/util/ArrayList;

    invoke-virtual {v6, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 82
    if-eqz v8, :cond_b0

    .line 83
    iget-object v6, p0, Lcom/kannova/app/MediaLibrary399;->rows:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    iget-object v6, p0, Lcom/kannova/app/MediaLibrary399;->rows:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v1, p0, Lcom/kannova/app/MediaLibrary399;->adapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v1}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    .line 84
    cmp-long v1, v4, v2

    if-eqz v1, :cond_b0

    move v1, v0

    :goto_90
    iget-object v2, p0, Lcom/kannova/app/MediaLibrary399;->live:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v1, v2, :cond_99

    goto :goto_b0

    :cond_99
    iget-object v2, p0, Lcom/kannova/app/MediaLibrary399;->live:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/kannova/app/Downloads$Item;

    iget-wide v2, v2, Lcom/kannova/app/Downloads$Item;->id:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_ad

    iget-object v2, p0, Lcom/kannova/app/MediaLibrary399;->list:Landroid/widget/ListView;

    invoke-virtual {v2, v1}, Landroid/widget/ListView;->setSelection(I)V

    goto :goto_b0

    :cond_ad
    add-int/lit8 v1, v1, 0x1

    goto :goto_90

    .line 86
    :cond_b0
    :goto_b0
    iget-object v1, p0, Lcom/kannova/app/MediaLibrary399;->status:Landroid/widget/TextView;

    const-string v2, "No saved downloads. Use Download video or enter a direct file URL."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 87
    iget-object v1, p0, Lcom/kannova/app/MediaLibrary399;->status:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_c0

    goto :goto_c2

    :cond_c0
    const/16 v0, 0x8

    :goto_c2
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 89
    :goto_c5
    iget-object p1, p0, Lcom/kannova/app/MediaLibrary399;->d:Lcom/kannova/app/Downloads;

    iget-object p1, p1, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    const-wide/16 v0, 0x5dc

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 90
    return-void

    .line 77
    :cond_d1
    invoke-virtual {p1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/kannova/app/Downloads$Item;

    invoke-virtual {v9}, Lcom/kannova/app/Downloads$Item;->label()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    if-eqz v6, :cond_f7

    invoke-virtual {p1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/kannova/app/Downloads$Item;

    iget-wide v9, v9, Lcom/kannova/app/Downloads$Item;->id:J

    iget-object v11, p0, Lcom/kannova/app/MediaLibrary399;->live:Ljava/util/ArrayList;

    invoke-virtual {v11, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/kannova/app/Downloads$Item;

    iget-wide v11, v11, Lcom/kannova/app/Downloads$Item;->id:J

    cmp-long v9, v9, v11

    if-eqz v9, :cond_f7

    move v6, v0

    .line 76
    :cond_f7
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_5f
.end method

.method private isOpen()Z
    .registers 2

    .line 50
    iget-object v0, p0, Lcom/kannova/app/MediaLibrary399;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/kannova/app/MediaLibrary399;->d:Lcom/kannova/app/Downloads;

    iget-object v0, v0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    return v0

    :cond_14
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic lambda$0(Lcom/kannova/app/Downloads;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 36
    invoke-virtual {p0}, Lcom/kannova/app/Downloads;->direct()V

    return-void
.end method

.method static show(Lcom/kannova/app/Downloads;)V
    .registers 2

    .line 45
    iget-object v0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_10

    iget-object p0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "Downloads unavailable in this session."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 46
    :cond_10
    new-instance v0, Lcom/kannova/app/MediaLibrary399;

    invoke-direct {v0, p0}, Lcom/kannova/app/MediaLibrary399;-><init>(Lcom/kannova/app/Downloads;)V

    .line 47
    iget-object p0, v0, Lcom/kannova/app/MediaLibrary399;->dialog:Landroid/app/AlertDialog;

    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->showDownload(Landroid/app/AlertDialog;)V

    .line 48
    invoke-virtual {v0}, Lcom/kannova/app/MediaLibrary399;->run()V

    .line 49
    return-void
.end method


# virtual methods
.method synthetic lambda$1$com-kannova-app-MediaLibrary399(Lcom/kannova/app/Downloads;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 7

    .line 38
    invoke-direct {p0}, Lcom/kannova/app/MediaLibrary399;->isOpen()Z

    move-result p2

    if-eqz p2, :cond_22

    if-ltz p4, :cond_22

    iget-object p2, p0, Lcom/kannova/app/MediaLibrary399;->live:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lt p4, p2, :cond_11

    goto :goto_22

    .line 39
    :cond_11
    iget-object p2, p0, Lcom/kannova/app/MediaLibrary399;->live:Ljava/util/ArrayList;

    invoke-virtual {p2, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/kannova/app/Downloads$Item;

    .line 40
    iget-object p3, p0, Lcom/kannova/app/MediaLibrary399;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {p3}, Landroid/app/AlertDialog;->dismiss()V

    invoke-virtual {p1, p2}, Lcom/kannova/app/Downloads;->actions(Lcom/kannova/app/Downloads$Item;)V

    .line 41
    return-void

    .line 38
    :cond_22
    :goto_22
    return-void
.end method

.method synthetic lambda$2$com-kannova-app-MediaLibrary399(Lcom/kannova/app/Downloads;Landroid/content/DialogInterface;)V
    .registers 3

    .line 42
    iget-object p1, p1, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$3$com-kannova-app-MediaLibrary399()V
    .registers 4

    .line 56
    nop

    .line 57
    iget-object v0, p0, Lcom/kannova/app/MediaLibrary399;->d:Lcom/kannova/app/Downloads;

    iget-object v0, v0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_13

    :try_start_b
    iget-object v0, p0, Lcom/kannova/app/MediaLibrary399;->d:Lcom/kannova/app/Downloads;

    invoke-static {v0}, Lcom/kannova/app/MediaProvider399;->snapshot(Lcom/kannova/app/Downloads;)Ljava/util/ArrayList;

    move-result-object v0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_11} :catch_12

    goto :goto_14

    :catch_12
    move-exception v0

    .line 58
    :cond_13
    const/4 v0, 0x0

    :goto_14
    nop

    .line 59
    iget-object v1, p0, Lcom/kannova/app/MediaLibrary399;->d:Lcom/kannova/app/Downloads;

    iget-object v1, v1, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    new-instance v2, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/MediaLibrary399;Ljava/util/ArrayList;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 60
    return-void
.end method

.method synthetic lambda$4$com-kannova-app-MediaLibrary399(Ljava/util/ArrayList;)V
    .registers 2

    .line 59
    invoke-direct {p0, p1}, Lcom/kannova/app/MediaLibrary399;->apply(Ljava/util/ArrayList;)V

    return-void
.end method

.method public run()V
    .registers 4

    .line 52
    invoke-direct {p0}, Lcom/kannova/app/MediaLibrary399;->isOpen()Z

    move-result v0

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/kannova/app/MediaLibrary399;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/kannova/app/MediaLibrary399;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_13
    return-void

    .line 53
    :cond_14
    iget-boolean v0, p0, Lcom/kannova/app/MediaLibrary399;->pending:Z

    if-eqz v0, :cond_19

    return-void

    .line 54
    :cond_19
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/MediaLibrary399;->pending:Z

    .line 55
    new-instance v0, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/MediaLibrary399;)V

    invoke-static {v0}, Lcom/kannova/app/MediaProvider399;->submit(Ljava/lang/Runnable;)Z

    move-result v0

    .line 60
    if-nez v0, :cond_41

    .line 61
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/MediaLibrary399;->pending:Z

    .line 62
    iget-object v1, p0, Lcom/kannova/app/MediaLibrary399;->status:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/kannova/app/MediaLibrary399;->status:Landroid/widget/TextView;

    const-string v1, "Download service busy. Retrying\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 63
    iget-object v0, p0, Lcom/kannova/app/MediaLibrary399;->d:Lcom/kannova/app/Downloads;

    iget-object v0, v0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x5dc

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 65
    :cond_41
    return-void
.end method
