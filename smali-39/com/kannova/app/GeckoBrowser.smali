.class final Lcom/kannova/app/GeckoBrowser;
.super Landroid/widget/FrameLayout;
.source "GeckoBrowser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/GeckoBrowser$Settings;
    }
.end annotation


# static fields
.field static runtime:Lorg/mozilla/geckoview/GeckoRuntime;


# instance fields
.field final a:Lcom/kannova/app/MainActivity;

.field androidPermission:Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;

.field back:Z

.field final callbacks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/webkit/ValueCallback<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field disposed:Z

.field voice399:Lcom/kannova/app/VoiceControl399;

.field nativeOwnsForeground399:Z

.field previousSuspend399:Z

.field nav39a:Lcom/kannova/app/NavGuard39a;

.field editing:Z

.field effectiveZoom:I

.field extensionReady:Z

.field filePrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

.field fileResult:Lorg/mozilla/geckoview/GeckoResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation
.end field

.field filterGeneration:I

.field find:Ljava/lang/String;

.field forward:Z

.field final handler:Landroid/os/Handler;

.field loading:Z

.field mediaElement:Lorg/mozilla/geckoview/MediaSession$ElementMetadata;

.field mediaPosition:Lorg/mozilla/geckoview/MediaSession$PositionState;

.field mediaSession:Lorg/mozilla/geckoview/MediaSession;

.field pendingLoad:Ljava/lang/String;

.field port:Lorg/mozilla/geckoview/WebExtension$Port;

.field portUrl:Ljava/lang/String;

.field final queued:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field scrollY:I

.field serial:I

.field final session:Lorg/mozilla/geckoview/GeckoSession;

.field final settings:Lcom/kannova/app/GeckoBrowser$Settings;

.field syncInFlight:Ljava/lang/String;

.field syncedNetworkVersion:Ljava/lang/String;

.field title:Ljava/lang/String;

.field url:Ljava/lang/String;

.field final view:Lorg/mozilla/geckoview/GeckoView;


