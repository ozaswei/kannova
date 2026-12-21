.class final Lcom/kannova/app/AirUi39a;
.super Ljava/lang/Object;
.source "AirUi39a.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static configureDialog(Lcom/kannova/app/ControlCenter;)V
    .registers 4

    .line 112
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    if-nez v0, :cond_5

    return-void

    .line 113
    :cond_5
    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    .line 116
    invoke-static {v0}, Lcom/kannova/app/AirUi39a;->suppressIme(Lcom/kannova/app/MainActivity;)Z

    move-result v1

    if-eqz v1, :cond_17

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_17

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/kannova/app/AirUi39a;->setNativeIme(Landroid/view/View;Z)V

    .line 117
    :cond_17
    iget-object p0, p0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    new-instance v1, Lcom/kannova/app/AirUi39a$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/kannova/app/AirUi39a$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {p0, v1}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 121
    return-void
.end method

.method static configureEditor(Lcom/kannova/app/MainActivity;Landroid/widget/EditText;)V
    .registers 2

    .line 125
    invoke-static {p0}, Lcom/kannova/app/AirUi39a;->suppressIme(Lcom/kannova/app/MainActivity;)Z

    move-result p0

    if-eqz p0, :cond_a

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/widget/EditText;->setShowSoftInputOnFocus(Z)V

    .line 126
    :cond_a
    return-void
.end method

.method static configureGecko(Lcom/kannova/app/MainActivity;Lorg/mozilla/geckoview/GeckoSession;)V
    .registers 4

    .line 132
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object p1

    .line 133
    invoke-virtual {p1}, Lorg/mozilla/geckoview/SessionTextInput;->getDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    move-result-object v0

    .line 134
    new-instance v1, Lcom/kannova/app/AirUi39a$1;

    invoke-direct {v1, p0, v0}, Lcom/kannova/app/AirUi39a$1;-><init>(Lcom/kannova/app/MainActivity;Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;)V

    invoke-virtual {p1, v1}, Lorg/mozilla/geckoview/SessionTextInput;->setDelegate(Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;)V

    .line 150
    return-void
.end method

.method static connected(Lcom/kannova/app/MainActivity;)V
    .registers 2

    .line 41
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->tv:Z

    if-nez v0, :cond_5

    return-void

    .line 42
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->airTyping:Z

    .line 43
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/kannova/app/AirUi39a;->updateDialog(Lcom/kannova/app/MainActivity;Z)V

    .line 44
    invoke-static {p0}, Lcom/kannova/app/AirUi39a;->dismissOwnIme(Lcom/kannova/app/MainActivity;)V

    .line 45
    return-void
.end method

.method static detectTv(Lcom/kannova/app/MainActivity;Z)Z
    .registers 4

    .line 19
    const/4 v0, 0x1

    if-eqz p1, :cond_4

    return v0

    .line 20
    :cond_4
    const-class p1, Landroid/app/UiModeManager;

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/UiModeManager;

    .line 21
    if-eqz p1, :cond_16

    invoke-virtual {p1}, Landroid/app/UiModeManager;->getCurrentModeType()I

    move-result p1

    const/4 v1, 0x4

    if-ne p1, v1, :cond_16

    return v0

    .line 22
    :cond_16
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 23
    const-string p1, "android.hardware.type.television"

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2c

    .line 24
    const-string p1, "android.software.leanback_only"

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2c

    .line 23
    const/4 p0, 0x0

    return p0

    :cond_2c
    return v0
.end method

.method static disconnected(Lcom/kannova/app/MainActivity;)V
    .registers 4

    .line 48
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->airTyping:Z

    .line 49
    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/kannova/app/AirUi39a;->updateDialog(Lcom/kannova/app/MainActivity;Z)V

    .line 50
    iget-boolean v1, p0, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v1, :cond_30

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_30

    .line 51
    :cond_12
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->airInput:Lcom/kannova/app/AirInput;

    if-eqz v1, :cond_1b

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->airInput:Lcom/kannova/app/AirInput;

    invoke-virtual {v1}, Lcom/kannova/app/AirInput;->cancel()V

    .line 52
    :cond_1b
    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->smartCenter:Z

    .line 53
    iput v0, p0, Lcom/kannova/app/MainActivity;->smartDirection:I

    .line 54
    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->centerLong:Z

    .line 55
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v1, :cond_2c

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    const-string v2, "clear"

    invoke-virtual {v1, v2, v0}, Lcom/kannova/app/GeckoBrowser;->navigate(Ljava/lang/String;I)Z

    .line 56
    :cond_2c
    invoke-static {p0}, Lcom/kannova/app/AirUi39a;->restoreCursor(Lcom/kannova/app/MainActivity;)V

    .line 57
    return-void

    .line 50
    :cond_30
    :goto_30
    return-void
