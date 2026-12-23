.class final Lcom/kannova/app/VoicePeer399;
.super Ljava/lang/Object;
.source "VoicePeer399.java"


# static fields
.field private static final DISCORD:Ljava/lang/String; = "https://discord.com:443"

.field private static final MAIN:Landroid/os/Handler;

.field static final PERMISSION_CODE:I = 0x3f91

.field static volatile active:Lcom/kannova/app/VoicePeer399;

.field private static requesting:Lcom/kannova/app/MainActivity;


# instance fields
.field private final a:Lcom/kannova/app/MainActivity;

.field private final b:Lcom/kannova/app/GeckoBrowser;

.field private browserAccepted:Z

.field final connection:Lcom/kannova/app/AirLink;

.field final control:Lcom/kannova/app/AirControl;

.field private final frames:Lcom/kannova/app/VoicePeerWire399$Frames;

.field private heard:J

.field volatile muted415:Z

.field private final offered:J

.field private final origin:Ljava/lang/String;

.field private final port:Lorg/mozilla/geckoview/WebExtension$Port;

.field private pulse:J

.field private final sid:Ljava/lang/String;

.field private started:J

.field private volatile stopped:Z

.field volatile streaming:Z

.field private final timer:Ljava/lang/Runnable;

.field final tv:Z

.field private final url:Ljava/lang/String;

.field private waitingForSelection:Z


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

    .line 61
    return-void
.end method

.method private constructor <init>(Lcom/kannova/app/AirControl;ZLjava/lang/String;Ljava/lang/String;Lcom/kannova/app/GeckoBrowser;)V
    .registers 8

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/kannova/app/VoicePeer399;->offered:J

    .line 33
    new-instance v0, Lcom/kannova/app/VoicePeerWire399$Frames;

    invoke-direct {v0}, Lcom/kannova/app/VoicePeerWire399$Frames;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/VoicePeer399;->frames:Lcom/kannova/app/VoicePeerWire399$Frames;

    .line 34
    new-instance v0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/VoicePeer399;)V

    iput-object v0, p0, Lcom/kannova/app/VoicePeer399;->timer:Ljava/lang/Runnable;

    .line 40
    iput-object p1, p0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    iget-object v0, p1, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    iput-object v0, p0, Lcom/kannova/app/VoicePeer399;->connection:Lcom/kannova/app/AirLink;

    invoke-virtual {p1}, Lcom/kannova/app/AirControl;->voiceActivity()Lcom/kannova/app/MainActivity;

    move-result-object p1

    iput-object p1, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    iput-boolean p2, p0, Lcom/kannova/app/VoicePeer399;->tv:Z

    iput-object p3, p0, Lcom/kannova/app/VoicePeer399;->sid:Ljava/lang/String;

    iput-object p4, p0, Lcom/kannova/app/VoicePeer399;->origin:Ljava/lang/String;

    iput-object p5, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    const/4 p2, 0x0

    if-nez p1, :cond_32

    move-object p1, p2

    goto :goto_36

    :cond_32
    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    :goto_36
    iput-object p1, p0, Lcom/kannova/app/VoicePeer399;->url:Ljava/lang/String;

    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    if-nez p1, :cond_3d

    goto :goto_41

    :cond_3d
    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object p2, p1, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    :goto_41
    iput-object p2, p0, Lcom/kannova/app/VoicePeer399;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 41
    return-void
.end method

.method static approved(Lcom/kannova/app/AirControl;Ljava/lang/String;)Z
    .registers 5

    .line 65
    const/4 v0, 0x0

    if-eqz p0, :cond_4d

    iget-object v1, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    if-eqz v1, :cond_4d

    if-nez p1, :cond_a

    goto :goto_4d

    .line 66
    :cond_a
    iget-object v1, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    .line 67
    iget-object v2, v1, Lcom/kannova/app/AirLink;->micIdentity417:Ljava/lang/String;

    if-nez v2, :cond_17

    iget-object p0, v1, Lcom/kannova/app/AirLink;->temporaryVoice417:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 68
    :cond_17
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v1, v1, Lcom/kannova/app/AirLink;->micIdentity417:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "|"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->voiceActivity()Lcom/kannova/app/MainActivity;

    move-result-object v1

    .line 69
    const-string v2, "voice417"

    invoke-virtual {v1, v2, v0}, Lcom/kannova/app/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iget-boolean p0, p0, Lcom/kannova/app/AirControl;->receiver:Z

    if-eqz p0, :cond_41

    const-string p0, "receiver"

    goto :goto_43

    :cond_41
    const-string p0, "controller"

    :goto_43
    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 68
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 65
    :cond_4d
    :goto_4d
    return v0
.end method

.method private arm()V
    .registers 5

    .line 225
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

    .line 57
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

    .line 58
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

    .line 59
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

