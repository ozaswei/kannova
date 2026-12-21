.class final Lcom/kannova/app/VoiceCompanion399;
.super Ljava/lang/Object;
.source "VoiceCompanion399.java"


# static fields
.field private static final DISCORD:Ljava/lang/String; = "com.discord"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ask(Lcom/kannova/app/AirPanel;)V
    .registers 4

    .line 20
    invoke-static {p0}, Lcom/kannova/app/VoiceCompanion399;->eligible(Lcom/kannova/app/AirPanel;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 21
    :cond_7
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Open Discord on this phone?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 22
    const-string v1, "Air Remote motion will stay locked while you use the separate Discord phone app. Return to Kannova to use the remote. This won\'t start a call or link the phone microphone to the TV."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 23
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/VoiceCompanion399$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoiceCompanion399$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string p0, "Open Discord"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 31
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 21
    nop

    .line 32
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V

    .line 33
    return-void
.end method

.method static eligible(Lcom/kannova/app/AirPanel;)Z
    .registers 2

    .line 11
    if-eqz p0, :cond_42

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->tv:Z

    if-nez v0, :cond_42

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_42

    .line 12
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_42

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_42

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-boolean v0, v0, Lcom/kannova/app/AirControl;->connected:Z

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    iget-boolean v0, v0, Lcom/kannova/app/AirControl;->receiver:Z

    if-nez v0, :cond_42

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v0

    if-nez v0, :cond_42

    iget-object p0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p0, p0, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    if-nez p0, :cond_42

    .line 11
    const/4 p0, 0x1

    return p0

    :cond_42
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$0(Lcom/kannova/app/AirPanel;)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/kannova/app/VoiceCompanion399;->ask(Lcom/kannova/app/AirPanel;)V

    return-void
.end method

.method static synthetic lambda$1(Lcom/kannova/app/AirPanel;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 24
    invoke-static {p0}, Lcom/kannova/app/VoiceCompanion399;->eligible(Lcom/kannova/app/AirPanel;)Z

    move-result p2

    if-eqz p2, :cond_5e

    instance-of p2, p1, Landroid/app/AlertDialog;

    if-nez p2, :cond_b

    goto :goto_5e

    .line 25
    :cond_b
    check-cast p1, Landroid/app/AlertDialog;

    .line 26
    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p2

    if-eqz p2, :cond_5d

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    if-eqz p2, :cond_5d

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->hasWindowFocus()Z

    move-result p1

    if-nez p1, :cond_28

    goto :goto_5d

    .line 27
    :cond_28
    iget-object p1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string p2, "com.discord"

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 29
    if-nez p1, :cond_47

    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.MAIN"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "android.intent.category.LAUNCHER"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 30
    :cond_47
    :try_start_47
    iget-object p2, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-virtual {p2}, Lcom/kannova/app/AirControl;->lock()V

    iget-object p2, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p2, p1}, Lcom/kannova/app/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_51
    .catch Landroid/content/ActivityNotFoundException; {:try_start_47 .. :try_end_51} :catch_54
    .catch Ljava/lang/SecurityException; {:try_start_47 .. :try_end_51} :catch_52

    goto :goto_5c

    :catch_52
    move-exception p1

    goto :goto_55

    :catch_54
    move-exception p1

    :goto_55
    iget-object p0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    const-string p1, "Install or enable the official Discord app first."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 31
    :goto_5c
    return-void

    .line 26
    :cond_5d
    :goto_5d
    return-void

    .line 24
    :cond_5e
    :goto_5e
    return-void
.end method

.method static settings(Lcom/kannova/app/AirPanel;)V
    .registers 4

    .line 14
    invoke-static {p0}, Lcom/kannova/app/VoiceCompanion399;->eligible(Lcom/kannova/app/AirPanel;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 15
    :cond_7
    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->phoneSettings(Lcom/kannova/app/AirPanel;)V

    .line 16
    const-string v0, "Use a separate voice call on your phone, in the Discord app. This does not supply a microphone to the TV browser."

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirPanel;->trustNote(Ljava/lang/String;)V

    .line 17
    new-instance v0, Lcom/kannova/app/VoiceCompanion399$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/kannova/app/VoiceCompanion399$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string v1, "Open Discord on phone"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0}, Lcom/kannova/app/AirPanel;->trustAction(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 18
    return-void
.end method
