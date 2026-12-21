.class final Lcom/kannova/app/DeviceCheck;
.super Ljava/lang/Object;
.source "DeviceCheck.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static available(Lcom/kannova/app/MainActivity;Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)Z
    .registers 4

    .line 40
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-ne v0, p1, :cond_1a

    iget-object p0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method private static inputs(Lcom/kannova/app/MainActivity;)Ljava/lang/String;
    .registers 2

    .line 43
    :try_start_0
    const-class v0, Landroid/media/AudioManager;

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object p0

    array-length p0, p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_12} :catch_13

    return-object p0

    .line 44
    :catch_13
    const-string p0, "Unknown"

    return-object p0
.end method

.method static synthetic lambda$show$0(Lcom/kannova/app/MainActivity;Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 33
    invoke-static {p0, p1, p2}, Lcom/kannova/app/DeviceCheck;->available(Lcom/kannova/app/MainActivity;Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_28

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p4}, Lcom/kannova/app/MainActivity;->decodeJs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n\nThese checks do not record audio. Discord voice requires a compatible browser, an Android-visible microphone and website permission. The optional phone voice companion is a separate Discord call, not a TV browser microphone. For QR sign-in, scan a fresh code from the Discord phone app."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Device and voice"

    invoke-static {p0, p2, p1}, Lcom/kannova/app/VoiceControl399;->showReport(Lcom/kannova/app/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    :cond_28
    return-void
.end method

.method static synthetic lambda$show$1(Lcom/kannova/app/MainActivity;Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 24
    invoke-static {p0, p1, p2}, Lcom/kannova/app/DeviceCheck;->available(Lcom/kannova/app/MainActivity;Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 25
    :cond_7
    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->navReady()Z

    move-result v0

    if-nez v0, :cond_24

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\nPage tools unavailable on this screen."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Device and voice"

    invoke-static {p0, p2, p1}, Lcom/kannova/app/VoiceControl399;->showReport(Lcom/kannova/app/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 32
    :cond_24
    new-instance v0, Lcom/kannova/app/DeviceCheck$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/kannova/app/DeviceCheck$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/MainActivity;Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "(()=>{const yes=v=>v?'Available':'Unavailable';const md=navigator.mediaDevices;let opus='Unknown';try{const a=window.RTCRtpSender?.getCapabilities?.('audio');if(a)opus=yes(a.codecs.some(c=>c.mimeType.toLowerCase()==='audio/opus'));}catch(e){} return 'Viewport  '+innerWidth+' \u00d7 '+innerHeight+' CSS pixels'+'\\nSecure context  '+yes(window.isSecureContext)+'\\nWebRTC  '+yes(typeof RTCPeerConnection==='function')+'\\nMicrophone API  '+yes(md?.getUserMedia)+'\\nDevice enumeration API  '+yes(md?.enumerateDevices)+'\\nOpus capability  '+opus+'\\nEncoded media transforms  '+yes(window.RTCRtpScriptTransform)+'\\nWebCrypto  '+yes(window.crypto?.subtle)+'\\nWorkers  '+yes(window.Worker)+'\\nWebAssembly  '+yes(window.WebAssembly)+'\\nMedia output switch  '+yes(window.HTMLMediaElement?.prototype?.setSinkId)+'\\nAudioContext output switch  '+yes(window.AudioContext?.prototype?.setSinkId)+'\\nSpeaker chooser  '+yes(md?.selectAudioOutput)+'\\nAPI presence is not proof of service support. No recording or device selection performed.'})()"

    invoke-virtual {p1, p0, v0}, Lcom/kannova/app/GeckoBrowser;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method static synthetic lambda$show$2(Ljava/lang/String;Lcom/kannova/app/MainActivity;Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)V
    .registers 5

    .line 22
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/kannova/app/DeviceCheck;->lastExit(Lcom/kannova/app/MainActivity;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 23
    new-instance v0, Lcom/kannova/app/DeviceCheck$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1, p2, p3, p0}, Lcom/kannova/app/DeviceCheck$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/MainActivity;Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static lastExit(Lcom/kannova/app/MainActivity;)Ljava/lang/String;
    .registers 6

    .line 47
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const-string v2, ""

    if-lt v0, v1, :cond_58

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v0, :cond_d

    goto :goto_58

    .line 49
    :cond_d
    :try_start_d
    const-class v0, Landroid/app/ActivityManager;

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    const/4 v1, 0x0

    const/16 v3, 0xc

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v1, v3}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    .line 50
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_58

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ApplicationExitInfo;

    .line 51
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Landroid/app/ApplicationExitInfo;->getProcessName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3c

    goto :goto_21

    .line 52
    :cond_3c
    invoke-virtual {v1}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result p0

    const/4 v0, 0x3

    if-eq p0, v0, :cond_55

    const/4 v0, 0x4

    if-eq p0, v0, :cond_52

    const/4 v0, 0x5

    if-eq p0, v0, :cond_52

    const/4 v0, 0x6

    if-eq p0, v0, :cond_4f

    .line 57
    const-string p0, "Last app exit  Other\n"

    return-object p0

    .line 54
    :cond_4f
    const-string p0, "Last app exit  App stopped responding\n"

    return-object p0

    .line 56
    :cond_52
    const-string p0, "Last app exit  Crash\n"

    return-object p0

    .line 53
    :cond_55
    const-string p0, "Last app exit  Low memory\n"
    :try_end_57
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_57} :catch_58

    return-object p0

    :catch_58
    :cond_58
    :goto_58
    return-object v2
.end method

.method static show(Lcom/kannova/app/MainActivity;)V
    .registers 6

    .line 13
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-nez v0, :cond_5

    return-void

    .line 15
    :cond_5
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    .line 16
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v4, p0, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v4, :cond_1d

    const-string v4, "TV"

    goto :goto_1f

    :cond_1d
    const-string v4, "Mobile or tablet"

    :goto_1f
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u00d7 "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " app pixels\nPage size "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->pageScale()I

    move-result v1

    if-nez v1, :cond_40

    const-string v1, "Automatic"

    goto :goto_55

    :cond_40
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->pageScale()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_55
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 Web scale "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v0, Lcom/kannova/app/GeckoBrowser;->effectiveZoom:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "%\nAudio inputs detected by Android  "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    invoke-static {p0}, Lcom/kannova/app/DeviceCheck;->inputs(Lcom/kannova/app/MainActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\nMicrophone permission  "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_7e

    const-string v1, "Granted"

    goto :goto_80

    :cond_7e
    const-string v1, "Not granted"

    :goto_80
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 20
    iget-object v2, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    .line 21
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/kannova/app/DeviceCheck$$ExternalSyntheticLambda1;

    invoke-direct {v4, v1, p0, v0, v2}, Lcom/kannova/app/DeviceCheck$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Lcom/kannova/app/MainActivity;Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)V

    const-string p0, "Kannova device check"

    invoke-direct {v3, v4, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 37
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    return-void
.end method
