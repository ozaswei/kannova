.class final Lcom/kannova/app/VoicePeer399;
.super Ljava/lang/Object;
.source "VoicePeer399.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field static final PERMISSION_CODE:I = 0x3f91

.field static volatile active:Lcom/kannova/app/VoicePeer399;

.field private static requesting:Lcom/kannova/app/MainActivity;


# instance fields
.field private final a:Lcom/kannova/app/MainActivity;

.field private final b:Lcom/kannova/app/GeckoBrowser;

.field private browserAccepted:Z

.field final control:Lcom/kannova/app/AirControl;

.field private final frames:Lcom/kannova/app/VoicePeerWire399$Frames;

.field private heard:J

.field private final offered:J

.field private final origin:Ljava/lang/String;

.field private final port:Lorg/mozilla/geckoview/WebExtension$Port;

.field private pulse:J

.field private final sid:Ljava/lang/String;

.field private started:J

.field private volatile stopped:Z

.field volatile streaming:Z
.field volatile muted415:Z

.field private final timer:Ljava/lang/Runnable;

.field final tv:Z

.field private final url:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$Fc6W6yfmt3DS3-S07zkpsMvqPvk(Lcom/kannova/app/VoicePeer399;)V
    .registers 1

    invoke-direct {p0}, Lcom/kannova/app/VoicePeer399;->check()V

    return-void
.end method

.method public static synthetic $r8$lambda$hhlOgP0cvpekrokpHyS19B-Zlxs(Lcom/kannova/app/VoicePeer399;)V
    .registers 1

    invoke-direct {p0}, Lcom/kannova/app/VoicePeer399;->capture()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 22
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    .line 24
    return-void
.end method

.method private constructor <init>(Lcom/kannova/app/AirControl;ZLjava/lang/String;Ljava/lang/String;Lcom/kannova/app/GeckoBrowser;)V
    .registers 8

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/kannova/app/VoicePeer399;->offered:J

    .line 32
    new-instance v0, Lcom/kannova/app/VoicePeerWire399$Frames;

    invoke-direct {v0}, Lcom/kannova/app/VoicePeerWire399$Frames;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/VoicePeer399;->frames:Lcom/kannova/app/VoicePeerWire399$Frames;

    .line 33
    new-instance v0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/VoicePeer399;)V

    iput-object v0, p0, Lcom/kannova/app/VoicePeer399;->timer:Ljava/lang/Runnable;

    .line 38
    iput-object p1, p0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    invoke-virtual {p1}, Lcom/kannova/app/AirControl;->voiceActivity()Lcom/kannova/app/MainActivity;

    move-result-object p1

    iput-object p1, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    iput-boolean p2, p0, Lcom/kannova/app/VoicePeer399;->tv:Z

    iput-object p3, p0, Lcom/kannova/app/VoicePeer399;->sid:Ljava/lang/String;

    iput-object p4, p0, Lcom/kannova/app/VoicePeer399;->origin:Ljava/lang/String;

    iput-object p5, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    const/4 p2, 0x0

    if-nez p1, :cond_2e

    move-object p1, p2

    goto :goto_32

    :cond_2e
    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    :goto_32
    iput-object p1, p0, Lcom/kannova/app/VoicePeer399;->url:Ljava/lang/String;

    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    if-nez p1, :cond_39

    goto :goto_3d

    :cond_39
    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object p2, p1, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    :goto_3d
    iput-object p2, p0, Lcom/kannova/app/VoicePeer399;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 39
    return-void
.end method

.method private arm()V
    .registers 5

    .line 129
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399;->timer:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399;->timer:Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static availableTV(Lcom/kannova/app/MainActivity;)Z
    .registers 3

    .line 55
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    invoke-static {v0}, Lcom/kannova/app/VoicePeer399;->eligible(Lcom/kannova/app/AirControl;)Z

    move-result v1

    if-eqz v1, :cond_5c

    iget-boolean v1, p0, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v1, :cond_5c

    iget-boolean v0, v0, Lcom/kannova/app/AirControl;->receiver:Z

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-boolean v0, v0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-nez v0, :cond_5c

    .line 56
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->navReady()Z

    move-result v0

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/kannova/app/GeckoBrowser;->protectedPage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5c

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 57
    iget-object p0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {p0}, Lcom/kannova/app/VoicePolicy399;->secureOrigin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5c

    invoke-static {}, Lcom/kannova/app/VoiceMicProbe399;->busy()Z

    move-result p0

    if-nez p0, :cond_5c

    invoke-static {}, Lcom/kannova/app/VoiceSpeakerProbe399;->busy()Z

    move-result p0

    if-nez p0, :cond_5c

    const/4 p0, 0x1

    return p0

    :cond_5c
    const/4 p0, 0x0

    return p0
.end method