# direct methods
.method constructor <init>(Lcom/kannova/app/MainActivity;)V
    .registers 9

    .line 35
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 22
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/kannova/app/GeckoBrowser;->handler:Landroid/os/Handler;

    .line 23
    new-instance v1, Lcom/kannova/app/GeckoBrowser$Settings;

    invoke-direct {v1, p0}, Lcom/kannova/app/GeckoBrowser$Settings;-><init>(Lcom/kannova/app/GeckoBrowser;)V

    iput-object v1, p0, Lcom/kannova/app/GeckoBrowser;->settings:Lcom/kannova/app/GeckoBrowser$Settings;

    .line 25
    const-string v1, ""

    iput-object v1, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    iput-object v1, p0, Lcom/kannova/app/GeckoBrowser;->title:Ljava/lang/String;

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/kannova/app/GeckoBrowser;->pendingLoad:Ljava/lang/String;

    iput-object v1, p0, Lcom/kannova/app/GeckoBrowser;->portUrl:Ljava/lang/String;

    iput-object v1, p0, Lcom/kannova/app/GeckoBrowser;->find:Ljava/lang/String;

    const/16 v2, 0x64

    .line 26
    iput v2, p0, Lcom/kannova/app/GeckoBrowser;->effectiveZoom:I

    .line 27
    iput-object v1, p0, Lcom/kannova/app/GeckoBrowser;->syncedNetworkVersion:Ljava/lang/String;

    iput-object v1, p0, Lcom/kannova/app/GeckoBrowser;->syncInFlight:Ljava/lang/String;

    .line 29
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/kannova/app/GeckoBrowser;->callbacks:Ljava/util/Map;

    .line 30
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v1, p0, Lcom/kannova/app/GeckoBrowser;->queued:Ljava/util/ArrayDeque;

    .line 35
    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    .line 36
    sget-object v1, Lcom/kannova/app/GeckoBrowser;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_96

    .line 37
    new-instance v1, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;-><init>()V

    # GeckoView default is local extension handling; isolate authentic extensions in its supported process.
    # Leave built-in crash threshold/timeframe and permission/signature/TLS policies unchanged.
    invoke-virtual {v1, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->extensionsProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v1

    .line 38
    invoke-virtual {v1, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->javaScriptEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->remoteDebuggingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->consoleOutput(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v1

    .line 39
    invoke-virtual {v1, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->globalPrivacyControlEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v1

    invoke-virtual {v1, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->webFontsEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v1

    .line 40
    iget-boolean v4, p1, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v4, :cond_79

    .line 41
    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    .line 42
    iget v5, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v6, v4, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v5, v6}, Lcom/kannova/app/InputPolicy;->webDensity(IF)F

    move-result v5

    .line 43
    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    cmpg-float v4, v5, v4

    if-gez v4, :cond_76

    invoke-virtual {v1, v5}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->displayDensityOverride(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    .line 44
    :cond_76
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->fontInflation(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    .line 46
    :cond_79
    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->build()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-static {v4, v1}, Lorg/mozilla/geckoview/GeckoRuntime;->create(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v1

    sput-object v1, Lcom/kannova/app/GeckoBrowser;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-static {v1}, Lcom/kannova/app/Upstream399;->prepare(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 47
    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoRuntime;->getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getContentBlocking()Lorg/mozilla/geckoview/ContentBlocking$Settings;

    move-result-object v1

    const/16 v4, 0x7c00

    invoke-virtual {v1, v4}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 49
    :cond_96
    new-instance v1, Lorg/mozilla/geckoview/GeckoSession;

    new-instance v4, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    invoke-direct {v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;-><init>()V

    iget-boolean v5, p1, Lcom/kannova/app/MainActivity;->privateSession:Z

    invoke-virtual {v4, v5}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->usePrivateMode(Z)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    move-result-object v4

    .line 50
    iget-boolean v5, p1, Lcom/kannova/app/MainActivity;->desktop:Z

    invoke-virtual {v4, v5}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->userAgentMode(I)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    move-result-object v4

    .line 51
    iget-boolean v5, p1, Lcom/kannova/app/MainActivity;->desktop:Z

    invoke-virtual {v4, v5}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->viewportMode(I)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    move-result-object v4

    const/4 v5, 0x0

    .line 52
    invoke-virtual {v4, v5}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->displayMode(I)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    move-result-object v4

    iget v5, p1, Lcom/kannova/app/MainActivity;->level:I

    if-lez v5, :cond_b9

    move v2, v3

    :cond_b9
    invoke-virtual {v4, v2}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->useTrackingProtection(Z)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->build()Lorg/mozilla/geckoview/GeckoSessionSettings;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/mozilla/geckoview/GeckoSession;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V

    iput-object v1, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p1, v1}, Lcom/kannova/app/AirUi39a;->configureGecko(Lcom/kannova/app/MainActivity;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 53
    new-instance v2, Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {v2, p1}, Lorg/mozilla/geckoview/GeckoView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/kannova/app/GeckoBrowser;->view:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->launchBackground()I

    move-result p1

    invoke-virtual {v2, p1}, Lorg/mozilla/geckoview/GeckoView;->coverUntilFirstPaint(I)V

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoView;->setFocusable(Z)V

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoView;->setFocusableInTouchMode(Z)V

    .line 54
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {p1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2, p1}, Lcom/kannova/app/GeckoBrowser;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p1, 0x40000

    invoke-virtual {p0, p1}, Lcom/kannova/app/GeckoBrowser;->setDescendantFocusability(I)V

    .line 55
    new-instance p1, Lcom/kannova/app/GeckoBrowser$1;

    invoke-direct {p1, p0}, Lcom/kannova/app/GeckoBrowser$1;-><init>(Lcom/kannova/app/GeckoBrowser;)V

    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoSession;->setNavigationDelegate(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;)V

    .line 75
    new-instance p1, Lcom/kannova/app/GeckoBrowser$2;

    invoke-direct {p1, p0}, Lcom/kannova/app/GeckoBrowser$2;-><init>(Lcom/kannova/app/GeckoBrowser;)V

    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoSession;->setProgressDelegate(Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;)V

    .line 80
    new-instance p1, Lcom/kannova/app/GeckoBrowser$3;

    invoke-direct {p1, p0}, Lcom/kannova/app/GeckoBrowser$3;-><init>(Lcom/kannova/app/GeckoBrowser;)V

    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoSession;->setContentDelegate(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;)V

    .line 87
    new-instance p1, Lcom/kannova/app/GeckoBrowser$4;

    invoke-direct {p1, p0}, Lcom/kannova/app/GeckoBrowser$4;-><init>(Lcom/kannova/app/GeckoBrowser;)V

    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoSession;->setMediaSessionDelegate(Lorg/mozilla/geckoview/MediaSession$Delegate;)V

    .line 96
    new-instance p1, Lcom/kannova/app/GeckoBrowser$5;

    invoke-direct {p1, p0}, Lcom/kannova/app/GeckoBrowser$5;-><init>(Lcom/kannova/app/GeckoBrowser;)V

    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoSession;->setScrollDelegate(Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;)V

    .line 97
    new-instance p1, Lcom/kannova/app/GeckoBrowser$6;

    invoke-direct {p1, p0}, Lcom/kannova/app/GeckoBrowser$6;-><init>(Lcom/kannova/app/GeckoBrowser;)V

    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoSession;->setPermissionDelegate(Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;)V

    invoke-static {p0}, Lcom/kannova/app/VoiceControl399;->attach(Lcom/kannova/app/GeckoBrowser;)V

    .line 115
    new-instance p1, Lcom/kannova/app/GeckoBrowser$7;

    invoke-direct {p1, p0}, Lcom/kannova/app/GeckoBrowser$7;-><init>(Lcom/kannova/app/GeckoBrowser;)V

    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoSession;->setContentBlockingDelegate(Lorg/mozilla/geckoview/ContentBlocking$Delegate;)V

    .line 116
    new-instance p1, Lcom/kannova/app/GeckoBrowser$8;

    invoke-direct {p1, p0}, Lcom/kannova/app/GeckoBrowser$8;-><init>(Lcom/kannova/app/GeckoBrowser;)V

    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoSession;->setPromptDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)V

    .line 144
    sget-object p1, Lcom/kannova/app/GeckoBrowser;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    invoke-static {p0}, Lcom/kannova/app/Upstream399;->attach(Lcom/kannova/app/GeckoBrowser;)V

    .line 145
    sget-object p1, Lcom/kannova/app/GeckoBrowser;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoRuntime;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtensionController;

    move-result-object p1

    const-string v1, "resource://android/assets/kannova-extension/"

    const-string v2, "tools@kannova.local"

    invoke-virtual {p1, v1, v2}, Lorg/mozilla/geckoview/WebExtensionController;->ensureBuiltIn(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v1, Lcom/kannova/app/GeckoBrowser$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/kannova/app/GeckoBrowser$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/GeckoBrowser;)V

    new-instance v2, Lcom/kannova/app/GeckoBrowser$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/kannova/app/GeckoBrowser$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/GeckoBrowser;)V

    .line 146
    invoke-virtual {p1, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 162
    new-instance p1, Lcom/kannova/app/GeckoBrowser$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lcom/kannova/app/GeckoBrowser$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/GeckoBrowser;)V

    const-wide/16 v1, 0x157c

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private navMessage(Lorg/json/JSONObject;)Z
    .registers 6

    .line 246
    invoke-virtual {p0}, Lcom/kannova/app/GeckoBrowser;->navReady()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 247
    :cond_8
    :try_start_8
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    const-string v2, "url"

    iget-object v3, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/WebExtension$Port;->postMessage(Lorg/json/JSONObject;)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_15} :catch_17

    const/4 p1, 0x1

    return p1

    :catch_17
    return v1
.end method


# virtual methods
.method canGoBack()Z
    .registers 2

    .line 219
    iget-boolean v0, p0, Lcom/kannova/app/GeckoBrowser;->back:Z

    return v0
.end method

.method canGoForward()Z
    .registers 2

    .line 219
    iget-boolean v0, p0, Lcom/kannova/app/GeckoBrowser;->forward:Z

    return v0
.end method

.method clearCache(Z)V
    .registers 4

    .line 226
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p1, p1, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez p1, :cond_11

    sget-object p1, Lcom/kannova/app/GeckoBrowser;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoRuntime;->getStorageController()Lorg/mozilla/geckoview/StorageController;

    move-result-object p1

    const-wide/16 v0, 0x6

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/StorageController;->clearData(J)Lorg/mozilla/geckoview/GeckoResult;

    :cond_11
    return-void
.end method

.method clearHistory()V
    .registers 2

    .line 226
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->purgeHistory()V

    return-void
.end method

.method clearMatches()V
    .registers 2

    .line 259
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getFinder()Lorg/mozilla/geckoview/SessionFinder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionFinder;->clear()V

    return-void
.end method

.method clearSiteData()V
    .registers 4

    .line 227
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_1a

    sget-object v0, Lcom/kannova/app/GeckoBrowser;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntime;->getStorageController()Lorg/mozilla/geckoview/StorageController;

    move-result-object v0

    const-wide/16 v1, 0x1f7

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/StorageController;->clearData(J)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/GeckoBrowser$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/kannova/app/GeckoBrowser$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/GeckoBrowser;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    :cond_1a
    return-void
.end method

.method config()V
    .registers 8

    .line 174
    const-string v0, "url"

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/kannova/app/GeckoBrowser;->protectedPage(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_64

    .line 175
    :cond_b
    :try_start_b
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-object v2, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "config"

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "tv"

    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v4, v4, Lcom/kannova/app/MainActivity;->tv:Z

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    # Automatic TV fit applies to desktop pages only. Preserve explicit site zoom.
    const-string v3, "desktop"

    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v4, v4, Lcom/kannova/app/MainActivity;->desktop:Z

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "zoom"

    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v5, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/kannova/app/MainActivity;->zoomFor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "level"

    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v5, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/kannova/app/MainActivity;->isException(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_58

    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v5, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    const/4 v6, 0x3

    invoke-virtual {v4, v5, v6}, Lcom/kannova/app/MainActivity;->testActive(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_53

    goto :goto_58

    :cond_53
    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget v4, v4, Lcom/kannova/app/MainActivity;->level:I

    goto :goto_59

    :cond_58
    :goto_58
    const/4 v4, 0x0

    :goto_59
    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p0,v0,v4}, Lcom/kannova/app/Upstream399;->config(Lcom/kannova/app/GeckoBrowser;Lorg/json/JSONObject;I)V

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 176
    invoke-virtual {p0, v0}, Lcom/kannova/app/GeckoBrowser;->send(Lorg/json/JSONObject;)V
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_64} :catch_64

    :catch_64
    :goto_64
    return-void
.end method

.method desktop(Z)V
    .registers 3

    .line 214
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getSettings()Lorg/mozilla/geckoview/GeckoSessionSettings;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUserAgentMode(I)V

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getSettings()Lorg/mozilla/geckoview/GeckoSessionSettings;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setViewportMode(I)V

    return-void
.end method

.method destroy()V
    .registers 3

    invoke-static {p0}, Lcom/kannova/app/VoiceControl399;->dispose(Lcom/kannova/app/GeckoBrowser;)V

    iget-boolean v0,p0,Lcom/kannova/app/GeckoBrowser;->disposed:Z
    if-eqz v0,:k399_destroy
    return-void
    :k399_destroy
    invoke-static {p0}, Lcom/kannova/app/Location418;->reset(Lcom/kannova/app/GeckoBrowser;)V
    const/4 v0,0x0
    invoke-static {p0,v0}, Lcom/kannova/app/Upstream399;->active(Lcom/kannova/app/GeckoBrowser;Z)V
    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->dispose(Lcom/kannova/app/GeckoBrowser;)V

    const/4 v0, 0x1

    .line 257
    iput-boolean v0, p0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    invoke-virtual {p0}, Lcom/kannova/app/GeckoBrowser;->resetPort()V

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    invoke-virtual {p0, v1}, Lcom/kannova/app/GeckoBrowser;->filePicked(Landroid/content/Intent;)V

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->androidPermission:Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;

    if-eqz v0, :cond_16

    invoke-interface {v0}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;->reject()V

    :cond_16
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->view:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->releaseSession()Lorg/mozilla/geckoview/GeckoSession;

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_28

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->close()V

    :cond_28
    return-void
.end method

.method evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/webkit/ValueCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 169
    iget-boolean v0, p0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    const-string v1, "null"

    if-nez v0, :cond_55

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/kannova/app/GeckoBrowser;->protectedPage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_55

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_17

    goto :goto_55

    .line 170
    :cond_17
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_1c
    const-string v2, "url"

    iget-object v3, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "code"

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p2, :cond_4b

    iget p1, p0, Lcom/kannova/app/GeckoBrowser;->serial:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/kannova/app/GeckoBrowser;->serial:I

    const-string v2, "id"

    invoke-virtual {v0, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/kannova/app/GeckoBrowser;->callbacks:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lcom/kannova/app/GeckoBrowser;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/kannova/app/GeckoBrowser$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p1}, Lcom/kannova/app/GeckoBrowser$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/GeckoBrowser;I)V

    const-wide/16 v4, 0x1194

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4b
    invoke-virtual {p0, v0}, Lcom/kannova/app/GeckoBrowser;->send(Lorg/json/JSONObject;)V
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_4e} :catch_4f

    return-void

    :catch_4f
    if-eqz p2, :cond_5a

    invoke-interface {p2, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    goto :goto_5a

    :cond_55
    :goto_55
    if-eqz p2, :cond_5a

    .line 169
    invoke-interface {p2, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    :cond_5a
    :goto_5a
    return-void
.end method

.method exitFullscreen()V
    .registers 3

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;
    invoke-virtual {p0, v0}, Lcom/kannova/app/GeckoBrowser;->acceptSession(Lorg/mozilla/geckoview/GeckoSession;)Z
    move-result v0
    if-nez v0, :k399_open
    return-void
    :k399_open

    .line 225
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->exitFullScreen()V

    return-void
.end method

.method filePicked(Landroid/content/Intent;)V
    .registers 7

    .line 215
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->fileResult:Lorg/mozilla/geckoview/GeckoResult;

    if-nez v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    if-eqz p1, :cond_3d

    invoke-virtual {p1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v2

    if-eqz v2, :cond_30

    move v2, v1

    :goto_14
    invoke-virtual {p1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ClipData;->getItemCount()I

    move-result v3

    if-ge v2, v3, :cond_3d

    invoke-virtual {p1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_30
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    if-eqz v2, :cond_3d

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 216
    :cond_3d
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser;->fileResult:Lorg/mozilla/geckoview/GeckoResult;

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/kannova/app/GeckoBrowser;->fileResult:Lorg/mozilla/geckoview/GeckoResult;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4f

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->filePrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v0

    goto :goto_5f

    :cond_4f
    iget-object v3, p0, Lcom/kannova/app/GeckoBrowser;->filePrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    new-array v1, v1, [Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/Uri;

    invoke-virtual {v3, v4, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->confirm(Landroid/content/Context;[Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v0

    :goto_5f
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    iput-object v2, p0, Lcom/kannova/app/GeckoBrowser;->filePrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    return-void
.end method

.method findAllAsync(Ljava/lang/String;)V
    .registers 4

    .line 258
    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser;->find:Ljava/lang/String;

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getFinder()Lorg/mozilla/geckoview/SessionFinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/geckoview/SessionFinder;->find(Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoResult;

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getFinder()Lorg/mozilla/geckoview/SessionFinder;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/SessionFinder;->setDisplayFlags(I)V

    return-void
.end method

.method findNext(Z)V
    .registers 4

    .line 259
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getFinder()Lorg/mozilla/geckoview/SessionFinder;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->find:Ljava/lang/String;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/geckoview/SessionFinder;->find(Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method

.method flushLoad()V
    .registers 3

    .line 166
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->pendingLoad:Ljava/lang/String;

    if-eqz v0, :cond_10

    iget-boolean v1, p0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-nez v1, :cond_10

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/kannova/app/GeckoBrowser;->pendingLoad:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    :cond_10
    return-void
.end method

.method getSettings()Lcom/kannova/app/GeckoBrowser$Settings;
    .registers 2

    .line 253
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->settings:Lcom/kannova/app/GeckoBrowser$Settings;

    return-object v0
.end method

.method getTitle()Ljava/lang/String;
    .registers 2

    .line 218
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->title:Ljava/lang/String;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_e

    :cond_b
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->title:Ljava/lang/String;

    return-object v0

    :cond_e
    :goto_e
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getUrl()Ljava/lang/String;
    .registers 2

    .line 218
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    return-object v0
.end method

.method goBack()V
    .registers 2

    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->direct(Lcom/kannova/app/GeckoBrowser;)V

    .line 219
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->goBack()V

    return-void
.end method

.method goForward()V
    .registers 2

    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->direct(Lcom/kannova/app/GeckoBrowser;)V

    .line 219
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->goForward()V

    return-void
.end method

.method insertText(Ljava/lang/String;)Z
    .registers 6

    .line 243
    const-string v0, "text"

    const/4 v1, 0x0

    :try_start_3
    iget-boolean v2, p0, Lcom/kannova/app/GeckoBrowser;->editing:Z

    if-eqz v2, :cond_1e

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "nav"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/kannova/app/GeckoBrowser;->navMessage(Lorg/json/JSONObject;)Z

    move-result p1
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1a} :catch_1e

    if-eqz p1, :cond_1e

    const/4 p1, 0x1

    return p1

    :catch_1e
    :cond_1e
    return v1
.end method

.method synthetic lambda$clearSiteData$4$com-kannova-app-GeckoBrowser(Ljava/lang/Void;)V
    .registers 2

    .line 227
    invoke-virtual {p0}, Lcom/kannova/app/GeckoBrowser;->reload()V

    return-void
.end method

.method synthetic lambda$evaluateJavascript$3$com-kannova-app-GeckoBrowser(I)V
    .registers 3

    .line 170
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->callbacks:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/webkit/ValueCallback;

    if-eqz p1, :cond_13

    const-string v0, "null"

    invoke-interface {p1, v0}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    :cond_13
    return-void
.end method

.method synthetic lambda$new$0$com-kannova-app-GeckoBrowser(Lorg/mozilla/geckoview/WebExtension;)V
    .registers 5

    .line 146
    iget-boolean v0, p0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/GeckoBrowser$9;

    invoke-direct {v1, p0}, Lcom/kannova/app/GeckoBrowser$9;-><init>(Lcom/kannova/app/GeckoBrowser;)V

    const-string v2, "kannova"

    invoke-virtual {v0, p1, v1, v2}, Lorg/mozilla/geckoview/WebExtension$SessionController;->setMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$MessageDelegate;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 161
    iput-boolean p1, p0, Lcom/kannova/app/GeckoBrowser;->extensionReady:Z

    invoke-virtual {p0}, Lcom/kannova/app/GeckoBrowser;->flushLoad()V

    return-void
.end method

.method synthetic lambda$new$1$com-kannova-app-GeckoBrowser(Ljava/lang/Throwable;)V
    .registers 3

    .line 0
    const/4 p1, 0x1

    .line 161
    iput-boolean p1, p0, Lcom/kannova/app/GeckoBrowser;->extensionReady:Z

    invoke-virtual {p0}, Lcom/kannova/app/GeckoBrowser;->flushLoad()V

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "Page tools unavailable; websites can still load."

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$2$com-kannova-app-GeckoBrowser()V
    .registers 2

    .line 162
    iget-boolean v0, p0, Lcom/kannova/app/GeckoBrowser;->extensionReady:Z

    if-nez v0, :cond_a

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/GeckoBrowser;->extensionReady:Z

    invoke-virtual {p0}, Lcom/kannova/app/GeckoBrowser;->flushLoad()V

    :cond_a
    return-void
.end method

.method loadUrl(Ljava/lang/String;)V
    .registers 2

    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->direct(Lcom/kannova/app/GeckoBrowser;)V

    .line 167
    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser;->pendingLoad:Ljava/lang/String;

    iget-boolean p1, p0, Lcom/kannova/app/GeckoBrowser;->extensionReady:Z

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Lcom/kannova/app/GeckoBrowser;->flushLoad()V

    :cond_b
    return-void
.end method

.method mediaDetails()Ljava/lang/String;
    .registers 5

    .line 224
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->mediaSession:Lorg/mozilla/geckoview/MediaSession;

    if-eqz v0, :cond_72

    invoke-virtual {v0}, Lorg/mozilla/geckoview/MediaSession;->isActive()Z

    move-result v0

    if-eqz v0, :cond_72

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->mediaElement:Lorg/mozilla/geckoview/MediaSession$ElementMetadata;

    if-eqz v0, :cond_4a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Gecko reports an active media session. Resolution: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->mediaElement:Lorg/mozilla/geckoview/MediaSession$ElementMetadata;

    iget-wide v1, v1, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->width:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " \u00d7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->mediaElement:Lorg/mozilla/geckoview/MediaSession$ElementMetadata;

    iget-wide v1, v1, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->height:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "; audio tracks: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->mediaElement:Lorg/mozilla/geckoview/MediaSession$ElementMetadata;

    iget v1, v1, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->audioTrackCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "; video tracks: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->mediaElement:Lorg/mozilla/geckoview/MediaSession$ElementMetadata;

    iget v1, v1, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->videoTrackCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ". "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4c

    :cond_4a
    const-string v0, "Gecko reports an active media session. "

    :goto_4c
    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->mediaPosition:Lorg/mozilla/geckoview/MediaSession$PositionState;

    if-eqz v1, :cond_74

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "Position: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->mediaPosition:Lorg/mozilla/geckoview/MediaSession$PositionState;

    iget-wide v2, v0, Lorg/mozilla/geckoview/MediaSession$PositionState;->position:D

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " s. "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_74

    :cond_72
    const-string v0, "No accessible page video. "

    :cond_74
    :goto_74
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "Quality and HDR depend on the site\'s player, stream and hardware. Use the website\'s quality menu."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0,v0}, Lcom/kannova/app/NavGuard39a;->appendMedia(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method mediaFallback(Ljava/lang/String;)Z
    .registers 9

    .line 221
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->mediaSession:Lorg/mozilla/geckoview/MediaSession;

    const/4 v1, 0x0

    if-eqz v0, :cond_bc

    invoke-virtual {v0}, Lorg/mozilla/geckoview/MediaSession;->isActive()Z

    move-result v2

    if-nez v2, :cond_d

    goto/16 :goto_bc

    .line 222
    :cond_d
    :try_start_d
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_11} :catch_bc

    const-string v3, "rewind"

    const/4 v4, 0x1

    sparse-switch v2, :sswitch_data_be

    goto :goto_5c

    :sswitch_18
    :try_start_18
    const-string v2, "pause"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5c

    const/4 v2, 0x2

    goto :goto_5d

    :sswitch_22
    const-string v2, "play"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5c

    move v2, v4

    goto :goto_5d

    :sswitch_2c
    const-string v2, "mute"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5c

    const/4 v2, 0x3

    goto :goto_5d

    :sswitch_36
    const-string v2, "forward"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5c

    const/4 v2, 0x6

    goto :goto_5d

    :sswitch_40
    const-string v2, "unmute"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5c

    const/4 v2, 0x4

    goto :goto_5d

    :sswitch_4a
    const-string v2, "toggle"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5c

    move v2, v1

    goto :goto_5d

    :sswitch_54
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5c

    const/4 v2, 0x5

    goto :goto_5d

    :cond_5c
    :goto_5c
    const/4 v2, -0x1

    :goto_5d
    packed-switch v2, :pswitch_data_dc

    return v1

    :pswitch_61
    iget-object v2, p0, Lcom/kannova/app/GeckoBrowser;->mediaPosition:Lorg/mozilla/geckoview/MediaSession$PositionState;

    if-eqz v2, :cond_90

    iget-wide v5, v2, Lorg/mozilla/geckoview/MediaSession$PositionState;->position:D

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_70

    const/16 p1, -0xa

    goto :goto_72

    :cond_70
    const/16 p1, 0xa

    :goto_72
    int-to-double v2, p1

    add-double/2addr v5, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser;->mediaPosition:Lorg/mozilla/geckoview/MediaSession$PositionState;

    iget-wide v5, p1, Lorg/mozilla/geckoview/MediaSession$PositionState;->duration:D

    invoke-static {v5, v6}, Ljava/lang/Double;->isFinite(D)Z

    move-result p1

    if-eqz p1, :cond_8c

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser;->mediaPosition:Lorg/mozilla/geckoview/MediaSession$PositionState;

    iget-wide v5, p1, Lorg/mozilla/geckoview/MediaSession$PositionState;->duration:D

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    :cond_8c
    invoke-virtual {v0, v2, v3, v1}, Lorg/mozilla/geckoview/MediaSession;->seekTo(DZ)V

    return v4

    :cond_90
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9a

    invoke-virtual {v0}, Lorg/mozilla/geckoview/MediaSession;->seekBackward()V

    goto :goto_9d

    :cond_9a
    invoke-virtual {v0}, Lorg/mozilla/geckoview/MediaSession;->seekForward()V

    :goto_9d
    return v4

    :pswitch_9e
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/MediaSession;->muteAudio(Z)V

    return v4

    :pswitch_a2
    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/MediaSession;->muteAudio(Z)V

    return v4

    :pswitch_a6
    invoke-virtual {v0}, Lorg/mozilla/geckoview/MediaSession;->pause()V

    return v4

    :pswitch_aa
    invoke-virtual {v0}, Lorg/mozilla/geckoview/MediaSession;->play()V

    return v4

    :pswitch_ae
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p1, p1, Lcom/kannova/app/MainActivity;->mediaPlaying:Z

    if-eqz p1, :cond_b8

    invoke-virtual {v0}, Lorg/mozilla/geckoview/MediaSession;->pause()V

    goto :goto_bb

    :cond_b8
    invoke-virtual {v0}, Lorg/mozilla/geckoview/MediaSession;->play()V
    :try_end_bb
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_bb} :catch_bc

    :goto_bb
    return v4

    :catch_bc
    :cond_bc
    :goto_bc
    return v1

    nop

    :sswitch_data_be
    .sparse-switch
        -0x37b09345 -> :sswitch_54
        -0x33c144ac -> :sswitch_4a
        -0x321793ce -> :sswitch_40
        -0x285c6d3b -> :sswitch_36
        0x335219 -> :sswitch_2c
        0x348b34 -> :sswitch_22
        0x65825f6 -> :sswitch_18
    .end sparse-switch

    :pswitch_data_dc
    .packed-switch 0x0
        :pswitch_ae
        :pswitch_aa
        :pswitch_a6
        :pswitch_a2
        :pswitch_9e
        :pswitch_61
        :pswitch_61
    .end packed-switch
.end method

.method navReady()Z
    .registers 3

    .line 230
    iget-boolean v0, p0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->portUrl:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/kannova/app/GeckoBrowser;->protectedPage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1c

    const/4 v0, 0x1

    return v0

    :cond_1c
    const/4 v0, 0x0

    return v0
.end method

.method navigate(Ljava/lang/String;I)Z
    .registers 5

    .line 233
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "nav"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "repeat"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/kannova/app/GeckoBrowser;->navMessage(Lorg/json/JSONObject;)Z

    move-result p1
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_15} :catch_16

    return p1

    :catch_16
    const/4 p1, 0x0

    return p1
.end method

.method onPause()V
    .registers 4

    const/4 v0, 0x0
    invoke-static {p0,v0}, Lcom/kannova/app/NavGuard39a;->cancelStorage(Lcom/kannova/app/GeckoBrowser;Z)V

    invoke-static {p0}, Lcom/kannova/app/VoiceControl399;->pause(Lcom/kannova/app/GeckoBrowser;)V

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;
    invoke-virtual {p0, v0}, Lcom/kannova/app/GeckoBrowser;->acceptSession(Lorg/mozilla/geckoview/GeckoSession;)Z
    move-result v0
    if-nez v0, :k399_open
    return-void
    :k399_open

    .line 257
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    invoke-static {p0,v1}, Lcom/kannova/app/Upstream399;->active(Lcom/kannova/app/GeckoBrowser;Z)V

    return-void
.end method

.method onResume()V
    .registers 4

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;
    invoke-virtual {p0, v0}, Lcom/kannova/app/GeckoBrowser;->acceptSession(Lorg/mozilla/geckoview/GeckoSession;)Z
    move-result v0
    if-nez v0, :k399_open
    return-void
    :k399_open

    iget-boolean v0, p0, Lcom/kannova/app/GeckoBrowser;->nativeOwnsForeground399:Z
    if-eqz v0, :k399_visible
    return-void
    :k399_visible

    .line 257
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    invoke-static {p0,v1}, Lcom/kannova/app/Upstream399;->active(Lcom/kannova/app/GeckoBrowser;Z)V

    invoke-virtual {p0}, Lcom/kannova/app/GeckoBrowser;->protection()V

    return-void
.end method

.method pageScrollY()I
    .registers 2

    .line 229
    iget v0, p0, Lcom/kannova/app/GeckoBrowser;->scrollY:I

    return v0
.end method

.method panelScroll(FFF)Z
    .registers 8

    .line 237
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "nav"

    const-string v2, "scroll"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "amount"

    float-to-double v2, p1

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object p1

    .line 238
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->visiblePointer:Z

    if-eqz v0, :cond_27

    const-string v0, "x"

    float-to-double v1, p2

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "y"

    float-to-double v1, p3

    invoke-virtual {p2, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 239
    :cond_27
    invoke-direct {p0, p1}, Lcom/kannova/app/GeckoBrowser;->navMessage(Lorg/json/JSONObject;)Z

    move-result p1
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2b} :catch_2c

    return p1

    :catch_2c
    const/4 p1, 0x0

    return p1
.end method

.method permissionsResult([I)V
    .registers 8

    .line 217
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->androidPermission:Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;

    if-nez v0, :cond_5

    return-void

    :cond_5
    array-length v0, p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_c

    move v0, v1

    goto :goto_d

    :cond_c
    move v0, v2

    :goto_d
    array-length v3, p1

    move v4, v2

    :goto_f
    if-ge v4, v3, :cond_1c

    aget v5, p1, v4

    if-nez v5, :cond_17

    move v5, v1

    goto :goto_18

    :cond_17
    move v5, v2

    :goto_18
    and-int/2addr v0, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    :cond_1c
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser;->androidPermission:Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;

    if-eqz v0, :cond_24

    invoke-interface {p1}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;->grant()V

    goto :goto_27

    :cond_24
    invoke-interface {p1}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;->reject()V

    :goto_27
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser;->androidPermission:Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;

    return-void
.end method

.method protectedPage(Ljava/lang/String;)Z
    .registers 3

    .line 164
    invoke-static {p1}, Lcom/kannova/app/MediaPolicy;->googleLogin(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->challenge(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_17

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p1, p1, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz p1, :cond_15

    goto :goto_17

    :cond_15
    const/4 p1, 0x0

    return p1

    :cond_17
    :goto_17
    const/4 p1, 0x1

    return p1
.end method

.method protection()V
    .registers 8

    .line 202
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget v0, v0, Lcom/kannova/app/MainActivity;->level:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_33

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v3, v0, Lcom/kannova/app/MainActivity;->topUrl:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/kannova/app/MainActivity;->isException(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_33

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v3, v0, Lcom/kannova/app/MainActivity;->topUrl:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/kannova/app/MainActivity;->challenge(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_33

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v3, v0, Lcom/kannova/app/MainActivity;->topUrl:Ljava/lang/String;

    const/4 v4, 0x3

    invoke-virtual {v0, v3, v4}, Lcom/kannova/app/MainActivity;->testActive(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_33

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->topUrl:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/MediaPolicy;->googleLogin(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_33

    move v0, v1

    goto :goto_34

    :cond_33
    move v0, v2

    .line 203
    :goto_34
    iget-object v3, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoSession;->getSettings()Lorg/mozilla/geckoview/GeckoSessionSettings;

    move-result-object v3

    invoke-virtual {v3, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUseTrackingProtection(Z)V

    .line 204
    sget-object v3, Lcom/kannova/app/GeckoBrowser;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoRuntime;->getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    move-result-object v3

    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getContentBlocking()Lorg/mozilla/geckoview/ContentBlocking$Settings;

    move-result-object v3

    .line 205
    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v4, v4, Lcom/kannova/app/MainActivity;->privateSession:Z

    const/4 v5, 0x5

    if-eqz v4, :cond_60

    .line 206
    invoke-virtual {v3, v5}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBehaviorPrivateMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    move-result-object v3

    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v4, v4, Lcom/kannova/app/MainActivity;->stripTracking:Z

    if-eqz v4, :cond_5b

    if-eqz v0, :cond_5b

    goto :goto_5c

    :cond_5b
    move v1, v2

    :goto_5c
    invoke-virtual {v3, v1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingPrivateBrowsingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    goto :goto_9b

    .line 208
    :cond_60
    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget v4, v4, Lcom/kannova/app/MainActivity;->level:I

    if-le v4, v1, :cond_69

    const/16 v4, 0x2fe

    goto :goto_6b

    :cond_69
    const/16 v4, 0x2e

    :goto_6b
    invoke-virtual {v3, v4}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setAntiTracking(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    move-result-object v3

    .line 209
    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v4, v4, Lcom/kannova/app/MainActivity;->thirdCookies:Z

    if-nez v4, :cond_89

    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v6, v4, Lcom/kannova/app/MainActivity;->topUrl:Ljava/lang/String;

    invoke-virtual {v4, v6}, Lcom/kannova/app/MainActivity;->isException(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_89

    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v4, v4, Lcom/kannova/app/MainActivity;->topUrl:Ljava/lang/String;

    invoke-static {v4}, Lcom/kannova/app/MediaPolicy;->googleLogin(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8a

    :cond_89
    move v5, v2

    :cond_8a
    invoke-virtual {v3, v5}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBehavior(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    move-result-object v3

    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v4, v4, Lcom/kannova/app/MainActivity;->stripTracking:Z

    if-eqz v4, :cond_97

    if-eqz v0, :cond_97

    goto :goto_98

    :cond_97
    move v1, v2

    .line 210
    :goto_98
    invoke-virtual {v3, v1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 212
    :goto_9b
    invoke-virtual {p0}, Lcom/kannova/app/GeckoBrowser;->config()V

    return-void
.end method

.method reload()V
    .registers 2

    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->direct(Lcom/kannova/app/GeckoBrowser;)V

    .line 219
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->reload()V

    return-void
.end method

.method resetPort()V
    .registers 3

    const/16 v0, 0x64

    .line 165
    iput v0, p0, Lcom/kannova/app/GeckoBrowser;->effectiveZoom:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/GeckoBrowser;->editing:Z

    iget v0, p0, Lcom/kannova/app/GeckoBrowser;->filterGeneration:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/kannova/app/GeckoBrowser;->filterGeneration:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    const-string v0, ""

    iput-object v0, p0, Lcom/kannova/app/GeckoBrowser;->portUrl:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->queued:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->callbacks:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    iput-object v0, p0, Lcom/kannova/app/GeckoBrowser;->syncInFlight:Ljava/lang/String;

    return-void
.end method

.method restoreState(Landroid/os/Bundle;)Ljava/lang/Object;
    .registers 3

    .line 256
    const-string v0, "geckoUrl"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_e

    const/4 p1, 0x0

    return-object p1

    :cond_e
    iget-object v0,p0,Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0,p1}, Lcom/kannova/app/Startup418;->defer(Lcom/kannova/app/MainActivity;Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :restore_418
    const-string p1, ""
    iput-object p1,p0,Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;
    return-object p1
    :restore_418
    invoke-virtual {p0, p1}, Lcom/kannova/app/GeckoBrowser;->loadUrl(Ljava/lang/String;)V

    return-object p1
.end method

.method saveState(Landroid/os/Bundle;)V
    .registers 4

    .line 255
    const-string v0, "geckoUrl"

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method scrollByPage(II)V
    .registers 6

    .line 228
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    int-to-double v1, p1

    invoke-static {v1, v2}, Lorg/mozilla/geckoview/ScreenLength;->fromPixels(D)Lorg/mozilla/geckoview/ScreenLength;

    move-result-object p1

    int-to-double v1, p2

    invoke-static {v1, v2}, Lorg/mozilla/geckoview/ScreenLength;->fromPixels(D)Lorg/mozilla/geckoview/ScreenLength;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/geckoview/PanZoomController;->scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;)V

    return-void
.end method

.method scrollToPage(II)V
    .registers 6

    .line 229
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    int-to-double v1, p1

    invoke-static {v1, v2}, Lorg/mozilla/geckoview/ScreenLength;->fromPixels(D)Lorg/mozilla/geckoview/ScreenLength;

    move-result-object p1

    int-to-double v1, p2

    invoke-static {v1, v2}, Lorg/mozilla/geckoview/ScreenLength;->fromPixels(D)Lorg/mozilla/geckoview/ScreenLength;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/geckoview/PanZoomController;->scrollTo(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;)V

    return-void
.end method

.method send(Lorg/json/JSONObject;)V
    .registers 4

    .line 172
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->portUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/WebExtension$Port;->postMessage(Lorg/json/JSONObject;)V

    return-void

    :cond_14
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->queued:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    const/16 v1, 0xc

    if-ge v0, v1, :cond_23

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->queued:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    :cond_23
    return-void
.end method

.method setInitialScale(I)V
    .registers 3

    .line 251
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->setPageScale(I)V

    return-void
.end method

.method syncFilterRules()V
    .registers 10

    .line 179
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_8b

    iget-boolean v0, p0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-nez v0, :cond_8b

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-eqz v0, :cond_8b

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->portUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8b

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/kannova/app/GeckoBrowser;->protectedPage(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_8b

    .line 180
    :cond_21
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v6, v0, Lcom/kannova/app/MainActivity;->updatedNetworkVersion:Ljava/lang/String;

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v8, v0, Lcom/kannova/app/MainActivity;->updatedNetworkRules:Ljava/lang/String;

    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    .line 181
    iget-object v3, p0, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 182
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8b

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8b

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->syncedNetworkVersion:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8b

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->syncInFlight:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    goto :goto_8b

    .line 183
    :cond_4a
    iput-object v6, p0, Lcom/kannova/app/GeckoBrowser;->syncInFlight:Ljava/lang/String;

    .line 184
    iget v0, p0, Lcom/kannova/app/GeckoBrowser;->filterGeneration:I

    add-int/lit8 v5, v0, 0x1

    iput v5, p0, Lcom/kannova/app/GeckoBrowser;->filterGeneration:I

    .line 185
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0x1d4bf

    add-int/2addr v0, v1

    const v1, 0x1d4c0

    div-int v7, v0, v1

    .line 186
    :try_start_5f
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "url"

    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "filterStart"

    invoke-virtual {v0, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "count"

    invoke-virtual {v0, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v3, v0}, Lorg/mozilla/geckoview/WebExtension$Port;->postMessage(Lorg/json/JSONObject;)V
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_5f .. :try_end_79} :catch_85

    .line 189
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/GeckoBrowser$10;

    move-object v2, p0

    invoke-direct/range {v1 .. v8}, Lcom/kannova/app/GeckoBrowser$10;-><init>(Lcom/kannova/app/GeckoBrowser;Lorg/mozilla/geckoview/WebExtension$Port;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catch_85
    move-object v2, p0

    .line 187
    const-string v0, ""

    iput-object v0, v2, Lcom/kannova/app/GeckoBrowser;->syncInFlight:Ljava/lang/String;

    return-void

    :cond_8b
    :goto_8b
    move-object v2, p0

    return-void
.end method

.method zoomIn()V
    .registers 4

    .line 249
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->pageScale()I

    move-result v1

    if-nez v1, :cond_b

    iget v1, p0, Lcom/kannova/app/GeckoBrowser;->effectiveZoom:I

    goto :goto_11

    :cond_b
    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->pageScale()I

    move-result v1

    :goto_11
    add-int/lit8 v1, v1, 0xa

    const/16 v2, 0xc8

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->setPageScale(I)V

    return-void
.end method

.method zoomOut()V
    .registers 4

    .line 250
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->pageScale()I

    move-result v1

    if-nez v1, :cond_b

    iget v1, p0, Lcom/kannova/app/GeckoBrowser;->effectiveZoom:I

    goto :goto_11

    :cond_b
    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->pageScale()I

    move-result v1

    :goto_11
    add-int/lit8 v1, v1, -0xa

    const/16 v2, 0x32

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->setPageScale(I)V

    return-void
.end method


# Air Remote scroll targeted at its last cursor even when that overlay is hidden.
.method panelScroll(FFFF)Z
    .registers 10
    :try_start
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    const-string v1, "nav"
    const-string v2, "scroll"
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v1, "dx"
    float-to-double v2, p1
    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    const-string v1, "amount"
    float-to-double v2, p2
    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    const-string v1, "x"
    float-to-double v2, p3
    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    const-string v1, "y"
    float-to-double v2, p4
    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    invoke-direct {p0, v0}, Lcom/kannova/app/GeckoBrowser;->navMessage(Lorg/json/JSONObject;)Z
    move-result v0
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :fail
    return v0
    :fail
    move-exception v0
    const/4 v0, 0x0
    return v0
.end method

# Current identity guard is deliberately different from active/open guard: onCrash can be closed.
.method ownsSession(Lorg/mozilla/geckoview/GeckoSession;)Z
    .registers 4
    const/4 v0, 0x0
    if-eqz p1, :k399_no
    iget-boolean v1, p0, Lcom/kannova/app/GeckoBrowser;->disposed:Z
    if-nez v1, :k399_no
    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;
    if-ne p1, v1, :k399_no
    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;
    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->isFinishing()Z
    move-result v0
    if-nez v0, :k399_reset
    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->isDestroyed()Z
    move-result v0
    if-nez v0, :k399_reset
    iget-object v1, v1, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;
    if-ne p0, v1, :k399_no
    const/4 v0, 0x1
    return v0
    :k399_reset
    const/4 v0, 0x0
    :k399_no
    return v0
.end method

.method acceptSession(Lorg/mozilla/geckoview/GeckoSession;)Z
    .registers 3
    invoke-virtual {p0,p1}, Lcom/kannova/app/GeckoBrowser;->ownsSession(Lorg/mozilla/geckoview/GeckoSession;)Z
    move-result v0
    if-eqz v0, :k399_end
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z
    move-result v0
    :k399_end
    return v0
.end method

.method acceptVisibleMedia(Lorg/mozilla/geckoview/GeckoSession;)Z
    .registers 3
    invoke-virtual {p0,p1}, Lcom/kannova/app/GeckoBrowser;->acceptSession(Lorg/mozilla/geckoview/GeckoSession;)Z
    move-result v0
    if-eqz v0, :k399_end
    iget-boolean v0, p0, Lcom/kannova/app/GeckoBrowser;->nativeOwnsForeground399:Z
    xor-int/lit8 v0,v0,0x1
    :k399_end
    return v0
.end method

.method acceptMediaSession(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)Z
    .registers 4
    invoke-virtual {p0,p1}, Lcom/kannova/app/GeckoBrowser;->acceptVisibleMedia(Lorg/mozilla/geckoview/GeckoSession;)Z
    move-result v0
    if-eqz v0, :k399_end
    if-eqz p2, :k399_no
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->mediaSession:Lorg/mozilla/geckoview/MediaSession;
    if-eqz v0, :k399_yes
    if-ne v0,p2,:k399_no
    :k399_yes
    const/4 v0,0x1
    return v0
    :k399_no
    const/4 v0,0x0
    :k399_end
    return v0
.end method

.method beginNativeMedia399()V
    .registers 4
    iget-boolean v0,p0,Lcom/kannova/app/GeckoBrowser;->nativeOwnsForeground399:Z
    if-nez v0,:k399_end
    iget-object v0,p0,Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;
    invoke-virtual {p0,v0}, Lcom/kannova/app/GeckoBrowser;->acceptSession(Lorg/mozilla/geckoview/GeckoSession;)Z
    move-result v1
    if-eqz v1,:k399_end
    iget-object v1,p0,Lcom/kannova/app/GeckoBrowser;->mediaSession:Lorg/mozilla/geckoview/MediaSession;
    if-eqz v1,:k399_no_media
    invoke-virtual {v1}, Lorg/mozilla/geckoview/MediaSession;->pause()V
    :k399_no_media
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getSettings()Lorg/mozilla/geckoview/GeckoSessionSettings;
    move-result-object v1
    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getSuspendMediaWhenInactive()Z
    move-result v2
    iput-boolean v2,p0,Lcom/kannova/app/GeckoBrowser;->previousSuspend399:Z
    const/4 v2,0x1
    iput-boolean v2,p0,Lcom/kannova/app/GeckoBrowser;->nativeOwnsForeground399:Z
    invoke-virtual {v1,v2}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setSuspendMediaWhenInactive(Z)V
    const/4 v2,0x0
    invoke-virtual {v0,v2}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    invoke-static {p0,v2}, Lcom/kannova/app/Upstream399;->active(Lcom/kannova/app/GeckoBrowser;Z)V
    iget-object v1,p0,Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;
    iput-boolean v2,v1,Lcom/kannova/app/MainActivity;->mediaPlaying:Z
    :k399_end
    return-void
.end method

.method endNativeMedia399()V
    .registers 4
    iget-boolean v0,p0,Lcom/kannova/app/GeckoBrowser;->nativeOwnsForeground399:Z
    if-eqz v0,:k399_end
    const/4 v0,0x0
    iput-boolean v0,p0,Lcom/kannova/app/GeckoBrowser;->nativeOwnsForeground399:Z
    iget-object v0,p0,Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;
    invoke-virtual {p0,v0}, Lcom/kannova/app/GeckoBrowser;->acceptSession(Lorg/mozilla/geckoview/GeckoSession;)Z
    move-result v1
    if-eqz v1,:k399_end
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getSettings()Lorg/mozilla/geckoview/GeckoSessionSettings;
    move-result-object v1
    iget-boolean v2,p0,Lcom/kannova/app/GeckoBrowser;->previousSuspend399:Z
    invoke-virtual {v1,v2}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setSuspendMediaWhenInactive(Z)V
    iget-object v1,p0,Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;
    iget-boolean v2,v1,Lcom/kannova/app/MainActivity;->activityResumed399:Z
    if-eqz v2,:k399_end
    invoke-virtual {p0}, Lcom/kannova/app/GeckoBrowser;->onResume()V
    :k399_end
    return-void
.end method

# Scroll top/end in the currently latched accessible scroll container.
.method panelBoundary(Ljava/lang/String;FFLjava/lang/String;)Z
    .registers 10
    :try_start
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct {v2,p4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v1, "page"
    invoke-virtual {v2,v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z
    move-result v2
    invoke-virtual {v0,v1,v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    const-string v1, "nav"
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v1, "x"
    float-to-double v2, p2
    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    const-string v1, "y"
    float-to-double v2, p3
    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    invoke-direct {p0, v0}, Lcom/kannova/app/GeckoBrowser;->navMessage(Lorg/json/JSONObject;)Z
    move-result v0
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :fail
    return v0
    :fail
    move-exception v0
    const/4 v0, 0x0
    return v0
.end method

# Typed, current-document media action; no arbitrary code queued on the next page.
.method mediaCommand(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/webkit/ValueCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 169
    invoke-virtual {p0}, Lcom/kannova/app/GeckoBrowser;->navReady()Z
    move-result v0
    xor-int/lit8 v0, v0, 0x1

    const-string v1, "null"

    if-nez v0, :cond_55

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/kannova/app/GeckoBrowser;->protectedPage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_55

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_17

    goto :goto_55

    .line 170
    :cond_17
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_1c
    const-string v2, "url"

    iget-object v3, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "nav"
    const-string v4, "media"
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v3, "action"
    invoke-virtual {v0, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p2, :cond_4b

    iget p1, p0, Lcom/kannova/app/GeckoBrowser;->serial:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/kannova/app/GeckoBrowser;->serial:I

    const-string v2, "id"

    invoke-virtual {v0, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/kannova/app/GeckoBrowser;->callbacks:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lcom/kannova/app/GeckoBrowser;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/kannova/app/GeckoBrowser$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p1}, Lcom/kannova/app/GeckoBrowser$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/GeckoBrowser;I)V

    const-wide/16 v4, 0x1194

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4b
    invoke-direct {p0, v0}, Lcom/kannova/app/GeckoBrowser;->navMessage(Lorg/json/JSONObject;)Z
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_4e} :catch_4f

    return-void

    :catch_4f
    if-eqz p2, :cond_5a

    invoke-interface {p2, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    goto :goto_5a

    :cond_55
    :goto_55
    if-eqz p2, :cond_5a

    .line 169
    invoke-interface {p2, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    :cond_5a
    :goto_5a
    return-void
.end method