.method private begin()V
    .registers 7

    .line 172
    nop

    .line 173
    invoke-direct {p0}, Lcom/kannova/app/VoicePeer399;->current()Z

    move-result v0

    if-eqz v0, :cond_6e

    iget-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-nez v0, :cond_6e

    iget-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-nez v0, :cond_6e

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_6e

    .line 174
    :cond_18
    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/VoiceMicProbe399;->idleHardware(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_63

    invoke-static {}, Lcom/kannova/app/VoiceMicProbe399;->busy()Z

    move-result v0

    if-nez v0, :cond_63

    invoke-static {}, Lcom/kannova/app/VoiceSpeakerProbe399;->busy()Z

    move-result v0

    if-eqz v0, :cond_2e

    goto :goto_63

    .line 175
    :cond_2e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/kannova/app/VoicePeer399;->offered:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0xea60

    cmp-long v0, v2, v4

    if-ltz v0, :cond_40

    invoke-direct {p0, v1}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return-void

    .line 176
    :cond_40
    iput-boolean v1, p0, Lcom/kannova/app/VoicePeer399;->streaming:Z

    invoke-static {p0}, Lcom/kannova/app/Remote415;->update(Lcom/kannova/app/VoicePeer399;)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/kannova/app/VoicePeer399;->heard:J

    iput-wide v2, p0, Lcom/kannova/app/VoicePeer399;->started:J

    .line 177
    new-instance v0, Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda5;-><init>(Lcom/kannova/app/VoicePeer399;)V

    const-string v3, "Kannova-PairedMicrophone"

    invoke-direct {v0, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 178
    return-void

    .line 174
    :cond_63
    :goto_63
    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    const-string v2, "Phone audio hardware is busy. End other audio tests or calls."

    invoke-virtual {v0, v2}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return-void

    .line 173
    :cond_6e
    :goto_6e
    return-void
.end method

.method private browser(Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 8

    .line 314
    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    const/4 v1, 0x0

    if-eqz v0, :cond_7a

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->url:Ljava/lang/String;

    iget-object v2, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v2, v2, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7a

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->navReady()Z

    move-result v0

    if-eqz v0, :cond_7a

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-eqz v0, :cond_7a

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    iget-object v2, p0, Lcom/kannova/app/VoicePeer399;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-eq v0, v2, :cond_26

    goto :goto_7a

    .line 316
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

    .line 317
    const-string v2, "offer"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_64

    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->url:Ljava/lang/String;

    invoke-static {p1}, Lcom/kannova/app/VoicePolicy399;->discordCallDocument(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_64

    const-string p1, "adapter"

    const-string v2, "discord-named"

    invoke-virtual {v0, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v2, "label"

    iget-object v3, p0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    invoke-static {v3}, Lcom/kannova/app/VoicePeer399;->name(Lcom/kannova/app/AirControl;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 318
    :cond_64
    if-eqz p2, :cond_71

    const-string p1, "pcm"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "seq"

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 319
    :cond_71
    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/WebExtension$Port;->postMessage(Lorg/json/JSONObject;)V
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_76} :catch_78

    .line 320
    const/4 p1, 0x1

    return p1

    .line 321
    :catch_78
    move-exception p1

    return v1

    .line 314
    :cond_7a
    :goto_7a
    return v1
.end method

.method static browserReply(Lcom/kannova/app/GeckoBrowser;Lorg/json/JSONObject;)Z
    .registers 8

    .line 299
    const-string v0, "voice399"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 300
    :cond_a
    sget-object v1, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    const/4 v3, 0x1

    if-eqz v1, :cond_92

    iget-boolean v4, v1, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-eqz v4, :cond_92

    iget-object v4, v1, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    if-ne v4, p0, :cond_92

    invoke-direct {v1}, Lcom/kannova/app/VoicePeer399;->current()Z

    move-result p0

    if-eqz p0, :cond_92

    .line 301
    iget-object p0, v1, Lcom/kannova/app/VoicePeer399;->sid:Ljava/lang/String;

    const-string v4, "sid"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_92

    iget-object p0, v1, Lcom/kannova/app/VoicePeer399;->url:Ljava/lang/String;

    const-string v4, "url"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3a

    goto :goto_92

    .line 302
    :cond_3a
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 303
    const-string p1, "stop"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4a

    invoke-direct {v1, v3}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return v3

    .line 304
    :cond_4a
    const-string p1, "accepted"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_91

    iget-boolean p0, v1, Lcom/kannova/app/VoicePeer399;->browserAccepted:Z

    if-nez p0, :cond_91

    iget-boolean p0, v1, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-nez p0, :cond_91

    .line 305
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    iget-wide v4, v1, Lcom/kannova/app/VoicePeer399;->offered:J

    sub-long/2addr p0, v4

    const-wide/32 v4, 0xea60

    cmp-long p0, p0, v4

    if-gez p0, :cond_91

    .line 306
    iput-boolean v3, v1, Lcom/kannova/app/VoicePeer399;->browserAccepted:Z

    .line 307
    const-string p0, "offer"

    invoke-direct {v1, p0, v2}, Lcom/kannova/app/VoicePeer399;->send(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_7d

    invoke-direct {v1, v2}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    iget-object p0, v1, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    const-string p1, "Phone connection busy; retry."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_91

    .line 308
    :cond_7d
    iget-object p0, v1, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    const-string p1, "https://discord.com:443"

    iget-object v0, v1, Lcom/kannova/app/VoicePeer399;->origin:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8c

    const-string p1, "Phone input selected. Connecting\u2026"

    goto :goto_8e

    :cond_8c
    const-string p1, "Page accepted audio. Tap Microphone on your phone."

    :goto_8e
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 310
    :cond_91
    :goto_91
    return v3

    .line 301
    :cond_92
    :goto_92
    return v3
.end method

.method static busy(Lcom/kannova/app/MainActivity;)Z
    .registers 3

    .line 55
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

    .line 324
    const-string v0, "pcm"

    const/16 v1, 0x280

    new-array v2, v1, [S

    const/16 v3, 0x500

    new-array v3, v3, [B

    .line 326
    const/4 v4, 0x0

    const/4 v5, 0x0

    :try_start_c
    iget-boolean v6, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-nez v6, :cond_1ac

    iget-object v6, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v6}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v6

    if-nez v6, :cond_1a

    goto/16 :goto_1ac

    .line 327
    :cond_1a
    const/16 v6, 0x10

    const/4 v7, 0x2

    const/16 v8, 0x3e80

    invoke-static {v8, v6, v7}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v6
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_23} :catch_1dc
    .catchall {:try_start_c .. :try_end_23} :catchall_1be

    .line 328
    if-gtz v6, :cond_37

    .line 353
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 354
    nop

    .line 355
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 328
    return-void

    .line 329
    :cond_37
    :try_start_37
    new-instance v12, Landroid/media/AudioRecord;

    .line 330
    const/16 v7, 0x1400

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 329
    const/4 v7, 0x7

    const/16 v8, 0x3e80

    const/16 v9, 0x10

    const/4 v10, 0x2

    move-object v6, v12

    invoke-direct/range {v6 .. v11}, Landroid/media/AudioRecord;-><init>(IIIII)V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_49} :catch_1dc
    .catchall {:try_start_37 .. :try_end_49} :catchall_1be

    .line 331
    :try_start_49
    invoke-virtual {v12}, Landroid/media/AudioRecord;->getState()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_18b

    iget-boolean v5, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-nez v5, :cond_18b

    iget-object v5, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v5}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v5

    if-nez v5, :cond_5e

    goto/16 :goto_18b

    .line 332
    :cond_5e
    invoke-virtual {v12}, Landroid/media/AudioRecord;->startRecording()V

    invoke-virtual {v12}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v5

    const/4 v7, 0x3

    if-ne v5, v7, :cond_170

    iget-boolean v5, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-nez v5, :cond_170

    iget-object v5, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v5}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v5

    if-nez v5, :cond_76

    goto/16 :goto_170

    .line 333
    :cond_76
    const-string v5, "start"

    invoke-direct {p0, v5, v4}, Lcom/kannova/app/VoicePeer399;->send(Ljava/lang/String;Z)Z

    move-result v5
    :try_end_7c
    .catch Ljava/lang/Exception; {:try_start_49 .. :try_end_7c} :catch_1a9
    .catchall {:try_start_49 .. :try_end_7c} :catchall_1a6

    if-nez v5, :cond_99

    .line 353
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 354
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

    .line 355
    :goto_8e
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 333
    return-void

    .line 334
    :cond_99
    :try_start_99
    sget-object v5, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v7, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda13;

    invoke-direct {v7, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda13;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v5, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 335
    nop

    .line 336
    move v5, v4

    :goto_a5
    iget-boolean v7, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-nez v7, :cond_157

    const/16 v7, 0x3a98

    if-ge v5, v7, :cond_157

    iget-object v7, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v7}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v7

    if-eqz v7, :cond_157

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    iget-wide v9, p0, Lcom/kannova/app/VoicePeer399;->started:J

    sub-long/2addr v7, v9

    const-wide/32 v9, 0x927c0

    cmp-long v7, v7, v9

    if-ltz v7, :cond_c5

    .line 351
    goto/16 :goto_157

    .line 337
    :cond_c5
    nop

    .line 338
    move v7, v4

    :goto_c7
    if-ge v7, v1, :cond_11e

    iget-boolean v8, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-eqz v8, :cond_ce

    goto :goto_11e

    .line 339
    :cond_ce
    rsub-int v8, v7, 0x280

    invoke-virtual {v12, v2, v7, v8, v6}, Landroid/media/AudioRecord;->read([SIII)I

    move-result v8
    :try_end_d4
    .catch Ljava/lang/Exception; {:try_start_99 .. :try_end_d4} :catch_1a9
    .catchall {:try_start_99 .. :try_end_d4} :catchall_1a6

    .line 340
    if-gez v8, :cond_f1

    .line 353
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 354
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

    .line 355
    :goto_e6
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 340
    return-void

    .line 341
    :cond_f1
    if-nez v8, :cond_11c

    :try_start_f3
    iget-object v8, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v8}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v8
    :try_end_f9
    .catch Ljava/lang/Exception; {:try_start_f3 .. :try_end_f9} :catch_1a9
    .catchall {:try_start_f3 .. :try_end_f9} :catchall_1a6

    if-nez v8, :cond_116

    .line 353
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 354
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

    .line 355
    :goto_10b
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 341
    return-void

    :cond_116
    const-wide/16 v8, 0x5

    :try_start_118
    invoke-static {v8, v9}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_c7

    .line 342
    :cond_11c
    add-int/2addr v7, v8

    goto :goto_c7

    .line 344
    :cond_11e
    :goto_11e
    iget-boolean v8, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-nez v8, :cond_157

    if-ne v7, v1, :cond_157

    iget-object v7, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v7}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v7

    if-nez v7, :cond_12d

    goto :goto_157

    .line 345
    :cond_12d
    iget-boolean v7, p0, Lcom/kannova/app/VoicePeer399;->muted415:Z

    if-eqz v7, :cond_134

    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    .line 346
    :cond_134
    invoke-static {v2, v3}, Lcom/kannova/app/VoicePeerWire399;->encode([S[B)V

    .line 347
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

    .line 349
    iget-object v7, p0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5, v6}, Lcom/kannova/app/AirControl;->sendVoiceFrame(Ljava/lang/String;Z)Z
    :try_end_154
    .catch Ljava/lang/Exception; {:try_start_118 .. :try_end_154} :catch_1a9
    .catchall {:try_start_118 .. :try_end_154} :catchall_1a6

    move v5, v9

    goto/16 :goto_a5

    .line 353
    :cond_157
    :goto_157
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 354
    :try_start_15d
    invoke-virtual {v12}, Landroid/media/AudioRecord;->stop()V
    :try_end_160
    .catch Ljava/lang/RuntimeException; {:try_start_15d .. :try_end_160} :catch_161

    goto :goto_162

    :catch_161
    move-exception v0

    :goto_162
    :try_start_162
    invoke-virtual {v12}, Landroid/media/AudioRecord;->release()V
    :try_end_165
    .catch Ljava/lang/RuntimeException; {:try_start_162 .. :try_end_165} :catch_166

    goto :goto_167

    :catch_166
    move-exception v0

    .line 355
    :goto_167
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;-><init>(Lcom/kannova/app/VoicePeer399;)V

    goto/16 :goto_1f6

    .line 353
    :cond_170
    :goto_170
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 354
    :try_start_176
    invoke-virtual {v12}, Landroid/media/AudioRecord;->stop()V
    :try_end_179
    .catch Ljava/lang/RuntimeException; {:try_start_176 .. :try_end_179} :catch_17a

    goto :goto_17b

    :catch_17a
    move-exception v0

    :goto_17b
    :try_start_17b
    invoke-virtual {v12}, Landroid/media/AudioRecord;->release()V
    :try_end_17e
    .catch Ljava/lang/RuntimeException; {:try_start_17b .. :try_end_17e} :catch_17f

    goto :goto_180

    :catch_17f
    move-exception v0

    .line 355
    :goto_180
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 332
    return-void

    .line 353
    :cond_18b
    :goto_18b
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 354
    :try_start_191
    invoke-virtual {v12}, Landroid/media/AudioRecord;->stop()V
    :try_end_194
    .catch Ljava/lang/RuntimeException; {:try_start_191 .. :try_end_194} :catch_195

    goto :goto_196

    :catch_195
    move-exception v0

    :goto_196
    :try_start_196
    invoke-virtual {v12}, Landroid/media/AudioRecord;->release()V
    :try_end_199
    .catch Ljava/lang/RuntimeException; {:try_start_196 .. :try_end_199} :catch_19a

    goto :goto_19b

    :catch_19a
    move-exception v0

    .line 355
    :goto_19b
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 331
    return-void

    .line 352
    :catchall_1a6
    move-exception v0

    move-object v5, v12

    goto :goto_1bf

    .line 351
    :catch_1a9
    move-exception v0

    .line 353
    move-object v5, v12

    goto :goto_1dd

    :cond_1ac
    :goto_1ac
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 354
    nop

    .line 355
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 326
    return-void

    .line 352
    :catchall_1be
    move-exception v0

    .line 353
    :goto_1bf
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 354
    if-eqz v5, :cond_1d1

    :try_start_1c7
    invoke-virtual {v5}, Landroid/media/AudioRecord;->stop()V
    :try_end_1ca
    .catch Ljava/lang/RuntimeException; {:try_start_1c7 .. :try_end_1ca} :catch_1cb

    goto :goto_1cc

    :catch_1cb
    move-exception v1

    :goto_1cc
    :try_start_1cc
    invoke-virtual {v5}, Landroid/media/AudioRecord;->release()V
    :try_end_1cf
    .catch Ljava/lang/RuntimeException; {:try_start_1cc .. :try_end_1cf} :catch_1d0

    goto :goto_1d1

    :catch_1d0
    move-exception v1

    .line 355
    :cond_1d1
    :goto_1d1
    sget-object v1, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;-><init>(Lcom/kannova/app/VoicePeer399;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 356
    throw v0

    .line 351
    :catch_1dc
    move-exception v0

    .line 353
    :goto_1dd
    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([SS)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 354
    if-eqz v5, :cond_1ef

    :try_start_1e5
    invoke-virtual {v5}, Landroid/media/AudioRecord;->stop()V
    :try_end_1e8
    .catch Ljava/lang/RuntimeException; {:try_start_1e5 .. :try_end_1e8} :catch_1e9

    goto :goto_1ea

    :catch_1e9
    move-exception v0

    :goto_1ea
    :try_start_1ea
    invoke-virtual {v5}, Landroid/media/AudioRecord;->release()V
    :try_end_1ed
    .catch Ljava/lang/RuntimeException; {:try_start_1ea .. :try_end_1ed} :catch_1ee

    goto :goto_1ef

    :catch_1ee
    move-exception v0

    .line 355
    :cond_1ef
    :goto_1ef
    sget-object v0, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda12;-><init>(Lcom/kannova/app/VoicePeer399;)V

    :goto_1f6
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 357
    return-void
.end method

.method private check()V
    .registers 9

    .line 227
    invoke-direct {p0}, Lcom/kannova/app/VoicePeer399;->current()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_b

    invoke-direct {p0, v1}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return-void

    .line 228
    :cond_b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 229
    iget-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-nez v0, :cond_1e

    iget-wide v4, p0, Lcom/kannova/app/VoicePeer399;->offered:J

    sub-long v4, v2, v4

    const-wide/32 v6, 0xea60

    cmp-long v0, v4, v6

    if-gez v0, :cond_43

    .line 230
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

    .line 231
    :cond_43
    invoke-direct {p0, v1}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return-void

    .line 233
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

    .line 234
    :cond_60
    invoke-direct {p0}, Lcom/kannova/app/VoicePeer399;->arm()V

    .line 235
    return-void
.end method

.method static choosePhone(Lcom/kannova/app/AirPanel;)V
    .registers 5

    .line 156
    invoke-static {p0}, Lcom/kannova/app/VoiceCompanion399;->eligible(Lcom/kannova/app/AirPanel;)Z

    move-result v0

    if-eqz v0, :cond_92

    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    invoke-static {v0}, Lcom/kannova/app/VoicePeer399;->eligible(Lcom/kannova/app/AirControl;)Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_92

    .line 157
    :cond_10
    sget-object v0, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    .line 158
    const/4 v1, 0x1

    if-eqz v0, :cond_23

    iget-object v2, v0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    iget-object v3, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    if-ne v2, v3, :cond_23

    iget-boolean v2, v0, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-eqz v2, :cond_23

    invoke-direct {v0, v1}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return-void

    .line 159
    :cond_23
    iget-object v2, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v2}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v2

    if-nez v2, :cond_2f

    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->requestPermission(Lcom/kannova/app/AirPanel;)V

    return-void

    .line 160
    :cond_2f
    if-nez v0, :cond_35

    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->requestDiscord(Lcom/kannova/app/AirPanel;)V

    return-void

    .line 161
    :cond_35
    iget-object v2, v0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    iget-object v3, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    if-ne v2, v3, :cond_91

    iget-boolean v2, v0, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-nez v2, :cond_91

    invoke-direct {v0}, Lcom/kannova/app/VoicePeer399;->current()Z

    move-result v2

    if-nez v2, :cond_46

    goto :goto_91

    .line 162
    :cond_46
    iget-boolean v2, v0, Lcom/kannova/app/VoicePeer399;->waitingForSelection:Z

    if-eqz v2, :cond_4e

    invoke-direct {v0, v1}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return-void

    .line 163
    :cond_4e
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object p0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p0, "Send live phone microphone?"

    invoke-virtual {v1, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 164
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Send live microphone audio over the encrypted Air Remote connection to the approved TV page at "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/kannova/app/VoicePeer399;->origin:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 165
    const-string v2, ". That page may transmit the stream to other call participants. Stops if Kannova leaves the foreground, the connection ends, or you stop the microphone. No audio is stored."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 164
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 166
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;

    invoke-direct {v1, v0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/VoicePeer399;)V

    const-string v0, "Start microphone"

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 169
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 163
    nop

    .line 169
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V

    .line 170
    return-void

    .line 161
    :cond_91
    :goto_91
    return-void

    .line 156
    :cond_92
    :goto_92
    return-void
.end method

.method static chooseTV(Lcom/kannova/app/MainActivity;)V
    .registers 14

    .line 118
    iget-object v3, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    .line 119
    sget-object v0, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    .line 120
    invoke-static {v3}, Lcom/kannova/app/VoicePeer399;->eligible(Lcom/kannova/app/AirControl;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v4, 0x1

    const-string v5, "https://discord.com:443"

    if-eqz v1, :cond_31

    iget-boolean v1, p0, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v1, :cond_31

    iget-boolean v1, v3, Lcom/kannova/app/AirControl;->receiver:Z

    if-eqz v1, :cond_31

    invoke-static {v3, v5}, Lcom/kannova/app/VoicePeer399;->approved(Lcom/kannova/app/AirControl;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_31

    .line 121
    invoke-static {v3, v2}, Lcom/kannova/app/VoicePeer399;->remember(Lcom/kannova/app/AirControl;Ljava/lang/String;)V

    .line 122
    if-eqz v0, :cond_28

    iget-object v1, v0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    if-ne v1, p0, :cond_28

    invoke-direct {v0, v4}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    .line 123
    :cond_28
    invoke-static {v3}, Lcom/kannova/app/VoicePeer399;->refresh(Lcom/kannova/app/AirControl;)V

    const-string v0, "Phone microphone unpaired. Air Remote stays connected."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 125
    :cond_31
    if-eqz v0, :cond_3b

    iget-object v1, v0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    if-ne v1, p0, :cond_3b

    invoke-direct {v0, v4}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return-void

    .line 126
    :cond_3b
    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->availableTV(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_47

    const-string v0, "Connect Air Remote and open a secure page."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 127
    :cond_47
    iget-object v4, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v6, v4, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v6}, Lcom/kannova/app/VoicePolicy399;->secureOrigin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 128
    iget-object v8, v3, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    .line 129
    invoke-static {v6}, Lcom/kannova/app/VoicePolicy399;->discordCallDocument(Ljava/lang/String;)Z

    move-result v9

    .line 130
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_63

    if-nez v9, :cond_63

    const-string v0, "Open a Discord channel before pairing."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 131
    :cond_63
    if-eqz v9, :cond_92

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Allow "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/kannova/app/VoicePeer399;->name(Lcom/kannova/app/AirControl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " as a separate input on discord.com? "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 132
    iget-object v1, v8, Lcom/kannova/app/AirLink;->micIdentity417:Ljava/lang/String;

    if-nez v1, :cond_81

    const-string v1, "This approval lasts for this connection."

    goto :goto_83

    :cond_81
    const-string v1, "Remember this phone until you unpair it."

    :goto_83
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 133
    const-string v1, " Tap Microphone on the phone and select it in Discord. Default keeps the TV mic. Audio stops on exit, disconnect or after 10 minutes."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a7

    .line 134
    :cond_92
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Offer your paired phone as a live audio source to this document at "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 135
    const-string v1, ". The page must request the stream and your phone must approve. Stops on leaving the page or app, disconnect, or after 10 minutes."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 134
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 131
    :goto_a7
    nop

    .line 136
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-eqz v9, :cond_b2

    const-string v5, "Pair phone microphone?"

    goto :goto_b4

    :cond_b2
    const-string v5, "Allow paired phone microphone?"

    :goto_b4
    invoke-virtual {v1, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 137
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 138
    const-string v1, "Cancel"

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v10

    if-eqz v9, :cond_c7

    const-string v0, "Pair microphone"

    goto :goto_c9

    :cond_c7
    const-string v0, "Offer microphone"

    :goto_c9
    move-object v11, v0

    new-instance v12, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda1;

    move-object v0, v12

    move-object v1, p0

    move-object v2, v4

    move-object v4, v8

    move-object v5, v6

    move v6, v9

    invoke-direct/range {v0 .. v7}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/MainActivity;Lcom/kannova/app/GeckoBrowser;Lcom/kannova/app/AirControl;Lcom/kannova/app/AirLink;Ljava/lang/String;ZLjava/lang/String;)V

    invoke-virtual {v10, v11, v12}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 145
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 136
    nop

    .line 146
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V

    .line 147
    return-void
.end method

.method private current()Z
    .registers 3

    .line 51
    sget-object v0, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    if-ne v0, p0, :cond_7e

    iget-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-nez v0, :cond_7e

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    invoke-static {v0}, Lcom/kannova/app/VoicePeer399;->eligible(Lcom/kannova/app/AirControl;)Z

    move-result v0

    if-eqz v0, :cond_7e

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    iget-object v0, v0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399;->connection:Lcom/kannova/app/AirLink;

    if-ne v0, v1, :cond_7e

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->tv:Z

    iget-boolean v1, p0, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-ne v0, v1, :cond_7e

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    iget-boolean v0, v0, Lcom/kannova/app/AirControl;->receiver:Z

    iget-boolean v1, p0, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-ne v0, v1, :cond_7e

    .line 52
    iget-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-eqz v0, :cond_7c

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    if-ne v0, v1, :cond_7e

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_7e

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-boolean v0, v0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-nez v0, :cond_7e

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/kannova/app/GeckoBrowser;->protectedPage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7e

    .line 53
    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->navReady()Z

    move-result v0

    if-eqz v0, :cond_7e

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-eqz v0, :cond_7e

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-ne v0, v1, :cond_7e

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->url:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7e

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->url:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, v1, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7e

    .line 51
    :cond_7c
    const/4 v0, 0x1

    return v0

    :cond_7e
    const/4 v0, 0x0

    return v0
.end method

.method private static eligible(Lcom/kannova/app/AirControl;)Z
    .registers 4

    .line 44
    const/4 v0, 0x0

    if-eqz p0, :cond_35

    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->voiceReady()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_35

    .line 45
    :cond_10
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->voiceActivity()Lcom/kannova/app/MainActivity;

    move-result-object v1

    .line 46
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

    .line 44
    :cond_35
    :goto_35
    return v0
.end method

.method static synthetic lambda$1(Lcom/kannova/app/MainActivity;)V
    .registers 1

    .line 88
    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->resumeAudio(Lcom/kannova/app/MainActivity;)V

    return-void
.end method

.method static synthetic lambda$10(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirLink;Lcom/kannova/app/AirPanel;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .registers 6

    .line 193
    instance-of p5, p4, Landroid/app/AlertDialog;

    if-eqz p5, :cond_2a

    check-cast p4, Landroid/app/AlertDialog;

    invoke-static {p4}, Lcom/kannova/app/VoicePeer399;->local(Landroid/app/AlertDialog;)Z

    move-result p4

    if-eqz p4, :cond_2a

    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->eligible(Lcom/kannova/app/AirControl;)Z

    move-result p4

    if-eqz p4, :cond_2a

    iget-object p4, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    if-ne p4, p1, :cond_2a

    sget-object p1, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    if-nez p1, :cond_2a

    iget-object p1, p2, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-static {p1}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_2a

    .line 194
    const-string p1, "https://discord.com:443"

    invoke-static {p0, p1}, Lcom/kannova/app/VoicePeer399;->remember(Lcom/kannova/app/AirControl;Ljava/lang/String;)V

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 196
    :cond_2a
    return-void
.end method

.method static synthetic lambda$11(Lcom/kannova/app/AirPanel;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 202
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

    .line 203
    :cond_21
    iget-object p1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    sput-object p1, Lcom/kannova/app/VoicePeer399;->requesting:Lcom/kannova/app/MainActivity;

    .line 204
    sget-object p1, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    new-instance p2, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda11;

    invoke-direct {p2, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda11;-><init>(Lcom/kannova/app/AirPanel;)V

    const-wide/32 v0, 0xea60

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 205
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

    .line 206
    :catch_40
    move-exception p0

    const/4 p0, 0x0

    sput-object p0, Lcom/kannova/app/VoicePeer399;->requesting:Lcom/kannova/app/MainActivity;

    .line 207
    :goto_44
    return-void

    .line 202
    :cond_45
    :goto_45
    return-void
.end method

.method static synthetic lambda$12(Lcom/kannova/app/AirPanel;)V
    .registers 2

    .line 204
    sget-object v0, Lcom/kannova/app/VoicePeer399;->requesting:Lcom/kannova/app/MainActivity;

    iget-object p0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    if-ne v0, p0, :cond_9

    const/4 p0, 0x0

    sput-object p0, Lcom/kannova/app/VoicePeer399;->requesting:Lcom/kannova/app/MainActivity;

    :cond_9
    return-void
.end method

.method static synthetic lambda$2(Lcom/kannova/app/MainActivity;)V
    .registers 1

    .line 89
    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->output(Lcom/kannova/app/MainActivity;)V

    return-void
.end method

.method static synthetic lambda$3(Lcom/kannova/app/MainActivity;)V
    .registers 1

    .line 93
    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->chooseTV(Lcom/kannova/app/MainActivity;)V

    return-void
.end method

.method static synthetic lambda$4(Lcom/kannova/app/MainActivity;)V
    .registers 1

    .line 96
    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->chooseTV(Lcom/kannova/app/MainActivity;)V

    return-void
.end method

.method static synthetic lambda$5(Lcom/kannova/app/MainActivity;Lcom/kannova/app/GeckoBrowser;Lcom/kannova/app/AirControl;Lcom/kannova/app/AirLink;Ljava/lang/String;ZLjava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 15

    .line 139
    instance-of p8, p7, Landroid/app/AlertDialog;

    if-eqz p8, :cond_66

    check-cast p7, Landroid/app/AlertDialog;

    invoke-static {p7}, Lcom/kannova/app/VoicePeer399;->local(Landroid/app/AlertDialog;)Z

    move-result p7

    if-eqz p7, :cond_66

    sget-object p7, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    if-nez p7, :cond_66

    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->availableTV(Lcom/kannova/app/MainActivity;)Z

    move-result p7

    if-eqz p7, :cond_66

    iget-object p7, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-ne p7, p1, :cond_66

    .line 140
    iget-object p7, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    if-ne p7, p2, :cond_66

    iget-object p7, p2, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    if-ne p7, p3, :cond_66

    iget-object p3, p1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {p4, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_2b

    goto :goto_66

    .line 141
    :cond_2b
    if-eqz p5, :cond_39

    invoke-static {p2, p6}, Lcom/kannova/app/VoicePeer399;->remember(Lcom/kannova/app/AirControl;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/kannova/app/VoicePeer399;->refresh(Lcom/kannova/app/AirControl;)V

    const-string p1, "Paired. Tap Microphone on your phone."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 142
    :cond_39
    new-instance p3, Lcom/kannova/app/VoicePeer399;

    const/4 v2, 0x1

    invoke-static {}, Lcom/kannova/app/VoicePeerWire399;->lease()Ljava/lang/String;

    move-result-object v3

    move-object v0, p3

    move-object v1, p2

    move-object v4, p6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/kannova/app/VoicePeer399;-><init>(Lcom/kannova/app/AirControl;ZLjava/lang/String;Ljava/lang/String;Lcom/kannova/app/GeckoBrowser;)V

    sput-object p3, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    .line 143
    const/4 p1, 0x0

    const/4 p2, -0x1

    const-string p4, "offer"

    invoke-direct {p3, p4, p1, p2}, Lcom/kannova/app/VoicePeer399;->browser(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_5d

    const/4 p1, 0x0

    invoke-direct {p3, p1}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    const-string p1, "Current page unavailable. Retry."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 144
    :cond_5d
    invoke-direct {p3}, Lcom/kannova/app/VoicePeer399;->arm()V

    const-string p1, "Choose the paired microphone in the current compatible page."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 145
    return-void

    .line 140
    :cond_66
    :goto_66
    return-void
.end method

.method static synthetic lambda$6(Lcom/kannova/app/AirPanel;)V
    .registers 1

    .line 153
    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->choosePhone(Lcom/kannova/app/AirPanel;)V

    return-void
.end method

.method static synthetic lambda$7(Lcom/kannova/app/VoicePeer399;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 167
    instance-of p2, p1, Landroid/app/AlertDialog;

    if-eqz p2, :cond_23

    check-cast p1, Landroid/app/AlertDialog;

    invoke-static {p1}, Lcom/kannova/app/VoicePeer399;->local(Landroid/app/AlertDialog;)Z

    move-result p1

    if-eqz p1, :cond_23

    invoke-direct {p0}, Lcom/kannova/app/VoicePeer399;->current()Z

    move-result p1

    if-eqz p1, :cond_23

    iget-boolean p1, p0, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-nez p1, :cond_23

    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-static {p1}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result p1

    if-nez p1, :cond_1f

    goto :goto_23

    .line 168
    :cond_1f
    invoke-direct {p0}, Lcom/kannova/app/VoicePeer399;->begin()V

    .line 169
    return-void

    .line 167
    :cond_23
    :goto_23
    return-void
.end method

.method static synthetic lambda$9(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirPanel;Lcom/kannova/app/AirLink;)V
    .registers 9

    .line 183
    sget-object v0, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    if-nez v0, :cond_49

    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->eligible(Lcom/kannova/app/AirControl;)Z

    move-result v0

    if-eqz v0, :cond_49

    iget-object v0, p1, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/VoicePeer399;->permitted(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_49

    iget-object v0, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    if-ne v0, p2, :cond_49

    invoke-static {p1}, Lcom/kannova/app/VoiceCompanion399;->eligible(Lcom/kannova/app/AirPanel;)Z

    move-result p2

    if-nez p2, :cond_1d

    goto :goto_49

    .line 184
    :cond_1d
    new-instance p2, Lcom/kannova/app/VoicePeer399;

    invoke-static {}, Lcom/kannova/app/VoicePeerWire399;->lease()Ljava/lang/String;

    move-result-object v3

    const-string v4, "https://discord.com:443"

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p2

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/kannova/app/VoicePeer399;-><init>(Lcom/kannova/app/AirControl;ZLjava/lang/String;Ljava/lang/String;Lcom/kannova/app/GeckoBrowser;)V

    .line 185
    sput-object p2, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    const/4 p0, 0x1

    iput-boolean p0, p2, Lcom/kannova/app/VoicePeer399;->waitingForSelection:Z

    .line 186
    const-string p0, "request"

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/kannova/app/VoicePeer399;->send(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_3e

    invoke-direct {p2, v0}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return-void

    .line 187
    :cond_3e
    invoke-direct {p2}, Lcom/kannova/app/VoicePeer399;->arm()V

    iget-object p0, p1, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    const-string p1, "Waiting for Discord input selection. Tap again to cancel."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 188
    return-void

    .line 183
    :cond_49
    :goto_49
    return-void
.end method

.method private static local(Landroid/app/AlertDialog;)Z
    .registers 2

    .line 48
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

.method private static name(Lcom/kannova/app/AirControl;)Ljava/lang/String;
    .registers 2

    .line 78
    iget-object v0, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    goto :goto_a

    :cond_6
    iget-object p0, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    iget-object p0, p0, Lcom/kannova/app/AirLink;->micName417:Ljava/lang/String;

    .line 79
    :goto_a
    if-eqz p0, :cond_12

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    :cond_12
    const-string p0, "Phone"

    :cond_14
    return-object p0
.end method

.method private static output(Lcom/kannova/app/MainActivity;)V
    .registers 3

    .line 110
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1e

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    if-eqz v0, :cond_1e

    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->availableTV(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 111
    iget-object p0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->voice399:Lcom/kannova/app/VoiceControl399;

    invoke-virtual {p0}, Lcom/kannova/app/VoiceControl399;->chooseRoute()V

    return-void

    .line 113
    :cond_1e
    const-string v0, "Discord uses TV audio. Select Speakers or Audio system in your TV sound settings."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 114
    :try_start_23
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.SOUND_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_2d
    .catch Ljava/lang/RuntimeException; {:try_start_23 .. :try_end_2d} :catch_2e

    goto :goto_34

    .line 115
    :catch_2e
    move-exception v0

    const-string v0, "Use TV Quick Settings to choose Speakers or Audio system."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 116
    :goto_34
    return-void
.end method

.method private packet(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 219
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

    .line 210
    const/16 v0, 0x3f91

    const/4 v1, 0x0

    if-eq p1, v0, :cond_6

    return v1

    .line 211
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

    .line 212
    if-eqz p1, :cond_3c

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_3c

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_3c

    .line 213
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

    .line 214
    :cond_32
    if-eqz v1, :cond_37

    const-string p1, "Microphone permission granted. Tap Microphone to connect."

    goto :goto_39

    :cond_37
    const-string p1, "Microphone permission was not granted."

    :goto_39
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 216
    :cond_3c
    return v0
.end method

.method private static permitted(Lcom/kannova/app/MainActivity;)Z
    .registers 2

    .line 49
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

    .line 149
    invoke-static {p0}, Lcom/kannova/app/VoiceCompanion399;->eligible(Lcom/kannova/app/AirPanel;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 150
    :cond_7
    sget-object v0, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    .line 151
    if-eqz v0, :cond_18

    iget-object v1, v0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    iget-object v2, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    if-ne v1, v2, :cond_18

    iget-boolean v1, v0, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-eqz v1, :cond_18

    const-string v0, "Stop phone microphone"

    goto :goto_30

    .line 152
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

    .line 151
    :goto_30
    nop

    .line 153
    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda14;-><init>(Lcom/kannova/app/AirPanel;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lcom/kannova/app/AirPanel;->trustAction(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 154
    return-void
.end method

.method static receive(Lcom/kannova/app/AirControl;Ljava/lang/String;)Z
    .registers 20

    .line 247
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "start"

    const-string v3, "pcm"

    if-eqz v1, :cond_209

    const-string v4, "{\"op\":\"voice399\""

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_14

    goto/16 :goto_209

    .line 248
    :cond_14
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x800

    const/4 v8, 0x1

    if-gt v4, v5, :cond_208

    invoke-static/range {p0 .. p0}, Lcom/kannova/app/VoicePeer399;->eligible(Lcom/kannova/app/AirControl;)Z

    move-result v4

    if-nez v4, :cond_25

    goto/16 :goto_208

    .line 250
    :cond_25
    :try_start_25
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 251
    const-string v1, "voice399"

    const-string v5, "op"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_39

    return v8

    .line 252
    :cond_39
    const-string v1, "kind"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v5, "sid"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 253
    invoke-static {v5}, Lcom/kannova/app/VoicePeerWire399;->leaseOk(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_4c

    return v8

    .line 254
    :cond_4c
    invoke-virtual/range {p0 .. p0}, Lcom/kannova/app/AirControl;->voiceActivity()Lcom/kannova/app/MainActivity;

    move-result-object v9

    .line 255
    sget-object v10, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    .line 256
    const-string v6, "request"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_58} :catch_205

    const/4 v11, -0x1

    const/4 v12, 0x0

    const-string v13, "unavailable"

    const-string v14, "offer"

    const-string v15, "https://discord.com:443"

    if-eqz v6, :cond_c7

    :try_start_62
    iget-boolean v6, v9, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v6, :cond_c7

    iget-boolean v6, v0, Lcom/kannova/app/AirControl;->receiver:Z

    if-eqz v6, :cond_c7

    .line 257
    new-instance v6, Lcom/kannova/app/VoicePeer399;

    const-string v16, "https://discord.com:443"

    iget-object v4, v9, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    const/4 v3, 0x1

    move-object v1, v6

    move-object/from16 v2, p0

    move-object/from16 v17, v4

    move-object v4, v5

    move-object/from16 v5, v16

    move-object v7, v6

    move-object/from16 v6, v17

    invoke-direct/range {v1 .. v6}, Lcom/kannova/app/VoicePeer399;-><init>(Lcom/kannova/app/AirControl;ZLjava/lang/String;Ljava/lang/String;Lcom/kannova/app/GeckoBrowser;)V

    .line 258
    if-nez v10, :cond_c2

    invoke-static {v9}, Lcom/kannova/app/VoicePeer399;->availableTV(Lcom/kannova/app/MainActivity;)Z

    move-result v1

    if-eqz v1, :cond_c2

    invoke-static {v0, v15}, Lcom/kannova/app/VoicePeer399;->approved(Lcom/kannova/app/AirControl;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c2

    iget-object v1, v9, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v1}, Lcom/kannova/app/VoicePolicy399;->discordCallDocument(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_96

    goto :goto_c2

    .line 261
    :cond_96
    sput-object v7, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    .line 262
    invoke-direct {v7, v14, v12, v11}, Lcom/kannova/app/VoicePeer399;->browser(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_a2

    invoke-direct {v7, v8}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return v8

    .line 263
    :cond_a2
    invoke-direct {v7}, Lcom/kannova/app/VoicePeer399;->arm()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Discord \u2192 Voice & Video \u2192 Input device \u2192 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p0 .. p0}, Lcom/kannova/app/VoicePeer399;->name(Lcom/kannova/app/AirControl;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (Kannova)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 264
    return v8

    .line 259
    :cond_c2
    :goto_c2
    const/4 v0, 0x0

    invoke-direct {v7, v13, v0}, Lcom/kannova/app/VoicePeer399;->send(Ljava/lang/String;Z)Z
    :try_end_c6
    .catch Ljava/lang/Exception; {:try_start_62 .. :try_end_c6} :catch_205

    return v8

    .line 266
    :cond_c7
    const-string v6, "origin"

    if-eqz v10, :cond_112

    :try_start_cb
    iget-boolean v7, v10, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-nez v7, :cond_112

    iget-boolean v7, v10, Lcom/kannova/app/VoicePeer399;->waitingForSelection:Z

    if-eqz v7, :cond_112

    iget-object v7, v10, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    if-ne v7, v0, :cond_112

    iget-object v7, v10, Lcom/kannova/app/VoicePeer399;->sid:Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_112

    invoke-direct {v10}, Lcom/kannova/app/VoicePeer399;->current()Z

    move-result v7

    if-eqz v7, :cond_112

    .line 267
    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_f5

    const/4 v0, 0x0

    invoke-direct {v10, v0}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    const-string v0, "On TV, open Discord \u2192 Air Remote \u2192 Pair phone microphone."

    invoke-virtual {v9, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return v8

    .line 268
    :cond_f5
    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_112

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_112

    invoke-static {v0, v15}, Lcom/kannova/app/VoicePeer399;->approved(Lcom/kannova/app/AirControl;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_112

    .line 269
    const/4 v0, 0x0

    iput-boolean v0, v10, Lcom/kannova/app/VoicePeer399;->waitingForSelection:Z

    invoke-direct {v10}, Lcom/kannova/app/VoicePeer399;->begin()V

    return v8

    .line 272
    :cond_112
    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_150

    iget-boolean v7, v9, Lcom/kannova/app/MainActivity;->tv:Z

    if-nez v7, :cond_150

    iget-boolean v7, v0, Lcom/kannova/app/AirControl;->receiver:Z

    if-nez v7, :cond_150

    if-nez v10, :cond_150

    .line 273
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 274
    invoke-virtual {v15, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14f

    invoke-static {v6}, Lcom/kannova/app/VoicePolicy399;->secureOrigin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_137

    goto :goto_14f

    .line 275
    :cond_137
    new-instance v7, Lcom/kannova/app/VoicePeer399;

    const/4 v3, 0x0

    const/4 v10, 0x0

    move-object v1, v7

    move-object/from16 v2, p0

    move-object v4, v5

    move-object v5, v6

    move-object v6, v10

    invoke-direct/range {v1 .. v6}, Lcom/kannova/app/VoicePeer399;-><init>(Lcom/kannova/app/AirControl;ZLjava/lang/String;Ljava/lang/String;Lcom/kannova/app/GeckoBrowser;)V

    sput-object v7, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    invoke-direct {v7}, Lcom/kannova/app/VoicePeer399;->arm()V

    .line 276
    const-string v0, "TV requests a microphone. Open Air Remote settings to accept or ignore."

    invoke-virtual {v9, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 277
    return v8

    .line 274
    :cond_14f
    :goto_14f
    return v8

    .line 279
    :cond_150
    if-eqz v10, :cond_204

    iget-object v6, v10, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    if-ne v6, v0, :cond_204

    invoke-direct {v10}, Lcom/kannova/app/VoicePeer399;->current()Z

    move-result v0

    if-eqz v0, :cond_204

    iget-object v0, v10, Lcom/kannova/app/VoicePeer399;->sid:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_166

    goto/16 :goto_204

    .line 280
    :cond_166
    const-string v0, "stop"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_173

    const/4 v0, 0x0

    invoke-direct {v10, v0}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return v8

    .line 281
    :cond_173
    const-string v0, "pulse"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18a

    iget-boolean v0, v10, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-nez v0, :cond_18a

    iget-boolean v0, v10, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-eqz v0, :cond_18a

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, v10, Lcom/kannova/app/VoicePeer399;->heard:J

    return v8

    .line 282
    :cond_18a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 283
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1bb

    iget-boolean v0, v10, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-eqz v0, :cond_1bb

    iget-boolean v0, v10, Lcom/kannova/app/VoicePeer399;->browserAccepted:Z

    if-eqz v0, :cond_1bb

    iget-boolean v0, v10, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-nez v0, :cond_1bb

    iget-wide v13, v10, Lcom/kannova/app/VoicePeer399;->offered:J

    sub-long v13, v5, v13

    const-wide/32 v15, 0xea60

    cmp-long v0, v13, v15

    if-gez v0, :cond_1bb

    .line 285
    iput-boolean v8, v10, Lcom/kannova/app/VoicePeer399;->streaming:Z

    iput-wide v5, v10, Lcom/kannova/app/VoicePeer399;->started:J

    iput-wide v5, v10, Lcom/kannova/app/VoicePeer399;->heard:J

    .line 286
    invoke-direct {v10, v2, v12, v11}, Lcom/kannova/app/VoicePeer399;->browser(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_207

    invoke-direct {v10, v8}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    goto :goto_203

    .line 287
    :cond_1bb
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_203

    iget-boolean v0, v10, Lcom/kannova/app/VoicePeer399;->tv:Z

    if-eqz v0, :cond_203

    iget-boolean v0, v10, Lcom/kannova/app/VoicePeer399;->streaming:Z

    if-eqz v0, :cond_203

    iget-wide v0, v10, Lcom/kannova/app/VoicePeer399;->started:J

    sub-long v0, v5, v0

    const-wide/32 v11, 0x927c0

    cmp-long v0, v0, v11

    if-gez v0, :cond_203

    .line 288
    const-string v0, "seq"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 289
    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_207

    iget-object v2, v10, Lcom/kannova/app/VoicePeer399;->frames:Lcom/kannova/app/VoicePeerWire399$Frames;

    move-object v4, v0

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v2, v4, v5, v6, v1}, Lcom/kannova/app/VoicePeerWire399$Frames;->accept(IJLjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_207

    .line 290
    iput-wide v5, v10, Lcom/kannova/app/VoicePeer399;->heard:J

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {v10, v3, v1, v0}, Lcom/kannova/app/VoicePeer399;->browser(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_207

    invoke-direct {v10, v8}, Lcom/kannova/app/VoicePeer399;->stop(Z)V
    :try_end_202
    .catch Ljava/lang/Exception; {:try_start_cb .. :try_end_202} :catch_205

    goto :goto_206

    .line 287
    :cond_203
    :goto_203
    goto :goto_207

    .line 279
    :cond_204
    :goto_204
    return v8

    .line 293
    :catch_205
    move-exception v0

    :goto_206
    nop

    .line 294
    :cond_207
    :goto_207
    return v8

    .line 248
    :cond_208
    :goto_208
    return v8

    .line 247
    :cond_209
    :goto_209
    const/4 v0, 0x0

    return v0
.end method

.method static receiver(Lcom/kannova/app/AirPanel;)V
    .registers 7

    .line 85
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    .line 86
    iget-boolean v2, v0, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v2, :cond_ad

    iget-boolean v2, v1, Lcom/kannova/app/AirControl;->receiver:Z

    if-eqz v2, :cond_ad

    iget-boolean v2, v1, Lcom/kannova/app/AirControl;->connected:Z

    if-nez v2, :cond_12

    goto/16 :goto_ad

    .line 87
    :cond_12
    invoke-static {v0}, Lcom/kannova/app/VoicePeer399;->availableTV(Lcom/kannova/app/MainActivity;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2b

    iget-object v2, v0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v2}, Lcom/kannova/app/VoicePolicy399;->discordCallDocument(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2b

    .line 88
    new-instance v2, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda7;

    invoke-direct {v2, v0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda7;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v4, "Resume Discord audio"

    invoke-virtual {p0, v4, v3, v2}, Lcom/kannova/app/AirPanel;->trustAction(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 89
    :cond_2b
    new-instance v2, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda8;

    invoke-direct {v2, v0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda8;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v4, "TV audio output"

    invoke-virtual {p0, v4, v3, v2}, Lcom/kannova/app/AirPanel;->trustAction(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 90
    invoke-static {v0}, Lcom/kannova/app/VoicePeer399;->availableTV(Lcom/kannova/app/MainActivity;)Z

    move-result v2

    .line 91
    const-string v4, "https://discord.com:443"

    invoke-static {v1, v4}, Lcom/kannova/app/VoicePeer399;->approved(Lcom/kannova/app/AirControl;Ljava/lang/String;)Z

    move-result v4

    .line 92
    if-nez v4, :cond_64

    if-eqz v2, :cond_4c

    iget-object v5, v0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v5}, Lcom/kannova/app/VoicePolicy399;->discordCallDocument(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4c

    goto :goto_64

    .line 95
    :cond_4c
    if-eqz v2, :cond_5e

    .line 96
    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda10;

    invoke-direct {v1, v0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda10;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v0, "Offer phone microphone to this page"

    invoke-virtual {p0, v0, v3, v1}, Lcom/kannova/app/AirPanel;->trustAction(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 97
    const-string v0, "To pair for Discord, open a Discord channel on this TV first."

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirPanel;->trustNote(Ljava/lang/String;)V

    .line 98
    goto :goto_ac

    :cond_5e
    const-string v0, "To pair a phone microphone, open Discord on this TV first."

    invoke-virtual {p0, v0}, Lcom/kannova/app/AirPanel;->trustNote(Ljava/lang/String;)V

    goto :goto_ac

    .line 93
    :cond_64
    :goto_64
    if-eqz v4, :cond_80

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Paired \u00b7 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/kannova/app/VoicePeer399;->name(Lcom/kannova/app/AirControl;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 Unpair"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_82

    :cond_80
    const-string v2, "Pair phone microphone"

    :goto_82
    new-instance v3, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda9;

    invoke-direct {v3, v0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda9;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {p0, v2, v4, v3}, Lcom/kannova/app/AirPanel;->trustAction(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 94
    if-eqz v4, :cond_a6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Tap Microphone on the phone. In Discord Voice & Video, select "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/kannova/app/VoicePeer399;->name(Lcom/kannova/app/AirControl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (Kannova). Default keeps the TV mic."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a8

    :cond_a6
    const-string v0, "Approve this phone once for Discord. Recording starts only after a phone request and input selection."

    :goto_a8
    invoke-virtual {p0, v0}, Lcom/kannova/app/AirPanel;->trustNote(Ljava/lang/String;)V

    .line 95
    nop

    .line 99
    :goto_ac
    return-void

    .line 86
    :cond_ad
    :goto_ad
    return-void
.end method

.method private static refresh(Lcom/kannova/app/AirControl;)V
    .registers 2

    .line 82
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    invoke-virtual {v0}, Lcom/kannova/app/AirPanel;->visible()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object p0, p0, Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;

    invoke-virtual {p0}, Lcom/kannova/app/AirPanel;->status()V

    .line 83
    :cond_15
    return-void
.end method

.method private static remember(Lcom/kannova/app/AirControl;Ljava/lang/String;)V
    .registers 6

    .line 72
    iget-object v0, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    if-nez v0, :cond_5

    return-void

    .line 73
    :cond_5
    iget-object v1, v0, Lcom/kannova/app/AirLink;->micIdentity417:Ljava/lang/String;

    if-nez v1, :cond_c

    iput-object p1, v0, Lcom/kannova/app/AirLink;->temporaryVoice417:Ljava/lang/String;

    return-void

    .line 74
    :cond_c
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->voiceActivity()Lcom/kannova/app/MainActivity;

    move-result-object v1

    const-string v2, "voice417"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/kannova/app/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 75
    iget-boolean p0, p0, Lcom/kannova/app/AirControl;->receiver:Z

    if-eqz p0, :cond_22

    const-string p0, "receiver"

    goto :goto_24

    :cond_22
    const-string p0, "controller"

    :goto_24
    if-nez p1, :cond_28

    const/4 p1, 0x0

    goto :goto_41

    :cond_28
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/kannova/app/AirLink;->micIdentity417:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "|"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_41
    invoke-interface {v1, p0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 76
    return-void
.end method

.method private static requestDiscord(Lcom/kannova/app/AirPanel;)V
    .registers 7

    .line 180
    iget-object v0, p0, Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;

    .line 181
    iget-object v1, v0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    .line 182
    new-instance v2, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0, p0, v1}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirPanel;Lcom/kannova/app/AirLink;)V

    .line 189
    const-string v3, "https://discord.com:443"

    invoke-static {v0, v3}, Lcom/kannova/app/VoicePeer399;->approved(Lcom/kannova/app/AirControl;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_15

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    return-void

    .line 190
    :cond_15
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "Use microphone with Discord on this TV?"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 191
    const-string v4, "Each time you tap Microphone and select this phone in Discord, your live voice can be shared with the call. Remember this choice for this paired TV. Hold Mute mic to stop. Audio stops when you leave Kannova, disconnect or after 10 minutes."

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 192
    const-string v4, "Cancel"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-instance v4, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda4;

    invoke-direct {v4, v0, v1, p0, v2}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirLink;Lcom/kannova/app/AirPanel;Ljava/lang/Runnable;)V

    const-string p0, "Allow and connect"

    invoke-virtual {v3, p0, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 196
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 190
    nop

    .line 196
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V

    .line 197
    return-void
.end method

.method private static requestPermission(Lcom/kannova/app/AirPanel;)V
    .registers 4

    .line 199
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Allow paired microphone permission?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 200
    const-string v1, "Android will ask for microphone permission. Granting it does not begin capture. Tap Microphone again after permission is granted."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 201
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/AirPanel;)V

    const-string p0, "Request permission"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 207
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 199
    nop

    .line 207
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->showLocal(Landroid/app/Dialog;)V

    .line 208
    return-void
.end method

.method private static resumeAudio(Lcom/kannova/app/MainActivity;)V
    .registers 5

    .line 101
    invoke-static {p0}, Lcom/kannova/app/VoicePeer399;->availableTV(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_3d

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/VoicePolicy399;->discordCallDocument(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3d

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-nez v0, :cond_15

    goto :goto_3d

    .line 103
    :cond_15
    :try_start_15
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "url"

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "resumeVoice417"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/WebExtension$Port;->postMessage(Lorg/json/JSONObject;)V

    .line 104
    const-string v0, "Retrying paused voice audio. Check Discord deafen and TV volume."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_35} :catch_36

    .line 105
    goto :goto_3c

    :catch_36
    move-exception v0

    const-string v0, "Return to an active Discord call first."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 106
    :goto_3c
    return-void

    .line 101
    :cond_3d
    :goto_3d
    return-void
.end method

.method private send(Ljava/lang/String;Z)Z
    .registers 5

    .line 222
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

    .line 223
    :catch_1e
    move-exception p1

    const/4 p1, 0x0

    return p1
.end method

.method private stop(Z)V
    .registers 4

    .line 239
    iget-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    .line 240
    const-string v0, "stop"

    if-eqz p1, :cond_18

    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->control:Lcom/kannova/app/AirControl;

    iget-object p1, p1, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399;->connection:Lcom/kannova/app/AirLink;

    if-ne p1, v1, :cond_18

    const/4 p1, 0x0

    invoke-direct {p0, v0, p1}, Lcom/kannova/app/VoicePeer399;->send(Ljava/lang/String;Z)Z

    .line 241
    :cond_18
    iget-boolean p1, p0, Lcom/kannova/app/VoicePeer399;->tv:Z

    const/4 v1, 0x0

    if-eqz p1, :cond_25

    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->b:Lcom/kannova/app/GeckoBrowser;

    if-eqz p1, :cond_25

    const/4 p1, -0x1

    invoke-direct {p0, v0, v1, p1}, Lcom/kannova/app/VoicePeer399;->browser(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 242
    :cond_25
    sget-object p1, Lcom/kannova/app/VoicePeer399;->MAIN:Landroid/os/Handler;

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->timer:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object p1, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    if-ne p1, p0, :cond_35

    sput-object v1, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    invoke-static {p0}, Lcom/kannova/app/Remote415;->update(Lcom/kannova/app/VoicePeer399;)V

    .line 243
    :cond_35
    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_4c

    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_4c

    iget-object p1, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "Paired microphone stopped."

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 244
    :cond_4c
    return-void
.end method

.method static stopBrowser(Lcom/kannova/app/GeckoBrowser;)V
    .registers 3

    .line 237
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

    .line 236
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
.method synthetic lambda$13$com-kannova-app-VoicePeer399()V
    .registers 2

    .line 355
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/kannova/app/VoicePeer399;->stop(Z)V

    return-void
.end method

.method synthetic lambda$14$com-kannova-app-VoicePeer399()V
    .registers 3

    .line 334
    iget-boolean v0, p0, Lcom/kannova/app/VoicePeer399;->stopped:Z

    if-nez v0, :cond_f

    sget-object v0, Lcom/kannova/app/VoicePeer399;->active:Lcom/kannova/app/VoicePeer399;

    if-ne v0, p0, :cond_f

    iget-object v0, p0, Lcom/kannova/app/VoicePeer399;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Microphone live. Tap to mute or hold to stop."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    :cond_f
    return-void
.end method