.method private browser(Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 8

    .line 202
    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    const/4 v1, 0x0

    if-eqz v0, :cond_6e

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->url:Ljava/lang/String;

    iget-object v2, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v2, v2, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6e

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->navReady()Z

    move-result v0

    if-eqz v0, :cond_6e

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-eqz v0, :cond_6e

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    iget-object v2, p0, Lcom/kannova/app/VoicePeer399;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-eq v0, v2, :cond_26

    goto :goto_6e

    .line 204
    :cond_26
    :try_start_26
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "voice399"

    invoke-virtual {v0, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "sid"

    iget-object v3, p0, Lcom/kannova/app/VoicePeer399;->sid:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "url"

    iget-object v3, p0, Lcom/kannova/app/VoicePeer399;->url:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 205
    const-string v2, "offer"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_58

    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->url:Ljava/lang/String;

    invoke-static {p1}, Lcom/kannova/app/VoicePolicy399;->discordCallDocument(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_58

    const-string p1, "adapter"

    const-string v2, "discord-default"

    invoke-virtual {v0, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 206
    :cond_58
    if-eqz p2, :cond_65

    const-string p1, "pcm"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "seq"

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 207
    :cond_65
    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/WebExtension$Port;->postMessage(Lorg/json/JSONObject;)V
    :try_end_6a
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_6a} :catch_6c

    .line 208
    const/4 p1, 0x1

    return p1

    .line 209
    :catch_6c
    move-exception p1

    return v1

    .line 202
    :cond_6e
    :goto_6e
    return v1
.end method

.method static browserReply(Lcom/kannova/app/GeckoBrowser;Lorg/json/JSONObject;)Z
    .registers 8

    .line 187
    const-string v0, "voice399"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 188
    :cond_a
    sget-object v1, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    const/4 v3, 0x1

    if-eqz v1, :cond_85

    iget-boolean v4, v1, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-eqz v4, :cond_85

    iget-object v4, v1, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    if-ne v4, p0, :cond_85

    invoke-direct {v1}, Lcom/kannova/app/VoicePeer399;->current()Z

    move-result p0

    if-eqz p0, :cond_85

    .line 189
    iget-object p0, v1, Lcom/kannova/app/VoicePeer399;->sid:Ljava/lang/String;

    const-string v4, "sid"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_85

    iget-object p0, v1, Lcom/kannova/app/VoicePeer399;->url:Ljava/lang/String;

    const-string v4, "url"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3a

    goto :goto_85

    .line 190
    :cond_3a
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 191
    const-string p1, "stop"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4a

    invoke-direct {v1, v3}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return v3

    .line 192
    :cond_4a
    const-string p1, "accepted"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_84

    iget-boolean p0, v1, Lcom/kannova/app/VoicePeer399;->browserAccepted:Z

    if-nez p0, :cond_84

    iget-boolean p0, v1, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-nez p0, :cond_84

    .line 193
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    iget-wide v4, v1, Lcom/kannova/app/VoicePeer399;->offered:J

    sub-long/2addr p0, v4

    const-wide/32 v4, 0xea60

    cmp-long p0, p0, v4

    if-gez p0, :cond_84

    .line 194
    iput-boolean v3, v1, Lcom/kannova/app/VoicePeer399;->browserAccepted:Z

    .line 195
    const-string p0, "offer"

    invoke-direct {v1, p0, v3}, Lcom/kannova/app/VoicePeer399;->send(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_7d

    invoke-direct {v1, v2}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    iget-object p0, v1, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    const-string p1, "Phone connection busy; retry."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_84

    .line 196
    :cond_7d
    iget-object p0, v1, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    const-string p1, "Page accepted audio. Tap Microphone on your phone."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 198
    :cond_84
    :goto_84
    return v3

    .line 189
    :cond_85
    :goto_85
    return v3
.end method

.method static busy(Lcom/kannova/app/MainActivity;)Z
    .registers 3

    .line 53
    sget-object v0, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    if-eqz v0, :cond_e

    iget-object v1, v0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    if-ne v1, p0, :cond_e

    iget-boolean p0, v0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-nez p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private capture()V
    .registers 14

    .line 212
    const-string v0, "pcm"

    const/16 v1, 0x280

    new-array v2, v1, [S

    const/16 v3, 0x500

    new-array v3, v3, [B

    .line 214
    const/4 v4, 0x0

    const/4 v5, 0x0

    :try_start_c
    iget-boolean v6, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-nez v6, :cond_1a5

    iget-object v6, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v6}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v6

    if-nez v6, :cond_1a

    goto/16 :goto_1a5

    .line 215
    :cond_1a
    const/16 v6, 0x10

    const/4 v7, 0x2

    const/16 v8, 0x3e80

    invoke-static {v8, v6, v7}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v6
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_23} :catch_1d5
    .catchall {:try_start_c .. :try_end_23} :catchall_1b7

    .line 216
    if-gtz v6, :cond_37

    .line 240
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 241
    nop

    .line 242
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 216
    return-void

    .line 217
    :cond_37
    :try_start_37
    new-instance v12, Landroid/media/AudioRecord;

    .line 218
    const/16 v7, 0x1400

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 217
    const/4 v7, 0x7

    const/16 v8, 0x3e80

    const/16 v9, 0x10

    const/4 v10, 0x2

    move-object v6, v12

    invoke-direct/range {v6 .. v11}, Landroid/media/AudioRecord;-><init>(IIIII)V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_49} :catch_1d5
    .catchall {:try_start_37 .. :try_end_49} :catchall_1b7

    .line 219
    :try_start_49
    invoke-virtual {v12}, Landroid/media/AudioRecord;->getState()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_184

    iget-boolean v5, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-nez v5, :cond_184

    iget-object v5, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v5}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v5

    if-nez v5, :cond_5e

    goto/16 :goto_184

    .line 220
    :cond_5e
    invoke-virtual {v12}, Landroid/media/AudioRecord;->startRecording()V

    invoke-virtual {v12}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v5

    const/4 v7, 0x3

    if-ne v5, v7, :cond_169

    iget-boolean v5, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-nez v5, :cond_169

    iget-object v5, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v5}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v5

    if-nez v5, :cond_76

    goto/16 :goto_169

    .line 221
    :cond_76
    const-string v5, "start"

    invoke-direct {p0, v5, v6}, Lcom/kannova/app/VoicePeer399;->send(Ljava/lang/String;Z)Z

    move-result v5
    :try_end_7c
    .catch Ljava/lang/Exception; {:try_start_49 .. :try_end_7c} :catch_1a2
    .catchall {:try_start_49 .. :try_end_7c} :catchall_19f

    if-nez v5, :cond_99

    .line 240
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 241
    :try_start_84
    invoke-virtual {v12}, Landroid/media/AudioRecord;->stop()V
    :try_end_87
    .catch Ljava/lang/RuntimeException; {:try_start_84 .. :try_end_87} :catch_88

    goto :goto_89

    :catch_88
    move-exception v0

    :goto_89
    :try_start_89
    invoke-virtual {v12}, Landroid/media/AudioRecord;->release()V
    :try_end_8c
    .catch Ljava/lang/RuntimeException; {:try_start_89 .. :try_end_8c} :catch_8d

    goto :goto_8e

    :catch_8d
    move-exception v0

    .line 242
    :goto_8e
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 221
    return-void

    .line 222
    :cond_99
    :try_start_99
    sget-object v5, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v7, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda7;

    invoke-direct {v7, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda7;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v5, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 223
    nop

    .line 224
    move v5, v4

    :goto_a5
    iget-boolean v7, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-nez v7, :cond_150

    const/16 v7, 0x3a98

    if-ge v5, v7, :cond_150

    iget-object v7, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v7}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v7

    if-eqz v7, :cond_150

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    iget-wide v9, p0, Lcom/kannova/app/VoicePeer399;->started:J

    sub-long/2addr v7, v9

    const-wide/32 v9, 0x927c0

    cmp-long v7, v7, v9

    if-ltz v7, :cond_c5

    .line 238
    goto/16 :goto_150

    .line 225
    :cond_c5
    nop

    .line 226
    move v7, v4

    :goto_c7
    if-ge v7, v1, :cond_11e

    iget-boolean v8, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-eqz v8, :cond_ce

    goto :goto_11e

    .line 227
    :cond_ce
    rsub-int v8, v7, 0x280

    invoke-virtual {v12, v2, v7, v8, v6}, Landroid/media/AudioRecord;->read([SIII)I

    move-result v8
    :try_end_d4
    .catch Ljava/lang/Exception; {:try_start_99 .. :try_end_d4} :catch_1a2
    .catchall {:try_start_99 .. :try_end_d4} :catchall_19f

    .line 228
    if-gez v8, :cond_f1

    .line 240
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 241
    :try_start_dc
    invoke-virtual {v12}, Landroid/media/AudioRecord;->stop()V
    :try_end_df
    .catch Ljava/lang/RuntimeException; {:try_start_dc .. :try_end_df} :catch_e0

    goto :goto_e1

    :catch_e0
    move-exception v0

    :goto_e1
    :try_start_e1
    invoke-virtual {v12}, Landroid/media/AudioRecord;->release()V
    :try_end_e4
    .catch Ljava/lang/RuntimeException; {:try_start_e1 .. :try_end_e4} :catch_e5

    goto :goto_e6

    :catch_e5
    move-exception v0

    .line 242
    :goto_e6
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 228
    return-void

    .line 229
    :cond_f1
    if-nez v8, :cond_11c

    :try_start_f3
    iget-object v8, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v8}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v8
    :try_end_f9
    .catch Ljava/lang/Exception; {:try_start_f3 .. :try_end_f9} :catch_1a2
    .catchall {:try_start_f3 .. :try_end_f9} :catchall_19f

    if-nez v8, :cond_116

    .line 240
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 241
    :try_start_101
    invoke-virtual {v12}, Landroid/media/AudioRecord;->stop()V
    :try_end_104
    .catch Ljava/lang/RuntimeException; {:try_start_101 .. :try_end_104} :catch_105

    goto :goto_106

    :catch_105
    move-exception v0

    :goto_106
    :try_start_106
    invoke-virtual {v12}, Landroid/media/AudioRecord;->release()V
    :try_end_109
    .catch Ljava/lang/RuntimeException; {:try_start_106 .. :try_end_109} :catch_10a

    goto :goto_10b

    :catch_10a
    move-exception v0

    .line 242
    :goto_10b
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 229
    return-void

    :cond_116
    const-wide/16 v8, 0x5

    :try_start_118
    invoke-static {v8, v9}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_c7

    .line 230
    :cond_11c
    add-int/2addr v7, v8

    goto :goto_c7

    .line 232
    :cond_11e
    :goto_11e
    iget-boolean v8, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-nez v8, :cond_150

    if-ne v7, v1, :cond_150

    iget-object v7, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v7}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v7

    if-nez v7, :cond_12d

    goto :goto_150

    .line 233
    :cond_12d
    # Maintain stream cadence without sending microphone samples while muted.
    iget-boolean v7,p0,Lcom/kannova/app/VoicePeer399;->muted415:Z
    if-eqz v7, :encode415
    const/4 v7, 0x0
    invoke-static {v2,v7}, Ljava/util/Arrays;->fill([SS)V
    :encode415
    invoke-static {v2, v3}, Lcom/kannova/app/VoicePeerWire399;->encode([S[B)V

    .line 234
    invoke-direct {p0, v0}, Lcom/kannova/app/VoicePeer399;->packet(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "seq"

    add-int/lit8 v9, v5, 0x1

    invoke-virtual {v7, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {v3}, Lcom/kannova/app/VoicePeerWire399;->frame([B)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    .line 236
    iget-object v7, p0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5, v6}, Lcom/kannova/app/AirControl;->sendVoiceFrame(Ljava/lang/String;Z)Z
    :try_end_14d
    .catch Ljava/lang/Exception; {:try_start_118 .. :try_end_14d} :catch_1a2
    .catchall {:try_start_118 .. :try_end_14d} :catchall_19f

    move v5, v9

    goto/16 :goto_a5

    .line 240
    :cond_150
    :goto_150
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 241
    :try_start_156
    invoke-virtual {v12}, Landroid/media/AudioRecord;->stop()V
    :try_end_159
    .catch Ljava/lang/RuntimeException; {:try_start_156 .. :try_end_159} :catch_15a

    goto :goto_15b

    :catch_15a
    move-exception v0

    :goto_15b
    :try_start_15b
    invoke-virtual {v12}, Landroid/media/AudioRecord;->release()V
    :try_end_15e
    .catch Ljava/lang/RuntimeException; {:try_start_15b .. :try_end_15e} :catch_15f

    goto :goto_160

    :catch_15f
    move-exception v0

    .line 242
    :goto_160
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/VoicePeer399;)V

    goto/16 :goto_1ef

    .line 240
    :cond_169
    :goto_169
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 241
    :try_start_16f
    invoke-virtual {v12}, Landroid/media/AudioRecord;->stop()V
    :try_end_172
    .catch Ljava/lang/RuntimeException; {:try_start_16f .. :try_end_172} :catch_173

    goto :goto_174

    :catch_173
    move-exception v0

    :goto_174
    :try_start_174
    invoke-virtual {v12}, Landroid/media/AudioRecord;->release()V
    :try_end_177
    .catch Ljava/lang/RuntimeException; {:try_start_174 .. :try_end_177} :catch_178

    goto :goto_179

    :catch_178
    move-exception v0

    .line 242
    :goto_179
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 220
    return-void

    .line 240
    :cond_184
    :goto_184
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 241
    :try_start_18a
    invoke-virtual {v12}, Landroid/media/AudioRecord;->stop()V
    :try_end_18d
    .catch Ljava/lang/RuntimeException; {:try_start_18a .. :try_end_18d} :catch_18e

    goto :goto_18f

    :catch_18e
    move-exception v0

    :goto_18f
    :try_start_18f
    invoke-virtual {v12}, Landroid/media/AudioRecord;->release()V
    :try_end_192
    .catch Ljava/lang/RuntimeException; {:try_start_18f .. :try_end_192} :catch_193

    goto :goto_194

    :catch_193
    move-exception v0

    .line 242
    :goto_194
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 219
    return-void

    .line 239
    :catchall_19f
    move-exception v0

    move-object v5, v12

    goto :goto_1b8

    .line 238
    :catch_1a2
    move-exception v0

    .line 240
    move-object v5, v12

    goto :goto_1d6

    :cond_1a5
    :goto_1a5
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 241
    nop

    .line 242
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 214
    return-void

    .line 239
    :catchall_1b7
    move-exception v0

    .line 240
    :goto_1b8
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 241
    if-eqz v5, :cond_1ca

    :try_start_1c0
    invoke-virtual {v5}, Landroid/media/AudioRecord;->stop()V
    :try_end_1c3
    .catch Ljava/lang/RuntimeException; {:try_start_1c0 .. :try_end_1c3} :catch_1c4

    goto :goto_1c5

    :catch_1c4
    move-exception v1

    :goto_1c5
    :try_start_1c5
    invoke-virtual {v5}, Landroid/media/AudioRecord;->release()V
    :try_end_1c8
    .catch Ljava/lang/RuntimeException; {:try_start_1c5 .. :try_end_1c8} :catch_1c9

    goto :goto_1ca

    :catch_1c9
    move-exception v1

    .line 242
    :cond_1ca
    :goto_1ca
    sget-object v1, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 243
    throw v0

    .line 238
    :catch_1d5
    move-exception v0

    .line 240
    :goto_1d6
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 241
    if-eqz v5, :cond_1e8

    :try_start_1de
    invoke-virtual {v5}, Landroid/media/AudioRecord;->stop()V
    :try_end_1e1
    .catch Ljava/lang/RuntimeException; {:try_start_1de .. :try_end_1e1} :catch_1e2

    goto :goto_1e3

    :catch_1e2
    move-exception v0

    :goto_1e3
    :try_start_1e3
    invoke-virtual {v5}, Landroid/media/AudioRecord;->release()V
    :try_end_1e6
    .catch Ljava/lang/RuntimeException; {:try_start_1e3 .. :try_end_1e6} :catch_1e7

    goto :goto_1e8

    :catch_1e7
    move-exception v0

    .line 242
    :cond_1e8
    :goto_1e8
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/VoicePeer399;)V

    :goto_1ef
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 244
    return-void
.end method

.method private check()V
    .registers 9

    .line 131
    invoke-direct {p0}, Lcom/kannova/app/VoicePeer399;->current()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_b

    invoke-direct {p0, v1}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return-void

    .line 132
    :cond_b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 133
    iget-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-nez v0, :cond_1e

    iget-wide v4, p0, Lcom/kannova/app/VoicePeer399;->offered:J

    sub-long v4, v2, v4

    const-wide/32 v6, 0xea60

    cmp-long v0, v4, v6

    if-gez v0, :cond_43

    .line 134
    :cond_1e
    iget-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-eqz v0, :cond_47

    iget-wide v4, p0, Lcom/kannova/app/VoicePeer399;->started:J

    sub-long v4, v2, v4

    const-wide/32 v6, 0x927c0

    cmp-long v0, v4, v6

    if-gez v0, :cond_43

    iget-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-nez v0, :cond_39

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_43

    :cond_39
    iget-wide v4, p0, Lcom/kannova/app/VoicePeer399;->heard:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x9c4

    cmp-long v0, v4, v6

    if-ltz v0, :cond_47

    .line 135
    :cond_43
    invoke-direct {p0, v1}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return-void

    .line 137
    :cond_47
    iget-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-eqz v0, :cond_60

    iget-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-eqz v0, :cond_60

    iget-wide v4, p0, Lcom/kannova/app/VoicePeer399;->pulse:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x1f4

    cmp-long v0, v4, v6

    if-ltz v0, :cond_60

    iput-wide v2, p0, Lcom/kannova/app/VoicePeer399;->pulse:J

    const-string v0, "pulse"

    invoke-direct {p0, v0, v1}, Lcom/kannova/app/VoicePeer399;->send(Ljava/lang/String;Z)Z

    .line 138
    :cond_60
    invoke-direct {p0}, Lcom/kannova/app/VoicePeer399;->arm()V

    .line 139
    return-void
.end method

.method static choosePhone(Lcom/kannova/app/AirPanel;)V
    .registers 4

    .line 86
    invoke-static {p0}, Lcom/kannova/app/VoiceCompanion399;->eligible(Lcom/kannova/app/AirPanel;)Z

    move-result v0

    if-eqz v0, :cond_8d

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {v0}, Lcom/kannova/app/VoicePeer399;->eligible(Lcom/kannova/app/AirControl;)Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_8d

    .line 87
    :cond_10
    sget-object v0, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    .line 88
    if-eqz v0, :cond_23

    iget-object v1, v0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    iget-object v2, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    if-ne v1, v2, :cond_23

    iget-boolean v1, v0, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-eqz v1, :cond_23

    const/4 p0, 0x1

    invoke-direct {v0, p0}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return-void

    .line 89
    :cond_23
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v1}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v1

    if-nez v1, :cond_2f

    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->requestPermission(Lcom/kannova/app/AirPanel;)V

    return-void

    .line 90
    :cond_2f
    if-eqz v0, :cond_85

    iget-object v1, v0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    iget-object v2, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    if-ne v1, v2, :cond_85

    iget-boolean v1, v0, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-nez v1, :cond_85

    invoke-direct {v0}, Lcom/kannova/app/VoicePeer399;->current()Z

    move-result v1

    if-nez v1, :cond_42

    goto :goto_85

    .line 91
    :cond_42
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object p0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p0, "Send live phone microphone?"

    invoke-virtual {v1, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 92
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Send live microphone audio over the encrypted Air Remote connection to the approved TV page at "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/kannova/app/VoicePeer399;->origin:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 93
    const-string v2, ". That page may transmit the stream to other call participants. Stops if Kannova leaves the foreground, the connection ends, or you stop the microphone. No audio is stored."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 92
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 94
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/VoicePeer399;)V

    const-string v0, "Start microphone"

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 100
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 91
    nop

    .line 100
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V

    .line 101
    return-void

    .line 90
    :cond_85
    :goto_85
    iget-object p0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "On TV, open Air Remote → Paired phone microphone on a supported page first."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 86
    :cond_8d
    :goto_8d
    return-void
.end method

.method static chooseTV(Lcom/kannova/app/MainActivity;)V
    .registers 10

    .line 60
    sget-object v0, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    .line 61
    if-eqz v0, :cond_d

    iget-object v1, v0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    if-ne v1, p0, :cond_d

    const/4 p0, 0x1

    invoke-direct {v0, p0}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return-void

    .line 62
    :cond_d
    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->availableTV(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_19

    const-string v0, "Connect your phone using Air Remote and open a secure page."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 63
    :cond_19
    iget-object v3, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v5, v3, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v5}, Lcom/kannova/app/VoicePolicy399;->secureOrigin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v4, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    .line 64
    invoke-static {v5}, Lcom/kannova/app/VoicePolicy399;->discordCallDocument(Ljava/lang/String;)Z

    move-result v7

    .line 65
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Allow paired phone microphone?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 66
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Offer your paired phone as a live audio source to this document at "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 67
    if-eqz v7, :cond_42

    const-string v2, ". In this Discord channel, choose Default input and use the normal voice control. This offers the paired stream to the next user-activated default-audio request. Your phone must separately approve. Other device requests continue to use standard browser permissions."

    goto :goto_44

    :cond_42
    const-string v2, " . Your phone must separately approve. Compatible pages must explicitly request the paired stream."

    :goto_44
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 68
    const-string v2, " It cannot unlock an unsupported service or create an Android microphone device. Stops on leaving the page or app, disconnect, or after 10 minutes. No recording is saved."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 66
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 69
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v8, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda1;

    move-object v1, v8

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/MainActivity;Lcom/kannova/app/GeckoBrowser;Lcom/kannova/app/AirControl;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string p0, "Offer microphone"

    invoke-virtual {v0, p0, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 75
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 65
    nop

    .line 76
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V

    .line 77
    return-void
.end method

.method private current()Z
    .registers 3

    .line 49
    sget-object v0, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    if-ne v0, p0, :cond_76

    iget-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-nez v0, :cond_76

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    invoke-static {v0}, Lcom/kannova/app/VoicePeer399;->eligible(Lcom/kannova/app/AirControl;)Z

    move-result v0

    if-eqz v0, :cond_76

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->tv:Z

    iget-boolean v1, p0, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-ne v0, v1, :cond_76

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    iget-boolean v0, v0, Lcom/kannova/app/AirControl;->receiver:Z

    iget-boolean v1, p0, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-ne v0, v1, :cond_76

    .line 50
    iget-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-eqz v0, :cond_74

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    if-ne v0, v1, :cond_76

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_76

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-boolean v0, v0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-nez v0, :cond_76

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/kannova/app/GeckoBrowser;->protectedPage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_76

    .line 51
    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->navReady()Z

    move-result v0

    if-eqz v0, :cond_76

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-eqz v0, :cond_76

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-ne v0, v1, :cond_76

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->url:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_76

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->url:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v1, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_76

    .line 49
    :cond_74
    const/4 v0, 0x1

    return v0

    :cond_76
    const/4 v0, 0x0

    return v0
.end method

.method private static eligible(Lcom/kannova/app/AirControl;)Z
    .registers 4

    .line 42
    const/4 v0, 0x0

    if-eqz p0, :cond_35

    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->voiceReady()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_35

    .line 43
    :cond_10
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->voiceActivity()Lcom/kannova/app/MainActivity;

    move-result-object v1

    .line 44
    if-eqz v1, :cond_34

    iget-object v2, v1, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    if-ne v2, p0, :cond_34

    iget-boolean p0, v1, Lcom/kannova/app/MainActivity;->activityResumed399:Z

    if-eqz p0, :cond_34

    iget-boolean p0, v1, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez p0, :cond_34

    iget-boolean p0, v1, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    if-nez p0, :cond_34

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result p0

    if-nez p0, :cond_34

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result p0

    if-nez p0, :cond_34

    const/4 p0, 0x1

    return p0

    :cond_34
    return v0

    .line 42
    :cond_35
    :goto_35
    return v0
.end method

.method static synthetic lambda$1(Lcom/kannova/app/MainActivity;Lcom/kannova/app/GeckoBrowser;Lcom/kannova/app/AirControl;Ljava/lang/String;Ljava/lang/String;ZLandroid/content/DialogInterface;I)V
    .registers 14

    .line 70
    instance-of p7, p6, Landroid/app/AlertDialog;

    if-eqz p7, :cond_59

    check-cast p6, Landroid/app/AlertDialog;

    invoke-static {p6}, Lcom/kannova/app/VoicePeer399;->local(Landroid/app/AlertDialog;)Z

    move-result p6

    if-eqz p6, :cond_59

    sget-object p6, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    if-nez p6, :cond_59

    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->availableTV(Lcom/kannova/app/MainActivity;)Z

    move-result p6

    if-eqz p6, :cond_59

    iget-object p6, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-ne p6, p1, :cond_59

    .line 71
    iget-object p6, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    if-ne p6, p2, :cond_59

    iget-object p6, p1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {p3, p6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_27

    goto :goto_59

    .line 72
    :cond_27
    new-instance p3, Lcom/kannova/app/VoicePeer399;

    const/4 v2, 0x1

    invoke-static {}, Lcom/kannova/app/VoicePeerWire399;->lease()Ljava/lang/String;

    move-result-object v3

    move-object v0, p3

    move-object v1, p2

    move-object v4, p4

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/kannova/app/VoicePeer399;-><init>(Lcom/kannova/app/AirControl;ZLjava/lang/String;Ljava/lang/String;Lcom/kannova/app/GeckoBrowser;)V

    sput-object p3, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    .line 73
    const/4 p1, 0x0

    const/4 p2, -0x1

    const-string p4, "offer"

    invoke-direct {p3, p4, p1, p2}, Lcom/kannova/app/VoicePeer399;->browser(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_4b

    const/4 p1, 0x0

    invoke-direct {p3, p1}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    const-string p1, "Current page unavailable; retry."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 74
    :cond_4b
    invoke-direct {p3}, Lcom/kannova/app/VoicePeer399;->arm()V

    if-eqz p5, :cond_53

    const-string p1, "Return to Discord and use its voice control with Default input."

    goto :goto_55

    :cond_53
    const-string p1, "Choose paired microphone in the current compatible page first."

    :goto_55
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 75
    return-void

    .line 71
    :cond_59
    :goto_59
    return-void
.end method

.method static synthetic lambda$2(Lcom/kannova/app/AirPanel;)V
    .registers 1

    .line 83
    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->choosePhone(Lcom/kannova/app/AirPanel;)V

    return-void
.end method

.method static synthetic lambda$3(Lcom/kannova/app/VoicePeer399;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 95
    instance-of p2, p1, Landroid/app/AlertDialog;

    if-eqz p2, :cond_6f

    check-cast p1, Landroid/app/AlertDialog;

    invoke-static {p1}, Lcom/kannova/app/VoicePeer399;->local(Landroid/app/AlertDialog;)Z

    move-result p1

    if-eqz p1, :cond_6f

    invoke-direct {p0}, Lcom/kannova/app/VoicePeer399;->current()Z

    move-result p1

    if-eqz p1, :cond_6f

    iget-boolean p1, p0, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-nez p1, :cond_6f

    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {p1}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result p1

    if-nez p1, :cond_1f

    goto :goto_6f

    .line 96
    :cond_1f
    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {p1}, Lcom/kannova/app/VoiceMicProbe399;->idleHardware(Lcom/kannova/app/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_67

    invoke-static {}, Lcom/kannova/app/VoiceMicProbe399;->busy()Z

    move-result p1

    if-nez p1, :cond_67

    invoke-static {}, Lcom/kannova/app/VoiceSpeakerProbe399;->busy()Z

    move-result p1

    if-eqz p1, :cond_34

    goto :goto_67

    .line 97
    :cond_34
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iget-wide v0, p0, Lcom/kannova/app/VoicePeer399;->offered:J

    sub-long/2addr p1, v0

    const-wide/32 v0, 0xea60

    cmp-long p1, p1, v0

    const/4 p2, 0x1

    if-ltz p1, :cond_47

    invoke-direct {p0, p2}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return-void

    .line 98
    :cond_47
    iput-boolean p2, p0, Lcom/kannova/app/VoicePeer399;->streaming:Z
    invoke-static {p0}, Lcom/kannova/app/Remote415;->update(Lcom/kannova/app/VoicePeer399;)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/kannova/app/VoicePeer399;->heard:J

    iput-wide v0, p0, Lcom/kannova/app/VoicePeer399;->started:J

    .line 99
    new-instance p1, Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/VoicePeer399;)V

    const-string p0, "Kannova-PairedMicrophone"

    invoke-direct {p1, v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 100
    return-void

    .line 96
    :cond_67
    :goto_67
    iget-object p0, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    const-string p1, "Phone audio hardware is busy. End other audio tests or calls."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 95
    :cond_6f
    :goto_6f
    return-void
.end method

.method static synthetic lambda$5(Lcom/kannova/app/AirPanel;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 106
    instance-of p2, p1, Landroid/app/AlertDialog;

    if-eqz p2, :cond_45

    check-cast p1, Landroid/app/AlertDialog;

    invoke-static {p1}, Lcom/kannova/app/VoicePeer399;->local(Landroid/app/AlertDialog;)Z

    move-result p1

    if-eqz p1, :cond_45

    iget-object p1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {p1}, Lcom/kannova/app/VoicePeer399;->eligible(Lcom/kannova/app/AirControl;)Z

    move-result p1

    if-eqz p1, :cond_45

    iget-object p1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-static {p1}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result p1

    if-nez p1, :cond_45

    sget-object p1, Lcom/kannova/app/VoicePeer399;->requesting:Lcom/kannova/app/MainActivity;

    if-eqz p1, :cond_21

    goto :goto_45

    .line 107
    :cond_21
    iget-object p1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    sput-object p1, Lcom/kannova/app/VoicePeer399;->requesting:Lcom/kannova/app/MainActivity;

    .line 108
    sget-object p1, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance p2, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda5;

    invoke-direct {p2, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda5;-><init>(Lcom/kannova/app/AirPanel;)V

    const-wide/32 v0, 0xea60

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 109
    :try_start_32
    iget-object p0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    const-string p1, "android.permission.RECORD_AUDIO"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x3f91

    invoke-virtual {p0, p1, p2}, Lcom/kannova/app/MainActivity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_3f
    .catch Ljava/lang/RuntimeException; {:try_start_32 .. :try_end_3f} :catch_40

    goto :goto_44

    .line 110
    :catch_40
    move-exception p0

    const/4 p0, 0x0

    sput-object p0, Lcom/kannova/app/VoicePeer399;->requesting:Lcom/kannova/app/MainActivity;

    .line 111
    :goto_44
    return-void

    .line 106
    :cond_45
    :goto_45
    return-void
.end method

.method static synthetic lambda$6(Lcom/kannova/app/AirPanel;)V
    .registers 2

    .line 108
    sget-object v0, Lcom/kannova/app/VoicePeer399;->requesting:Lcom/kannova/app/MainActivity;

    iget-object p0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    if-ne v0, p0, :cond_9

    const/4 p0, 0x0

    sput-object p0, Lcom/kannova/app/VoicePeer399;->requesting:Lcom/kannova/app/MainActivity;

    :cond_9
    return-void
.end method

.method private static local(Landroid/app/AlertDialog;)Z
    .registers 2

    .line 46
    invoke-virtual {p0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1c

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->hasWindowFocus()Z

    move-result p0

    if-eqz p0, :cond_1c

    const/4 p0, 0x1

    return p0

    :cond_1c
    const/4 p0, 0x0

    return p0
.end method

.method private packet(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 123
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "op"

    const-string v2, "voice399"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "kind"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "sid"

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399;->sid:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method static permissionResult(Lcom/kannova/app/MainActivity;I[Ljava/lang/String;[I)Z
    .registers 7

    .line 114
    const/16 v0, 0x3f91

    const/4 v1, 0x0

    if-eq p1, v0, :cond_6

    return v1

    .line 115
    :cond_6
    sget-object p1, Lcom/kannova/app/VoicePeer399;->requesting:Lcom/kannova/app/MainActivity;

    const/4 v0, 0x1

    if-ne p1, p0, :cond_d

    move p1, v0

    goto :goto_e

    :cond_d
    move p1, v1

    :goto_e
    const/4 v2, 0x0

    sput-object v2, Lcom/kannova/app/VoicePeer399;->requesting:Lcom/kannova/app/MainActivity;

    .line 116
    if-eqz p1, :cond_3c

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_3c

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_3c

    .line 117
    const-string p1, "android.permission.RECORD_AUDIO"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2, p3}, Lcom/kannova/app/VoicePolicy399;->grantedResult([Ljava/lang/String;[Ljava/lang/String;[I)Z

    move-result p1

    if-eqz p1, :cond_32

    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_32

    move v1, v0

    .line 118
    :cond_32
    if-eqz v1, :cond_37

    const-string p1, "Microphone permission granted. Reopen settings and accept a new TV offer."

    goto :goto_39

    :cond_37
    const-string p1, "Microphone permission was not granted."

    :goto_39
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 120
    :cond_3c
    return v0
.end method

.method private static permitted(Lcom/kannova/app/MainActivity;)Z
    .registers 2

    .line 47
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method static phoneSettings(Lcom/kannova/app/AirPanel;)V
    .registers 4

    .line 79
    invoke-static {p0}, Lcom/kannova/app/VoiceCompanion399;->eligible(Lcom/kannova/app/AirPanel;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 80
    :cond_7
    sget-object v0, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    .line 81
    if-eqz v0, :cond_18

    iget-object v1, v0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    iget-object v2, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    if-ne v1, v2, :cond_18

    iget-boolean v1, v0, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-eqz v1, :cond_18

    const-string v0, "Stop phone microphone"

    goto :goto_30

    .line 82
    :cond_18
    iget-object v1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v1}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v1

    if-nez v1, :cond_23

    const-string v0, "Allow phone microphone permission"

    goto :goto_30

    :cond_23
    if-eqz v0, :cond_2e

    iget-object v0, v0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    if-ne v0, v1, :cond_2e

    const-string v0, "Start phone microphone"

    goto :goto_30

    :cond_2e
    const-string v0, "Phone microphone"

    .line 81
    :goto_30
    nop

    .line 83
    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda8;-><init>(Lcom/kannova/app/AirPanel;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lcom/kannova/app/AirPanel;->trustAction(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 84
    return-void
.end method

.method static receive(Lcom/kannova/app/AirControl;Ljava/lang/String;)Z
    .registers 15

    .line 151
    const-string v0, "start"

    const-string v1, "pcm"

    const/4 v2, 0x0

    if-eqz p1, :cond_140

    const-string v3, "{\"op\":\"voice399\""

    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_11

    goto/16 :goto_140

    .line 152
    :cond_11
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x800

    const/4 v5, 0x1

    if-gt v3, v4, :cond_13f

    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->eligible(Lcom/kannova/app/AirControl;)Z

    move-result v3

    if-nez v3, :cond_22

    goto/16 :goto_13f

    .line 154
    :cond_22
    :try_start_22
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 155
    const-string p1, "voice399"

    const-string v4, "op"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_36

    return v5

    .line 156
    :cond_36
    const-string p1, "kind"

    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v4, "sid"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 157
    invoke-static {v9}, Lcom/kannova/app/VoicePeerWire399;->leaseOk(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_49

    return v5

    .line 158
    :cond_49
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->voiceActivity()Lcom/kannova/app/MainActivity;

    move-result-object v4

    .line 159
    sget-object v6, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    .line 160
    const-string v7, "offer"

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_86

    iget-boolean v7, v4, Lcom/kannova/app/MainActivity;->tv:Z

    if-nez v7, :cond_86

    iget-boolean v7, p0, Lcom/kannova/app/AirControl;->receiver:Z

    if-nez v7, :cond_86

    if-nez v6, :cond_86

    .line 161
    const-string p1, "origin"

    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 162
    invoke-static {v10}, Lcom/kannova/app/VoicePolicy399;->secureOrigin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v10, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_72

    return v5

    .line 163
    :cond_72
    new-instance p1, Lcom/kannova/app/VoicePeer399;

    const/4 v8, 0x0

    const/4 v11, 0x0

    move-object v6, p1

    move-object v7, p0

    invoke-direct/range {v6 .. v11}, Lcom/kannova/app/VoicePeer399;-><init>(Lcom/kannova/app/AirControl;ZLjava/lang/String;Ljava/lang/String;Lcom/kannova/app/GeckoBrowser;)V

    sput-object p1, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    invoke-direct {p1}, Lcom/kannova/app/VoicePeer399;->arm()V

    .line 164
    const-string p0, "TV requests a microphone. Open Air Remote settings to accept or ignore."

    invoke-virtual {v4, p0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 165
    return v5

    .line 167
    :cond_86
    if-eqz v6, :cond_13b

    iget-object v4, v6, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    if-ne v4, p0, :cond_13b

    invoke-direct {v6}, Lcom/kannova/app/VoicePeer399;->current()Z

    move-result p0

    if-eqz p0, :cond_13b

    iget-object p0, v6, Lcom/kannova/app/VoicePeer399;->sid:Ljava/lang/String;

    invoke-virtual {p0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9c

    goto/16 :goto_13b

    .line 168
    :cond_9c
    const-string p0, "stop"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a8

    invoke-direct {v6, v2}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return v5

    .line 169
    :cond_a8
    const-string p0, "pulse"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_bf

    iget-boolean p0, v6, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-nez p0, :cond_bf

    iget-boolean p0, v6, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-eqz p0, :cond_bf

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    iput-wide p0, v6, Lcom/kannova/app/VoicePeer399;->heard:J

    return v5

    .line 170
    :cond_bf
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 171
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f2

    iget-boolean p0, v6, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-eqz p0, :cond_f2

    iget-boolean p0, v6, Lcom/kannova/app/VoicePeer399;->browserAccepted:Z

    if-eqz p0, :cond_f2

    iget-boolean p0, v6, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-nez p0, :cond_f2

    iget-wide v9, v6, Lcom/kannova/app/VoicePeer399;->offered:J

    sub-long v9, v7, v9

    const-wide/32 v11, 0xea60

    cmp-long p0, v9, v11

    if-gez p0, :cond_f2

    .line 173
    iput-boolean v5, v6, Lcom/kannova/app/VoicePeer399;->streaming:Z

    iput-wide v7, v6, Lcom/kannova/app/VoicePeer399;->started:J

    iput-wide v7, v6, Lcom/kannova/app/VoicePeer399;->heard:J

    .line 174
    const/4 p0, 0x0

    const/4 p1, -0x1

    invoke-direct {v6, v0, p0, p1}, Lcom/kannova/app/VoicePeer399;->browser(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p0

    if-nez p0, :cond_13e

    invoke-direct {v6, v5}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    goto :goto_13a

    .line 175
    :cond_f2
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_13a

    iget-boolean p0, v6, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-eqz p0, :cond_13a

    iget-boolean p0, v6, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-eqz p0, :cond_13a

    iget-wide p0, v6, Lcom/kannova/app/VoicePeer399;->started:J

    sub-long p0, v7, p0

    const-wide/32 v9, 0x927c0

    cmp-long p0, p0, v9

    if-gez p0, :cond_13a

    .line 176
    const-string p0, "seq"

    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 177
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_13e

    iget-object v0, v6, Lcom/kannova/app/VoicePeer399;->frames:Lcom/kannova/app/VoicePeerWire399$Frames;

    move-object v2, p0

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2, v7, v8, p1}, Lcom/kannova/app/VoicePeerWire399$Frames;->accept(IJLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13e

    .line 178
    iput-wide v7, v6, Lcom/kannova/app/VoicePeer399;->heard:J

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-direct {v6, v1, p1, p0}, Lcom/kannova/app/VoicePeer399;->browser(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p0

    if-nez p0, :cond_13e

    invoke-direct {v6, v5}, Lcom/kannova/app/VoicePeer399;->stop(Z)V
    :try_end_139
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_139} :catch_13c

    goto :goto_13d

    .line 175
    :cond_13a
    :goto_13a
    goto :goto_13e

    .line 167
    :cond_13b
    :goto_13b
    return v5

    .line 181
    :catch_13c
    move-exception p0

    :goto_13d
    nop

    .line 182
    :cond_13e
    :goto_13e
    return v5

    .line 152
    :cond_13f
    :goto_13f
    return v5

    .line 151
    :cond_140
    :goto_140
    return v2
.end method

.method private static requestPermission(Lcom/kannova/app/AirPanel;)V
    .registers 4

    .line 103
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Allow paired microphone permission?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 104
    const-string v1, "Android will ask for microphone permission. Granting it does not begin capture. Return to Air Remote settings and accept a TV offer separately."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 105
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string p0, "Request permission"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 111
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 103
    nop

    .line 111
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V

    .line 112
    return-void
.end method

.method private send(Ljava/lang/String;Z)Z
    .registers 5

    .line 126
    :try_start_0
    invoke-direct {p0, p1}, Lcom/kannova/app/VoicePeer399;->packet(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "offer"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    const-string p1, "origin"

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399;->origin:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_13
    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lcom/kannova/app/AirControl;->sendVoiceFrame(Ljava/lang/String;Z)Z

    move-result p1
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1d} :catch_1e

    return p1

    .line 127
    :catch_1e
    move-exception p1

    const/4 p1, 0x0

    return p1
.end method

.method private stop(Z)V
    .registers 4

    .line 143
    iget-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    .line 144
    const-string v1, "stop"

    if-eqz p1, :cond_f

    invoke-direct {p0, v1, v0}, Lcom/kannova/app/VoicePeer399;->send(Ljava/lang/String;Z)Z

    .line 145
    :cond_f
    iget-boolean p1, p0, Lcom/kannova/app/VoicePeer399;->tv:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_1c

    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    if-eqz p1, :cond_1c

    const/4 p1, -0x1

    invoke-direct {p0, v1, v0, p1}, Lcom/kannova/app/VoicePeer399;->browser(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 146
    :cond_1c
    sget-object p1, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399;->timer:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object p1, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    if-ne p1, p0, :cond_29

    sput-object v0, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;
    invoke-static {p0}, Lcom/kannova/app/Remote415;->update(Lcom/kannova/app/VoicePeer399;)V

    .line 147
    :cond_29
    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_40

    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_40

    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "Paired microphone stopped."

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 148
    :cond_40
    return-void
.end method

.method static stopBrowser(Lcom/kannova/app/GeckoBrowser;)V
    .registers 3

    .line 141
    sget-object v0, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    if-eqz v0, :cond_c

    iget-object v1, v0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    if-ne v1, p0, :cond_c

    const/4 p0, 0x1

    invoke-direct {v0, p0}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    :cond_c
    return-void
.end method

.method static stopControl(Lcom/kannova/app/AirControl;)V
    .registers 3

    .line 140
    sget-object v0, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    if-eqz v0, :cond_c

    iget-object v1, v0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    if-ne v1, p0, :cond_c

    const/4 p0, 0x1

    invoke-direct {v0, p0}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    :cond_c
    return-void
.end method


# virtual methods
.method synthetic lambda$7$com-kannova-app-VoicePeer399()V
    .registers 2

    .line 242
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return-void
.end method

.method synthetic lambda$8$com-kannova-app-VoicePeer399()V
    .registers 3

    .line 222
    iget-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-nez v0, :cond_f

    sget-object v0, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    if-ne v0, p0, :cond_f

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Phone microphone active. Reopen Air Remote settings to stop."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    :cond_f
    return-void
.end method
