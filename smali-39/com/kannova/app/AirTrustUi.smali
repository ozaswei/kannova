.class final Lcom/kannova/app/AirTrustUi;
.super Ljava/lang/Object;
.source "AirTrustUi.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static approval(Lcom/kannova/app/AirPanel;)V
    .registers 4

    .line 11
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-object v0, v0, Lcom/kannova/app/AirControl;->phone:Ljava/lang/String;

    const-string v1, "Legacy \u2022 "

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "Update both devices to remember this pairing."

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirPanel;->trustNote(Ljava/lang/String;)V

    return-void

    .line 12
    :cond_12
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/kannova/app/AirLink;->hasTrusted(Landroid/content/Context;Z)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 13
    const-string v0, "Pairing replaces the saved remote. It can reconnect while Kannova is open on this device."

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirPanel;->trustNote(Ljava/lang/String;)V

    goto :goto_26

    .line 15
    :cond_21
    const-string v0, "A paired remote can reconnect without scanning while Kannova is open on this device."

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirPanel;->trustNote(Ljava/lang/String;)V

    .line 16
    :goto_26
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/kannova/app/AirTrustUi$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/kannova/app/AirTrustUi$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/AirControl;)V

    const-string v0, "Pair & remember"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lcom/kannova/app/AirPanel;->trustAction(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 17
    return-void
.end method

.method static synthetic lambda$settings$0(Lcom/kannova/app/AirPanel;)V
    .registers 3

    .line 40
    iget-object p0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xf3f

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic lambda$unpair$1(Lcom/kannova/app/AirPanel;ZLandroid/content/DialogInterface;I)V
    .registers 4

    .line 52
    iget-object p2, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p2}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result p2

    if-nez p2, :cond_2e

    iget-object p2, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p2}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result p2

    if-eqz p2, :cond_11

    goto :goto_2e

    .line 53
    :cond_11
    iget-object p2, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-static {p2, p1}, Lcom/kannova/app/AirLink;->forget(Landroid/content/Context;Z)V

    .line 54
    iget-object p2, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {p2}, Lcom/kannova/app/AirControl;->close()V

    .line 55
    iget-object p2, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    iget-object p0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-static {p0, p1}, Lcom/kannova/app/AirLink;->hasTrusted(Landroid/content/Context;Z)Z

    move-result p0

    if-eqz p0, :cond_28

    const-string p0, "Couldn\'t remove the pairing. Try again."

    goto :goto_2a

    :cond_28
    const-string p0, "Pairing removed."

    :goto_2a
    invoke-virtual {p2, p0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 56
    return-void

    .line 52
    :cond_2e
    :goto_2e
    return-void
.end method

.method static synthetic lambda$unpair$2(Lcom/kannova/app/AirPanel;Ljava/lang/String;Z)V
    .registers 5

    .line 47
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_4b

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_4b

    .line 48
    :cond_11
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "?"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 49
    const-string v0, "This disconnects Air Remote and removes the saved pairing on this device. Scan again to pair."

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 50
    const-string v0, "Cancel"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/kannova/app/AirTrustUi$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p2}, Lcom/kannova/app/AirTrustUi$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/AirPanel;Z)V

    .line 51
    const-string p0, "Unpair"

    invoke-virtual {p1, p0, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 56
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 57
    return-void

    .line 47
    :cond_4b
    :goto_4b
    return-void
.end method

.method static phone(Lcom/kannova/app/AirPanel;)V
    .registers 5

    .line 19
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/kannova/app/AirLink;->hasTrusted(Landroid/content/Context;Z)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 20
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/kannova/app/AirTrustUi$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Lcom/kannova/app/AirTrustUi$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/AirControl;)V

    const-string v0, "Reconnect saved device"

    const/4 v3, 0x1

    invoke-virtual {p0, v0, v3, v2}, Lcom/kannova/app/AirPanel;->trustAction(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 21
    invoke-static {p0, v1}, Lcom/kannova/app/AirTrustUi;->unpair(Lcom/kannova/app/AirPanel;Z)V

    .line 23
    :cond_1c
    return-void
.end method

.method static retry(Lcom/kannova/app/AirPanel;)V
    .registers 4

    .line 25
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-boolean v0, v0, Lcom/kannova/app/AirControl;->receiver:Z

    if-nez v0, :cond_1e

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/kannova/app/AirLink;->hasTrusted(Landroid/content/Context;Z)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 26
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/kannova/app/AirTrustUi$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Lcom/kannova/app/AirTrustUi$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/AirControl;)V

    const-string v0, "Reconnect saved device"

    invoke-virtual {p0, v0, v1, v2}, Lcom/kannova/app/AirPanel;->trustAction(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 27
    :cond_1e
    return-void
.end method

.method static settings(Lcom/kannova/app/AirPanel;)V
    .registers 4

    .line 35
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 36
    :cond_9
    const-string v0, "Motion pauses when you leave Kannova. Turn it back on when you\'re ready."

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirPanel;->trustNote(Ljava/lang/String;)V

    .line 37
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const/4 v2, 0x0

    if-lt v0, v1, :cond_29

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_29

    .line 39
    new-instance v0, Lcom/kannova/app/AirTrustUi$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirTrustUi$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v1, "Allow connection notification"

    invoke-virtual {p0, v1, v2, v0}, Lcom/kannova/app/AirPanel;->trustAction(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 42
    :cond_29
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0, v2}, Lcom/kannova/app/AirLink;->hasTrusted(Landroid/content/Context;Z)Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-static {p0, v2}, Lcom/kannova/app/AirTrustUi;->unpair(Lcom/kannova/app/AirPanel;Z)V

    .line 43
    :cond_34
    return-void
.end method

.method static tv(Lcom/kannova/app/AirPanel;)V
    .registers 3

    .line 29
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/kannova/app/AirLink;->hasTrusted(Landroid/content/Context;Z)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 30
    const-string v0, "Your saved remote can reconnect whenever Kannova is open on this device."

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirPanel;->trustNote(Ljava/lang/String;)V

    .line 31
    invoke-static {p0, v1}, Lcom/kannova/app/AirTrustUi;->unpair(Lcom/kannova/app/AirPanel;Z)V

    .line 33
    :cond_11
    return-void
.end method

.method private static unpair(Lcom/kannova/app/AirPanel;Z)V
    .registers 4

    .line 45
    if-eqz p1, :cond_5

    const-string v0, "Unpair saved remote"

    goto :goto_7

    :cond_5
    const-string v0, "Unpair saved device"

    .line 46
    :goto_7
    new-instance v1, Lcom/kannova/app/AirTrustUi$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0, p1}, Lcom/kannova/app/AirTrustUi$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/AirPanel;Ljava/lang/String;Z)V

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/kannova/app/AirPanel;->trustAction(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 58
    return-void
.end method
