.class final Lcom/kannova/app/VoiceControl399$MediaRequest;
.super Ljava/lang/Object;
.source "VoiceControl399.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/VoiceControl399;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MediaRequest"
.end annotation


# instance fields
.field aPicker:Landroid/widget/Spinner;

.field final audio:[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

.field final callback:Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;

.field dialog:Landroid/app/AlertDialog;

.field final document:Lcom/kannova/app/VoicePolicy399$Document;

.field final expiry:Ljava/lang/Runnable;

.field final focusDeadline:J

.field final focusRetry:Ljava/lang/Runnable;

.field final once:Lcom/kannova/app/VoicePolicy399$Once;

.field final synthetic this$0:Lcom/kannova/app/VoiceControl399;

.field vPicker:Landroid/widget/Spinner;

.field final video:[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;


# direct methods
.method constructor <init>(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoicePolicy399$Document;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;)V
    .registers 10

    .line 172
    iput-object p1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 162
    new-instance p1, Lcom/kannova/app/VoicePolicy399$Once;

    invoke-direct {p1}, Lcom/kannova/app/VoicePolicy399$Once;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->once:Lcom/kannova/app/VoicePolicy399$Once;

    .line 163
    new-instance p1, Lcom/kannova/app/VoiceControl399$MediaRequest$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lcom/kannova/app/VoiceControl399$MediaRequest$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/VoiceControl399$MediaRequest;)V

    iput-object p1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->expiry:Ljava/lang/Runnable;

    .line 164
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0xbb8

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->focusDeadline:J

    .line 165
    new-instance p1, Lcom/kannova/app/VoiceControl399$MediaRequest$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0}, Lcom/kannova/app/VoiceControl399$MediaRequest$$ExternalSyntheticLambda5;-><init>(Lcom/kannova/app/VoiceControl399$MediaRequest;)V

    iput-object p1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->focusRetry:Ljava/lang/Runnable;

    .line 172
    iput-object p2, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->document:Lcom/kannova/app/VoicePolicy399$Document;

    const/4 p1, 0x0

    if-nez p3, :cond_2a

    move-object p2, p1

    goto :goto_30

    :cond_2a
    invoke-virtual {p3}, [Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    :goto_30
    iput-object p2, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->video:[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    if-nez p4, :cond_35

    goto :goto_3b

    :cond_35
    invoke-virtual {p4}, [Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    :goto_3b
    iput-object p1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->audio:[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    iput-object p5, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->callback:Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;

    return-void
.end method


# virtual methods
.method finish(Z)V
    .registers 6

    .line 191
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->once:Lcom/kannova/app/VoicePolicy399$Once;

    invoke-virtual {v0}, Lcom/kannova/app/VoicePolicy399$Once;->take()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$2(Lcom/kannova/app/VoiceControl399;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->expiry:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$2(Lcom/kannova/app/VoiceControl399;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->focusRetry:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->media:Lcom/kannova/app/VoiceControl399$MediaRequest;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$5(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/VoiceControl399$MediaRequest;

    move-result-object v0

    if-ne v0, p0, :cond_2d

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/kannova/app/VoiceControl399;->access$6(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoiceControl399$MediaRequest;)V

    .line 192
    :cond_2d
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->video:[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->vPicker:Landroid/widget/Spinner;

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/VoiceControl399$MediaRequest;->selected([Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Landroid/widget/Spinner;)Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->audio:[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    iget-object v2, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->aPicker:Landroid/widget/Spinner;

    invoke-virtual {p0, v1, v2}, Lcom/kannova/app/VoiceControl399$MediaRequest;->selected([Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Landroid/widget/Spinner;)Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    move-result-object v1

    .line 193
    const/4 v2, 0x1

    if-eqz p1, :cond_76

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    iget-object v3, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->dialog:Landroid/app/AlertDialog;

    # invokes: Lcom/kannova/app/VoiceControl399;->focused(Landroid/app/AlertDialog;)Z
    invoke-static {p1, v3}, Lcom/kannova/app/VoiceControl399;->access$7(Lcom/kannova/app/VoiceControl399;Landroid/app/AlertDialog;)Z

    move-result p1

    if-eqz p1, :cond_76

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    iget-object v3, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->document:Lcom/kannova/app/VoicePolicy399$Document;

    # invokes: Lcom/kannova/app/VoiceControl399;->current(Lcom/kannova/app/VoicePolicy399$Document;)Z
    invoke-static {p1, v3}, Lcom/kannova/app/VoiceControl399;->access$0(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoicePolicy399$Document;)Z

    move-result p1

    if-eqz p1, :cond_76

    .line 194
    iget-object p1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->video:[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    if-eqz p1, :cond_64

    if-eqz v0, :cond_76

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    const-string v3, "android.permission.CAMERA"

    # invokes: Lcom/kannova/app/VoiceControl399;->osGrant(Ljava/lang/String;)Z
    invoke-static {p1, v3}, Lcom/kannova/app/VoiceControl399;->access$8(Lcom/kannova/app/VoiceControl399;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_76

    :cond_64
    iget-object p1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->audio:[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    if-eqz p1, :cond_74

    if-eqz v1, :cond_76

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    const-string v3, "android.permission.RECORD_AUDIO"

    # invokes: Lcom/kannova/app/VoiceControl399;->osGrant(Ljava/lang/String;)Z
    invoke-static {p1, v3}, Lcom/kannova/app/VoiceControl399;->access$8(Lcom/kannova/app/VoiceControl399;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_76

    .line 193
    :cond_74
    move p1, v2

    goto :goto_77

    :cond_76
    const/4 p1, 0x0

    .line 196
    :goto_77
    if-eqz p1, :cond_80

    if-eqz v1, :cond_80

    iget-object v3, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    invoke-static {v3, v2}, Lcom/kannova/app/VoiceControl399;->access$9(Lcom/kannova/app/VoiceControl399;Z)V

    .line 197
    :cond_80
    iget-object v2, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->dialog:Landroid/app/AlertDialog;

    if-eqz v2, :cond_91

    iget-object v2, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v2}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_91

    iget-object v2, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v2}, Landroid/app/AlertDialog;->dismiss()V

    .line 198
    :cond_91
    if-eqz p1, :cond_99

    iget-object p1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->callback:Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;

    invoke-interface {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;->grant(Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;)V

    goto :goto_9e

    :cond_99
    iget-object p1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->callback:Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;

    invoke-interface {p1}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;->reject()V

    .line 199
    :goto_9e
    return-void
.end method

.method synthetic lambda$0$com-kannova-app-VoiceControl399$MediaRequest()V
    .registers 2

    .line 163
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/kannova/app/VoiceControl399$MediaRequest;->finish(Z)V

    return-void
.end method

.method synthetic lambda$2$com-kannova-app-VoiceControl399$MediaRequest(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 179
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/kannova/app/VoiceControl399$MediaRequest;->finish(Z)V

    return-void
.end method

.method synthetic lambda$3$com-kannova-app-VoiceControl399$MediaRequest(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 179
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/kannova/app/VoiceControl399$MediaRequest;->finish(Z)V

    return-void
.end method

.method synthetic lambda$4$com-kannova-app-VoiceControl399$MediaRequest(Landroid/content/DialogInterface;)V
    .registers 2

    .line 180
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/kannova/app/VoiceControl399$MediaRequest;->finish(Z)V

    return-void
.end method

.method synthetic lambda$5$com-kannova-app-VoiceControl399$MediaRequest(Landroid/content/DialogInterface;)V
    .registers 2

    .line 181
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/kannova/app/VoiceControl399$MediaRequest;->finish(Z)V

    return-void
.end method

.method picker(Landroid/widget/LinearLayout;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Ljava/lang/String;)Landroid/widget/Spinner;
    .registers 9

    .line 185
    array-length v0, p2

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    :goto_4
    if-lt v2, v0, :cond_2c

    .line 186
    new-instance p2, Landroid/widget/Spinner;

    iget-object p3, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;
    invoke-static {p3}, Lcom/kannova/app/VoiceControl399;->access$1(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/MainActivity;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    new-instance p3, Landroid/widget/ArrayAdapter;

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$1(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/MainActivity;

    move-result-object v0

    const v2, 0x1090008

    invoke-direct {p3, v0, v2, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 187
    const v0, 0x1090009

    invoke-virtual {p3, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    invoke-virtual {p2, p3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object p2

    .line 185
    :cond_2c
    aget-object v3, p2, v2

    iget-object v3, v3, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->name:Ljava/lang/String;

    add-int/lit8 v4, v2, 0x1

    invoke-static {v3, p3, v4}, Lcom/kannova/app/VoicePolicy399;->safeLabel(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    move v2, v4

    goto :goto_4
.end method

.method selected([Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Landroid/widget/Spinner;)Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;
    .registers 5

    .line 189
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    :cond_4
    if-nez p2, :cond_8

    const/4 p2, -0x1

    goto :goto_c

    :cond_8
    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    :goto_c
    if-ltz p2, :cond_13

    array-length v1, p1

    if-ge p2, v1, :cond_13

    aget-object v0, p1, p2

    :cond_13
    return-object v0
.end method

.method show()V
    .registers 5

    .line 174
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v1}, Lcom/kannova/app/VoiceControl399;->access$1(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/MainActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 175
    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v1}, Lcom/kannova/app/VoiceControl399;->access$1(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/MainActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 176
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v2}, Lcom/kannova/app/VoiceControl399;->access$1(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/MainActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->document:Lcom/kannova/app/VoicePolicy399$Document;

    iget-object v3, v3, Lcom/kannova/app/VoicePolicy399$Document;->url:Ljava/lang/String;

    invoke-static {v3}, Lcom/kannova/app/VoicePolicy399;->secureOrigin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, " wants to use the following device(s). Choose Allow only if you expected this request."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 177
    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->audio:[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    if-eqz v1, :cond_63

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->audio:[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    const-string v2, "Microphone"

    invoke-virtual {p0, v0, v1, v2}, Lcom/kannova/app/VoiceControl399$MediaRequest;->picker(Landroid/widget/LinearLayout;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Ljava/lang/String;)Landroid/widget/Spinner;

    move-result-object v1

    iput-object v1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->aPicker:Landroid/widget/Spinner;

    :cond_63
    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->video:[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    if-eqz v1, :cond_71

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->video:[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    const-string v2, "Camera"

    invoke-virtual {p0, v0, v1, v2}, Lcom/kannova/app/VoiceControl399$MediaRequest;->picker(Landroid/widget/LinearLayout;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Ljava/lang/String;)Landroid/widget/Spinner;

    move-result-object v1

    iput-object v1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->vPicker:Landroid/widget/Spinner;

    .line 178
    :cond_71
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v2}, Lcom/kannova/app/VoiceControl399;->access$1(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/MainActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Website device access"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 179
    new-instance v1, Lcom/kannova/app/VoiceControl399$MediaRequest$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoiceControl399$MediaRequest$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/VoiceControl399$MediaRequest;)V

    const-string v2, "Deny"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/VoiceControl399$MediaRequest$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoiceControl399$MediaRequest$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/VoiceControl399$MediaRequest;)V

    const-string v2, "Allow"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 180
    new-instance v1, Lcom/kannova/app/VoiceControl399$MediaRequest$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoiceControl399$MediaRequest$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/VoiceControl399$MediaRequest;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 178
    iput-object v0, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->dialog:Landroid/app/AlertDialog;

    .line 181
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->dialog:Landroid/app/AlertDialog;

    new-instance v1, Lcom/kannova/app/VoiceControl399$MediaRequest$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoiceControl399$MediaRequest$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/VoiceControl399$MediaRequest;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->dialog:Landroid/app/AlertDialog;

    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V

    .line 182
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$2(Lcom/kannova/app/VoiceControl399;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->expiry:Ljava/lang/Runnable;

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 183
    return-void
.end method

.method showWhenFocused()V
    .registers 7

    .line 167
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->once:Lcom/kannova/app/VoicePolicy399$Once;

    invoke-virtual {v0}, Lcom/kannova/app/VoicePolicy399$Once;->pending()Z

    move-result v0

    if-eqz v0, :cond_4a

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_d

    goto :goto_4a

    .line 168
    :cond_d
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->document:Lcom/kannova/app/VoicePolicy399$Document;

    # invokes: Lcom/kannova/app/VoiceControl399;->current(Lcom/kannova/app/VoicePolicy399$Document;)Z
    invoke-static {v0, v1}, Lcom/kannova/app/VoiceControl399;->access$0(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoicePolicy399$Document;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_46

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->focusDeadline:J

    cmp-long v0, v2, v4

    if-ltz v0, :cond_23

    goto :goto_46

    .line 169
    :cond_23
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$1(Lcom/kannova/app/VoiceControl399;)Lcom/kannova/app/MainActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->hasWindowFocus()Z

    move-result v0

    if-nez v0, :cond_3d

    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->this$0:Lcom/kannova/app/VoiceControl399;

    # getter for: Lcom/kannova/app/VoiceControl399;->timer:Landroid/os/Handler;
    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->access$2(Lcom/kannova/app/VoiceControl399;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$MediaRequest;->focusRetry:Ljava/lang/Runnable;

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 170
    :cond_3d
    :try_start_3d
    invoke-virtual {p0}, Lcom/kannova/app/VoiceControl399$MediaRequest;->show()V
    :try_end_40
    .catch Ljava/lang/RuntimeException; {:try_start_3d .. :try_end_40} :catch_41

    goto :goto_45

    :catch_41
    move-exception v0

    invoke-virtual {p0, v1}, Lcom/kannova/app/VoiceControl399$MediaRequest;->finish(Z)V

    .line 171
    :goto_45
    return-void

    .line 168
    :cond_46
    :goto_46
    invoke-virtual {p0, v1}, Lcom/kannova/app/VoiceControl399$MediaRequest;->finish(Z)V

    return-void

    .line 167
    :cond_4a
    :goto_4a
    return-void
.end method