.end method

.method private static dismissOwnIme(Lcom/kannova/app/MainActivity;)V
    .registers 3

    .line 83
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    .line 84
    nop

    .line 85
    if-eqz v0, :cond_22

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    if-eqz v1, :cond_22

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_22

    .line 86
    iget-object v0, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 87
    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    move-result v1

    if-eqz v1, :cond_31

    .line 88
    goto :goto_32

    :cond_22
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    goto :goto_32

    .line 89
    :cond_31
    const/4 v0, 0x0

    :goto_32
    const-class v1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    .line 90
    if-eqz p0, :cond_4c

    if-eqz v0, :cond_4c

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_4c

    .line 91
    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 92
    :cond_4c
    return-void
.end method

.method static synthetic lambda$0(Lcom/kannova/app/MainActivity;Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .registers 4

    .line 118
    invoke-static {p0, p3}, Lcom/kannova/app/AirUi39a;->physicalInput(Lcom/kannova/app/MainActivity;Landroid/view/KeyEvent;)V

    .line 119
    const/4 p0, 0x0

    return p0
.end method

.method static physicalInput(Lcom/kannova/app/MainActivity;Landroid/view/KeyEvent;)V
    .registers 4

    .line 60
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v0

    const/16 v1, -0x24

    if-eq v0, v1, :cond_36

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_36

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->tv:Z

    if-nez v0, :cond_13

    goto :goto_36

    .line 61
    :cond_13
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->airTyping:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1e

    .line 62
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->airTyping:Z

    .line 63
    invoke-static {p0, v1}, Lcom/kannova/app/AirUi39a;->updateDialog(Lcom/kannova/app/MainActivity;Z)V

    .line 67
    :cond_1e
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->airInput:Lcom/kannova/app/AirInput;

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->airInput:Lcom/kannova/app/AirInput;

    invoke-virtual {v0}, Lcom/kannova/app/AirInput;->cancel()V

    .line 68
    :cond_27
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    .line 69
    const/16 v0, 0x13

    if-lt p1, v0, :cond_35

    const/16 v0, 0x17

    if-gt p1, v0, :cond_35

    .line 70
    iput-boolean v1, p0, Lcom/kannova/app/MainActivity;->remoteInput:Z

    .line 72
    :cond_35
    return-void

    .line 60
    :cond_36
    :goto_36
    return-void
.end method

.method private static receiving(Lcom/kannova/app/MainActivity;)Z
    .registers 2

    .line 37
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v0, :cond_1a

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    iget-boolean v0, v0, Lcom/kannova/app/AirControl;->connected:Z

    if-eqz v0, :cond_1a

    iget-object p0, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    iget-boolean p0, p0, Lcom/kannova/app/AirControl;->receiver:Z

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method static remoteTyping(Lcom/kannova/app/MainActivity;)V
    .registers 3

    .line 75
    invoke-static {p0}, Lcom/kannova/app/AirUi39a;->receiving(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 76
    :cond_7
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->airTyping:Z

    .line 77
    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v1, p0, Lcom/kannova/app/MainActivity;->airTyping:Z

    .line 78
    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/kannova/app/AirUi39a;->updateDialog(Lcom/kannova/app/MainActivity;Z)V

    .line 79
    if-eqz v0, :cond_16

    invoke-static {p0}, Lcom/kannova/app/AirUi39a;->dismissOwnIme(Lcom/kannova/app/MainActivity;)V

    .line 80
    :cond_16
    return-void
.end method

.method static restoreCursor(Lcom/kannova/app/MainActivity;)V
    .registers 4

    .line 28
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v0, :cond_3c

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3c

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    if-eqz v0, :cond_f

    goto :goto_3c

    .line 29
    :cond_f
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->remoteInput:Z

    .line 30
    iget v1, p0, Lcom/kannova/app/MainActivity;->mode:I

    if-gt v1, v0, :cond_3b

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->inMenu:Z

    if-nez v0, :cond_3b

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->pointer:Lcom/kannova/app/MainActivity$Pointer;

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v0, :cond_3b

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-eqz v0, :cond_27

    goto :goto_3b

    .line 31
    :cond_27
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->showPointer()V

    .line 32
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->hidePointer:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 33
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/kannova/app/MainActivity;->hidePointer:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1770

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 34
    return-void

    .line 30
    :cond_3b
    :goto_3b
    return-void

    .line 28
    :cond_3c
    :goto_3c
    return-void
.end method

.method private static setNativeIme(Landroid/view/View;Z)V
    .registers 4

    .line 102
    instance-of v0, p0, Landroid/widget/EditText;

    if-eqz v0, :cond_a

    check-cast p0, Landroid/widget/EditText;

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setShowSoftInputOnFocus(Z)V

    goto :goto_22

    .line 103
    :cond_a
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_22

    .line 104
    check-cast p0, Landroid/view/ViewGroup;

    .line 105
    const/4 v0, 0x0

    :goto_11
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lt v0, v1, :cond_18

    goto :goto_22

    :cond_18
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/kannova/app/AirUi39a;->setNativeIme(Landroid/view/View;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 107
    :cond_22
    :goto_22
    return-void
.end method

.method static stageUrl(Lcom/kannova/app/MainActivity;Ljava/lang/String;)Z
    .registers 7

    .line 155
    const/4 v0, 0x0

    if-eqz p1, :cond_61

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x1000

    if-le v1, v2, :cond_c

    goto :goto_61

    .line 156
    :cond_c
    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 157
    if-nez p1, :cond_18

    const-string p1, "Enter a valid website on your phone."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return v0

    .line 158
    :cond_18
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    .line 159
    const/4 v2, 0x1

    const-string v3, "main"

    if-eqz v1, :cond_29

    iget-object v4, v1, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_29

    move v4, v2

    goto :goto_2a

    :cond_29
    move v4, v0

    .line 160
    :goto_2a
    if-eqz v4, :cond_2f

    invoke-virtual {v1}, Lcom/kannova/app/ControlCenter;->closeAll()V

    .line 161
    :cond_2f
    if-eqz v1, :cond_33

    if-eqz v4, :cond_36

    :cond_33
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->master()V

    .line 162
    :cond_36
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    .line 163
    if-eqz v1, :cond_60

    iget-object v4, v1, Lcom/kannova/app/ControlCenter;->kind:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_60

    iget-object v3, v1, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    if-nez v3, :cond_47

    goto :goto_60

    .line 164
    :cond_47
    iget-object v1, v1, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    .line 165
    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setShowSoftInputOnFocus(Z)V

    .line 166
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 167
    invoke-virtual {v1, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 168
    invoke-virtual {v1}, Landroid/widget/EditText;->length()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/EditText;->setSelection(I)V

    .line 170
    const-string p1, "Address received. Select Go."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 171
    return v2

    .line 163
    :cond_60
    :goto_60
    return v0

    .line 155
    :cond_61
    :goto_61
    return v0
.end method

.method static suppressIme(Lcom/kannova/app/MainActivity;)Z
    .registers 2

    .line 94
    invoke-static {p0}, Lcom/kannova/app/AirUi39a;->receiving(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-boolean p0, p0, Lcom/kannova/app/MainActivity;->airTyping:Z

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private static updateDialog(Lcom/kannova/app/MainActivity;Z)V
    .registers 3

    .line 97
    iget-object p0, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    .line 98
    if-eqz p0, :cond_d

    iget-object v0, p0, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_d

    iget-object p0, p0, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    invoke-static {p0, p1}, Lcom/kannova/app/AirUi39a;->setNativeIme(Landroid/view/View;Z)V

    .line 99
    :cond_d
    return-void
.end method
