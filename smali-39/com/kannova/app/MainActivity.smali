.class public Lcom/kannova/app/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/MainActivity$Pointer;,
        Lcom/kannova/app/MainActivity$Choice;,
        Lcom/kannova/app/MainActivity$TextAction;,
        Lcom/kannova/app/MainActivity$GuideArt;,
        Lcom/kannova/app/MainActivity$IntAction;
    }
.end annotation


# static fields
.field static final BG:I = -0xefefe2

.field static final DEFAULT:Ljava/lang/String; = "https://www.amazon.ca/"

.field static final ENGINES:[Ljava/lang/String;

.field static final PURPLE:I = -0x4d5f01

.field static final THEME_STOP:Ljava/lang/String; = "if(window.__kannovaTheme32)window.__kannovaTheme32.stop();if(window.__kannovaTheme)window.__kannovaTheme.stop();if(window.__kannovaDarkReader32)try{window.__kannovaDarkReader32.disable()}catch(e){};"

.field static volatile cachedCosmetics:Lcom/kannova/app/FilterRules;


# instance fields
.field activeControls:Lcom/kannova/app/ControlCenter;

.field adaptiveScript:Ljava/lang/String;

.field final ads:Ljava/util/concurrent/atomic/AtomicInteger;

.field air:Lcom/kannova/app/AirControl;

.field airInput:Lcom/kannova/app/AirInput;

.field airTyping:Z

.field appliedThemeSignature:Ljava/lang/String;

.field centerLong:Z

.field startup418:Ljava/lang/Object;

.field current:Ljava/lang/String;

.field cursorColor:I

.field cursorSize:I

.field cursorSpeed:I

.field darkScript:Ljava/lang/String;

.field desktop:Z

.field downloads:Lcom/kannova/app/Downloads;

.field edge:Landroid/widget/TextView;

.field edgeFraction:F

.field edgeOpacity:I

.field edgePosition:I

.field volatile exceptions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final fadeEdge:Ljava/lang/Runnable;

.field volatile filtersBusy:Z

.field volatile filtersReady:Z

.field fullscreen:Landroid/view/View;

.field final handler:Landroid/os/Handler;

.field hid:Lcom/kannova/app/AirHid;

.field final hidePointer:Ljava/lang/Runnable;

.field home:Ljava/lang/String;

.field inMenu:Z

.field lastHistoryClear:J

.field lastRecovery:J

.field launchInProgress:Z

.field volatile level:I

.field loadingTab:Z

.field mediaControls:Landroid/widget/MediaController;

.field mediaPlaying:Z

.field mode:I

.field nativeMedia:Landroid/media/MediaPlayer;

.field nativeVideo:Landroid/widget/VideoView;

.field activityResumed399:Z
.field pipPointer399:I
.field pipEdge399:I
.field pipControls399:Z

.field orientation:I

.field pageReady:Z

.field performance:I

.field volatile playbackTestHost:Ljava/lang/String;

.field volatile playbackTestMode:I

.field pointer:Lcom/kannova/app/MainActivity$Pointer;

.field final popups:Ljava/util/concurrent/atomic/AtomicInteger;

.field prefs:Landroid/content/SharedPreferences;

.field final privateDesktops:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field volatile privateSession:Z

.field final privateThemes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final privateZooms:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field quality:I

.field recoveryAttempts:I

.field redirectStopped:Z

.field final redirects:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field remoteInput:Z

.field restoreScroll:I

.field restoreScrollUrl:Ljava/lang/String;

.field resumingNative:Z

.field root:Landroid/widget/FrameLayout;

.field volatile rules:Lcom/kannova/app/FilterRules;

.field screenBrightness:I

.field screenBrightnessAuto:Z

.field scrollX:F

.field scrollY:F

.field smartCenter:Z

.field smartDirection:I

.field sponsorBusy:Z

.field final sponsorCache:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lorg/json/JSONArray;",
            ">;"
        }
    .end annotation
.end field

.field sponsorId:Ljava/lang/String;

.field volatile stats:Z

.field stickDevice:I

.field stickRunning:Z

.field final stickTick:Ljava/lang/Runnable;

.field stickX:F

.field stickY:F

.field volatile stripTracking:Z

.field tab:I

.field final tabs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field theme:I

.field themeBrightness:I

.field themeContrast:I

.field themeEngine:I

.field themeWarmth:I

.field volatile thirdCookies:Z

.field volatile topUrl:Ljava/lang/String;

.field final trackers:Ljava/util/concurrent/atomic/AtomicInteger;

.field tv:Z

.field uiTheme:I

.field undoBookmark:Lorg/json/JSONObject;

.field undoBookmarkIndex:I

.field volatile updatedNetworkRules:Ljava/lang/String;

.field volatile updatedNetworkVersion:Ljava/lang/String;

.field visiblePointer:Z

.field web:Lcom/kannova/app/GeckoBrowser;

.field x:F

.field y:F


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 105
    const-string v0, "Dynamic (Dark Reader)"

    const-string v1, "Compatibility (gentle)"

    const-string v2, "Automatic (adaptive)"

    const-string v3, "Adaptive matte"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/kannova/app/MainActivity;->ENGINES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 7

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V
    const/4 v0,-0x1
    iput v0,p0,Lcom/kannova/app/MainActivity;->pipPointer399:I
    iput v0,p0,Lcom/kannova/app/MainActivity;->pipEdge399:I

    .line 90
    const-string v0, ""

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->darkScript:Ljava/lang/String;

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->adaptiveScript:Ljava/lang/String;

    const/4 v1, 0x5

    .line 91
    iput v1, p0, Lcom/kannova/app/MainActivity;->uiTheme:I

    const/high16 v1, 0x3f000000    # 0.5f

    iput v1, p0, Lcom/kannova/app/MainActivity;->edgeFraction:F

    const/4 v1, 0x1

    .line 92
    iput-boolean v1, p0, Lcom/kannova/app/MainActivity;->screenBrightnessAuto:Z

    const/16 v2, 0x64

    iput v2, p0, Lcom/kannova/app/MainActivity;->screenBrightness:I

    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    .line 93
    iput v3, p0, Lcom/kannova/app/MainActivity;->themeEngine:I

    iput v2, p0, Lcom/kannova/app/MainActivity;->themeBrightness:I

    iput v2, p0, Lcom/kannova/app/MainActivity;->themeContrast:I

    iput v3, p0, Lcom/kannova/app/MainActivity;->themeWarmth:I

    .line 94
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/kannova/app/MainActivity;->privateThemes:Ljava/util/Map;

    .line 95
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/kannova/app/MainActivity;->privateDesktops:Ljava/util/Map;

    .line 96
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/kannova/app/MainActivity;->privateZooms:Ljava/util/Map;

    const-wide/16 v4, 0x0

    .line 98
    iput-wide v4, p0, Lcom/kannova/app/MainActivity;->lastRecovery:J

    iput v3, p0, Lcom/kannova/app/MainActivity;->recoveryAttempts:I

    .line 99
    iput-boolean v3, p0, Lcom/kannova/app/MainActivity;->resumingNative:Z

    iput-boolean v3, p0, Lcom/kannova/app/MainActivity;->mediaPlaying:Z

    .line 100
    iput-object v0, p0, Lcom/kannova/app/MainActivity;->updatedNetworkRules:Ljava/lang/String;

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->updatedNetworkVersion:Ljava/lang/String;

    .line 102
    iput-object v0, p0, Lcom/kannova/app/MainActivity;->playbackTestHost:Ljava/lang/String;

    .line 103
    iput v3, p0, Lcom/kannova/app/MainActivity;->playbackTestMode:I

    .line 104
    iput-boolean v3, p0, Lcom/kannova/app/MainActivity;->pageReady:Z

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->appliedThemeSignature:Ljava/lang/String;

    .line 108
    new-instance v2, Ljava/util/ArrayDeque;

    invoke-direct {v2}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v2, p0, Lcom/kannova/app/MainActivity;->redirects:Ljava/util/ArrayDeque;

    .line 109
    iput-boolean v3, p0, Lcom/kannova/app/MainActivity;->redirectStopped:Z

    iput-wide v4, p0, Lcom/kannova/app/MainActivity;->lastHistoryClear:J

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->restoreScrollUrl:Ljava/lang/String;

    iput v3, p0, Lcom/kannova/app/MainActivity;->restoreScroll:I

    const/high16 v2, -0x40800000    # -1.0f

    .line 112
    iput v2, p0, Lcom/kannova/app/MainActivity;->x:F

    iput v2, p0, Lcom/kannova/app/MainActivity;->y:F

    .line 113
    iput v1, p0, Lcom/kannova/app/MainActivity;->level:I

    .line 115
    iput-object v0, p0, Lcom/kannova/app/MainActivity;->topUrl:Ljava/lang/String;

    .line 116
    sget-object v1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    iput-object v1, p0, Lcom/kannova/app/MainActivity;->exceptions:Ljava/util/Set;

    .line 117
    new-instance v1, Lcom/kannova/app/FilterRules;

    invoke-direct {v1}, Lcom/kannova/app/FilterRules;-><init>()V

    iput-object v1, p0, Lcom/kannova/app/MainActivity;->rules:Lcom/kannova/app/FilterRules;

    .line 118
    iput-boolean v3, p0, Lcom/kannova/app/MainActivity;->filtersBusy:Z

    iput-boolean v3, p0, Lcom/kannova/app/MainActivity;->filtersReady:Z

    .line 119
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v1, p0, Lcom/kannova/app/MainActivity;->ads:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v1, p0, Lcom/kannova/app/MainActivity;->trackers:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v1, p0, Lcom/kannova/app/MainActivity;->popups:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 120
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    .line 121
    iput v3, p0, Lcom/kannova/app/MainActivity;->tab:I

    .line 122
    iput-boolean v3, p0, Lcom/kannova/app/MainActivity;->loadingTab:Z

    .line 123
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    .line 124
    new-instance v1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/kannova/app/MainActivity;)V

    iput-object v1, p0, Lcom/kannova/app/MainActivity;->hidePointer:Ljava/lang/Runnable;

    .line 125
    new-instance v1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/kannova/app/MainActivity;)V

    iput-object v1, p0, Lcom/kannova/app/MainActivity;->fadeEdge:Ljava/lang/Runnable;

    const/4 v1, -0x1

    .line 827
    iput v1, p0, Lcom/kannova/app/MainActivity;->stickDevice:I

    iput-boolean v3, p0, Lcom/kannova/app/MainActivity;->stickRunning:Z

    .line 828
    new-instance v1, Lcom/kannova/app/MainActivity$2;

    invoke-direct {v1, p0}, Lcom/kannova/app/MainActivity$2;-><init>(Lcom/kannova/app/MainActivity;)V

    iput-object v1, p0, Lcom/kannova/app/MainActivity;->stickTick:Ljava/lang/Runnable;

    .line 844
    iput-object v0, p0, Lcom/kannova/app/MainActivity;->sponsorId:Ljava/lang/String;

    iput-boolean v3, p0, Lcom/kannova/app/MainActivity;->sponsorBusy:Z

    .line 845
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->sponsorCache:Ljava/util/LinkedHashMap;

    return-void
.end method

.method static applyWindowBrightness(Landroid/view/Window;F)V
    .registers 4

    if-nez p0, :cond_3

    goto :goto_12

    .line 251
    :cond_3
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    cmpl-float v1, v1, p1

    if-eqz v1, :cond_12

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_12
    :goto_12
    return-void
.end method

.method static decodeJs(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 808
    const-string v0, "Unavailable"

    :try_start_2
    new-instance v1, Lorg/json/JSONTokener;

    if-nez p0, :cond_9

    const-string v2, "null"

    goto :goto_a

    :cond_9
    move-object v2, p0

    :goto_a
    invoke-direct {v1, v2}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-ne v1, v2, :cond_16

    return-object v0

    :cond_16
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_1a} :catch_1b

    return-object p0

    :catch_1b
    if-nez p0, :cond_1e

    move-object p0, v0

    :cond_1e
    return-object p0
.end method

.method static synthetic lambda$input$15(Landroid/widget/EditText;ZLandroid/app/AlertDialog;Lcom/kannova/app/MainActivity$TextAction;Landroid/view/View;)V
    .registers 6

    .line 514
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    const-string p1, "Enter a value"

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    :cond_18
    if-eqz p1, :cond_26

    invoke-static {p4}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_26

    const-string p1, "Enter a valid HTTPS address"

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    :cond_26
    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    invoke-interface {p3, p4}, Lcom/kannova/app/MainActivity$TextAction;->accept(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$input$16(Landroid/app/AlertDialog;Landroid/widget/EditText;ZLcom/kannova/app/MainActivity$TextAction;Landroid/content/DialogInterface;)V
    .registers 6

    const/4 p4, -0x1

    .line 514
    invoke-virtual {p0, p4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p4

    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda61;

    invoke-direct {v0, p1, p2, p0, p3}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda61;-><init>(Landroid/widget/EditText;ZLandroid/app/AlertDialog;Lcom/kannova/app/MainActivity$TextAction;)V

    invoke-virtual {p4, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static readText(Ljava/io/InputStream;I)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 396
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_3d

    const/16 v1, 0x2000

    :try_start_7
    new-array v1, v1, [B

    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_24

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, v2

    if-gt v3, p1, :cond_1c

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_9

    :cond_1c
    new-instance p1, Ljava/io/IOException;

    const-string v1, "large"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_24
    const-string p1, "UTF-8"

    invoke-virtual {v0, p1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_2a
    .catchall {:try_start_7 .. :try_end_2a} :catchall_33

    :try_start_2a
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_3d

    if-eqz p0, :cond_32

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_32
    return-object p1

    :catchall_33
    move-exception p1

    :try_start_34
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_38

    goto :goto_3c

    :catchall_38
    move-exception v0

    :try_start_39
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3c
    throw p1
    :try_end_3d
    .catchall {:try_start_39 .. :try_end_3d} :catchall_3d

    :catchall_3d
    move-exception p1

    if-eqz p0, :cond_48

    :try_start_40
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_44

    goto :goto_48

    :catchall_44
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_48
    :goto_48
    throw p1
.end method

.method static safeUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 229
    invoke-static {p0}, Lcom/kannova/app/UiPolicy;->validUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method activeView()Landroid/view/View;
    .registers 2

    .line 434
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-eqz v0, :cond_a

    return-object v0

    :cond_a
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    return-object v0
.end method

.method airCommand(Ljava/lang/String;)V
    .registers 3

    .line 71
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_2b

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2b

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2b

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    if-nez v0, :cond_2b

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_2b

    .line 72
    :cond_1b
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->airInput:Lcom/kannova/app/AirInput;

    if-nez v0, :cond_26

    new-instance v0, Lcom/kannova/app/AirInput;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirInput;-><init>(Lcom/kannova/app/MainActivity;)V

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->airInput:Lcom/kannova/app/AirInput;

    .line 73
    :cond_26
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->airInput:Lcom/kannova/app/AirInput;

    invoke-virtual {v0, p1}, Lcom/kannova/app/AirInput;->accept(Ljava/lang/String;)V

    :cond_2b
    :goto_2b
    return-void
.end method

.method airControl()Lcom/kannova/app/AirControl;
    .registers 2

    .line 49
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    if-nez v0, :cond_b

    new-instance v0, Lcom/kannova/app/AirControl;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirControl;-><init>(Lcom/kannova/app/MainActivity;)V

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    :cond_b
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    return-object v0
.end method

.method allowRedirect()Z
    .registers 7

    .line 821
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    :goto_4
    iget-object v2, p0, Lcom/kannova/app/MainActivity;->redirects:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_26

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->redirects:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x2710

    cmp-long v2, v2, v4

    if-lez v2, :cond_26

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->redirects:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->remove()Ljava/lang/Object;

    goto :goto_4

    :cond_26
    iget-boolean v2, p0, Lcom/kannova/app/MainActivity;->redirectStopped:Z

    const/4 v3, 0x1

    if-nez v2, :cond_40

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->redirects:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->size()I

    move-result v2

    const/16 v4, 0xf

    if-lt v2, v4, :cond_36

    goto :goto_40

    :cond_36
    iget-object v2, p0, Lcom/kannova/app/MainActivity;->redirects:Ljava/util/ArrayDeque;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    return v3

    :cond_40
    :goto_40
    iput-boolean v3, p0, Lcom/kannova/app/MainActivity;->redirectStopped:Z

    const-string v0, "Redirect loop stopped. Retry from the menu."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method applyAwake()V
    .registers 5

    .line 738
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    const/16 v1, 0x80

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v0, :cond_27

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->mediaPlaying:Z

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "awake"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget v0, p0, Lcom/kannova/app/MainActivity;->performance:I

    const/4 v2, 0x3

    if-eq v0, v2, :cond_1f

    goto :goto_27

    :cond_1f
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    return-void

    :cond_27
    :goto_27
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    return-void
.end method

.method applyCookies()V
    .registers 2

    .line 265
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->protection()V

    :cond_7
    return-void
.end method

.method applyCosmetic()V
    .registers 7

    .line 275
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->pageReady:Z

    if-eqz v0, :cond_b4

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/MediaPolicy;->googleLogin(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_b4

    .line 276
    :cond_e
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 277
    iget v1, p0, Lcom/kannova/app/MainActivity;->level:I

    if-lez v1, :cond_3c

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->isException(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3c

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->challenge(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3c

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2}, Lcom/kannova/app/MainActivity;->testActive(Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_3c

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2}, Lcom/kannova/app/MainActivity;->testActive(Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_3c

    const/4 v1, 0x1

    goto :goto_3d

    :cond_3c
    const/4 v1, 0x0

    .line 278
    :goto_3d
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-eqz v1, :cond_98

    .line 281
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v1}, Lcom/kannova/app/PlaybackPolicy;->isYoutube(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_66

    .line 282
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/PlaybackPolicy;->isYoutubePlayer(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_98

    const-string v0, "ytd-display-ad-renderer"

    const-string v1, "ytd-in-feed-ad-layout-renderer"

    const-string v3, "ytd-ad-slot-renderer"

    const-string v4, "ytd-promoted-sparkles-web-renderer"

    const-string v5, "ytd-promoted-video-renderer"

    filled-new-array {v3, v4, v5, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    goto :goto_98

    .line 283
    :cond_66
    const-string v1, "discord.com"

    invoke-static {v0, v1}, Lcom/kannova/app/FilterRules;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_98

    .line 284
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->rules:Lcom/kannova/app/FilterRules;

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    iget v4, p0, Lcom/kannova/app/MainActivity;->level:I

    invoke-virtual {v1, v3, v4}, Lcom/kannova/app/FilterRules;->selectors(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 285
    const-string v1, "amazon.ca"

    invoke-static {v0, v1}, Lcom/kannova/app/FilterRules;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8b

    const-string v1, "amazon.com"

    invoke-static {v0, v1}, Lcom/kannova/app/FilterRules;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_98

    :cond_8b
    const-string v0, "[data-component-type=\'sp-sponsored-products\']"

    const-string v1, "[data-component-type=\'s-sponsored-result\']"

    const-string v3, "[data-component-type=\'sp-sponsored-result\']"

    filled-new-array {v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 288
    :cond_98
    :goto_98
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, v2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    .line 289
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "(function(){var old=document.getElementById(\'kannova-cosmetic\');if(old)old.remove();if(document.title.toLowerCase().includes(\'just a moment\'))return;var a="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ";if(!a.length)return;var st=document.createElement(\'style\');st.id=\'kannova-cosmetic\';var out=[];for(var s of a){try{if(CSS.supports(\'selector(\'+s+\')\'))out.push(s+\'{display:none!important}\');}catch(e){}}st.textContent=out.join(\'\\n\');(document.head||document.documentElement).appendChild(st);})()"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/MainActivity;->js(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_b4
    :goto_b4
    return-void
.end method

.method applyDesktop()V
    .registers 3

    .line 262
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_9

    iget-boolean v1, p0, Lcom/kannova/app/MainActivity;->desktop:Z

    invoke-virtual {v0, v1}, Lcom/kannova/app/GeckoBrowser;->desktop(Z)V

    :cond_9
    return-void
.end method

.method applyDesktopFor(Ljava/lang/String;)V
    .registers 3

    .line 261
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_13

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->desktopFor(Ljava/lang/String;)Z

    move-result p1

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->desktop:Z

    if-eq p1, v0, :cond_13

    iput-boolean p1, p0, Lcom/kannova/app/MainActivity;->desktop:Z

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0, p1}, Lcom/kannova/app/GeckoBrowser;->desktop(Z)V

    :cond_13
    return-void
.end method

# A deliberate choice must retry even if Gecko was loading during the last request.
.method previewTheme()V
    .registers 2
    const-string v0, ""
    iput-object v0, p0, Lcom/kannova/app/MainActivity;->appliedThemeSignature:Ljava/lang/String;
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyTheme()V
    return-void
.end method

.method chooseDefaultTheme(I)V
    .registers 4
    invoke-static {p1}, Lcom/kannova/app/Palettes;->valid(I)I
    move-result p1
    iput p1, p0, Lcom/kannova/app/MainActivity;->theme:I
    const-string v0, "theme"
    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V
    const/4 v0, -0x1
    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->setLocalTheme(I)V
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->syncInterfaceTheme(I)V
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->previewTheme()V
    return-void
.end method

.method edgeInk()V
    .registers 3
    sget-object v0, Lcom/kannova/app/Palettes;->COLORS:[[Ljava/lang/String;
    iget v1, p0, Lcom/kannova/app/MainActivity;->uiTheme:I
    aget-object v0, v0, v1
    const/4 v1, 0x2
    aget-object v0, v0, v1
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v0
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V
    return-void
.end method

.method applyInterfaceTheme(I)V
    .registers 2
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->syncInterfaceTheme(I)V
    .line 812
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz p1, :cond_4f

    invoke-virtual {p1}, Lcom/kannova/app/ControlCenter;->goBack()V

    :cond_4f
    return-void
.end method

.method syncInterfaceTheme(I)V
    .registers 4

    .line 810
    invoke-static {p1}, Lcom/kannova/app/Palettes;->valid(I)I

    move-result p1

    const-string v0, "uiTheme"

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    invoke-static {p1}, Lcom/kannova/app/MainActivity;->resolvePalette(I)I
    move-result p1
    iput p1, p0, Lcom/kannova/app/MainActivity;->uiTheme:I
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->uiStyle()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->setTheme(I)V

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    sget-object v0, Lcom/kannova/app/Palettes;->COLORS:[[Ljava/lang/String;

    iget v1, p0, Lcom/kannova/app/MainActivity;->uiTheme:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 811
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    sget-object v0, Lcom/kannova/app/Palettes;->COLORS:[[Ljava/lang/String;

    iget v1, p0, Lcom/kannova/app/MainActivity;->uiTheme:I

    aget-object v0, v0, v1

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->edgeInk()V
    return-void
.end method

.method applyOrientation()V
    .registers 4

    .line 188
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->tv:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_12

    :cond_6
    iget v0, p0, Lcom/kannova/app/MainActivity;->orientation:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_d

    move v1, v2

    goto :goto_12

    :cond_d
    const/4 v2, 0x2

    if-ne v0, v2, :cond_11

    goto :goto_12

    :cond_11
    const/4 v1, -0x1

    :goto_12
    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->setRequestedOrientation(I)V

    return-void
.end method

.method applyPerformance()V
    .registers 4

    .line 728
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyScreenBrightness()V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-nez v0, :cond_8

    return-void

    :cond_8
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applySiteTextZoom()V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->session:Lorg/mozilla/geckoview/GeckoSession;

    iget v1, p0, Lcom/kannova/app/MainActivity;->performance:I

    if-eqz v1, :cond_19

    const/4 v2, 0x3

    if-ne v1, v2, :cond_17

    goto :goto_19

    :cond_17
    const/4 v1, 0x1

    goto :goto_1a

    :cond_19
    :goto_19
    const/4 v1, 0x0

    :goto_1a
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setPriorityHint(I)V

    .line 729
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyAwake()V

    return-void
.end method

.method applyScreenBrightness()V
    .registers 3

    .line 246
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->screenBrightnessAuto:Z

    iget v1, p0, Lcom/kannova/app/MainActivity;->screenBrightness:I

    invoke-static {v0, v1}, Lcom/kannova/app/UiPolicy;->windowBrightness(ZI)F

    move-result v0

    .line 247
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/kannova/app/MainActivity;->applyWindowBrightness(Landroid/view/Window;F)V

    .line 248
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz v1, :cond_22

    iget-object v1, v1, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    if-eqz v1, :cond_22

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    iget-object v1, v1, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/kannova/app/MainActivity;->applyWindowBrightness(Landroid/view/Window;F)V

    :cond_22
    return-void
.end method

.method applySiteTextZoom()V
    .registers 7

    .line 268
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_39

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/MediaPolicy;->googleLogin(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_39

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->getSettings()Lcom/kannova/app/GeckoBrowser$Settings;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "textZoom:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v3}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "textZoom"

    const/16 v5, 0x64

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/kannova/app/GeckoBrowser$Settings;->setTextZoom(I)V

    :cond_39
    return-void
.end method

.method applyTheme()V
    .registers 13

    .line 313
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_1cd

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->pageReady:Z

    if-nez v0, :cond_a

    goto/16 :goto_1cd

    .line 314
    :cond_a
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->resolvedTheme()I

    move-result v0

    .line 315
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->nativeTheme()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_21

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v1}, Lcom/kannova/app/MediaPolicy;->googleLogin(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1f

    goto :goto_21

    :cond_1f
    move v1, v2

    goto :goto_22

    :cond_21
    :goto_21
    move v1, v3

    .line 316
    :goto_22
    iget v4, p0, Lcom/kannova/app/MainActivity;->themeEngine:I

    const/4 v5, 0x3

    const/4 v6, 0x2

    # Automatic uses computed styles for every palette, including cross-origin CSS.
    # Dynamic and Gentle remain explicit user options.
    if-nez v4, :cond_32
    move v4, v3

    :cond_32
    :goto_32
    if-eqz v1, :cond_37

    .line 317
    const-string v7, "native"

    goto :goto_63

    :cond_37
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ":"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lcom/kannova/app/MainActivity;->themeBrightness:I

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lcom/kannova/app/MainActivity;->themeContrast:I

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, p0, Lcom/kannova/app/MainActivity;->themeWarmth:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 318
    :goto_63
    iget-object v8, p0, Lcom/kannova/app/MainActivity;->appliedThemeSignature:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6d

    goto/16 :goto_1cd

    :cond_6d
    iput-object v7, p0, Lcom/kannova/app/MainActivity;->appliedThemeSignature:Ljava/lang/String;

    const/4 v8, 0x0

    .line 319
    const-string v9, "if(window.__kannovaTheme32)window.__kannovaTheme32.stop();if(window.__kannovaTheme)window.__kannovaTheme.stop();if(window.__kannovaDarkReader32)try{window.__kannovaDarkReader32.disable()}catch(e){};"

    if-eqz v1, :cond_7e

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/kannova/app/GeckoBrowser;->setBackgroundColor(I)V

    invoke-virtual {p0, v9, v8}, Lcom/kannova/app/MainActivity;->js(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void

    .line 320
    :cond_7e
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->adaptiveScript:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_99

    :try_start_86
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v10, "kannova-theme.js"

    invoke-virtual {v1, v10}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    const v10, 0x186a0

    invoke-static {v1, v10}, Lcom/kannova/app/MainActivity;->readText(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/kannova/app/MainActivity;->adaptiveScript:Ljava/lang/String;
    :try_end_99
    .catch Ljava/lang/Exception; {:try_start_86 .. :try_end_99} :catch_99

    :catch_99
    :cond_99
    if-ne v4, v6, :cond_be

    .line 321
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->darkScript:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_be

    :try_start_a3
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v10, "darkreader.js"

    invoke-virtual {v1, v10}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    const v10, 0xdbba0

    invoke-static {v1, v10}, Lcom/kannova/app/MainActivity;->readText(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v1

    const-string v10, "global.DarkReader = {}"

    const-string v11, "global.__kannovaDarkReader32 = {}"

    invoke-virtual {v1, v10, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/kannova/app/MainActivity;->darkScript:Ljava/lang/String;
    :try_end_be
    .catch Ljava/lang/Exception; {:try_start_a3 .. :try_end_be} :catch_be

    .line 322
    :catch_be
    :cond_be
    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->palette(I)Lorg/json/JSONArray;

    move-result-object v1

    iget-object v10, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    sget-object v11, Lcom/kannova/app/Palettes;->COLORS:[[Ljava/lang/String;

    aget-object v11, v11, v0

    aget-object v11, v11, v2

    invoke-virtual {v1, v2, v11}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v10, v11}, Lcom/kannova/app/GeckoBrowser;->setBackgroundColor(I)V

    .line 323
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "{dark:"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eq v0, v3, :cond_e0

    move v11, v3

    goto :goto_e1

    :cond_e0
    move v11, v2

    :goto_e1
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v11, ",simple:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-ne v4, v5, :cond_ed

    move v5, v3

    goto :goto_ee

    :cond_ed
    move v5, v2

    :goto_ee
    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ",palette:"

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 324
    iget-object v10, p0, Lcom/kannova/app/MainActivity;->adaptiveScript:Ljava/lang/String;

    const-string v11, "KANNOVA_CONFIG"

    invoke-virtual {v10, v11, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    if-ne v4, v6, :cond_1b6

    .line 325
    iget-object v4, p0, Lcom/kannova/app/MainActivity;->darkScript:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1b6

    .line 326
    iget-object v4, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    .line 328
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "{mode:"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-ne v0, v3, :cond_120

    move v3, v2

    :cond_120
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",brightness:"

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/kannova/app/MainActivity;->themeBrightness:I

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",contrast:"

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/kannova/app/MainActivity;->themeContrast:I

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",sepia:"

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/kannova/app/MainActivity;->themeWarmth:I

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",darkSchemeBackgroundColor:"

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/kannova/app/Palettes;->COLORS:[[Ljava/lang/String;

    aget-object v3, v3, v0

    aget-object v3, v3, v2

    invoke-static {v3}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ",darkSchemeTextColor:"

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/kannova/app/Palettes;->COLORS:[[Ljava/lang/String;

    aget-object v3, v3, v0

    aget-object v3, v3, v6

    invoke-static {v3}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ",lightSchemeBackgroundColor:"

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/kannova/app/Palettes;->COLORS:[[Ljava/lang/String;

    aget-object v3, v3, v0

    aget-object v2, v3, v2

    invoke-static {v2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",lightSchemeTextColor:"

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/kannova/app/Palettes;->COLORS:[[Ljava/lang/String;

    aget-object v0, v2, v0

    aget-object v0, v0, v6

    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 329
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "(function(){try{if(window.__kannovaTheme32)window.__kannovaTheme32.stop();if(window.__kannovaTheme)window.__kannovaTheme.stop();if(window.__kannovaDarkReader32)try{window.__kannovaDarkReader32.disable()}catch(e){};if(!window.__kannovaDarkReader32){(function(){var module, exports, define;"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->darkScript:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n})();}var d=window.__kannovaDarkReader32;if(!d)return \'failed\';d.setFetchMethod(function(url){var u=new URL(url,location.href);return u.origin===location.origin?fetch(u.href,{credentials:\'same-origin\'}):Promise.reject(new Error(\'cross-origin stylesheet not fetched\'));});d.enable("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",{invert:[],css:\'\',ignoreInlineStyle:[],ignoreImageAnalysis:[\'*\']});return \'dynamic\';}catch(e){return \'failed\';}})()"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 330
    new-instance v1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0, v4, v7, v5}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda27;-><init>(Lcom/kannova/app/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/MainActivity;->js(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    goto :goto_1cd

    .line 331
    :cond_1b6
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->adaptiveScript:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1cd

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v8}, Lcom/kannova/app/MainActivity;->js(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_1cd
    :goto_1cd
    return-void
.end method

.method applyWebsiteFeatures()V
    .registers 2

    .line 270
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->challenge(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1b

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/MediaPolicy;->googleLogin(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_1b

    .line 272
    :cond_15
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyCosmetic()V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyTheme()V

    :cond_1b
    :goto_1b
    return-void
.end method

.method bookmarkBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 7

    const/4 v0, 0x0

    if-eqz p1, :cond_3c

    .line 664
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x55f0

    if-le v1, v2, :cond_12

    goto :goto_3c

    :cond_12
    const/4 v1, 0x0

    .line 665
    :try_start_13
    invoke-static {p1, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v3, 0x1

    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    array-length v4, p1

    invoke-static {p1, v1, v4, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lt v4, v3, :cond_3c

    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lt v4, v3, :cond_3c

    iget v3, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const/16 v4, 0x80

    if-gt v3, v4, :cond_3c

    iget v2, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-le v2, v4, :cond_36

    goto :goto_3c

    :cond_36
    array-length v2, p1

    invoke-static {p1, v1, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_3b} :catch_3c

    return-object p1

    :catch_3c
    :cond_3c
    :goto_3c
    return-object v0
.end method

.method bookmarkIndex(Ljava/lang/String;)I
    .registers 7

    .line 635
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_6

    return v1

    .line 636
    :cond_6
    const-string v0, "favorites"

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->list(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v2, 0x0

    :goto_d
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_29

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_26

    const-string v4, "url"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/kannova/app/UiPolicy;->sameBookmark(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_26

    return v2

    :cond_26
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_29
    return v1
.end method

.method bookmarkName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    if-nez p1, :cond_5

    .line 638
    const-string p1, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_9
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-static {p2}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_13
    const/16 p2, 0x64

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method captureBookmarkIcon(Ljava/lang/String;)V
    .registers 3

    .line 668
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->bookmarkIndex(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_13

    goto :goto_1d

    .line 669
    :cond_13
    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda69;

    invoke-direct {v0, p0, p1}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda69;-><init>(Lcom/kannova/app/MainActivity;Ljava/lang/String;)V

    const-string p1, "(async function(){try{var l=document.querySelector(\'link[rel~=icon]\');var u=new URL(l?l.href:\'/favicon.ico\',location.href);if(u.origin!==location.origin)return \'\';var r=await fetch(u.href,{credentials:\'omit\',redirect:\'error\'});if(!r.ok)return \'\';var b=await r.blob();if(b.size>262144)return \'\';var img=await createImageBitmap(b,{resizeWidth:48,resizeHeight:48});var c=document.createElement(\'canvas\');c.width=c.height=48;c.getContext(\'2d\').drawImage(img,0,0,48,48);img.close();return c.toDataURL(\'image/png\').split(\',\')[1]}catch(e){return \'\'}})()"

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/MainActivity;->js(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_1d
    :goto_1d
    return-void
.end method

.method challenge(Ljava/lang/String;)Z
    .registers 3

    if-eqz p1, :cond_18

    .line 267
    const-string v0, "/cdn-cgi/challenge"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_16

    invoke-static {p1}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "challenges.cloudflare.com"

    invoke-static {p1, v0}, Lcom/kannova/app/FilterRules;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_18

    :cond_16
    const/4 p1, 0x1

    return p1

    :cond_18
    const/4 p1, 0x0

    return p1
.end method

.method clearData()V
    .registers 5

    .line 600
    const-string v0, "Clear page cache"

    const-string v1, "Reset all preferences (keeps installed app)"

    const-string v2, "Clear website cookies and storage (signs out)"

    const-string v3, "Clear browsing history"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda49;

    invoke-direct {v1, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda49;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v2, "Clear browsing data"

    invoke-virtual {p0, v2, v0, v1}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method clearSponsors()V
    .registers 1
    invoke-static {p0}, Lcom/kannova/app/Upstream399;->clearSponsors(Lcom/kannova/app/MainActivity;)V
    return-void
.end method

.method click()V
    .registers 10

    .line 446
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->overEdge()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->master()V

    return-void

    .line 447
    :cond_a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget v6, p0, Lcom/kannova/app/MainActivity;->x:F

    iget v7, p0, Lcom/kannova/app/MainActivity;->y:F

    const/4 v8, 0x0

    const/4 v5, 0x0

    move-wide v3, v1

    invoke-static/range {v1 .. v8}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v0

    const-wide/16 v3, 0x14

    add-long/2addr v3, v1

    iget v6, p0, Lcom/kannova/app/MainActivity;->x:F

    iget v7, p0, Lcom/kannova/app/MainActivity;->y:F

    const/4 v5, 0x1

    invoke-static/range {v1 .. v8}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v1

    const/16 v2, 0x1002

    invoke-virtual {v0, v2}, Landroid/view/MotionEvent;->setSource(I)V

    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->setSource(I)V

    .line 448
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->activeView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {v2, v1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->showPointer()V

    return-void
.end method

.method closeVideo()V
    .registers 4

    .line 492
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-eqz v0, :cond_2a

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/kannova/app/MainActivity;->resumingNative:Z

    iput-object v1, p0, Lcom/kannova/app/MainActivity;->nativeMedia:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->mediaControls:Landroid/widget/MediaController;

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Landroid/widget/MediaController;->hide()V
    const/4 v1,0x0
    iput-object v1,p0,Lcom/kannova/app/MainActivity;->mediaControls:Landroid/widget/MediaController;

    :cond_13
    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0, v2}, Lcom/kannova/app/GeckoBrowser;->setVisibility(I)V
    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->endNativeMedia399()V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->requestFocus()Z

    .line 493
    :cond_2a
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->exitWebFullscreen()V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyAwake()V

    return-void
.end method

.method confirmDownload(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 711
    iget-object p2, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {p2}, Lcom/kannova/app/MediaPolicy;->restricted(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_e

    const-string p1, "Use the provider\u2019s official download options."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_e
    iget-object p2, p0, Lcom/kannova/app/MainActivity;->downloads:Lcom/kannova/app/Downloads;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, p3, p4, v0}, Lcom/kannova/app/Downloads;->confirm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method controlsAdvanced()V
    .registers 14

    .line 571
    const-string v0, "Touch only"

    const-string v1, "Cursor disabled"

    const-string v2, "Automatic"

    const-string v3, "Remote cursor"

    const-string v4, "Focus navigation"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 572
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cursor mode: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/kannova/app/MainActivity;->mode:I

    const/4 v3, 0x4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    aget-object v2, v0, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v11, "Controller navigation (toggle)"

    const-string v12, "Controller dead zone"

    const-string v4, "Cursor size"

    const-string v5, "Cursor speed"

    const-string v6, "Cursor color"

    const-string v7, "Screen rotation"

    const-string v8, "Menu button position"

    const-string v9, "Menu button opacity"

    const-string v10, "Show cursor now"

    filled-new-array/range {v3 .. v12}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda74;

    invoke-direct {v2, p0, v0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda74;-><init>(Lcom/kannova/app/MainActivity;[Ljava/lang/String;)V

    const-string v0, "Input & floating menu"

    invoke-virtual {p0, v0, v1, v2}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method controlsMenu()V
    .registers 2

    .line 569
    new-instance v0, Lcom/kannova/app/ControlCenter;

    invoke-direct {v0, p0}, Lcom/kannova/app/ControlCenter;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->controls()V

    return-void
.end method

.method createWeb()V
    .registers 5

    .line 202
    new-instance v0, Lcom/kannova/app/GeckoBrowser;

    invoke-direct {v0, p0}, Lcom/kannova/app/GeckoBrowser;-><init>(Lcom/kannova/app/MainActivity;)V

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    .line 203
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    if-nez v0, :cond_1e

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1e
    return-void
.end method

.method dead(FF)F
    .registers 5

    .line 833
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, p2

    if-gez v0, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    sub-float/2addr v0, p2

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p2

    div-float/2addr v0, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->copySign(FF)F

    move-result p1

    return p1
.end method

.method desktopFor(Ljava/lang/String;)Z
    .registers 6

    .line 259
    invoke-static {p1}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->privateDesktops:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->privateDesktops:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_1d
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "desktop:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "desktop"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method diagnostic()V
    .registers 9

    .line 741
    const-string v5, "Playback isolation tests"

    const-string v6, "Device and voice check"

    const-string v0, "Playback diagnostics"

    const-string v1, "Retry page"

    const-string v2, "Website compatibility"

    const-string v3, "Engine information"

    const-string v4, "Restore Original theme"

    const-string v7, "Connection diagnostics"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda44;

    invoke-direct {v1, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda44;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v2, "Troubleshooting"

    invoke-virtual {p0, v2, v0, v1}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    const/16 v0, 0x2002

    .line 835
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->isFromSource(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    iput-boolean v1, p0, Lcom/kannova/app/MainActivity;->remoteInput:Z

    iput-boolean v1, p0, Lcom/kannova/app/MainActivity;->stickRunning:Z

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->hidePointer()V

    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_15
    const v0, 0x1000010

    .line 836
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->isFromSource(I)Z

    move-result v0

    if-eqz v0, :cond_c7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_c7

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "controllerNav"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_c7

    iget v0, p0, Lcom/kannova/app/MainActivity;->mode:I

    const/4 v2, 0x3

    if-eq v0, v2, :cond_c7

    const/4 v2, 0x4

    if-eq v0, v2, :cond_c7

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->inMenu:Z

    if-nez v0, :cond_c7

    .line 837
    iput-boolean v3, p0, Lcom/kannova/app/MainActivity;->remoteInput:Z

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->usePointer()Z

    move-result v0

    if-nez v0, :cond_49

    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 838
    :cond_49
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "deadZone"

    const/16 v4, 0x14

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v0, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v2

    iput v2, p0, Lcom/kannova/app/MainActivity;->stickDevice:I

    .line 839
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    invoke-virtual {p0, v2, v0}, Lcom/kannova/app/MainActivity;->dead(FF)F

    move-result v2

    iput v2, p0, Lcom/kannova/app/MainActivity;->stickX:F

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    invoke-virtual {p0, v2, v0}, Lcom/kannova/app/MainActivity;->dead(FF)F

    move-result v2

    iput v2, p0, Lcom/kannova/app/MainActivity;->stickY:F

    const/16 v2, 0xb

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    invoke-virtual {p0, v2, v0}, Lcom/kannova/app/MainActivity;->dead(FF)F

    move-result v2

    iput v2, p0, Lcom/kannova/app/MainActivity;->scrollX:F

    const/16 v2, 0xe

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result p1

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/MainActivity;->dead(FF)F

    move-result p1

    iput p1, p0, Lcom/kannova/app/MainActivity;->scrollY:F

    .line 840
    iget v0, p0, Lcom/kannova/app/MainActivity;->stickX:F

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-nez v0, :cond_a3

    iget v0, p0, Lcom/kannova/app/MainActivity;->stickY:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_a3

    iget v0, p0, Lcom/kannova/app/MainActivity;->scrollX:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_a3

    cmpl-float p1, p1, v2

    if-eqz p1, :cond_a1

    goto :goto_a3

    :cond_a1
    move p1, v1

    goto :goto_a4

    :cond_a3
    :goto_a3
    move p1, v3

    :goto_a4
    if-eqz p1, :cond_bb

    .line 841
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->stickRunning:Z

    if-nez v0, :cond_bb

    iput-boolean v3, p0, Lcom/kannova/app/MainActivity;->stickRunning:Z

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->stickTick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->stickTick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_c6

    :cond_bb
    if-nez p1, :cond_c6

    iput-boolean v1, p0, Lcom/kannova/app/MainActivity;->stickRunning:Z

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->stickTick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_c6
    :goto_c6
    return v3

    .line 842
    :cond_c7
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    .line 451
    iget-boolean v1, v0, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    const/4 v7, 0x1

    if-eqz v1, :cond_a

    return v7

    .line 452
    :cond_a
    invoke-static {v0, v6}, Lcom/kannova/app/AirUi39a;->physicalInput(Lcom/kannova/app/MainActivity;Landroid/view/KeyEvent;)V

    invoke-virtual {v6}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    invoke-virtual {v6}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    const/4 v8, 0x0

    if-nez v2, :cond_17

    move v2, v7

    goto :goto_18

    :cond_17
    move v2, v8

    :goto_18
    invoke-virtual {v6}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    if-ne v3, v7, :cond_20

    move v9, v7

    goto :goto_21

    :cond_20
    move v9, v8

    .line 453
    :goto_21
    invoke-virtual {v6}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    move-result v3

    if-eqz v3, :cond_6a

    if-eqz v2, :cond_6a

    const/16 v3, 0x28

    if-ne v1, v3, :cond_47

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->master()V

    iget-object v1, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz v1, :cond_46

    iget-object v1, v1, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    if-eqz v1, :cond_46

    iget-object v1, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    iget-object v1, v1, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    iget-object v1, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    iget-object v1, v1, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->selectAll()V

    :cond_46
    return v7

    :cond_47
    const/16 v3, 0x2e

    if-ne v1, v3, :cond_51

    iget-object v1, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v1}, Lcom/kannova/app/GeckoBrowser;->reload()V

    return v7

    :cond_51
    const/16 v3, 0x51

    if-eq v1, v3, :cond_64

    const/16 v3, 0x46

    if-ne v1, v3, :cond_5a

    goto :goto_64

    :cond_5a
    const/16 v3, 0x45

    if-ne v1, v3, :cond_6a

    iget-object v1, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v1}, Lcom/kannova/app/GeckoBrowser;->zoomOut()V

    return v7

    :cond_64
    :goto_64
    iget-object v1, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v1}, Lcom/kannova/app/GeckoBrowser;->zoomIn()V

    return v7

    :cond_6a
    const/16 v10, 0x201

    .line 454
    invoke-virtual {v6, v10}, Landroid/view/KeyEvent;->isFromSource(I)Z

    move-result v3

    const/16 v11, 0x401

    if-nez v3, :cond_86

    invoke-virtual {v6, v11}, Landroid/view/KeyEvent;->isFromSource(I)Z

    move-result v3

    if-eqz v3, :cond_7b

    goto :goto_86

    .line 455
    :cond_7b
    invoke-virtual {v6}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v3

    const/16 v4, -0x24

    if-ne v3, v4, :cond_84

    goto :goto_86

    :cond_84
    move v3, v8

    goto :goto_87

    :cond_86
    :goto_86
    move v3, v7

    :goto_87
    const/16 v12, 0x13

    const/16 v13, 0x17

    if-nez v3, :cond_a6

    .line 456
    iget-boolean v4, v0, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v4, :cond_a6

    if-lt v1, v12, :cond_a6

    if-gt v1, v13, :cond_a6

    .line 457
    invoke-virtual {v6}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v3

    if-eqz v3, :cond_a5

    .line 458
    invoke-virtual {v3}, Landroid/view/InputDevice;->getKeyboardType()I

    move-result v3

    const/4 v4, 0x2

    if-eq v3, v4, :cond_a3

    goto :goto_a5

    :cond_a3
    move v3, v8

    goto :goto_a6

    :cond_a5
    :goto_a5
    move v3, v7

    :cond_a6
    :goto_a6
    move v14, v3

    const/16 v15, 0x42

    .line 460
    const-string v3, "controllerNav"

    if-eqz v14, :cond_eb

    if-nez v2, :cond_b1

    if-eqz v9, :cond_eb

    :cond_b1
    invoke-virtual {v6, v11}, Landroid/view/KeyEvent;->isFromSource(I)Z

    move-result v4

    if-eqz v4, :cond_bf

    iget-object v4, v0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4, v3, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_eb

    :cond_bf
    move-object v4, v3

    .line 461
    invoke-virtual {v6}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v3

    invoke-virtual {v6}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v16

    invoke-virtual {v6}, Landroid/view/KeyEvent;->getDownTime()J

    move-result-wide v18

    sub-long v16, v16, v18

    move-object v10, v4

    move-wide/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lcom/kannova/app/MainActivity;->smartKey(IZIJ)Z

    move-result v3

    if-eqz v3, :cond_d8

    return v7

    .line 462
    :cond_d8
    iget-object v3, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v3, :cond_ec

    iget-boolean v3, v3, Lcom/kannova/app/GeckoBrowser;->editing:Z

    if-eqz v3, :cond_ec

    if-lt v1, v12, :cond_e4

    if-le v1, v13, :cond_e6

    :cond_e4
    if-ne v1, v15, :cond_ec

    :cond_e6
    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v1

    return v1

    :cond_eb
    move-object v10, v3

    :cond_ec
    if-nez v14, :cond_ff

    const/16 v3, 0x101

    .line 464
    invoke-virtual {v6, v3}, Landroid/view/KeyEvent;->isFromSource(I)Z

    move-result v3

    if-eqz v3, :cond_ff

    if-lt v1, v12, :cond_ff

    if-gt v1, v13, :cond_ff

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v1

    return v1

    .line 465
    :cond_ff
    invoke-virtual {v6, v11}, Landroid/view/KeyEvent;->isFromSource(I)Z

    move-result v3

    const/4 v4, 0x4

    if-eqz v3, :cond_1c1

    iget v3, v0, Lcom/kannova/app/MainActivity;->mode:I

    const/4 v5, 0x3

    if-eq v3, v5, :cond_1c1

    if-eq v3, v4, :cond_1c1

    iget-object v3, v0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3, v10, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_1c1

    const/16 v3, 0x6c

    if-eq v1, v3, :cond_1bb

    const/16 v3, 0x6d

    if-ne v1, v3, :cond_11f

    goto/16 :goto_1bb

    :cond_11f
    const/16 v3, 0x60

    if-ne v1, v3, :cond_14a

    if-eqz v9, :cond_149

    .line 467
    iput-boolean v7, v0, Lcom/kannova/app/MainActivity;->remoteInput:Z

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->usePointer()Z

    move-result v1

    if-eqz v1, :cond_131

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->click()V

    goto :goto_149

    :cond_131
    new-instance v1, Landroid/view/KeyEvent;

    invoke-direct {v1, v8, v13}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->activeView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->activeView()Landroid/view/View;

    move-result-object v1

    new-instance v2, Landroid/view/KeyEvent;

    invoke-direct {v2, v7, v13}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/view/View;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    :cond_149
    :goto_149
    return v7

    :cond_14a
    const/16 v3, 0x61

    if-ne v1, v3, :cond_154

    if-eqz v9, :cond_153

    .line 468
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->onBackPressed()V

    :cond_153
    return v7

    :cond_154
    const/16 v3, 0x63

    if-ne v1, v3, :cond_160

    if-eqz v9, :cond_15f

    .line 469
    iget-object v1, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v1}, Lcom/kannova/app/GeckoBrowser;->reload()V

    :cond_15f
    return v7

    :cond_160
    const/16 v3, 0x64

    if-ne v1, v3, :cond_179

    if-eqz v9, :cond_178

    .line 470
    iget-object v1, v0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v1, :cond_175

    iget-object v1, v0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-eqz v1, :cond_16f

    goto :goto_175

    :cond_16f
    const-string v1, "fullscreen"

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->videoAction(Ljava/lang/String;)V

    goto :goto_178

    :cond_175
    :goto_175
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->closeVideo()V

    :cond_178
    :goto_178
    return v7

    :cond_179
    const/16 v3, 0x67

    const/16 v5, 0x66

    if-eq v1, v5, :cond_19a

    if-ne v1, v3, :cond_182

    goto :goto_19a

    :cond_182
    const/16 v3, 0x68

    if-eq v1, v3, :cond_18a

    const/16 v5, 0x69

    if-ne v1, v5, :cond_1c1

    :cond_18a
    if-eqz v9, :cond_199

    if-ne v1, v3, :cond_194

    .line 472
    iget-object v1, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v1}, Lcom/kannova/app/GeckoBrowser;->zoomOut()V

    goto :goto_199

    :cond_194
    iget-object v1, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v1}, Lcom/kannova/app/GeckoBrowser;->zoomIn()V

    :cond_199
    :goto_199
    return v7

    :cond_19a
    :goto_19a
    if-eqz v9, :cond_1ba

    if-ne v1, v5, :cond_1ab

    .line 471
    iget-object v2, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2}, Lcom/kannova/app/GeckoBrowser;->canGoBack()Z

    move-result v2

    if-eqz v2, :cond_1ab

    iget-object v2, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2}, Lcom/kannova/app/GeckoBrowser;->goBack()V

    :cond_1ab
    if-ne v1, v3, :cond_1ba

    iget-object v1, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v1}, Lcom/kannova/app/GeckoBrowser;->canGoForward()Z

    move-result v1

    if-eqz v1, :cond_1ba

    iget-object v1, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v1}, Lcom/kannova/app/GeckoBrowser;->goForward()V

    :cond_1ba
    return v7

    :cond_1bb
    :goto_1bb
    if-eqz v9, :cond_1c0

    .line 466
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->master()V

    :cond_1c0
    return v7

    :cond_1c1
    const/16 v3, 0x52

    if-ne v1, v3, :cond_1cb

    if-eqz v9, :cond_1ca

    .line 474
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->master()V

    :cond_1ca
    return v7

    :cond_1cb
    const-wide/16 v10, 0x226

    if-ne v1, v4, :cond_1e3

    if-eqz v9, :cond_1e3

    .line 475
    invoke-virtual {v6}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v3

    invoke-virtual {v6}, Landroid/view/KeyEvent;->getDownTime()J

    move-result-wide v16

    sub-long v3, v3, v16

    cmp-long v3, v3, v10

    if-lez v3, :cond_1e3

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->master()V

    return v7

    :cond_1e3
    const/16 v3, 0x55

    const/16 v4, 0x5a

    const/16 v5, 0x59

    move-wide/from16 v16, v10

    const/16 v10, 0x7f

    const/16 v11, 0x7e

    if-eq v1, v3, :cond_2a2

    if-eq v1, v11, :cond_2a2

    if-eq v1, v10, :cond_2a2

    if-eq v1, v5, :cond_2a2

    if-ne v1, v4, :cond_1fb

    goto/16 :goto_2a2

    :cond_1fb
    const/16 v3, 0x15

    if-eq v1, v3, :cond_20c

    const/16 v3, 0x16

    if-eq v1, v3, :cond_20c

    if-eq v1, v12, :cond_20c

    const/16 v3, 0x14

    if-ne v1, v3, :cond_20a

    goto :goto_20c

    :cond_20a
    move v3, v8

    goto :goto_20d

    :cond_20c
    :goto_20c
    move v3, v7

    :goto_20d
    if-eq v1, v13, :cond_21c

    if-ne v1, v15, :cond_21a

    const/16 v4, 0x201

    .line 478
    invoke-virtual {v6, v4}, Landroid/view/KeyEvent;->isFromSource(I)Z

    move-result v4

    if-eqz v4, :cond_21a

    goto :goto_21c

    :cond_21a
    move v4, v8

    goto :goto_21d

    :cond_21c
    :goto_21c
    move v4, v7

    :goto_21d
    if-nez v3, :cond_221

    if-eqz v4, :cond_225

    :cond_221
    if-eqz v14, :cond_225

    .line 479
    iput-boolean v7, v0, Lcom/kannova/app/MainActivity;->remoteInput:Z

    :cond_225
    if-eqz v4, :cond_260

    if-eqz v2, :cond_23b

    .line 481
    invoke-virtual {v6}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v4

    if-nez v4, :cond_232

    iput-boolean v8, v0, Lcom/kannova/app/MainActivity;->centerLong:Z

    goto :goto_234

    :cond_232
    iput-boolean v7, v0, Lcom/kannova/app/MainActivity;->centerLong:Z

    :goto_234
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->usePointer()Z

    move-result v4

    if-eqz v4, :cond_23b

    return v7

    :cond_23b
    if-eqz v9, :cond_254

    .line 482
    iget-boolean v4, v0, Lcom/kannova/app/MainActivity;->centerLong:Z

    if-nez v4, :cond_24e

    invoke-virtual {v6}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v4

    invoke-virtual {v6}, Landroid/view/KeyEvent;->getDownTime()J

    move-result-wide v10

    sub-long/2addr v4, v10

    cmp-long v4, v4, v16

    if-lez v4, :cond_254

    :cond_24e
    iput-boolean v8, v0, Lcom/kannova/app/MainActivity;->centerLong:Z

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->master()V

    return v7

    :cond_254
    if-eqz v9, :cond_260

    .line 483
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->usePointer()Z

    move-result v4

    if-eqz v4, :cond_260

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->click()V

    return v7

    :cond_260
    if-eqz v3, :cond_272

    .line 485
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->usePointer()Z

    move-result v3

    if-eqz v3, :cond_272

    if-eqz v2, :cond_271

    invoke-virtual {v6}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/kannova/app/MainActivity;->move(II)V

    :cond_271
    return v7

    :cond_272
    const/16 v3, 0x5c

    const/16 v4, 0xa6

    if-eq v1, v4, :cond_288

    if-eq v1, v3, :cond_288

    const/16 v5, 0xa7

    if-eq v1, v5, :cond_288

    const/16 v5, 0x5d

    if-ne v1, v5, :cond_283

    goto :goto_288

    .line 487
    :cond_283
    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v1

    return v1

    :cond_288
    :goto_288
    if-eqz v2, :cond_2a1

    .line 486
    iget-object v2, v0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v2, :cond_2a1

    iget-object v2, v0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v2, :cond_2a1

    if-eq v1, v4, :cond_29b

    if-ne v1, v3, :cond_297

    goto :goto_29b

    :cond_297
    const v1, 0x3f266666    # 0.65f

    goto :goto_29e

    :cond_29b
    :goto_29b
    const v1, -0x40d9999a    # -0.65f

    :goto_29e
    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->scrollPanel(F)V

    :cond_2a1
    return v7

    :cond_2a2
    :goto_2a2
    if-eqz v9, :cond_2bd

    if-ne v1, v11, :cond_2a9

    .line 476
    const-string v1, "play"

    goto :goto_2ba

    :cond_2a9
    if-ne v1, v10, :cond_2ae

    const-string v1, "pause"

    goto :goto_2ba

    :cond_2ae
    if-ne v1, v5, :cond_2b3

    const-string v1, "rewind"

    goto :goto_2ba

    :cond_2b3
    if-ne v1, v4, :cond_2b8

    const-string v1, "forward"

    goto :goto_2ba

    :cond_2b8
    const-string v1, "toggle"

    :goto_2ba
    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->videoAction(Ljava/lang/String;)V

    :cond_2bd
    return v7
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 428
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_92

    const/16 v0, 0x1002

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->isFromSource(I)Z

    move-result v0

    if-nez v0, :cond_1e

    const/16 v0, 0x2002

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->isFromSource(I)Z

    move-result v0

    if-nez v0, :cond_1e

    const/16 v0, 0x4002

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->isFromSource(I)Z

    move-result v0

    if-eqz v0, :cond_92

    :cond_1e
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->remoteInput:Z

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->hidePointer()V

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v1, :cond_2d

    const-string v2, "clear"

    invoke-virtual {v1, v2, v0}, Lcom/kannova/app/GeckoBrowser;->navigate(Ljava/lang/String;I)Z

    .line 429
    :cond_2d
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v0, :cond_35

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-eqz v0, :cond_92

    :cond_35
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_92

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getLeft()I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {p0, v2}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v3

    sub-int/2addr v1, v3

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_92

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getRight()I

    move-result v1

    invoke-virtual {p0, v2}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v3

    add-int/2addr v1, v3

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_92

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getTop()I

    move-result v1

    invoke-virtual {p0, v2}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v3

    sub-int/2addr v1, v3

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_92

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getBottom()I

    move-result v1

    invoke-virtual {p0, v2}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_92

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->revealEdge()V

    .line 431
    :cond_92
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method displayAdvanced()V
    .registers 18

    move-object/from16 v0, p0

    .line 550
    sget-object v1, Lcom/kannova/app/Palettes;->NAMES:[Ljava/lang/String;

    .line 551
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->pageTheme()I

    move-result v3

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->localTheme()I

    move-result v3

    if-ltz v3, :cond_1b

    const-string v3, " \u00b7 site override"

    goto :goto_1d

    :cond_1b
    const-string v3, " \u00b7 global"

    :goto_1d
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 552
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->nativeTheme()Z

    move-result v3

    if-eqz v3, :cond_42

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->pageTheme()I

    move-result v3

    const/4 v4, 0x4

    if-eq v3, v4, :cond_42

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " (native for compatibility)"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 553
    :cond_42
    iget-boolean v3, v0, Lcom/kannova/app/MainActivity;->desktop:Z

    if-eqz v3, :cond_49

    const-string v3, "On"

    goto :goto_4b

    :cond_49
    const-string v3, "Off"

    :goto_4b
    const-string v4, "Desktop layout: "

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Current website theme: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Default theme: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v0, Lcom/kannova/app/MainActivity;->theme:I

    invoke-static {v3}, Lcom/kannova/app/Palettes;->valid(I)I

    move-result v3

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Rendering engine: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/kannova/app/MainActivity;->ENGINES:[Ljava/lang/String;

    iget v3, v0, Lcom/kannova/app/MainActivity;->themeEngine:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v15, "Kannova interface theme"

    const-string v16, "Restore website appearance (Original)"

    const-string v9, "Brightness / contrast / warmth"

    const-string v10, "Zoom in"

    const-string v11, "Zoom out"

    const-string v12, "Text size"

    const-string v13, "Reset zoom"

    const-string v14, "Reader view"

    filled-new-array/range {v5 .. v16}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda83;

    invoke-direct {v2, v0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda83;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v3, "Page display"

    invoke-virtual {v0, v3, v1, v2}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method displayMenu()V
    .registers 2

    .line 548
    new-instance v0, Lcom/kannova/app/ControlCenter;

    invoke-direct {v0, p0}, Lcom/kannova/app/ControlCenter;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->appearance()V

    return-void
.end method

.method downloadCurrentMedia()V
    .registers 3

    .line 610
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/MediaPolicy;->restricted(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_1a

    .line 611
    :cond_d
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    .line 612
    new-instance v1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda76;

    invoke-direct {v1, p0, v0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda76;-><init>(Lcom/kannova/app/MainActivity;Ljava/lang/String;)V

    const-string v0, "(function(){var out=[];function scan(d,depth){if(depth>4)return;for(var v of d.querySelectorAll(\'video,audio\')){if(v.mediaKeys||!v.currentSrc||v.srcObject)continue;var src=Array.from(v.querySelectorAll(\'source\')).find(s=>s.src===v.currentSrc);out.push({url:v.currentSrc,mime:src?src.type:\'\',active:!v.paused,area:v.clientWidth*v.clientHeight});}for(var f of d.querySelectorAll(\'iframe\'))try{if(f.contentDocument)scan(f.contentDocument,depth+1)}catch(e){}}scan(document,0);return JSON.stringify(out.sort((a,b)=>Number(b.active)-Number(a.active)||b.area-a.area).slice(0,30));})()"

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/MainActivity;->js(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void

    .line 610
    :cond_1a
    :goto_1a
    const-string v0, "Download unavailable"

    const-string v1, "Private sessions and protected streaming providers are not supported. Use the service\'s official download options."

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method downloadList(Ljava/lang/String;Ljava/io/File;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 385
    new-instance v0, Ljava/net/URL;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://easylist.to/easylist/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    const/16 v0, 0x1b58

    .line 386
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x2710

    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 387
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 389
    :try_start_41
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_d4

    .line 390
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_4d
    .catchall {:try_start_41 .. :try_end_4d} :catchall_dc

    :try_start_4d
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_52
    .catchall {:try_start_4d .. :try_end_52} :catchall_c8

    const/16 v4, 0x2000

    :try_start_54
    new-array v4, v4, [B

    const-wide/16 v5, 0x0

    :goto_58
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_74

    int-to-long v8, v7

    add-long/2addr v5, v8

    const-wide/32 v8, 0x7a1200

    cmp-long v8, v5, v8

    if-gtz v8, :cond_6c

    invoke-virtual {v3, v4, v0, v7}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_58

    :cond_6c
    new-instance p2, Ljava/io/IOException;

    const-string v0, "large"

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_74
    .catchall {:try_start_54 .. :try_end_74} :catchall_be

    :cond_74
    :try_start_74
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_77
    .catchall {:try_start_74 .. :try_end_77} :catchall_c8

    if-eqz v2, :cond_7c

    :try_start_79
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 391
    :cond_7c
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_86
    .catchall {:try_start_79 .. :try_end_86} :catchall_dc

    :try_start_86
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_ac

    const-string v3, "[Adblock"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_92
    .catchall {:try_start_86 .. :try_end_92} :catchall_b4

    if-eqz v2, :cond_ac

    :try_start_94
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 392
    invoke-virtual {v1, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p2
    :try_end_9b
    .catchall {:try_start_94 .. :try_end_9b} :catchall_dc

    if-eqz p2, :cond_a4

    .line 393
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    return-void

    .line 392
    :cond_a4
    :try_start_a4
    new-instance p2, Ljava/io/IOException;

    const-string v0, "replace"

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_ac
    .catchall {:try_start_a4 .. :try_end_ac} :catchall_dc

    .line 391
    :cond_ac
    :try_start_ac
    new-instance p2, Ljava/io/IOException;

    const-string v2, "invalid list"

    invoke-direct {p2, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_b4
    .catchall {:try_start_ac .. :try_end_b4} :catchall_b4

    :catchall_b4
    move-exception p2

    :try_start_b5
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_b8
    .catchall {:try_start_b5 .. :try_end_b8} :catchall_b9

    goto :goto_bd

    :catchall_b9
    move-exception v0

    :try_start_ba
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_bd
    throw p2
    :try_end_be
    .catchall {:try_start_ba .. :try_end_be} :catchall_dc

    :catchall_be
    move-exception p2

    .line 390
    :try_start_bf
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_c2
    .catchall {:try_start_bf .. :try_end_c2} :catchall_c3

    goto :goto_c7

    :catchall_c3
    move-exception v0

    :try_start_c4
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_c7
    throw p2
    :try_end_c8
    .catchall {:try_start_c4 .. :try_end_c8} :catchall_c8

    :catchall_c8
    move-exception p2

    if-eqz v2, :cond_d3

    :try_start_cb
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_ce
    .catchall {:try_start_cb .. :try_end_ce} :catchall_cf

    goto :goto_d3

    :catchall_cf
    move-exception v0

    :try_start_d0
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d3
    :goto_d3
    throw p2

    .line 389
    :cond_d4
    new-instance p2, Ljava/io/IOException;

    const-string v0, "HTTP"

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_dc
    .catchall {:try_start_d0 .. :try_end_dc} :catchall_dc

    :catchall_dc
    move-exception p2

    .line 393
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    throw p2
.end method

.method dp(F)I
    .registers 3

    .line 127
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method edgeParams()Landroid/widget/FrameLayout$LayoutParams;
    .registers 11

    .line 192
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v0, :cond_7

    const/high16 v0, 0x42100000    # 36.0f

    goto :goto_9

    :cond_7
    const/high16 v0, 0x42000000    # 32.0f

    :goto_9
    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v0

    const/high16 v1, 0x42500000    # 52.0f

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v1

    iget-boolean v2, p0, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v2, :cond_1a

    const/high16 v2, 0x41600000    # 14.0f

    goto :goto_1c

    :cond_1a
    const/high16 v2, 0x40800000    # 4.0f

    :goto_1c
    invoke-virtual {p0, v2}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v2

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    const/4 v4, 0x0

    if-nez v3, :cond_27

    move v3, v4

    goto :goto_2b

    :cond_27
    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    :goto_2b
    iget-object v5, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    if-nez v5, :cond_31

    move v5, v4

    goto :goto_35

    :cond_31
    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v5

    .line 193
    :goto_35
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x33

    invoke-direct {v6, v0, v1, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    if-lez v3, :cond_82

    if-gtz v5, :cond_41

    goto :goto_82

    .line 195
    :cond_41
    iget v7, p0, Lcom/kannova/app/MainActivity;->edgePosition:I

    const/4 v8, 0x3

    const/4 v9, 0x2

    if-ne v7, v9, :cond_48

    move v7, v8

    :cond_48
    const/4 v9, 0x1

    if-ne v7, v9, :cond_4d

    move v3, v2

    goto :goto_63

    :cond_4d
    sub-int/2addr v3, v0

    if-nez v7, :cond_52

    sub-int/2addr v3, v2

    goto :goto_63

    :cond_52
    mul-int/lit8 v0, v2, 0x2

    sub-int/2addr v3, v0

    .line 196
    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    iget v3, p0, Lcom/kannova/app/MainActivity;->edgeFraction:F

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int v3, v2, v0

    :goto_63
    iput v3, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/4 v0, 0x4

    if-ne v7, v0, :cond_69

    goto :goto_7f

    :cond_69
    sub-int/2addr v5, v1

    if-ne v7, v8, :cond_6f

    sub-int v2, v5, v2

    goto :goto_7f

    :cond_6f
    mul-int/lit8 v0, v2, 0x2

    sub-int/2addr v5, v0

    .line 197
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/kannova/app/MainActivity;->edgeFraction:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/2addr v2, v0

    :goto_7f
    iput v2, v6, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    return-object v6

    :cond_82
    :goto_82
    const/16 v0, 0x15

    .line 194
    iput v0, v6, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    return-object v6
.end method

.method editBookmark(Ljava/lang/String;Ljava/lang/String;IZ)V
    .registers 9

    .line 646
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v0, :cond_5

    goto :goto_18

    .line 647
    :cond_5
    const-string v0, "favorites"

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->list(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->bookmarkIndex(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_12

    goto :goto_18

    .line 648
    :cond_12
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_19

    :goto_18
    return-void

    :cond_19
    if-eqz p4, :cond_28

    .line 650
    :try_start_1b
    iput-object v3, p0, Lcom/kannova/app/MainActivity;->undoBookmark:Lorg/json/JSONObject;

    iput v2, p0, Lcom/kannova/app/MainActivity;->undoBookmarkIndex:I

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->remove(I)Ljava/lang/Object;

    const-string p1, "Bookmark removed. Undo is available in Manage."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_50

    :cond_28
    if-eqz p2, :cond_34

    .line 651
    const-string p3, "name"

    invoke-virtual {p0, p2, p1}, Lcom/kannova/app/MainActivity;->bookmarkName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_50

    .line 652
    :cond_34
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    add-int/2addr p3, v2

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    if-eq p1, v2, :cond_50

    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v1, p1, v3}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {v1, v2, p2}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    .line 653
    :cond_50
    :goto_50
    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_57} :catch_58

    return-void

    .line 654
    :catch_58
    const-string p1, "Bookmark could not be changed."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method editUrl(Z)V
    .registers 9

    if-eqz p1, :cond_5

    .line 518
    const-string v0, "Choose your startup website"

    goto :goto_7

    :cond_5
    const-string v0, "Website address"

    :goto_7
    move-object v2, v0

    if-eqz p1, :cond_e

    const-string v0, "https://www.amazon.ca/"

    :goto_c
    move-object v3, v0

    goto :goto_1c

    :cond_e
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    goto :goto_c

    :cond_19
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    goto :goto_c

    :goto_1c
    new-instance v6, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda81;

    invoke-direct {v6, p0, p1}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda81;-><init>(Lcom/kannova/app/MainActivity;Z)V

    const-string v4, "https://example.com"

    const/4 v5, 0x1

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/kannova/app/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/kannova/app/MainActivity$TextAction;)V

    return-void
.end method

.method endAirInput()V
    .registers 2

    .line 75
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->airInput:Lcom/kannova/app/AirInput;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/kannova/app/AirInput;->cancel()V

    :cond_7
    return-void
.end method

.method exitWebFullscreen()V
    .registers 3

    .line 490
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->exitFullscreen()V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->requestFocus()Z

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->immersive()V

    return-void
.end method

.method favorites()V
    .registers 2

    .line 625
    new-instance v0, Lcom/kannova/app/ControlCenter;

    invoke-direct {v0, p0}, Lcom/kannova/app/ControlCenter;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->bookmarks()V

    return-void
.end method

.method favoritesAdvanced()V
    .registers 6

    .line 627
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v0, :cond_a

    const-string v0, "Favorites are not saved in private browsing."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 628
    :cond_a
    const-string v0, "Pin current website shortcut"

    const-string v1, "Remove a favorite"

    const-string v2, "Open saved favorites"

    const-string v3, "Save current page"

    const-string v4, "Open or save named website profile"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda78;

    invoke-direct {v1, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda78;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v2, "Favorites & website profiles"

    invoke-virtual {p0, v2, v0, v1}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method finishGuide()V
    .registers 3

    .line 547
    const-string v0, "onboarded"

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V
    invoke-static {p0}, Lcom/kannova/app/Startup418;->first(Lcom/kannova/app/MainActivity;)Z
    move-result v0
    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_15

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->editUrl(Z)V

    :cond_15
    return-void
.end method

.method finishLaunch()V
    .registers 4

    const/4 v0, 0x0

    .line 239
    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    if-eqz v1, :cond_1f

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v2, :cond_f

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-eqz v2, :cond_11

    :cond_f
    const/16 v0, 0x8

    :cond_11
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    iget v1, p0, Lcom/kannova/app/MainActivity;->edgeOpacity:I

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    :cond_1f
    invoke-static {p0}, Lcom/kannova/app/AirUi39a;->restoreCursor(Lcom/kannova/app/MainActivity;)V
    invoke-static {p0}, Lcom/kannova/app/Startup418;->launched(Lcom/kannova/app/MainActivity;)V

    return-void
.end method

.method fullscreenChanged(Z)V
    .registers 3

    if-eqz p1, :cond_5

    .line 228
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    iput-object v0, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    if-eqz v0, :cond_1a

    if-nez p1, :cond_15

    iget-boolean p1, p0, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    if-eqz p1, :cond_13

    goto :goto_15

    :cond_13
    const/4 p1, 0x0

    goto :goto_17

    :cond_15
    :goto_15
    const/16 p1, 0x8

    :goto_17
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1a
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyAwake()V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->immersive()V

    return-void
.end method

.method guide(I)V
    .registers 11

    .line 523
    const-string v4, "Make it yours"

    const-string v5, "Ready to explore"

    const-string v0, "Welcome to Kannova"

    const-string v1, "One website, full screen"

    const-string v2, "Navigate your way"

    const-string v3, "Privacy on your terms"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    .line 524
    const-string v5, "Open Advanced Display for Fit to screen, desktop layout, brightness and themes. App & website theme changes both. Use Menu color only or Theme for this site for an override. Cursor & input includes screen rotation and floating menu controls."

    const-string v6, "Use the website player or Air Remote for playback and fullscreen. Main Control includes picture-in-picture, Download video and Download library for authorized direct media. Some services require a supported browser or sign-in."

    const-string v1, "Turn websites into immersive app-like experiences. Choose an address and start exploring."

    const-string v2, "Drag the small edge menu to any side. Tap it or hold OK / Back on a TV. Use the menu to open saved sites or change the startup address."

    const-string v3, "On TV, use the arrows to highlight a control and press OK to select. For a pointer, choose Cursor & input \u2192 Remote cursor. TVs receive control only. On a phone or tablet, choose Receive control to show a code or Use as remote to scan it. Compare the numbers. Turn motion on when ready."

    const-string v4, "Open Main Control → Extensions to install uBlock Origin for ad and tracker filtering or SponsorBlock to skip reported sponsor segments. Choose Install under each name and review its permissions. Built-in protection works without either extension."

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    .line 525
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-virtual {p0, v4}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-virtual {p0, v6}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v6

    invoke-virtual {p0, v4}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v4

    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {p0, v7}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v7

    invoke-virtual {v3, v5, v6, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 526
    new-instance v4, Lcom/kannova/app/MainActivity$GuideArt;

    invoke-direct {v4, p0, p1}, Lcom/kannova/app/MainActivity$GuideArt;-><init>(Lcom/kannova/app/MainActivity;I)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-boolean v6, p0, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v6, :cond_58

    const/high16 v6, 0x43020000    # 130.0f

    goto :goto_5a

    :cond_58
    const/high16 v6, 0x43160000    # 150.0f

    :goto_5a
    invoke-virtual {p0, v6}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v6

    const/4 v7, -0x1

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 527
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v6, p1, 0x1

    const-string v7, "\u25cf\u25cf\u25cf\u25cf\u25cf\u25cf"

    const/4 v8, 0x0

    invoke-virtual {v7, v8, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\u25cb\u25cb\u25cb\u25cb\u25cb\u25cb"

    invoke-virtual {v7, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v5, Lcom/kannova/app/Palettes;->COLORS:[[Ljava/lang/String;

    iget v6, p0, Lcom/kannova/app/MainActivity;->uiTheme:I

    aget-object v5, v5, v6

    const/4 v6, 0x3

    aget-object v5, v5, v6

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v5, 0x41900000    # 18.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 528
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aget-object v1, v1, p1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean v1, p0, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v1, :cond_b7

    goto :goto_b9

    :cond_b7
    const/high16 v5, 0x41800000    # 16.0f

    :goto_b9
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v5

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v1

    invoke-virtual {v4, v8, v5, v8, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 529
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    aget-object v3, v0, p1

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda41;

    invoke-direct {v2, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda41;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v3, "Skip"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    if-lez p1, :cond_f2

    .line 530
    new-instance v2, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda42;

    invoke-direct {v2, p0, p1}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda42;-><init>(Lcom/kannova/app/MainActivity;I)V

    const-string v3, "Back"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :cond_f2
    const/4 v2, 0x5

    if-ne p1, v2, :cond_f8

    .line 531
    const-string v2, "Get started"

    goto :goto_fa

    :cond_f8
    const-string v2, "Next"

    :goto_fa
    new-instance v3, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda43;

    invoke-direct {v3, p0, p1, v0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda43;-><init>(Lcom/kannova/app/MainActivity;I[Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1, v8}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-static {p1}, Lcom/kannova/app/LegacyDialogs;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    return-void
.end method

.method hidePointer()V
    .registers 2

    const/4 v0, 0x0

    .line 426
    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->visiblePointer:Z

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->pointer:Lcom/kannova/app/MainActivity$Pointer;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity$Pointer;->invalidate()V

    :cond_a
    return-void
.end method

.method immersive()V
    .registers 3

    .line 189
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method input(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/kannova/app/MainActivity$TextAction;)V
    .registers 10

    .line 510
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    if-eqz p4, :cond_17

    const/16 p2, 0x10

    goto :goto_18

    :cond_17
    const/4 p2, 0x0

    :goto_18
    or-int/2addr p2, v1

    .line 511
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setInputType(I)V

    .line 512
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 p3, 0x41c00000    # 24.0f

    invoke-virtual {p0, p3}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v3

    invoke-virtual {p0, p3}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result p3

    invoke-virtual {p0, v2}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v2

    invoke-virtual {p2, v1, v3, p3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 513
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "Cancel"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "Continue"

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 514
    new-instance p2, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda67;

    invoke-direct {p2, p1, v0, p4, p5}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda67;-><init>(Landroid/app/AlertDialog;Landroid/widget/EditText;ZLcom/kannova/app/MainActivity$TextAction;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 515
    invoke-static {p1}, Lcom/kannova/app/LegacyDialogs;->show(Landroid/app/Dialog;)V

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    return-void
.end method

.method installEdgeDrag()V
    .registers 3

    .line 816
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    new-instance v1, Lcom/kannova/app/MainActivity$1;

    invoke-direct {v1, p0}, Lcom/kannova/app/MainActivity$1;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method installSponsors(Ljava/lang/String;Lorg/json/JSONArray;)V
    .registers 3
    invoke-static {p0,p1,p2}, Lcom/kannova/app/Upstream399;->sponsors(Lcom/kannova/app/MainActivity;Ljava/lang/String;Lorg/json/JSONArray;)V
    return-void
.end method

.method isException(Ljava/lang/String;)Z
    .registers 3

    .line 266
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->exceptions:Ljava/util/Set;

    invoke-static {p1}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method isStartupPage(Ljava/lang/String;)Z
    .registers 4
    invoke-static {p0}, Lcom/kannova/app/Startup418;->local(Lcom/kannova/app/MainActivity;)Z
    move-result v0
    if-nez v0, :cond_14

    .line 238
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/kannova/app/UiPolicy;->sameBookmark(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_14

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "restore"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_14

    return v1

    :cond_14
    const/4 p1, 0x0

    return p1
.end method

.method js(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/webkit/ValueCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 341
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2}, Lcom/kannova/app/GeckoBrowser;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_7
    return-void
.end method

.method synthetic lambda$applyTheme$9$com-kannova-app-MainActivity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 330
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_34

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->appliedThemeSignature:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_34

    iget-boolean p1, p0, Lcom/kannova/app/MainActivity;->pageReady:Z

    if-nez p1, :cond_15

    goto :goto_34

    :cond_15
    const-string p1, "\"dynamic\""

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_34

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "if(window.__kannovaTheme32)window.__kannovaTheme32.stop();if(window.__kannovaTheme)window.__kannovaTheme.stop();if(window.__kannovaDarkReader32)try{window.__kannovaDarkReader32.disable()}catch(e){};"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/kannova/app/MainActivity;->js(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    const-string p1, "Dynamic theme unavailable; adaptive fallback applied."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    :cond_34
    :goto_34
    return-void
.end method

.method synthetic lambda$captureBookmarkIcon$52$com-kannova-app-MainActivity(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 670
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_4a

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v0, :cond_b

    goto :goto_4a

    :cond_b
    invoke-static {p2}, Lcom/kannova/app/MainActivity;->decodeJs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/kannova/app/MainActivity;->bookmarkBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_16

    goto :goto_4a

    .line 671
    :cond_16
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->bookmarkIndex(Ljava/lang/String;)I

    move-result p1

    const-string v0, "favorites"

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->list(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_27

    goto :goto_4a

    :cond_27
    :try_start_27
    const-string v2, "icon"

    invoke-virtual {p1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz p1, :cond_4a

    iget-object p1, p1, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    if-eqz p1, :cond_45

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    iget-object p1, p1, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->hasFocus()Z

    move-result p1

    if-nez p1, :cond_4a

    :cond_45
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    invoke-virtual {p1}, Lcom/kannova/app/ControlCenter;->refresh()V
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_4a} :catch_4a

    :catch_4a
    :cond_4a
    :goto_4a
    return-void
.end method

.method synthetic lambda$clearData$44$com-kannova-app-MainActivity(ILandroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    if-nez p1, :cond_12

    .line 602
    iget-boolean p1, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz p1, :cond_c

    const-string p1, "Private data is deleted when the private session closes."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_c
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->clearSiteData()V

    return-void

    :cond_12
    const/4 p2, 0x1

    if-ne p1, p2, :cond_22

    .line 603
    const-string p1, "history"

    const-string p2, "[]"

    invoke-virtual {p0, p1, p2}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->clearHistory()V

    return-void

    :cond_22
    const/4 p3, 0x2

    if-ne p1, p3, :cond_30

    .line 604
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1, p2}, Lcom/kannova/app/GeckoBrowser;->clearCache(Z)V

    const-string p1, "Cache clearing requested; login cookies retained."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 605
    :cond_30
    iget-boolean p1, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez p1, :cond_52

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p1, ""

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->finish()V

    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/kannova/app/MainActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->startActivity(Landroid/content/Intent;)V

    :cond_52
    return-void
.end method

.method synthetic lambda$clearData$45$com-kannova-app-MainActivity(I)V
    .registers 5

    .line 601
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Confirm clear"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "This action cannot be undone."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda47;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda47;-><init>(Lcom/kannova/app/MainActivity;I)V

    const-string p1, "Clear"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 606
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$controlsAdvanced$29$com-kannova-app-MainActivity([Ljava/lang/String;I)V
    .registers 4

    .line 573
    iput p2, p0, Lcom/kannova/app/MainActivity;->mode:I

    const-string v0, "cursorMode"

    invoke-virtual {p0, v0, p2}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->hidePointer()V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->requestFocus()Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    aget-object p1, p1, p2

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " selected. Back will not change this preference."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$controlsAdvanced$30$com-kannova-app-MainActivity(I)V
    .registers 3

    .line 574
    iput p1, p0, Lcom/kannova/app/MainActivity;->cursorSize:I

    const-string v0, "cursorSize"

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->showPointer()V

    return-void
.end method

.method synthetic lambda$controlsAdvanced$31$com-kannova-app-MainActivity(I)V
    .registers 3

    .line 575
    iput p1, p0, Lcom/kannova/app/MainActivity;->cursorSpeed:I

    const-string v0, "cursorSpeed"

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$controlsAdvanced$32$com-kannova-app-MainActivity(I)V
    .registers 7

    .line 0
    const v0, -0x9d2056

    const/16 v1, -0x40ac

    const v2, -0x4d5f01

    const v3, -0xbb7501

    const/4 v4, -0x1

    .line 576
    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    aget p1, v0, p1

    iput p1, p0, Lcom/kannova/app/MainActivity;->cursorColor:I

    const-string v0, "cursorColor"

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->showPointer()V

    return-void
.end method

.method synthetic lambda$controlsAdvanced$33$com-kannova-app-MainActivity(I)V
    .registers 3

    .line 577
    iput p1, p0, Lcom/kannova/app/MainActivity;->orientation:I

    const-string v0, "orientation"

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyOrientation()V

    return-void
.end method

.method synthetic lambda$controlsAdvanced$34$com-kannova-app-MainActivity(I)V
    .registers 6

    .line 0
    const/4 v0, 0x3

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 578
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    aget p1, v0, p1

    iput p1, p0, Lcom/kannova/app/MainActivity;->edgePosition:I

    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p0, Lcom/kannova/app/MainActivity;->edgeFraction:F

    const-string v0, "edgePosition"

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    const-string p1, "edgeFraction"

    const/16 v0, 0x1f4

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->edgeParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method synthetic lambda$controlsAdvanced$35$com-kannova-app-MainActivity(I)V
    .registers 4

    .line 579
    iput p1, p0, Lcom/kannova/app/MainActivity;->edgeOpacity:I

    const-string v0, "edgeOpacity"

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    int-to-float p1, p1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setAlpha(F)V

    return-void
.end method

.method synthetic lambda$controlsAdvanced$36$com-kannova-app-MainActivity(I)V
    .registers 3

    .line 580
    const-string v0, "deadZone"

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$controlsAdvanced$37$com-kannova-app-MainActivity([Ljava/lang/String;I)V
    .registers 10

    .line 0
    if-nez p2, :cond_d

    .line 573
    new-instance v2, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda50;

    invoke-direct {v2, p0, p1}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda50;-><init>(Lcom/kannova/app/MainActivity;[Ljava/lang/String;)V

    const-string v3, "Cursor mode"

    invoke-virtual {p0, v3, p1, v2}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    :cond_d
    const/4 v1, 0x1

    if-ne p2, v1, :cond_22

    .line 574
    iget v2, p0, Lcom/kannova/app/MainActivity;->cursorSize:I

    new-instance v6, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda51;

    invoke-direct {v6, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda51;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Cursor radius"

    const/4 v3, 0x4

    const/16 v4, 0x18

    const/4 v5, 0x2

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/MainActivity;->stepper(Ljava/lang/String;IIIILcom/kannova/app/MainActivity$IntAction;)V

    return-void

    :cond_22
    const/4 v3, 0x2

    if-ne p2, v3, :cond_37

    .line 575
    iget v2, p0, Lcom/kannova/app/MainActivity;->cursorSpeed:I

    new-instance v6, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda52;

    invoke-direct {v6, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda52;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Cursor speed"

    const/4 v3, 0x6

    const/16 v4, 0x24

    const/4 v5, 0x3

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/MainActivity;->stepper(Ljava/lang/String;IIIILcom/kannova/app/MainActivity$IntAction;)V

    return-void

    :cond_37
    const/4 v3, 0x3

    if-ne p2, v3, :cond_53

    .line 576
    const-string v1, "Green"

    const-string v2, "Amber"

    const-string v3, "Violet"

    const-string v4, "Blue"

    const-string v5, "White"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda53;

    invoke-direct {v2, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda53;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v3, "Pointer color"

    invoke-virtual {p0, v3, v1, v2}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    :cond_53
    const/4 v3, 0x4

    if-ne p2, v3, :cond_75

    .line 577
    iget-boolean v1, p0, Lcom/kannova/app/MainActivity;->tv:Z

    if-eqz v1, :cond_60

    const-string v1, "TV stays landscape."

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_60
    const-string v1, "Portrait"

    const-string v2, "Landscape"

    const-string v3, "Auto (follow device)"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda54;

    invoke-direct {v2, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda54;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v3, "Screen rotation"

    invoke-virtual {p0, v3, v1, v2}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    :cond_75
    const/4 v3, 0x5

    if-ne p2, v3, :cond_8f

    .line 578
    const-string v1, "Bottom edge"

    const-string v2, "Top edge"

    const-string v3, "Right edge"

    const-string v4, "Left edge"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda55;

    invoke-direct {v2, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda55;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v3, "Floating menu position"

    invoke-virtual {p0, v3, v1, v2}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    :cond_8f
    const/4 v3, 0x6

    if-ne p2, v3, :cond_a6

    .line 579
    iget v2, p0, Lcom/kannova/app/MainActivity;->edgeOpacity:I

    new-instance v6, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda56;

    invoke-direct {v6, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda56;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Idle opacity (%)"

    const/16 v3, 0x14

    const/16 v4, 0x64

    const/16 v5, 0xa

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/MainActivity;->stepper(Ljava/lang/String;IIIILcom/kannova/app/MainActivity$IntAction;)V

    return-void

    :cond_a6
    const/4 v3, 0x7

    if-ne p2, v3, :cond_b9

    .line 580
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->usePointer()Z

    move-result v1

    if-eqz v1, :cond_b3

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->showPointer()V

    return-void

    :cond_b3
    const-string v1, "Cursor is disabled by your selected mode."

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_b9
    const/16 v3, 0x8

    if-ne p2, v3, :cond_e0

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "controllerNav"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    xor-int/2addr v2, v1

    invoke-virtual {p0, v3, v2}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_d4

    const-string v1, "enabled"

    goto :goto_d6

    :cond_d4
    const-string v1, "off; website receives inputs"

    :goto_d6
    const-string v2, "Controller navigation "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_e0
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "deadZone"

    const/16 v3, 0x14

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    new-instance v6, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda57;

    invoke-direct {v6, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda57;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Analog dead zone (%)"

    const/16 v3, 0xa

    const/16 v4, 0x28

    const/4 v5, 0x5

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/MainActivity;->stepper(Ljava/lang/String;IIIILcom/kannova/app/MainActivity$IntAction;)V

    return-void
.end method

.method synthetic lambda$diagnostic$69$com-kannova-app-MainActivity(I)V
    .registers 3

    const/4 v0, 0x7
    if-ne p1, v0, :nav39_other_diag
    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->showDiagnostics(Lcom/kannova/app/MainActivity;)V
    return-void
    :nav39_other_diag
    .line 0
    const/4 v0, 0x6

    if-ne p1, v0, :cond_7

    .line 741
    invoke-static {p0}, Lcom/kannova/app/DeviceCheck;->show(Lcom/kannova/app/MainActivity;)V

    return-void

    :cond_7
    if-nez p1, :cond_f

    const-string p1, "diagnostic"

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->videoAction(Ljava/lang/String;)V

    return-void

    :cond_f
    const/4 v0, 0x1

    if-ne p1, v0, :cond_18

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->reload()V

    return-void

    :cond_18
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1f

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->privacyMenu()V

    return-void

    :cond_1f
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2a

    const-string p1, "GeckoView"

    const-string v0, "Mozilla GeckoView 162 (bundled). Google and other services may reject embedded sign-in; Kannova never overrides their security decisions."

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2a
    const/4 v0, 0x5

    if-ne p1, v0, :cond_31

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->playbackIsolation()V

    return-void

    :cond_31
    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->setLocalTheme(I)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->reloadAppearance()V

    return-void
.end method

.method synthetic lambda$displayAdvanced$21$com-kannova-app-MainActivity(I)V
    .registers 3

    .line 555
    sget-object v0, Lcom/kannova/app/Palettes;->NAMES:[Ljava/lang/String;

    array-length v0, v0

    if-ne p1, v0, :cond_6

    const/4 p1, -0x1

    :cond_6
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->setLocalTheme(I)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->previewTheme()V

    return-void
.end method

.method synthetic lambda$displayAdvanced$22$com-kannova-app-MainActivity(I)V
    .registers 3

    .line 556
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->chooseDefaultTheme(I)V

    return-void
.end method

.method synthetic lambda$displayAdvanced$23$com-kannova-app-MainActivity(I)V
    .registers 3

    .line 557
    iput p1, p0, Lcom/kannova/app/MainActivity;->themeEngine:I

    const-string v0, "themeEngine"

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->previewTheme()V

    return-void
.end method

.method synthetic lambda$displayAdvanced$24$com-kannova-app-MainActivity(ILjava/lang/String;I)V
    .registers 5

    .line 0
    if-nez p1, :cond_5

    .line 558
    iput p3, p0, Lcom/kannova/app/MainActivity;->themeBrightness:I

    goto :goto_d

    :cond_5
    const/4 v0, 0x1

    if-ne p1, v0, :cond_b

    iput p3, p0, Lcom/kannova/app/MainActivity;->themeContrast:I

    goto :goto_d

    :cond_b
    iput p3, p0, Lcom/kannova/app/MainActivity;->themeWarmth:I

    :goto_d
    invoke-virtual {p0, p2, p3}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->previewTheme()V

    return-void
.end method

.method synthetic lambda$displayAdvanced$25$com-kannova-app-MainActivity(I)V
    .registers 10

    .line 558
    const-string v0, "contrast"

    const-string v1, "sepia"

    const-string v2, "brightness"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    aget-object v2, v0, p1

    if-nez p1, :cond_12

    iget v0, p0, Lcom/kannova/app/MainActivity;->themeBrightness:I

    :goto_10
    move v3, v0

    goto :goto_1b

    :cond_12
    const/4 v0, 0x1

    if-ne p1, v0, :cond_18

    iget v0, p0, Lcom/kannova/app/MainActivity;->themeContrast:I

    goto :goto_10

    :cond_18
    iget v0, p0, Lcom/kannova/app/MainActivity;->themeWarmth:I

    goto :goto_10

    :goto_1b
    const/4 v0, 0x2

    if-ne p1, v0, :cond_20

    const/4 v1, 0x0

    goto :goto_22

    :cond_20
    const/16 v1, 0x32

    :goto_22
    move v4, v1

    if-ne p1, v0, :cond_28

    const/16 v0, 0x64

    goto :goto_2a

    :cond_28
    const/16 v0, 0x96

    :goto_2a
    move v5, v0

    new-instance v7, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda48;

    invoke-direct {v7, p0, p1, v2}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda48;-><init>(Lcom/kannova/app/MainActivity;ILjava/lang/String;)V

    const/16 v6, 0xa

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lcom/kannova/app/MainActivity;->stepper(Ljava/lang/String;IIIILcom/kannova/app/MainActivity$IntAction;)V

    return-void
.end method

.method synthetic lambda$displayAdvanced$26$com-kannova-app-MainActivity(I)V
    .registers 4

    .line 560
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->getSettings()Lcom/kannova/app/GeckoBrowser$Settings;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/kannova/app/GeckoBrowser$Settings;->setTextZoom(I)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "textZoom:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v1}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$displayAdvanced$27$com-kannova-app-MainActivity(I)V
    .registers 3

    .line 0
    const/4 v0, 0x6

    .line 563
    new-array v0, v0, [I

    fill-array-data v0, :array_c

    aget p1, v0, p1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->applyInterfaceTheme(I)V

    return-void

    :array_c
    .array-data 4
        0x5
        0x6
        0x7
        0x8
        0x2
        0x3
    .end array-data
.end method

.method synthetic lambda$displayAdvanced$28$com-kannova-app-MainActivity(I)V
    .registers 11

    .line 0
    const/4 v0, 0x1

    if-nez p1, :cond_10

    .line 554
    iget-boolean p1, p0, Lcom/kannova/app/MainActivity;->desktop:Z

    xor-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->setSiteDesktop(Z)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->closeVideo()V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->reloadAppearance()V

    return-void

    :cond_10
    if-ne p1, v0, :cond_21

    .line 555
    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->themeOptions(Z)[Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda17;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Theme for this site"

    invoke-virtual {p0, v1, p1, v0}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    :cond_21
    const/4 v0, 0x2

    const/4 v1, 0x0

    if-ne p1, v0, :cond_34

    .line 556
    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->themeOptions(Z)[Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda18;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "App & website theme (also resets this site\'s override)"

    invoke-virtual {p0, v1, p1, v0}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    :cond_34
    const/4 v0, 0x3

    if-ne p1, v0, :cond_44

    .line 557
    sget-object p1, Lcom/kannova/app/MainActivity;->ENGINES:[Ljava/lang/String;

    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda19;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Rendering strategy"

    invoke-virtual {p0, v1, p1, v0}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    :cond_44
    const/4 v0, 0x4

    if-ne p1, v0, :cond_5c

    .line 558
    const-string p1, "Contrast"

    const-string v0, "Warmth"

    const-string v1, "Brightness"

    filled-new-array {v1, p1, v0}, [Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda20;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Theme adjustments"

    invoke-virtual {p0, v1, p1, v0}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    :cond_5c
    const/4 v2, 0x5

    if-ne p1, v2, :cond_65

    .line 559
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->zoomIn()V

    return-void

    :cond_65
    const/4 v2, 0x6

    if-ne p1, v2, :cond_6e

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->zoomOut()V

    return-void

    :cond_6e
    const/4 v2, 0x7

    if-ne p1, v2, :cond_8e

    .line 560
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->getSettings()Lcom/kannova/app/GeckoBrowser$Settings;

    move-result-object p1

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser$Settings;->getTextZoom()I

    move-result v2

    new-instance v6, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda21;

    invoke-direct {v6, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda21;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Text zoom (%)"

    const/16 v3, 0x32

    const/16 v4, 0xc8

    const/16 v5, 0xa

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/MainActivity;->stepper(Ljava/lang/String;IIIILcom/kannova/app/MainActivity$IntAction;)V

    move-object v2, v0

    return-void

    :cond_8e
    move-object v2, p0

    const/16 v3, 0x8

    if-ne p1, v3, :cond_c0

    .line 561
    iget-object p1, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1, v1}, Lcom/kannova/app/GeckoBrowser;->setInitialScale(I)V

    iget-object p1, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->getSettings()Lcom/kannova/app/GeckoBrowser$Settings;

    move-result-object p1

    const/16 v0, 0x64

    invoke-virtual {p1, v0}, Lcom/kannova/app/GeckoBrowser$Settings;->setTextZoom(I)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "textZoom:"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v1}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    iget-object p1, v2, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->reload()V

    return-void

    :cond_c0
    const/16 v1, 0x9

    if-ne p1, v1, :cond_c8

    .line 562
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->reader()V

    return-void

    :cond_c8
    const/16 v1, 0xa

    if-ne p1, v1, :cond_e7

    .line 563
    const-string v7, "Midnight Dark"

    const-string v8, "AMOLED Black"

    const-string v3, "Matte Purple"

    const-string v4, "Matte Gold"

    const-string v5, "Matte Red"

    const-string v6, "Matte Green"

    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda22;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Kannova interface"

    invoke-virtual {p0, v1, p1, v0}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    .line 564
    :cond_e7
    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->setLocalTheme(I)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->previewTheme()V

    return-void
.end method

.method synthetic lambda$downloadCurrentMedia$46$com-kannova-app-MainActivity(Ljava/util/ArrayList;Ljava/util/ArrayList;I)V
    .registers 6

    .line 616
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->downloads:Lcom/kannova/app/Downloads;

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    const/4 p3, 0x1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, p2, p3}, Lcom/kannova/app/Downloads;->confirm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$downloadCurrentMedia$47$com-kannova-app-MainActivity(Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 613
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    return-void

    .line 614
    :cond_9
    :try_start_9
    new-instance p1, Lorg/json/JSONArray;

    invoke-static {p2}, Lcom/kannova/app/MainActivity;->decodeJs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    :goto_23
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x0

    if-ge v3, v4, :cond_76

    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v6, "url"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "mime"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/kannova/app/MediaPolicy;->directMedia(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_73

    invoke-virtual {p2, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_73

    invoke-virtual {p2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v6, v5, v7}, Landroid/webkit/URLUtil;->guessFileName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/kannova/app/MediaPolicy;->filename(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "active"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_67

    const-string v4, " \u00b7 playing"

    goto :goto_69

    :cond_67
    const-string v4, ""

    :goto_69
    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_73
    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    .line 615
    :cond_76
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_84

    const-string p1, "No downloadable direct media"

    const-string p2, "This player may use segmented streaming, protected media, an inaccessible frame or a browser-only session. Use an authorized direct file URL or the website\'s download option."

    invoke-virtual {p0, p1, p2}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 616
    :cond_84
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v3, 0x1

    if-ne p1, v3, :cond_9d

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->downloads:Lcom/kannova/app/Downloads;

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, p2, v5, v0, v3}, Lcom/kannova/app/Downloads;->confirm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    :cond_9d
    const-string p1, "Choose downloadable media"

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    new-instance v2, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda45;

    invoke-direct {v2, p0, p2, v0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda45;-><init>(Lcom/kannova/app/MainActivity;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    invoke-virtual {p0, p1, v1, v2}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V
    :try_end_af
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_af} :catch_b0

    return-void

    .line 617
    :catch_b0
    const-string p1, "No accessible downloadable media."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$editUrl$17$com-kannova-app-MainActivity(ZLjava/lang/String;)V
    .registers 4

    .line 519
    invoke-static {p2}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p1, :cond_13

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_f

    goto :goto_13

    :cond_f
    invoke-virtual {p0, p2}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void

    :cond_13
    :goto_13
    iput-object p2, p0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    const-string p1, "home"
    const/4 v0, 0x1
    invoke-static {p0, v0}, Lcom/kannova/app/Startup418;->choose(Lcom/kannova/app/MainActivity;I)V

    invoke-virtual {p0, p1, p2}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "onboarded"

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    invoke-virtual {p0, p2}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$favoritesAdvanced$48$com-kannova-app-MainActivity(ILorg/json/JSONArray;I)V
    .registers 6

    .line 0
    if-nez p1, :cond_10

    .line 629
    invoke-virtual {p2, p3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "url"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void

    :cond_10
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    const/4 v0, 0x0

    :goto_16
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_28

    if-eq p3, v0, :cond_25

    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_25
    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    :cond_28
    const-string p2, "favorites"

    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$favoritesAdvanced$49$com-kannova-app-MainActivity(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 630
    invoke-static {p2}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/MainActivity;->saveFavorite(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;
    const/4 v0, 0x1
    invoke-static {p0, v0}, Lcom/kannova/app/Startup418;->choose(Lcom/kannova/app/MainActivity;I)V

    const-string p2, "home"

    invoke-virtual {p0, p2, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$favoritesAdvanced$50$com-kannova-app-MainActivity(ILjava/lang/String;)V
    .registers 9

    .line 0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_9

    .line 630
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, p2, p1}, Lcom/kannova/app/MainActivity;->saveFavorite(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_9
    iget-object v2, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    new-instance v5, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v5, p0, p2}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/kannova/app/MainActivity;Ljava/lang/String;)V

    const-string v1, "Profile website"

    const-string v3, "https://"

    const/4 v4, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/kannova/app/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/kannova/app/MainActivity$TextAction;)V

    return-void
.end method

.method synthetic lambda$favoritesAdvanced$51$com-kannova-app-MainActivity(I)V
    .registers 9

    .line 0
    if-eqz p1, :cond_3f

    const/4 v0, 0x4

    if-ne p1, v0, :cond_6

    goto :goto_3f

    :cond_6
    const/4 v0, 0x1

    if-eq p1, v0, :cond_11

    const/4 v0, 0x2

    if-ne p1, v0, :cond_d

    goto :goto_11

    .line 631
    :cond_d
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->pinShortcut()V

    return-void

    .line 630
    :cond_11
    :goto_11
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1a

    return-void

    :cond_1a
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->getTitle()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_29

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2f

    :cond_29
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->getTitle()Ljava/lang/String;

    move-result-object v0

    :goto_2f
    move-object v3, v0

    new-instance v6, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda63;

    invoke-direct {v6, p0, p1}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda63;-><init>(Lcom/kannova/app/MainActivity;I)V

    const-string v2, "Website name"

    const-string v4, "Name"

    const/4 v5, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/kannova/app/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/kannova/app/MainActivity$TextAction;)V

    return-void

    :cond_3f
    :goto_3f
    move-object v1, p0

    .line 629
    const-string v0, "favorites"

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->list(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_52

    const-string p1, "No saved favorites."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_52
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    :goto_59
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_8c

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "name"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "url"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_59

    :cond_8c
    if-nez p1, :cond_91

    const-string v3, "Open favorite"

    goto :goto_93

    :cond_91
    const-string v3, "Remove favorite"

    :goto_93
    new-instance v4, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda62;

    invoke-direct {v4, p0, p1, v0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda62;-><init>(Lcom/kannova/app/MainActivity;ILorg/json/JSONArray;)V

    invoke-virtual {p0, v3, v2, v4}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method synthetic lambda$guide$18$com-kannova-app-MainActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 529
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->finishGuide()V

    return-void
.end method

.method synthetic lambda$guide$19$com-kannova-app-MainActivity(ILandroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    add-int/lit8 p1, p1, -0x1

    .line 530
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->guide(I)V

    return-void
.end method

.method synthetic lambda$guide$20$com-kannova-app-MainActivity(I[Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 531
    array-length p2, p2

    add-int/lit8 p2, p2, -0x1

    if-ne p1, p2, :cond_9

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->finishGuide()V

    return-void

    :cond_9
    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->guide(I)V

    return-void
.end method

.method synthetic lambda$loadFilters$11$com-kannova-app-MainActivity()V
    .registers 2

    .line 360
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_18

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyCosmetic()V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->syncFilterRules()V

    :cond_18
    return-void
.end method

.method synthetic lambda$loadFilters$12$com-kannova-app-MainActivity(ZZ)V
    .registers 4

    .line 374
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_25

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-nez v0, :cond_11

    goto :goto_25

    :cond_11
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyCosmetic()V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->syncFilterRules()V

    if-eqz p1, :cond_25

    if-eqz p2, :cond_20

    const-string p1, "Filter lists refreshed; network rules syncing."

    goto :goto_22

    :cond_20
    const-string p1, "Refresh failed; previous lists retained."

    :goto_22
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    :cond_25
    :goto_25
    return-void
.end method

.method synthetic lambda$loadFilters$13$com-kannova-app-MainActivity()V
    .registers 2

    .line 376
    const-string v0, "Filter refresh failed; previous filters retained."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$loadFilters$14$com-kannova-app-MainActivity(Z)V
    .registers 18

    .line 0
    move-object/from16 v1, p0

    move/from16 v2, p1

    const/16 v0, 0xa

    .line 345
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    const/4 v3, 0x0

    .line 347
    :try_start_a
    new-instance v0, Ljava/io/File;

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "filters"

    invoke-direct {v0, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    new-instance v4, Ljava/io/File;

    const-string v5, "network-cache.json"

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 348
    const-string v5, "easylist.txt"

    const-string v6, "easyprivacy.txt"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    .line 349
    iget-boolean v6, v1, Lcom/kannova/app/MainActivity;->privateSession:Z
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_29} :catch_1de
    .catchall {:try_start_a .. :try_end_29} :catchall_1db

    const-string v7, "filterDate"

    const/4 v8, 0x1

    if-nez v6, :cond_55

    if-nez v2, :cond_53

    :try_start_30
    iget-object v6, v1, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v9, "autoFilterUpdate"

    invoke-interface {v6, v9, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_55

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    iget-object v6, v1, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-wide/16 v11, 0x0

    invoke-interface {v6, v7, v11, v12}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v11
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_46} :catch_1de
    .catchall {:try_start_30 .. :try_end_46} :catchall_4f

    sub-long/2addr v9, v11

    const-wide/32 v11, 0x14997000

    cmp-long v6, v9, v11

    if-lez v6, :cond_55

    goto :goto_53

    :catchall_4f
    move-exception v0

    move v2, v3

    goto/16 :goto_1e9

    :cond_53
    :goto_53
    move v6, v8

    goto :goto_56

    :cond_55
    move v6, v3

    .line 350
    :goto_56
    :try_start_56
    new-instance v9, Ljava/io/File;

    aget-object v10, v5, v3

    invoke-direct {v9, v0, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v9
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_61} :catch_1de
    .catchall {:try_start_56 .. :try_end_61} :catchall_1db

    if-eqz v9, :cond_72

    :try_start_63
    new-instance v9, Ljava/io/File;

    aget-object v10, v5, v8

    invoke-direct {v9, v0, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v9
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_63 .. :try_end_6e} :catch_1de
    .catchall {:try_start_63 .. :try_end_6e} :catchall_4f

    if-eqz v9, :cond_72

    move v9, v8

    goto :goto_73

    :cond_72
    move v9, v3

    .line 351
    :goto_73
    :try_start_73
    iget-boolean v10, v1, Lcom/kannova/app/MainActivity;->privateSession:Z
    :try_end_75
    .catch Ljava/lang/Exception; {:try_start_73 .. :try_end_75} :catch_1de
    .catchall {:try_start_73 .. :try_end_75} :catchall_1db

    if-nez v10, :cond_a3

    if-eqz v9, :cond_a3

    :try_start_79
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v10

    if-eqz v10, :cond_a1

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    new-instance v12, Ljava/io/File;

    aget-object v13, v5, v3

    invoke-direct {v12, v0, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/io/File;->lastModified()J

    move-result-wide v12

    new-instance v14, Ljava/io/File;

    aget-object v15, v5, v8

    invoke-direct {v14, v0, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v14}, Ljava/io/File;->lastModified()J

    move-result-wide v14

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12
    :try_end_9d
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_9d} :catch_1de
    .catchall {:try_start_79 .. :try_end_9d} :catchall_4f

    cmp-long v10, v10, v12

    if-gez v10, :cond_a3

    :cond_a1
    move v10, v8

    goto :goto_a4

    :cond_a3
    move v10, v3

    .line 352
    :goto_a4
    :try_start_a4
    sget-object v11, Lcom/kannova/app/MainActivity;->cachedCosmetics:Lcom/kannova/app/FilterRules;
    :try_end_a6
    .catch Ljava/lang/Exception; {:try_start_a4 .. :try_end_a6} :catch_1de
    .catchall {:try_start_a4 .. :try_end_a6} :catchall_1db

    const-string v12, "UTF-8"

    const/4 v13, 0x2

    if-eqz v11, :cond_b4

    if-nez v10, :cond_b4

    if-nez v2, :cond_b4

    :try_start_af
    sget-object v9, Lcom/kannova/app/MainActivity;->cachedCosmetics:Lcom/kannova/app/FilterRules;

    iput-object v9, v1, Lcom/kannova/app/MainActivity;->rules:Lcom/kannova/app/FilterRules;
    :try_end_b3
    .catch Ljava/lang/Exception; {:try_start_af .. :try_end_b3} :catch_1de
    .catchall {:try_start_af .. :try_end_b3} :catchall_4f

    goto :goto_104

    .line 354
    :cond_b4
    :try_start_b4
    new-instance v11, Lcom/kannova/app/FilterRules;

    invoke-direct {v11}, Lcom/kannova/app/FilterRules;-><init>()V

    move v14, v3

    :goto_ba
    if-ge v14, v13, :cond_f4

    .line 355
    new-instance v15, Ljava/io/File;

    aget-object v3, v5, v14

    invoke-direct {v15, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz v9, :cond_cb

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v15}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    goto :goto_d5

    :cond_cb
    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    aget-object v15, v5, v14

    invoke-virtual {v3, v15}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    :goto_d5
    new-instance v15, Ljava/io/InputStreamReader;

    invoke-direct {v15, v3, v12}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_da
    .catch Ljava/lang/Exception; {:try_start_b4 .. :try_end_da} :catch_1de
    .catchall {:try_start_b4 .. :try_end_da} :catchall_1db

    if-ne v14, v8, :cond_de

    move v3, v8

    goto :goto_df

    :cond_de
    const/4 v3, 0x0

    :goto_df
    :try_start_df
    invoke-virtual {v11, v15, v3, v10}, Lcom/kannova/app/FilterRules;->parse(Ljava/io/Reader;ZZ)V
    :try_end_e2
    .catchall {:try_start_df .. :try_end_e2} :catchall_e9

    :try_start_e2
    invoke-virtual {v15}, Ljava/io/Reader;->close()V
    :try_end_e5
    .catch Ljava/lang/Exception; {:try_start_e2 .. :try_end_e5} :catch_1de
    .catchall {:try_start_e2 .. :try_end_e5} :catchall_1db

    add-int/lit8 v14, v14, 0x1

    const/4 v3, 0x0

    goto :goto_ba

    :catchall_e9
    move-exception v0

    move-object v3, v0

    :try_start_eb
    invoke-virtual {v15}, Ljava/io/Reader;->close()V
    :try_end_ee
    .catchall {:try_start_eb .. :try_end_ee} :catchall_ef

    goto :goto_f3

    :catchall_ef
    move-exception v0

    :try_start_f0
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_f3
    throw v3

    :cond_f4
    if-eqz v10, :cond_100

    .line 356
    invoke-virtual {v11}, Lcom/kannova/app/FilterRules;->networkJson()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v4, v3}, Lcom/kannova/app/MainActivity;->writeNetwork(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v11}, Lcom/kannova/app/FilterRules;->discardNetwork()V

    .line 357
    :cond_100
    sput-object v11, Lcom/kannova/app/MainActivity;->cachedCosmetics:Lcom/kannova/app/FilterRules;

    iput-object v11, v1, Lcom/kannova/app/MainActivity;->rules:Lcom/kannova/app/FilterRules;

    .line 359
    :goto_104
    iget-boolean v3, v1, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v3, :cond_111

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_111

    invoke-virtual {v1, v4}, Lcom/kannova/app/MainActivity;->readNetwork(Ljava/io/File;)V

    .line 360
    :cond_111
    iput-boolean v8, v1, Lcom/kannova/app/MainActivity;->filtersReady:Z

    new-instance v3, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda38;

    invoke-direct {v3, v1}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda38;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v1, v3}, Lcom/kannova/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    if-eqz v6, :cond_1ec

    .line 362
    new-instance v3, Ljava/io/File;

    const-string v6, "incoming"

    invoke-direct {v3, v0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move v9, v8

    const/4 v6, 0x0

    :goto_129
    if-ge v6, v13, :cond_13a

    .line 364
    aget-object v10, v5, v6
    :try_end_12d
    .catch Ljava/lang/Exception; {:try_start_f0 .. :try_end_12d} :catch_1de
    .catchall {:try_start_f0 .. :try_end_12d} :catchall_1db

    :try_start_12d
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v3, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1, v10, v11}, Lcom/kannova/app/MainActivity;->downloadList(Ljava/lang/String;Ljava/io/File;)V
    :try_end_135
    .catch Ljava/lang/Exception; {:try_start_12d .. :try_end_135} :catch_136
    .catchall {:try_start_12d .. :try_end_135} :catchall_1db

    goto :goto_137

    :catch_136
    const/4 v9, 0x0

    :goto_137
    add-int/lit8 v6, v6, 0x1

    goto :goto_129

    :cond_13a
    if-eqz v9, :cond_1d2

    .line 366
    :try_start_13c
    new-instance v6, Lcom/kannova/app/FilterRules;

    invoke-direct {v6}, Lcom/kannova/app/FilterRules;-><init>()V

    const/4 v10, 0x0

    :goto_142
    if-ge v10, v13, :cond_16f

    .line 367
    new-instance v11, Ljava/io/InputStreamReader;

    new-instance v14, Ljava/io/FileInputStream;

    new-instance v15, Ljava/io/File;

    aget-object v13, v5, v10

    invoke-direct {v15, v3, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v14, v15}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v11, v14, v12}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_155
    .catch Ljava/lang/Exception; {:try_start_13c .. :try_end_155} :catch_1de
    .catchall {:try_start_13c .. :try_end_155} :catchall_1db

    if-ne v10, v8, :cond_159

    move v13, v8

    goto :goto_15a

    :cond_159
    const/4 v13, 0x0

    :goto_15a
    :try_start_15a
    invoke-virtual {v6, v11, v13, v8}, Lcom/kannova/app/FilterRules;->parse(Ljava/io/Reader;ZZ)V
    :try_end_15d
    .catchall {:try_start_15a .. :try_end_15d} :catchall_164

    :try_start_15d
    invoke-virtual {v11}, Ljava/io/Reader;->close()V
    :try_end_160
    .catch Ljava/lang/Exception; {:try_start_15d .. :try_end_160} :catch_1de
    .catchall {:try_start_15d .. :try_end_160} :catchall_1db

    add-int/lit8 v10, v10, 0x1

    const/4 v13, 0x2

    goto :goto_142

    :catchall_164
    move-exception v0

    move-object v3, v0

    :try_start_166
    invoke-virtual {v11}, Ljava/io/Reader;->close()V
    :try_end_169
    .catchall {:try_start_166 .. :try_end_169} :catchall_16a

    goto :goto_16e

    :catchall_16a
    move-exception v0

    :try_start_16b
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_16e
    throw v3

    .line 368
    :cond_16f
    iget v8, v6, Lcom/kannova/app/FilterRules;->count:I

    const/16 v10, 0x3e8

    if-lt v8, v10, :cond_1ca

    .line 369
    invoke-virtual {v6}, Lcom/kannova/app/FilterRules;->networkJson()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10

    const v11, 0xb71b00

    if-gt v10, v11, :cond_1c2

    const/4 v10, 0x0

    const/4 v11, 0x2

    :goto_184
    if-ge v10, v11, :cond_1a3

    .line 370
    aget-object v12, v5, v10

    new-instance v13, Ljava/io/File;

    invoke-direct {v13, v3, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v14, Ljava/io/File;

    invoke-direct {v14, v0, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v13, v14}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v12

    if-eqz v12, :cond_19b

    add-int/lit8 v10, v10, 0x1

    goto :goto_184

    :cond_19b
    new-instance v0, Ljava/io/IOException;

    const-string v3, "replace"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 371
    :cond_1a3
    invoke-virtual {v1, v4, v8}, Lcom/kannova/app/MainActivity;->writeNetwork(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/kannova/app/FilterRules;->discardNetwork()V

    iput-object v6, v1, Lcom/kannova/app/MainActivity;->rules:Lcom/kannova/app/FilterRules;

    sput-object v6, Lcom/kannova/app/MainActivity;->cachedCosmetics:Lcom/kannova/app/FilterRules;

    invoke-virtual {v1, v4}, Lcom/kannova/app/MainActivity;->readNetwork(Ljava/io/File;)V

    iget-object v0, v1, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {v0, v7, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1d2

    .line 369
    :cond_1c2
    new-instance v0, Ljava/io/IOException;

    const-string v3, "rules too large"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 368
    :cond_1ca
    new-instance v0, Ljava/io/IOException;

    const-string v3, "incomplete filter list"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 374
    :cond_1d2
    :goto_1d2
    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda39;

    invoke-direct {v0, v1, v2, v9}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda39;-><init>(Lcom/kannova/app/MainActivity;ZZ)V

    invoke-virtual {v1, v0}, Lcom/kannova/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1da
    .catch Ljava/lang/Exception; {:try_start_16b .. :try_end_1da} :catch_1de
    .catchall {:try_start_16b .. :try_end_1da} :catchall_1db

    goto :goto_1ec

    :catchall_1db
    move-exception v0

    const/4 v2, 0x0

    goto :goto_1e9

    :catch_1de
    if-eqz v2, :cond_1ec

    .line 376
    :try_start_1e0
    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda40;

    invoke-direct {v0, v1}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda40;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v1, v0}, Lcom/kannova/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1e8
    .catchall {:try_start_1e0 .. :try_end_1e8} :catchall_1db

    goto :goto_1ec

    .line 377
    :goto_1e9
    iput-boolean v2, v1, Lcom/kannova/app/MainActivity;->filtersBusy:Z

    throw v0

    :cond_1ec
    :goto_1ec
    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/kannova/app/MainActivity;->filtersBusy:Z

    return-void
.end method

.method synthetic lambda$maybeSponsors$81$com-kannova-app-MainActivity(ZLjava/lang/String;Lorg/json/JSONArray;)V
    .registers 7

    .line 0
    const/4 v0, 0x0

    .line 859
    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->sponsorBusy:Z

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_a

    return-void

    :cond_a
    if-eqz p1, :cond_2c

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->sponsorCache:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    const/16 v2, 0x10

    if-lt v1, v2, :cond_27

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->sponsorCache:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_27
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->sponsorCache:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p2, p3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2c
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->youtubeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_62

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "sponsorSkip"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_62

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->isException(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_62

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/MainActivity;->testActive(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_62

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/MainActivity;->testActive(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_62

    if-eqz p1, :cond_62

    invoke-virtual {p0, p2, p3}, Lcom/kannova/app/MainActivity;->installSponsors(Ljava/lang/String;Lorg/json/JSONArray;)V

    return-void

    :cond_62
    const-string p1, ""

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->sponsorId:Ljava/lang/String;

    return-void
.end method

.method synthetic lambda$maybeSponsors$82$com-kannova-app-MainActivity(Ljava/lang/String;)V
    .registers 20

    .line 0
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 853
    const-string v2, "skip"

    .line 0
    const-string v3, "https://sponsor.ajay.app/api/skipSegments/"

    .line 853
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 854
    :try_start_f
    const-string v7, "SHA-256"

    invoke-static {v7}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v7

    const-string v8, "UTF-8"

    invoke-virtual {v0, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v9, "%02x%02x"

    aget-byte v10, v7, v5

    and-int/lit16 v10, v10, 0xff

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/4 v11, 0x1

    aget-byte v7, v7, v11

    and-int/lit16 v7, v7, 0xff

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v10, v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v8, v9, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 855
    new-instance v8, Ljava/net/URL;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v8, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_53} :catch_10b
    .catchall {:try_start_f .. :try_end_53} :catchall_104

    const/16 v6, 0x1388

    :try_start_55
    invoke-virtual {v3, v6}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v3, v6}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {v3, v5}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 856
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    const/16 v7, 0xc8

    if-ne v6, v7, :cond_f0

    new-instance v6, Lorg/json/JSONArray;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v7

    const v8, 0xf4240

    invoke-static {v7, v8}, Lcom/kannova/app/MainActivity;->readText(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    move v7, v5

    :goto_77
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_f8

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_ed

    const-string v9, "videoID"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_90

    goto :goto_ed

    :cond_90
    const-string v9, "segments"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    if-eqz v8, :cond_ed

    move v9, v5

    :goto_99
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v9, v10, :cond_ed

    invoke-virtual {v8, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    if-eqz v10, :cond_ea

    const-string v12, "sponsor"

    const-string v13, "category"

    invoke-virtual {v10, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_ea

    const-string v12, "actionType"

    invoke-virtual {v10, v12, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_c0

    goto :goto_ea

    :cond_c0
    const-string v12, "segment"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    if-eqz v10, :cond_ea

    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v12

    const/4 v13, 0x2

    if-ne v12, v13, :cond_ea

    const-wide/high16 v12, -0x4010000000000000L    # -1.0

    invoke-virtual {v10, v5, v12, v13}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v14

    const-wide/16 v16, 0x0

    cmpl-double v14, v14, v16

    if-ltz v14, :cond_ea

    invoke-virtual {v10, v11, v12, v13}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v14

    invoke-virtual {v10, v5, v12, v13}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v12

    cmpl-double v12, v14, v12

    if-lez v12, :cond_ea

    invoke-virtual {v4, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_ea
    :goto_ea
    add-int/lit8 v9, v9, 0x1

    goto :goto_99

    :cond_ed
    :goto_ed
    add-int/lit8 v7, v7, 0x1

    goto :goto_77

    .line 857
    :cond_f0
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2
    :try_end_f4
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_f4} :catch_102
    .catchall {:try_start_55 .. :try_end_f4} :catchall_ff

    const/16 v6, 0x194

    if-ne v2, v6, :cond_f9

    :cond_f8
    move v5, v11

    :cond_f9
    if-eqz v3, :cond_110

    .line 858
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_110

    :catchall_ff
    move-exception v0

    move-object v6, v3

    goto :goto_105

    :catch_102
    move-object v6, v3

    goto :goto_10b

    :catchall_104
    move-exception v0

    :goto_105
    if-eqz v6, :cond_10a

    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_10a
    throw v0

    :catch_10b
    :goto_10b
    if-eqz v6, :cond_110

    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 859
    :cond_110
    :goto_110
    new-instance v2, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda37;

    invoke-direct {v2, v1, v5, v0, v4}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda37;-><init>(Lcom/kannova/app/MainActivity;ZLjava/lang/String;Lorg/json/JSONArray;)V

    invoke-virtual {v1, v2}, Lcom/kannova/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$nativeOptions$74$com-kannova-app-MainActivity(Ljava/lang/String;)V
    .registers 2

    .line 780
    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->nativePlay(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$nativeOptions$75$com-kannova-app-MainActivity(Ljava/lang/String;)V
    .registers 3

    .line 780
    invoke-static {p1}, Lcom/kannova/app/MainActivity;->decodeJs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_26

    const-string v0, "(?i).*[.]mp4([?#].*)?$"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_22

    const-string v0, "(?i).*[.]m3u8([?#].*)?$"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_22

    const-string v0, "(?i).*[.]webm([?#].*)?$"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    :cond_22
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->nativePlay(Ljava/lang/String;)V

    return-void

    :cond_26
    const-string p1, "No accessible direct media URL. Website player or official app required."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$nativeOptions$76$com-kannova-app-MainActivity(I)V
    .registers 8

    .line 0
    if-nez p1, :cond_13

    .line 780
    new-instance v5, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda58;

    invoke-direct {v5, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda58;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Direct HTTPS MP4 / HLS media URL"

    const-string v2, ""

    const-string v3, "https://\u2026"

    const/4 v4, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/kannova/app/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/kannova/app/MainActivity$TextAction;)V

    return-void

    :cond_13
    move-object v0, p0

    new-instance p1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda59;

    invoke-direct {p1, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda59;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "(function(){var v=document.querySelector(\'video\');return v?v.currentSrc:\'\'})()"

    invoke-virtual {p0, v1, p1}, Lcom/kannova/app/MainActivity;->js(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method synthetic lambda$nativePlayUri$77$com-kannova-app-MainActivity(Landroid/widget/VideoView;Landroid/media/MediaPlayer;)V
    .registers 4

    .line 790
    iput-object p2, p0, Lcom/kannova/app/MainActivity;->nativeMedia:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/widget/VideoView;->start()V

    invoke-virtual {p1}, Landroid/widget/VideoView;->requestFocus()Z

    invoke-virtual {p2}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result p1

    if-nez p1, :cond_16

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->mediaControls:Landroid/widget/MediaController;

    if-eqz p1, :cond_16

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/MediaController;->show(I)V

    :cond_16
    invoke-virtual {p2}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result p1

    if-nez p1, :cond_1f

    const-string p1, "Offline audio playback"

    goto :goto_3d

    :cond_1f
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Native playback \u00b7 "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u00d7 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_3d
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$nativePlayUri$78$com-kannova-app-MainActivity(Landroid/media/MediaPlayer;II)Z
    .registers 5

    .line 791
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->closeVideo()V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Media error "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " / "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ". The stream may need a website session, a different codec or a supported player. No protected stream is bypassed."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Native playback failed"

    invoke-virtual {p0, p2, p1}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$nativePlayUri$79$com-kannova-app-MainActivity(Landroid/media/MediaPlayer;)V
    .registers 2

    .line 792
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->closeVideo()V

    return-void
.end method

.method synthetic lambda$new$1$com-kannova-app-MainActivity()V
    .registers 2

    .line 0
    const/4 v0, 0x0

    .line 124
    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->visiblePointer:Z

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->pointer:Lcom/kannova/app/MainActivity$Pointer;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity$Pointer;->invalidate()V

    :cond_a
    return-void
.end method

.method synthetic lambda$new$2$com-kannova-app-MainActivity()V
    .registers 4

    .line 125
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    if-eqz v0, :cond_16

    iget-boolean v1, p0, Lcom/kannova/app/MainActivity;->inMenu:Z

    if-nez v1, :cond_16

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v1, :cond_10

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-eqz v1, :cond_16

    :cond_10
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    :cond_16
    if-eqz v0, :cond_29

    invoke-virtual {v0}, Landroid/widget/TextView;->isFocused()Z

    move-result v0

    if-nez v0, :cond_29

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    iget v1, p0, Lcom/kannova/app/MainActivity;->edgeOpacity:I

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    :cond_29
    return-void
.end method

.method synthetic lambda$onCreate$3$com-kannova-app-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 153
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->master()V

    return-void
.end method

.method synthetic lambda$onCreate$4$com-kannova-app-MainActivity(Landroid/view/View;Z)V
    .registers 4

    .line 153
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    if-eqz p2, :cond_7

    const/high16 p2, 0x3f800000    # 1.0f

    goto :goto_d

    :cond_7
    iget p2, p0, Lcom/kannova/app/MainActivity;->edgeOpacity:I

    int-to-float p2, p2

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p2, v0

    :goto_d
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setAlpha(F)V

    return-void
.end method

.method synthetic lambda$onCreate$5$com-kannova-app-MainActivity(Landroid/view/View;IIIIIIII)V
    .registers 12

    .line 158
    iget p1, p0, Lcom/kannova/app/MainActivity;->x:F

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_10

    int-to-float p1, p4

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    iput p1, p0, Lcom/kannova/app/MainActivity;->x:F

    int-to-float p1, p5

    div-float/2addr p1, v0

    goto :goto_30

    :cond_10
    sub-int v0, p4, p2

    add-int/lit8 v0, v0, -0x2

    int-to-float v0, v0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/kannova/app/MainActivity;->x:F

    sub-int p1, p5, p3

    add-int/lit8 p1, p1, -0x2

    int-to-float p1, p1

    iget v1, p0, Lcom/kannova/app/MainActivity;->y:F

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    :goto_30
    iput p1, p0, Lcom/kannova/app/MainActivity;->y:F

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->pointer:Lcom/kannova/app/MainActivity$Pointer;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity$Pointer;->invalidate()V

    sub-int/2addr p4, p2

    sub-int/2addr p8, p6

    if-ne p4, p8, :cond_41

    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-eq p5, p9, :cond_40

    goto :goto_41

    :cond_40
    return-void

    :cond_41
    :goto_41
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->edgeParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method synthetic lambda$onCreate$6$com-kannova-app-MainActivity()V
    .registers 2

    .line 170
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    invoke-static {p0}, Lcom/kannova/app/Menu415;->first(Lcom/kannova/app/MainActivity;)V

    :cond_a
    return-void
.end method

.method synthetic lambda$onCreate$7$com-kannova-app-MainActivity()V
    .registers 2

    .line 172
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->editUrl(Z)V

    :cond_a
    return-void
.end method

.method synthetic lambda$pageFinished$8$com-kannova-app-MainActivity(Ljava/lang/String;I)V
    .registers 4

    .line 213
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Lcom/kannova/app/GeckoBrowser;->scrollToPage(II)V

    :cond_e
    return-void
.end method

.method synthetic lambda$pairIntent$0$com-kannova-app-MainActivity(Ljava/lang/String;)V
    .registers 3

    .line 59
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->airControl()Lcom/kannova/app/AirControl;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/kannova/app/AirControl;->join(Ljava/lang/String;)V

    :cond_13
    return-void
.end method

.method synthetic lambda$pinShortcut$53$com-kannova-app-MainActivity(Landroid/content/pm/ShortcutManager;Ljava/lang/String;)V
    .registers 7

    .line 679
    new-instance v0, Landroid/content/Intent;

    const-string v1, "kannova-edition://open"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    const-string v2, "url"

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    const-class v2, Lcom/kannova/app/MainActivity;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v0, v3, v1, p0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    .line 680
    new-instance v1, Landroid/content/pm/ShortcutInfo$Builder;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "web-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/16 v2, 0x1e

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p2, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/content/pm/ShortcutInfo$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p2

    sget v1, Lcom/kannova/app/R$drawable;->icon:I

    invoke-static {p0, v1}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/content/pm/ShortcutInfo$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/content/pm/ShortcutInfo$Builder;->setIntent(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/pm/ShortcutManager;->requestPinShortcut(Landroid/content/pm/ShortcutInfo;Landroid/content/IntentSender;)Z

    return-void
.end method

.method synthetic lambda$playbackIsolation$10$com-kannova-app-MainActivity(Ljava/lang/String;I)V
    .registers 3

    .line 337
    iput-object p1, p0, Lcom/kannova/app/MainActivity;->playbackTestHost:Ljava/lang/String;

    iput p2, p0, Lcom/kannova/app/MainActivity;->playbackTestMode:I

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->clearSponsors()V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->reloadAppearance()V

    if-nez p2, :cond_f

    .line 338
    const-string p1, "Normal protection restored."

    goto :goto_11

    :cond_f
    const-string p1, "Temporary test applied for this host; choose Normal to restore."

    :goto_11
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$privacyAdvanced$38$com-kannova-app-MainActivity(I)V
    .registers 3

    .line 587
    iput p1, p0, Lcom/kannova/app/MainActivity;->level:I

    const-string v0, "level"

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyCookies()V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->closeVideo()V

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->reload()V

    return-void
.end method

.method synthetic lambda$privacyAdvanced$39$com-kannova-app-MainActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 588
    new-instance p2, Ljava/util/HashSet;

    iget-object p3, p0, Lcom/kannova/app/MainActivity;->exceptions:Ljava/util/Set;

    invoke-direct {p2, p3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_10

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_10
    iput-object p2, p0, Lcom/kannova/app/MainActivity;->exceptions:Ljava/util/Set;

    iget-boolean p1, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez p1, :cond_25

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p3, "exceptions"

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_25
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyCookies()V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->closeVideo()V

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->reload()V

    return-void
.end method

.method synthetic lambda$privacyAdvanced$40$com-kannova-app-MainActivity(I)V
    .registers 4

    .line 0
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_18

    .line 593
    iget-boolean p1, p0, Lcom/kannova/app/MainActivity;->stats:Z

    if-nez p1, :cond_d

    iget-boolean p1, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez p1, :cond_d

    goto :goto_e

    :cond_d
    move v0, v1

    :goto_e
    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->stats:Z

    const-string p1, "stats"

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->stats:Z

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    return-void

    :cond_18
    if-ne p1, v0, :cond_47

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Native protection events: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->trackers:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "\nNew windows blocked: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->popups:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "\nNo URLs are recorded by these counters."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Session only"

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_47
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->ads:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->trackers:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->popups:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method synthetic lambda$privacyAdvanced$41$com-kannova-app-MainActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 595
    const-string p1, "sponsorSkip"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->clearSponsors()V

    return-void
.end method

.method synthetic lambda$privacyAdvanced$42$com-kannova-app-MainActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 595
    iget-boolean p1, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez p1, :cond_f

    const-string p1, "sponsorSkip"

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->maybeSponsors(Ljava/lang/String;)V

    :cond_f
    return-void
.end method

.method synthetic lambda$privacyAdvanced$43$com-kannova-app-MainActivity(I)V
    .registers 5

    .line 0
    if-nez p1, :cond_19

    .line 587
    const-string p1, "Strict \u2014 also matching first-party resources"

    const-string v0, "Maximum \u2014 restrict other third-party resources"

    const-string v1, "Off \u2014 no content filtering"

    const-string v2, "Balanced \u2014 known external ads and trackers"

    filled-new-array {v1, v2, p1, v0}, [Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Protection level"

    invoke-virtual {p0, v1, p1, v0}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    :cond_19
    const/4 v0, 0x1

    if-ne p1, v0, :cond_77

    .line 588
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {p1}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2e

    const-string p1, "Open a website first."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_2e
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Compatibility for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->isException(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_50

    const-string v1, "Restore normal protection for this website?"

    goto :goto_52

    :cond_50
    const-string v1, "Allow this website\'s resources and third-party cookies so you can complete legitimate verification or login? This reduces privacy for this site."

    :goto_52
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->isException(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_68

    const-string v1, "Restore"

    goto :goto_6a

    :cond_68
    const-string v1, "Allow"

    :goto_6a
    new-instance v2, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, p1}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :cond_77
    const/4 v1, 0x2

    if-ne p1, v1, :cond_8f

    .line 589
    iget-boolean p1, p0, Lcom/kannova/app/MainActivity;->thirdCookies:Z

    xor-int/2addr p1, v0

    iput-boolean p1, p0, Lcom/kannova/app/MainActivity;->thirdCookies:Z

    const-string p1, "thirdCookies"

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->thirdCookies:Z

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyCookies()V

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->reload()V

    return-void

    :cond_8f
    const/4 v1, 0x3

    if-ne p1, v1, :cond_b4

    .line 590
    iget-boolean p1, p0, Lcom/kannova/app/MainActivity;->stripTracking:Z

    xor-int/2addr p1, v0

    iput-boolean p1, p0, Lcom/kannova/app/MainActivity;->stripTracking:Z

    const-string p1, "strip"

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->stripTracking:Z

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyCookies()V

    iget-boolean p1, p0, Lcom/kannova/app/MainActivity;->stripTracking:Z

    if-eqz p1, :cond_a8

    const-string p1, "on"

    goto :goto_aa

    :cond_a8
    const-string p1, "off"

    :goto_aa
    const-string v0, "Tracking parameter filtering "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_b4
    const/4 v1, 0x4

    if-ne p1, v1, :cond_c0

    .line 591
    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->loadFilters(Z)V

    const-string p1, "Refreshing HTTPS filter lists\u2026"

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_c0
    const/4 v1, 0x5

    if-ne p1, v1, :cond_d3

    .line 592
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "autoFilterUpdate"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    xor-int/2addr p1, v0

    invoke-virtual {p0, v1, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->privacyMenu()V

    return-void

    :cond_d3
    const/4 v0, 0x6

    if-ne p1, v0, :cond_f2

    .line 593
    iget-boolean p1, p0, Lcom/kannova/app/MainActivity;->stats:Z

    if-eqz p1, :cond_dd

    const-string p1, "Disable counters"

    goto :goto_df

    :cond_dd
    const-string p1, "Enable counters"

    :goto_df
    const-string v0, "View session counts"

    const-string v1, "Reset counters"

    filled-new-array {p1, v0, v1}, [Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Local privacy statistics"

    invoke-virtual {p0, v1, p1, v0}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    :cond_f2
    const/4 v0, 0x7

    if-ne p1, v0, :cond_f9

    .line 594
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->clearData()V

    return-void

    :cond_f9
    const/16 v0, 0x9

    if-ne p1, v0, :cond_128

    .line 595
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "Community sponsor segments"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "Optional. Uses SponsorBlock to request community-submitted sponsor timestamps using a four-character SHA-256 video ID prefix. SponsorBlock can see your IP; this is not anonymous or guaranteed. It skips creator sponsor segments, not YouTube platform ads. Disabled in private sessions."

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Turn off"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Enable"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 596
    :cond_128
    const-string p1, "Privacy protection"

    const-string v0, "Kannova uses Gecko tracking protection, a limited network-domain filter, EasyList and EasyPrivacy cosmetic rules, HTTPS and site-specific microphone/camera prompts. Ads and verification compatibility cannot be guaranteed. Filter updates contact easylist.to only. Kannova does not add its own analytics. Gecko safe browsing and websites can make network requests; websites still see your IP and any data you provide. Cloudflare checks must be completed normally; compatibility mode may help but is not guaranteed."

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$reader$66$com-kannova-app-MainActivity(Ljava/lang/String;)V
    .registers 3

    .line 0
    if-eqz p1, :cond_10

    .line 709
    const-string v0, "unavailable"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_10

    const-string p1, "No article detected."

    :goto_c
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_10
    const-string p1, "Open Page display > Reader view again to close."

    goto :goto_c
.end method

.method synthetic lambda$settingsAdvanced$67$com-kannova-app-MainActivity([Ljava/lang/String;I)V
    .registers 4

    .line 716
    iput p2, p0, Lcom/kannova/app/MainActivity;->performance:I

    const-string v0, "performance"

    invoke-virtual {p0, v0, p2}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyPerformance()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    aget-object p1, p1, p2

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " profile enabled."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$settingsAdvanced$68$com-kannova-app-MainActivity([Ljava/lang/String;I)V
    .registers 6

    .line 0
    if-nez p2, :cond_d

    .line 716
    new-instance p2, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda60;

    invoke-direct {p2, p0, p1}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda60;-><init>(Lcom/kannova/app/MainActivity;[Ljava/lang/String;)V

    const-string v0, "Performance profile"

    invoke-virtual {p0, v0, p1, p2}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    :cond_d
    const/4 p1, 0x1

    if-ne p2, p1, :cond_31

    .line 717
    iget-object p2, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "awake"

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    xor-int/lit8 p2, p1, 0x1

    invoke-virtual {p0, v0, p2}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyAwake()V

    return-void

    :cond_31
    const/4 v0, 0x2

    if-ne p2, v0, :cond_44

    .line 718
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->settingsMenu()V

    return-void

    :cond_44
    const/4 v0, 0x3

    if-ne p2, v0, :cond_57

    .line 719
    iget-object p2, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "historyEnabled"

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    xor-int/2addr p1, p2

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->settingsMenu()V

    return-void

    :cond_57
    const/4 p1, 0x4

    if-ne p2, p1, :cond_5e

    .line 720
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->screenBrightnessMenu()V

    return-void

    :cond_5e
    const/4 p1, 0x5

    if-eq p2, p1, :cond_7c

    const/4 v0, 0x6

    if-ne p2, v0, :cond_65

    goto :goto_7c

    :cond_65
    const/4 p1, 0x7

    if-ne p2, p1, :cond_6c

    .line 722
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->diagnostic()V

    return-void

    :cond_6c
    const/16 p1, 0x8

    if-ne p2, p1, :cond_78

    .line 723
    const-string p1, "Kannova 4.0"

    const-string p2, "Close app exits Kannova from Main Control. TV layout, per-site zoom, directional focus and local Air Remote. Pair only with a device you trust.\n\nEasyList and EasyPrivacy: https://easylist.to/pages/licence.html\nMozilla GeckoView: MPL 2.0\nDark Reader v4.9.135: MIT license\nZXing Core: Apache 2.0\nuBlock Origin 1.77.4: GPL-3.0, original signed package\nSponsorBlock 6.1.7: GPL-3.0, original signed package\nNo affiliation with these projects."

    invoke-virtual {p0, p1, p2}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 724
    :cond_78
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->clearData()V

    return-void

    .line 721
    :cond_7c
    :goto_7c
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v0, :cond_86

    const-string p1, "Settings export/import disabled in private session."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_86
    :try_start_86
    new-instance v0, Landroid/content/Intent;

    if-ne p2, p1, :cond_8d

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    goto :goto_8f

    :cond_8d
    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    :goto_8f
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "application/json"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    if-ne p2, p1, :cond_a5

    const-string v1, "android.intent.extra.TITLE"

    const-string v2, "Kannova-settings.json"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_a5
    if-ne p2, p1, :cond_aa

    const/16 p1, 0x28

    goto :goto_ac

    :cond_aa
    const/16 p1, 0x29

    :goto_ac
    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_af
    .catch Ljava/lang/Exception; {:try_start_86 .. :try_end_af} :catch_b0

    return-void

    :catch_b0
    const-string p1, "No document picker available."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$tabsMenu$54$com-kannova-app-MainActivity(I)V
    .registers 3

    .line 685
    iput p1, p0, Lcom/kannova/app/MainActivity;->tab:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->loadingTab:Z

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$tabsMenu$55$com-kannova-app-MainActivity(Ljava/lang/String;)V
    .registers 3

    .line 686
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/kannova/app/MainActivity;->tab:I

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->loadingTab:Z

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$tabsMenu$56$com-kannova-app-MainActivity([Ljava/lang/String;I)V
    .registers 3

    .line 689
    aget-object p1, p1, p2

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$tabsMenu$57$com-kannova-app-MainActivity(I)V
    .registers 9

    .line 685
    const-string v0, ""

    const/4 v1, 0x0

    if-nez p1, :cond_47

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_e

    return-void

    :cond_e
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array v2, p1, [Ljava/lang/String;

    :goto_16
    if-ge v1, p1, :cond_3c

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/kannova/app/MainActivity;->tab:I

    if-ne v1, v4, :cond_24

    const-string v4, "\u25cf "

    goto :goto_25

    :cond_24
    move-object v4, v0

    :goto_25
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    :cond_3c
    new-instance p1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v0, "Switch tab (reloads page)"

    invoke-virtual {p0, v0, v2, p1}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    :cond_47
    const/16 v2, 0x8

    const/4 v3, 0x1

    if-ne p1, v3, :cond_6c

    .line 686
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lt p1, v2, :cond_5a

    const-string p1, "Maximum 8 lightweight tabs."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_5a
    new-instance v5, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v5, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "New tab"

    const-string v2, "https://www.amazon.ca/"

    const-string v3, "https://"

    const/4 v4, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/kannova/app/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/kannova/app/MainActivity$TextAction;)V

    move-object v4, v0

    return-void

    :cond_6c
    move-object v4, p0

    .line 687
    const-string v5, "closedTab"

    const/4 v6, 0x2

    if-ne p1, v6, :cond_a4

    iget-object p1, v4, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge p1, v6, :cond_80

    const-string p1, "Keep at least one tab."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_80
    iget-object p1, v4, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    iget v0, v4, Lcom/kannova/app/MainActivity;->tab:I

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, v5, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget p1, v4, Lcom/kannova/app/MainActivity;->tab:I

    sub-int/2addr p1, v3

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v4, Lcom/kannova/app/MainActivity;->tab:I

    iput-boolean v3, v4, Lcom/kannova/app/MainActivity;->loadingTab:Z

    iget-object v0, v4, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void

    :cond_a4
    const/4 v6, 0x3

    if-ne p1, v6, :cond_d6

    .line 688
    iget-object p1, v4, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1, v5, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d0

    iget-object v0, v4, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v0, v2, :cond_bc

    goto :goto_d0

    :cond_bc
    iget-object v0, v4, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v4, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v3

    iput v0, v4, Lcom/kannova/app/MainActivity;->tab:I

    iput-boolean v3, v4, Lcom/kannova/app/MainActivity;->loadingTab:Z

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void

    :cond_d0
    :goto_d0
    const-string p1, "No restorable tab."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_d6
    const/4 v0, 0x4

    if-ne p1, v0, :cond_115

    .line 689
    iget-boolean p1, v4, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz p1, :cond_e3

    const-string p1, "Private browsing does not record history."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_e3
    const-string p1, "history"

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->list(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_f5

    const-string p1, "History is empty."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_f5
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    :goto_fb
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_10a

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_fb

    :cond_10a
    new-instance p1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0, v0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/MainActivity;[Ljava/lang/String;)V

    const-string v1, "History"

    invoke-virtual {p0, v1, v0, p1}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    .line 690
    :cond_115
    iget-boolean p1, v4, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz p1, :cond_11f

    const-string p1, "Already in private session."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_11f
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-ge p1, v0, :cond_12b

    const-string p1, "Private session isolation requires Android 9 or later."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_12b
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/kannova/app/PrivateActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "url"

    iget-object v1, v4, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$toolsMenu$58$com-kannova-app-MainActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 695
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->clearMatches()V

    return-void
.end method

.method synthetic lambda$toolsMenu$59$com-kannova-app-MainActivity(Landroid/view/View;)V
    .registers 3

    .line 695
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/kannova/app/GeckoBrowser;->findNext(Z)V

    return-void
.end method

.method synthetic lambda$toolsMenu$60$com-kannova-app-MainActivity(Landroid/view/View;)V
    .registers 3

    .line 695
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/kannova/app/GeckoBrowser;->findNext(Z)V

    return-void
.end method

.method synthetic lambda$toolsMenu$61$com-kannova-app-MainActivity(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .registers 4

    .line 0
    const/4 p2, -0x1

    .line 695
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p2

    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda28;

    invoke-direct {v0, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda28;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p2, -0x3

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    new-instance p2, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda29;

    invoke-direct {p2, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda29;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method synthetic lambda$toolsMenu$62$com-kannova-app-MainActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 695
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->clearMatches()V

    return-void
.end method

.method synthetic lambda$toolsMenu$63$com-kannova-app-MainActivity(Ljava/lang/String;)V
    .registers 5

    .line 695
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0, p1}, Lcom/kannova/app/GeckoBrowser;->findAllAsync(Ljava/lang/String;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Find: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "Next"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "Previous"

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Close"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0, p1}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/kannova/app/MainActivity;Landroid/app/AlertDialog;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda15;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-static {p1}, Lcom/kannova/app/LegacyDialogs;->show(Landroid/app/Dialog;)V

    return-void
.end method

.method synthetic lambda$toolsMenu$64$com-kannova-app-MainActivity(Ljava/lang/String;)V
    .registers 4

    .line 696
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://www.google.com/search?q="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$toolsMenu$65$com-kannova-app-MainActivity(I)V
    .registers 14

    if-ltz p1, :invalid_tools_index
    const/4 v0, 0x5
    if-lt p1, v0, :tools_index_ready
    if-ne p1, v0, :invalid_tools_index
    const/16 p1, 0x8
    goto :tools_index_ready
    :invalid_tools_index
    return-void
    :tools_index_ready

    .line 0
    if-nez p1, :cond_13

    .line 695
    new-instance v5, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda79;

    invoke-direct {v5, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda79;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Find in page"

    const-string v2, ""

    const-string v3, "Search text"

    const/4 v4, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/kannova/app/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/kannova/app/MainActivity$TextAction;)V

    return-void

    :cond_13
    move-object v0, p0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_28

    .line 696
    new-instance v11, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda80;

    invoke-direct {v11, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda80;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v7, "Search"

    const-string v8, ""

    const-string v9, "Search terms"

    const/4 v10, 0x0

    move-object v6, v0

    invoke-virtual/range {v6 .. v11}, Lcom/kannova/app/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/kannova/app/MainActivity$TextAction;)V

    return-void

    :cond_28
    const/4 v1, 0x2

    if-ne p1, v1, :cond_45

    .line 697
    :try_start_2b
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.speech.extra.LANGUAGE_MODEL"

    const-string v2, "free_form"

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x1e

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_3e} :catch_3f

    return-void

    :catch_3f
    const-string p1, "System voice recognition unavailable."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_45
    const/4 v1, 0x3

    if-ne p1, v1, :cond_6d

    .line 698
    iget-object p1, v0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_94

    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "text/plain"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.TEXT"

    iget-object v2, v0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "Share website"

    invoke-static {p1, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_6d
    const/4 v1, 0x4

    if-ne p1, v1, :cond_74

    .line 699
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->qr()V

    return-void

    :cond_74
    const/4 v1, 0x5

    if-ne p1, v1, :cond_7d

    .line 700
    iget-object p1, v0, Lcom/kannova/app/MainActivity;->downloads:Lcom/kannova/app/Downloads;

    invoke-virtual {p1}, Lcom/kannova/app/Downloads;->show()V

    return-void

    :cond_7d
    const/4 v1, 0x6

    if-ne p1, v1, :cond_84

    .line 701
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->pip()V

    return-void

    :cond_84
    const/4 v1, 0x7

    if-ne p1, v1, :cond_8b

    .line 702
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->downloadCurrentMedia()V

    return-void

    :cond_8b
    const/16 v1, 0x8

    if-ne p1, v1, :cond_94

    iget-object p1, v0, Lcom/kannova/app/MainActivity;->downloads:Lcom/kannova/app/Downloads;

    invoke-virtual {p1}, Lcom/kannova/app/Downloads;->direct()V

    :cond_94
    return-void
.end method

.method synthetic lambda$tracks$73$com-kannova-app-MainActivity(Ljava/util/ArrayList;I)V
    .registers 4

    .line 776
    :try_start_0
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeMedia:Landroid/media/MediaPlayer;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->selectTrack(I)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    return-void

    :catch_10
    const-string p1, "Track unavailable."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$videoAction$80$com-kannova-app-MainActivity(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 806
    invoke-static {p2}, Lcom/kannova/app/MainActivity;->decodeJs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "Unavailable"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    const-string v0, "No accessible"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1f

    const-string v0, "Media control unavailable"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 v0, 0x0

    goto :goto_20

    :cond_1f
    :goto_1f
    const/4 v0, 0x1

    :goto_20
    const-string v1, "diagnostic"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    if-eqz v0, :cond_31

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->mediaDetails()Ljava/lang/String;

    move-result-object p1

    goto :goto_42

    :cond_31
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\nQuality selection is managed by the website and decoder."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_42
    const-string p2, "Video diagnostics"

    invoke-virtual {p0, p2, p1}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_48
    if-eqz v0, :cond_53

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0, p1}, Lcom/kannova/app/GeckoBrowser;->mediaFallback(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_53

    goto :goto_5e

    :cond_53
    const-string p1, "ok"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5e

    invoke-virtual {p0, p2}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    :cond_5e
    :goto_5e
    return-void
.end method

.method synthetic lambda$videoMenu$70$com-kannova-app-MainActivity(I)V
    .registers 10

    .line 769
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "speed:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "1.5"

    const-string v7, "2"

    const-string v2, "0.5"

    const-string v3, "0.75"

    const-string v4, "1"

    const-string v5, "1.25"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v1

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->videoAction(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$videoMenu$71$com-kannova-app-MainActivity(I)V
    .registers 7

    .line 770
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "fit:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "none"

    const-string v2, "fill"

    const-string v3, "contain"

    const-string v4, "cover"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->videoAction(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$videoMenu$72$com-kannova-app-MainActivity(I)V
    .registers 9

    if-ltz p1, :invalid_index
    const/4 v0, 0x6
    if-ge p1, v0, :invalid_index
    const/4 v0, 0x5
    if-eq p1, v0, :audio_tracks
    add-int/lit8 p1, p1, 0x8
    goto :advanced_media_index
    :audio_tracks
    const/16 p1, 0xe
    goto :advanced_media_index
    :invalid_index
    return-void
    :advanced_media_index

    .line 766
    const-string v0, "unmute"

    const-string v1, "mute"

    const-string v2, "toggle"

    const-string v3, "rewind"

    const-string v4, "forward"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    if-ge p1, v1, :cond_17

    .line 767
    aget-object p1, v0, p1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->videoAction(Ljava/lang/String;)V

    return-void

    :cond_17
    if-eq p1, v1, :cond_b3

    const/4 v0, 0x6

    if-ne p1, v0, :cond_1e

    goto/16 :goto_b3

    :cond_1e
    const/4 v0, 0x7

    if-ne p1, v0, :cond_3b

    .line 768
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz p1, :cond_28

    invoke-virtual {p1}, Lcom/kannova/app/ControlCenter;->closeAll()V

    :cond_28
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez p1, :cond_37

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-eqz p1, :cond_31

    goto :goto_37

    :cond_31
    const-string p1, "fullscreen"

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->videoAction(Ljava/lang/String;)V

    return-void

    :cond_37
    :goto_37
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->closeVideo()V

    return-void

    :cond_3b
    const/16 v0, 0x8

    if-ne p1, v0, :cond_5a

    .line 769
    const-string v5, "1.5\u00d7"

    const-string v6, "2\u00d7"

    const-string v1, "0.5\u00d7"

    const-string v2, "0.75\u00d7"

    const-string v3, "1\u00d7"

    const-string v4, "1.25\u00d7"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda64;

    invoke-direct {v0, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda64;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Playback speed"

    invoke-virtual {p0, v1, p1, v0}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    :cond_5a
    const/16 v0, 0x9

    if-ne p1, v0, :cond_75

    .line 770
    const-string p1, "Original"

    const-string v0, "Stretch"

    const-string v1, "Fit (preserve aspect ratio)"

    const-string v2, "Fill (crop)"

    filled-new-array {v1, v2, p1, v0}, [Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda65;

    invoke-direct {v0, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda65;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "Video scaling"

    invoke-virtual {p0, v1, p1, v0}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void

    :cond_75
    const/16 v0, 0xa

    if-ne p1, v0, :cond_7d

    .line 771
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->nativeOptions()V

    return-void

    :cond_7d
    const/16 v0, 0xb

    if-ne p1, v0, :cond_87

    const-string p1, "diagnostic"

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->videoAction(Ljava/lang/String;)V

    return-void

    :cond_87
    const/16 v0, 0xc

    if-ne p1, v0, :cond_91

    const-string p1, "retry"

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->videoAction(Ljava/lang/String;)V

    return-void

    :cond_91
    const/16 v0, 0xd

    if-ne p1, v0, :cond_99

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->pip()V

    return-void

    :cond_99
    const/16 v0, 0xe

    if-ne p1, v0, :cond_a1

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->tracks()V

    return-void

    :cond_a1
    const/16 v0, 0xf

    if-ne p1, v0, :cond_a9

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->downloadCurrentMedia()V

    return-void

    :cond_a9
    const/16 v0, 0x10

    if-ne p1, v0, :cond_b2

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->downloads:Lcom/kannova/app/Downloads;

    invoke-virtual {p1}, Lcom/kannova/app/Downloads;->show()V

    :cond_b2
    return-void

    .line 767
    :cond_b3
    :goto_b3
    const-class v0, Landroid/media/AudioManager;

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    const/4 v2, 0x1

    if-ne p1, v1, :cond_c0

    move p1, v2

    goto :goto_c1

    :cond_c0
    const/4 p1, -0x1

    :goto_c1
    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1, v2}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    return-void
.end method

.method launchBackground()I
    .registers 3

    .line 230
    sget-object v0, Lcom/kannova/app/Palettes;->COLORS:[[Ljava/lang/String;

    iget v1, p0, Lcom/kannova/app/MainActivity;->uiTheme:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method list(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 5

    .line 620
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "[]"

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    return-object v0

    :catch_e
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    return-object p1
.end method

.method loadFilters(Z)V
    .registers 4

    .line 343
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->filtersBusy:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->filtersBusy:Z

    .line 344
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda66;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda66;-><init>(Lcom/kannova/app/MainActivity;Z)V

    const-string p1, "Kannova filters"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 378
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method localTheme()I
    .registers 5

    .line 291
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v1, :cond_1f

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->privateThemes:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->privateThemes:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_1f
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "theme:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, -0x1

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method maintainCache()V
    .registers 9

    .line 732
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_5d

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_5d

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-nez v0, :cond_f

    goto :goto_5d

    .line 733
    :cond_f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 734
    iget-boolean v2, p0, Lcom/kannova/app/MainActivity;->mediaPlaying:Z

    if-nez v2, :cond_5d

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v2, :cond_5d

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v2, :cond_5d

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-wide/16 v3, 0x0

    const-string v5, "cacheMaintenance"

    invoke-interface {v2, v5, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/32 v6, 0x240c8400

    cmp-long v2, v2, v6

    if-lez v2, :cond_5d

    .line 735
    :try_start_32
    new-instance v2, Landroid/os/StatFs;

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v2

    const-wide/32 v6, 0x20000000

    cmp-long v2, v2, v6

    if-gez v2, :cond_5d

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/kannova/app/GeckoBrowser;->clearCache(Z)V

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v5, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_5d} :catch_5d

    :catch_5d
    :cond_5d
    :goto_5d
    return-void
.end method

.method master()V
    .registers 4

    .line 504
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    if-nez v0, :cond_24

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->inMenu:Z

    if-nez v0, :cond_24

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_24

    .line 505
    :cond_f
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->endAirInput()V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_1c

    const-string v1, "clear"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/kannova/app/GeckoBrowser;->navigate(Ljava/lang/String;I)Z

    .line 506
    :cond_1c
    new-instance v0, Lcom/kannova/app/ControlCenter;

    invoke-direct {v0, p0}, Lcom/kannova/app/ControlCenter;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->main()V

    :cond_24
    :goto_24
    return-void
.end method

.method maybeSponsors(Ljava/lang/String;)V
    .registers 5

    invoke-static {p0,p1}, Lcom/kannova/app/Upstream399;->sponsorAllowed(Lcom/kannova/app/MainActivity;Ljava/lang/String;)Z
    move-result v0
    if-nez v0,:k399_sponsor_ok
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->clearSponsors()V
    return-void
    :k399_sponsor_ok

    .line 849
    invoke-static {p1}, Lcom/kannova/app/MediaPolicy;->googleLogin(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_89

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->challenge(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_89

    .line 850
    :cond_e
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_7e

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "sponsorSkip"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_7e

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->isException(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7e

    const/4 v0, 0x3

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/MainActivity;->testActive(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_7e

    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/MainActivity;->testActive(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_32

    goto :goto_7e

    :cond_32
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->youtubeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_48

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->sponsorId:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_89

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->clearSponsors()V

    return-void

    .line 851
    :cond_48
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->sponsorCache:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->sponsorCache:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONArray;

    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/MainActivity;->installSponsors(Ljava/lang/String;Lorg/json/JSONArray;)V

    return-void

    .line 852
    :cond_5c
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->sponsorBusy:Z

    if-nez v0, :cond_89

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->sponsorId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_69

    goto :goto_89

    :cond_69
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->sponsorBusy:Z

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->sponsorId:Ljava/lang/String;

    .line 853
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda75;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda75;-><init>(Lcom/kannova/app/MainActivity;Ljava/lang/String;)V

    const-string p1, "Kannova sponsor lookup"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 860
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    .line 850
    :cond_7e
    :goto_7e
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->sponsorId:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_89

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->clearSponsors()V

    :cond_89
    :goto_89
    return-void
.end method

.method menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V
    .registers 5

    .line 501
    new-instance v0, Lcom/kannova/app/ControlCenter;

    invoke-direct {v0, p0}, Lcom/kannova/app/ControlCenter;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v0, p1, p2, p3}, Lcom/kannova/app/ControlCenter;->choices(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method message(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 502
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "OK"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-static {p1}, Lcom/kannova/app/LegacyDialogs;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    return-void
.end method

.method move(II)V
    .registers 11

    .line 436
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_19

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isInPictureInPictureMode()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v0, :cond_19

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v0, :cond_19

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->revealEdge()V

    .line 437
    :cond_19
    iget v0, p0, Lcom/kannova/app/MainActivity;->cursorSpeed:I

    mul-int/lit8 v1, p2, 0x5

    add-int/2addr v0, v1

    const/16 v1, 0x5a

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    int-to-float v1, v1

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    add-int/lit8 v2, v2, -0x2

    int-to-float v2, v2

    const/16 v3, 0x15

    const/4 v4, 0x0

    const/high16 v5, 0x40400000    # 3.0f

    const/high16 v6, 0x40000000    # 2.0f

    if-ne p1, v3, :cond_67

    .line 438
    iget-object v3, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v3, :cond_5e

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v3, :cond_5e

    iget v3, p0, Lcom/kannova/app/MainActivity;->x:F

    add-float v7, v0, v6

    cmpg-float v3, v3, v7

    if-gtz v3, :cond_5e

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    mul-float v7, v0, v5

    float-to-int v7, v7

    neg-int v7, v7

    invoke-virtual {v3, v7, v4}, Lcom/kannova/app/GeckoBrowser;->scrollByPage(II)V

    :cond_5e
    iget v3, p0, Lcom/kannova/app/MainActivity;->x:F

    sub-float/2addr v3, v0

    invoke-static {v6, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iput v3, p0, Lcom/kannova/app/MainActivity;->x:F

    :cond_67
    const/16 v3, 0x16

    if-ne p1, v3, :cond_8b

    .line 439
    iget-object v3, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v3, :cond_82

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v3, :cond_82

    iget v3, p0, Lcom/kannova/app/MainActivity;->x:F

    sub-float v7, v1, v0

    cmpl-float v3, v3, v7

    if-ltz v3, :cond_82

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    mul-float/2addr v5, v0

    float-to-int v5, v5

    invoke-virtual {v3, v5, v4}, Lcom/kannova/app/GeckoBrowser;->scrollByPage(II)V

    :cond_82
    iget v3, p0, Lcom/kannova/app/MainActivity;->x:F

    add-float/2addr v3, v0

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iput v1, p0, Lcom/kannova/app/MainActivity;->x:F

    :cond_8b
    const/16 v1, 0x13

    const v3, 0x3b449ba6    # 0.003f

    const v4, 0x3d4ccccd    # 0.05f

    const v5, 0x3e0f5c29    # 0.14f

    if-ne p1, v1, :cond_bc

    .line 440
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v1, :cond_b3

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v1, :cond_b3

    iget v1, p0, Lcom/kannova/app/MainActivity;->y:F

    add-float v7, v0, v6

    cmpg-float v1, v1, v7

    if-gtz v1, :cond_b3

    int-to-float v1, p2

    mul-float/2addr v1, v3

    add-float/2addr v1, v4

    invoke-static {v5, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    neg-float v1, v1

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->scrollPanel(F)V

    :cond_b3
    iget v1, p0, Lcom/kannova/app/MainActivity;->y:F

    sub-float/2addr v1, v0

    invoke-static {v6, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Lcom/kannova/app/MainActivity;->y:F

    :cond_bc
    const/16 v1, 0x14

    if-ne p1, v1, :cond_e3

    .line 441
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez p1, :cond_da

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez p1, :cond_da

    iget p1, p0, Lcom/kannova/app/MainActivity;->y:F

    sub-float v1, v2, v0

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_da

    int-to-float p1, p2

    mul-float/2addr p1, v3

    add-float/2addr p1, v4

    invoke-static {v5, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->scrollPanel(F)V

    :cond_da
    iget p1, p0, Lcom/kannova/app/MainActivity;->y:F

    add-float/2addr p1, v0

    invoke-static {v2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lcom/kannova/app/MainActivity;->y:F

    .line 442
    :cond_e3
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->overEdge()Z

    move-result p1

    if-eqz p1, :cond_ec

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->revealEdge()V

    .line 443
    :cond_ec
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget v5, p0, Lcom/kannova/app/MainActivity;->x:F

    iget v6, p0, Lcom/kannova/app/MainActivity;->y:F

    const/4 v7, 0x0

    const/4 v4, 0x7

    move-wide v2, v0

    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p1

    const/16 p2, 0x2002

    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->setSource(I)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->activeView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/View;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->showPointer()V

    return-void
.end method

.method nativeOptions()V
    .registers 4

    .line 780
    const-string v0, "Play direct video URL"

    const-string v1, "Use current HTML5 direct source (if supported)"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v2, "Native video player"

    invoke-virtual {p0, v2, v0, v1}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method nativePlay(Ljava/lang/String;)V
    .registers 3

    .line 783
    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->nativePlayUri(Landroid/net/Uri;)V

    return-void
.end method

.method nativePlayUri(Landroid/net/Uri;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    .line 786
    :cond_3
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->closeAll()V

    .line 787
    :cond_a
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->closeVideo()V

    const-string v0, "document.querySelectorAll(\'video\').forEach(v=>v.pause())"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/MainActivity;->js(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->beginNativeMedia399()V
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/kannova/app/GeckoBrowser;->setVisibility(I)V

    .line 788
    new-instance v0, Landroid/widget/VideoView;

    invoke-direct {v0, p0}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setBackgroundColor(I)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x11

    const/4 v3, -0x1

    invoke-direct {v1, v3, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->pointer:Lcom/kannova/app/MainActivity$Pointer;

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity$Pointer;->bringToFront()V

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->bringToFront()V

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 789
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyAwake()V

    new-instance v1, Landroid/widget/MediaController;

    invoke-direct {v1, p0}, Landroid/widget/MediaController;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/kannova/app/MainActivity;->mediaControls:Landroid/widget/MediaController;

    invoke-virtual {v1, v0}, Landroid/widget/MediaController;->setAnchorView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->mediaControls:Landroid/widget/MediaController;

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setMediaController(Landroid/widget/MediaController;)V

    .line 790
    invoke-static {p0,v0}, Lcom/kannova/app/MediaUi399;->attach(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;)V
    invoke-virtual {v0, p1}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;)V
    invoke-static {p0,v0}, Lcom/kannova/app/MediaUi399;->start(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;)V

    invoke-virtual {v0}, Landroid/widget/VideoView;->requestFocus()Z

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->immersive()V

    return-void
.end method

.method nativeTheme()Z
    .registers 4

    .line 295
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->pageTheme()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-eq v0, v1, :cond_50

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->isException(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_50

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->challenge(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_50

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, v0, v2}, Lcom/kannova/app/MainActivity;->testActive(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_50

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/MainActivity;->testActive(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_50

    # Apply the user's palette on ordinary Discord and YouTube pages too.
    # The adaptive renderer isolates the actual media surfaces and controls.
    :cond_4e
    const/4 v0, 0x0

    return v0

    :cond_50
    :goto_50
    return v2
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 36

    move-object/from16 v1, p0

    move/from16 v0, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    .line 744
    const-string v4, "deadZone"

    const-string v5, "edgeFraction"

    const-string v6, "uiTheme"

    const-string v7, "home"

    const-string v8, "themeEngine"

    const-string v9, "controllerNav"

    const-string v10, "downloadsWifiOnly"

    invoke-super/range {p0 .. p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v11, 0x48

    const/4 v12, 0x0

    const/4 v13, -0x1

    if-ne v0, v11, :cond_2d

    iget-object v0, v1, Lcom/kannova/app/MainActivity;->downloads:Lcom/kannova/app/Downloads;

    if-ne v2, v13, :cond_29

    if-eqz v3, :cond_29

    invoke-virtual {v3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v12

    :cond_29
    invoke-virtual {v0, v12}, Lcom/kannova/app/Downloads;->finishExport(Landroid/net/Uri;)V

    return-void

    :cond_2d
    const/16 v11, 0x33

    if-ne v0, v11, :cond_3a

    iget-object v0, v1, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-ne v2, v13, :cond_36

    move-object v12, v3

    :cond_36
    invoke-virtual {v0, v12}, Lcom/kannova/app/GeckoBrowser;->filePicked(Landroid/content/Intent;)V

    return-void

    :cond_3a
    if-ne v2, v13, :cond_32f

    if-nez v3, :cond_40

    goto/16 :goto_32f

    :cond_40
    const/16 v2, 0x1e

    const/4 v11, 0x0

    if-ne v0, v2, :cond_6f

    .line 745
    const-string v0, "android.speech.extra.RESULTS"

    invoke-virtual {v3, v0}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_32f

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_32f

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://www.google.com/search?q="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void

    .line 747
    :cond_6f
    :try_start_6f
    invoke-virtual {v3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    if-nez v2, :cond_77

    goto/16 :goto_32f

    :cond_77
    const/16 v3, 0x28

    const/4 v12, 0x2

    if-ne v0, v3, :cond_116

    .line 748
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v3, v1, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_8f
    :goto_8f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 749
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string v6, "pausedStartupHost418"
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :cond_8f
    const-string v6, "askLocation418"
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :cond_8f

    const-string v6, "history"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8f

    const-string v6, "last"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8f

    const-string v6, "filterDate"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8f

    const-string v6, "closedTab"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8f

    const-string v6, "scrollUrl"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8f

    const-string v6, "scrollY"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d2

    goto :goto_8f

    .line 750
    :cond_d2
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    instance-of v6, v4, Ljava/util/Set;

    if-eqz v6, :cond_e5

    new-instance v6, Lorg/json/JSONArray;

    check-cast v4, Ljava/util/Set;

    invoke-direct {v6, v4}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_8f

    :cond_e5
    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_8f

    .line 751
    :cond_e9
    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v2
    :try_end_f1
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_f1} :catch_32a

    :try_start_f1
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v0

    const-string v3, "UTF-8"

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_fe
    .catchall {:try_start_f1 .. :try_end_fe} :catchall_109

    if-eqz v2, :cond_103

    :try_start_100
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    :cond_103
    const-string v0, "Settings exported locally, excluding browsing history and cookies."

    invoke-virtual {v1, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V
    :try_end_108
    .catch Ljava/lang/Exception; {:try_start_100 .. :try_end_108} :catch_32a

    return-void

    :catchall_109
    move-exception v0

    move-object v3, v0

    if-eqz v2, :cond_115

    :try_start_10d
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_110
    .catchall {:try_start_10d .. :try_end_110} :catchall_111

    goto :goto_115

    :catchall_111
    move-exception v0

    :try_start_112
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_115
    :goto_115
    throw v3

    :cond_116
    const/16 v14, 0x29

    if-ne v0, v14, :cond_32f

    .line 752
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v14

    invoke-virtual {v14, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    const v14, 0x30d40

    invoke-static {v2, v14}, Lcom/kannova/app/MainActivity;->readText(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v14, "favorites"

    filled-new-array {v7, v14}, [Ljava/lang/String;

    move-result-object v14

    move v15, v11

    :goto_13b
    if-ge v15, v12, :cond_15e

    aget-object v11, v14, v15

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_159

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_156

    invoke-static {v12}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    if-nez v16, :cond_156

    goto :goto_159

    :cond_156
    invoke-interface {v2, v11, v12}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_159
    :goto_159
    add-int/lit8 v15, v15, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x2

    goto :goto_13b

    .line 753
    :cond_15e
    const-string v16, "cursorMode"

    const-string v17, "cursorSize"

    const-string v18, "cursorSpeed"

    const-string v19, "cursorColor"

    const-string v20, "orientation"

    const-string v21, "theme"

    const-string v22, "performance"

    const-string v23, "edgePosition"

    const-string v24, "edgeOpacity"

    const-string v25, "level"

    const-string v26, "quality"

    const-string v27, "textZoom"

    const-string v28, "brightness"

    const-string v29, "contrast"

    const-string v30, "sepia"

    const-string v31, "screenBrightness"

    filled-new-array/range {v16 .. v31}, [Ljava/lang/String;

    move-result-object v7

    const/16 v11, 0x10

    .line 754
    new-array v12, v11, [I

    fill-array-data v12, :array_330

    new-array v14, v11, [I

    fill-array-data v14, :array_354

    const/4 v15, 0x0

    :goto_18f
    if-ge v15, v11, :cond_1b3

    .line 755
    aget-object v11, v7, v15

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1ac

    aget-object v11, v7, v15

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    aget v3, v12, v15

    if-lt v11, v3, :cond_1ac

    aget v3, v14, v15

    if-gt v11, v3, :cond_1ac

    aget-object v3, v7, v15

    invoke-interface {v2, v3, v11}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_1ac
    add-int/lit8 v15, v15, 0x1

    const/16 v3, 0x28

    const/16 v11, 0x10

    goto :goto_18f

    .line 756
    :cond_1b3
    const-string v16, "desktop"

    const-string v17, "stats"

    const-string v18, "thirdCookies"

    const-string v19, "strip"

    const-string v20, "autoFilterUpdate"

    const-string v21, "awake"

    const-string v22, "restore"

    const-string v23, "historyEnabled"

    const-string v24, "screenBrightnessAuto"

    filled-new-array/range {v16 .. v24}, [Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x0

    :goto_1ca
    const/16 v11, 0x9

    if-ge v7, v11, :cond_1e0

    aget-object v11, v3, v7

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_1dd

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v12

    invoke-interface {v2, v11, v12}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :cond_1dd
    add-int/lit8 v7, v7, 0x1

    goto :goto_1ca

    .line 757
    :cond_1e0
    const-string v3, "bookmarkHome418"
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :skip418
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z
    move-result v7
    invoke-interface {v2, v3, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    :skip418
    filled-new-array {v6, v5, v4}, [Ljava/lang/String;

    move-result-object v3

    const/4 v11, 0x0

    :goto_1e5
    const/16 v7, 0x8

    const/4 v12, 0x3

    if-ge v11, v12, :cond_227

    aget-object v12, v3, v11

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_222

    invoke-virtual {v0, v12, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_204

    if-ltz v14, :cond_204

    if-le v14, v7, :cond_201

    goto :goto_204

    :cond_201
    const/16 v7, 0x28

    goto :goto_21e

    :cond_204
    :goto_204
    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_210

    if-ltz v14, :cond_210

    const/16 v7, 0x3e8

    if-le v14, v7, :cond_201

    :cond_210
    invoke-virtual {v12, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_222

    const/16 v7, 0xa

    if-lt v14, v7, :cond_222

    const/16 v7, 0x28

    if-gt v14, v7, :cond_224

    :goto_21e
    invoke-interface {v2, v12, v14}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_224

    :cond_222
    const/16 v7, 0x28

    :cond_224
    :goto_224
    add-int/lit8 v11, v11, 0x1

    goto :goto_1e5

    .line 758
    :cond_227
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_234

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-interface {v2, v10, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :cond_234
    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_241

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-interface {v2, v9, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :cond_241
    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_252

    invoke-virtual {v0, v8, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    if-ltz v3, :cond_252

    if-gt v3, v12, :cond_252

    invoke-interface {v2, v8, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 759
    :cond_252
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    :cond_256
    :goto_256
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2db

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v5, "theme:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_282

    const-string v5, "textZoom:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_282

    const-string v5, "pageZoom:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_282

    const-string v5, "desktop:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_256

    :cond_282
    const/16 v5, 0x3a

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    const/16 v6, -0x3e7

    invoke-virtual {v0, v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-static {v5}, Lcom/kannova/app/FilterRules;->validHost(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_256

    const-string v5, "desktop:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2b2

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    instance-of v5, v5, Ljava/lang/Boolean;

    if-eqz v5, :cond_2b2

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_256

    :cond_2b2
    const-string v5, "theme:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2be

    if-lt v6, v13, :cond_2be

    if-le v6, v7, :cond_2d6

    :cond_2be
    const-string v5, "textZoom:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2ce

    const-string v5, "pageZoom:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_256

    :cond_2ce
    const/16 v5, 0x32

    if-lt v6, v5, :cond_256

    const/16 v5, 0xc8

    if-gt v6, v5, :cond_256

    :cond_2d6
    invoke-interface {v2, v4, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_256

    .line 760
    :cond_2db
    const-string v3, "screenBrightness"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2fc

    const-string v3, "screenBrightnessAuto"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2fc

    const-string v3, "screenBrightnessAuto"

    const-string v4, "screenBrightness"

    const/16 v5, 0x64

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lcom/kannova/app/UiPolicy;->legacyBrightnessAuto(I)Z

    move-result v0

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 761
    :cond_2fc
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->readSettings()V

    iget-object v0, v1, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->edgeParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v1, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/kannova/app/MainActivity;->desktopFor(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, v1, Lcom/kannova/app/MainActivity;->desktop:Z

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->applyDesktop()V

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->applyOrientation()V

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->applyCookies()V

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->applyPerformance()V

    iget-object v0, v1, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->reload()V

    const-string v0, "Settings imported."

    invoke-virtual {v1, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V
    :try_end_329
    .catch Ljava/lang/Exception; {:try_start_112 .. :try_end_329} :catch_32a

    return-void

    .line 762
    :catch_32a
    const-string v0, "Unable to read or write settings file."

    invoke-virtual {v1, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    :cond_32f
    :goto_32f
    return-void

    :array_330
    .array-data 4
        0x0
        0x4
        0x6
        -0x80000000
        0x0
        0x0
        0x0
        0x0
        0x14
        0x0
        0x0
        0x32
        0x32
        0x32
        0x0
        0xa
    .end array-data

    :array_354
    .array-data 4
        0x4
        0x18
        0x24
        0x7fffffff
        0x2
        0x8
        0x3
        0x4
        0x64
        0x3
        0x3
        0xc8
        0x96
        0x96
        0x64
        0x64
    .end array-data
.end method

.method public onBackPressed()V
    .registers 4

    .line 489
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->goBack()V

    return-void

    :cond_d
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v0, :cond_3e

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-eqz v0, :cond_16

    goto :goto_3e

    :cond_16
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-boolean v0, v0, Lcom/kannova/app/GeckoBrowser;->editing:Z

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    const-string v1, "blur"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/kannova/app/GeckoBrowser;->navigate(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iput-boolean v2, v0, Lcom/kannova/app/GeckoBrowser;->editing:Z

    return-void

    :cond_2c
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->goBack()V

    return-void

    :cond_3a
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->master()V

    return-void

    :cond_3e
    :goto_3e
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->closeVideo()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 4

    .line 187
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->edgeParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->pointer:Lcom/kannova/app/MainActivity$Pointer;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity$Pointer;->invalidate()V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->immersive()V

    sget-object v0, Lcom/kannova/app/GeckoBrowser;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    if-eqz v0, :cond_21

    sget-object v0, Lcom/kannova/app/GeckoBrowser;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->configurationChanged(Landroid/content/res/Configuration;)V

    :cond_21
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz p1, :cond_28

    invoke-virtual {p1}, Lcom/kannova/app/ControlCenter;->relayout()V

    :cond_28
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    if-eqz p1, :cond_2f

    invoke-virtual {p1}, Lcom/kannova/app/AirControl;->onConfigurationChanged()V

    :cond_2f
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 9

    .line 133
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
    invoke-static {p0}, Lcom/kannova/app/GracefulClose399;->register(Lcom/kannova/app/MainActivity;)V

    .line 134
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->privateMode()Z

    move-result v0

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    .line 135
    const-string v0, "kannova_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    .line 136
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0xf

    const/4 v2, 0x1

    const/4 v3, 0x4

    if-eq v0, v3, :cond_31

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v4, "android.software.leanback"

    invoke-virtual {v0, v4}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2f

    goto :goto_31

    :cond_2f
    move v0, v1

    goto :goto_32

    :cond_31
    :goto_31
    move v0, v2

    :goto_32
    invoke-static {p0, v0}, Lcom/kannova/app/AirUi39a;->detectTv(Lcom/kannova/app/MainActivity;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->tv:Z

    .line 137
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_6e

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "migrated34"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_6e

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "theme"

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_54

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_61

    :cond_54
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_61
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 138
    :cond_6e
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->readSettings()V

    .line 139
    new-instance v0, Lcom/kannova/app/Downloads;

    invoke-direct {v0, p0}, Lcom/kannova/app/Downloads;-><init>(Lcom/kannova/app/MainActivity;)V

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->downloads:Lcom/kannova/app/Downloads;

    if-eqz p1, :cond_84

    const-string v3, "downloadExportId"

    const-wide/16 v4, -0x1

    invoke-virtual {p1, v3, v4, v5}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, v0, Lcom/kannova/app/Downloads;->exportId:J

    .line 140
    :cond_84
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->uiStyle()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->setTheme(I)V

    .line 141
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->launchBackground()I

    move-result v4

    invoke-direct {v3, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 142
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->tv:Z

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->remoteInput:Z

    .line 143
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v3, 0x480

    invoke-virtual {v0, v3}, Landroid/view/Window;->addFlags(I)V

    .line 144
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v0, :cond_b5

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v3, 0x2000

    invoke-virtual {v0, v3}, Landroid/view/Window;->addFlags(I)V

    :cond_b5
    const/4 v0, 0x3

    .line 145
    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->setVolumeControlStream(I)V

    .line 146
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->launchBackground()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 147
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->createWeb()V

    .line 148
    new-instance v0, Lcom/kannova/app/MainActivity$Pointer;

    invoke-direct {v0, p0}, Lcom/kannova/app/MainActivity$Pointer;-><init>(Lcom/kannova/app/MainActivity;)V

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->pointer:Lcom/kannova/app/MainActivity$Pointer;

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    .line 150
    const-string v3, "\u22ee"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->edgeInk()V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    const/16 v3, 0x11

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 151
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    const-string v3, "Kannova menu"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 152
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    sget-object v3, Lcom/kannova/app/Palettes;->COLORS:[[Ljava/lang/String;

    iget v4, p0, Lcom/kannova/app/MainActivity;->uiTheme:I

    aget-object v3, v3, v4

    aget-object v3, v3, v2

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p0, v3}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 153
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    iget v3, p0, Lcom/kannova/app/MainActivity;->edgeOpacity:I

    int-to-float v3, v3

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setAlpha(F)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    new-instance v3, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda30;

    invoke-direct {v3, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda30;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    new-instance v3, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda31;

    invoke-direct {v3, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda31;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 154
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->edgeParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez p1, :cond_167

    .line 155
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->pairIntent(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_167

    move v0, v2

    goto :goto_168

    :cond_167
    move v0, v1

    :goto_168
    if-nez p1, :cond_175

    .line 156
    iget-boolean v3, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v3, :cond_175

    if-nez v0, :cond_175

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-static {p0, v3}, Lcom/kannova/app/LaunchNova;->show(Lcom/kannova/app/MainActivity;Landroid/widget/FrameLayout;)V

    .line 157
    :cond_175
    iget-object v3, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v3}, Lcom/kannova/app/MainActivity;->setContentView(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->installEdgeDrag()V

    .line 158
    iget-object v3, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    new-instance v4, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda32;

    invoke-direct {v4, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda32;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 159
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyOrientation()V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->immersive()V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyPerformance()V

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v3}, Lcom/kannova/app/GeckoBrowser;->requestFocus()Z

    if-nez v0, :cond_19a

    .line 161
    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->loadFilters(Z)V

    :cond_19a
    iget-boolean v3, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v3, :cond_1ac

    if-nez v0, :cond_1ac

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    new-instance v4, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda33;

    invoke-direct {v4, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda33;-><init>(Lcom/kannova/app/MainActivity;)V

    const-wide/16 v5, 0x3a98

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1ac
    if-eqz v0, :cond_1b2

    .line 162
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->master()V

    return-void

    .line 163
    :cond_1b2
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v0, :cond_1d2

    .line 164
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "url"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    if-nez p1, :cond_1cc

    const-string p1, "https://www.amazon.ca/"

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    .line 165
    :cond_1cc
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void

    :cond_1d2
    if-eqz p1, :cond_1fb

    .line 166
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0, p1}, Lcom/kannova/app/GeckoBrowser;->restoreState(Landroid/os/Bundle;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1fb

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->getUrl()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    if-nez p1, :cond_1ea

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    :cond_1ea
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->topUrl:Ljava/lang/String;

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->applyDesktopFor(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 168
    :cond_1fb
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->shortcutUrl(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_209

    .line 169
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void

    .line 170
    :cond_209
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "onboarded"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    const-wide/16 v3, 0x76c

    if-nez p1, :cond_227

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda34;-><init>(Lcom/kannova/app/MainActivity;)V

    iget-boolean v1, p0, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    if-eqz v1, :cond_221

    goto :goto_223

    :cond_221
    const-wide/16 v3, 0xfa

    :goto_223
    invoke-virtual {p1, v0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 171
    :cond_227
    invoke-static {p0}, Lcom/kannova/app/Startup418;->local(Lcom/kannova/app/MainActivity;)Z
    move-result v0
    if-eqz v0, :remote_418
    invoke-static {p0}, Lcom/kannova/app/Startup418;->launch(Lcom/kannova/app/MainActivity;)V
    return-void
    :remote_418
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "last"

    invoke-interface {v0, v3, p1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "restore"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {p1, v0, v3}, Lcom/kannova/app/UiPolicy;->startupPage(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_263

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "scrollUrl"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->restoreScrollUrl:Ljava/lang/String;

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "scrollY"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/MainActivity;->restoreScroll:I

    :cond_263
    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_26b

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    :cond_26b
    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :valid418
    invoke-static {p0}, Lcom/kannova/app/Startup418;->launch(Lcom/kannova/app/MainActivity;)V
    return-void
    :valid418
    invoke-static {p0, p1}, Lcom/kannova/app/Startup418;->defer(Lcom/kannova/app/MainActivity;Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :startup_418
    return-void
    :startup_418
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    return-void

.end method

.method protected onDestroy()V
    .registers 3

    .line 498
    const/4 v0,0x0
    iput-boolean v0,p0,Lcom/kannova/app/MainActivity;->activityResumed399:Z
    invoke-static {p0}, Lcom/kannova/app/MediaRecovery399;->cancelOwner(Lcom/kannova/app/MainActivity;)V
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->endAirInput()V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->close()V

    :cond_a
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->hid:Lcom/kannova/app/AirHid;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/kannova/app/AirHid;->close()V

    :cond_11
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->closeAll()V

    :cond_1e
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_31

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->closeVideo()V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->destroy()V

    :cond_31
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_3e

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_3e

    invoke-static {}, Lcom/kannova/app/LaunchNova;->reset()V

    :cond_3e
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V
    invoke-static {p0}, Lcom/kannova/app/GracefulClose399;->destroyed(Lcom/kannova/app/MainActivity;)V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 3

    .line 185
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->setIntent(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->pairIntent(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_16

    :cond_d
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->shortcutUrl(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_16

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    :cond_16
    :goto_16
    return-void
.end method

.method protected onPause()V
    .registers 4

    const/4 v0, 0x0

    .line 496
    iput-boolean v0,p0,Lcom/kannova/app/MainActivity;->activityResumed399:Z
    invoke-static {p0}, Lcom/kannova/app/Location418;->pause(Lcom/kannova/app/MainActivity;)V
    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->smartCenter:Z

    iput v0, p0, Lcom/kannova/app/MainActivity;->smartDirection:I

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->endAirInput()V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->onPause()V

    :cond_f
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->hid:Lcom/kannova/app/AirHid;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lcom/kannova/app/AirHid;->close()V

    :cond_16
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_43

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_43

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->rememberable(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_43

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "scrollUrl"

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v1}, Lcom/kannova/app/GeckoBrowser;->pageScrollY()I

    move-result v1

    const-string v2, "scrollY"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_43
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isInPictureInPictureMode()Z

    move-result v0

    if-nez v0, :cond_5f

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_50

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->onPause()V

    :cond_50
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-eqz v0, :cond_5f

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->resumingNative:Z

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V

    :cond_5f
    invoke-super {p0}, Landroid/app/Activity;->onPause()V
    invoke-static {p0}, Lcom/kannova/app/updates/Updates;->onPause(Landroid/app/Activity;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 5

    .line 823
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    invoke-static {p0,p1,p2,p3}, Lcom/kannova/app/Location418;->result(Lcom/kannova/app/MainActivity;I[Ljava/lang/String;[I)Z
    move-result v0
    if-eqz v0, :other418
    return-void
    :other418

    invoke-static {p0, p1, p2, p3}, Lcom/kannova/app/VoiceControl399;->androidResult(Lcom/kannova/app/MainActivity;I[Ljava/lang/String;[I)Z
    move-result v0
    if-eqz v0, :voice399_legacy_permission
    return-void
    :voice399_legacy_permission

    const/16 p2, 0x3d

    if-ne p1, p2, :cond_e

    iget-object p2, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz p2, :cond_e

    invoke-virtual {p2, p3}, Lcom/kannova/app/GeckoBrowser;->permissionsResult([I)V

    .line 824
    :cond_e
    array-length p2, p3

    const/4 v0, 0x0

    if-lez p2, :cond_17

    aget p2, p3, v0

    if-nez p2, :cond_17

    const/4 v0, 0x1

    :cond_17
    const/16 p2, 0xe75

    if-ne p1, p2, :cond_22

    .line 825
    iget-object p2, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    if-eqz p2, :cond_22

    invoke-virtual {p2, v0}, Lcom/kannova/app/AirControl;->onCameraPermission(Z)V

    :cond_22
    const/16 p2, 0xe76

    if-ne p1, p2, :cond_31

    if-eqz v0, :cond_2c

    .line 826
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->openAirHid()V

    return-void

    :cond_2c
    const-string p1, "Bluetooth permission declined."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    :cond_31
    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 497
    invoke-super {p0}, Landroid/app/Activity;->onResume()V
    invoke-static {p0}, Lcom/kannova/app/updates/Updates;->onResume(Landroid/app/Activity;)V
    const/4 v0,0x1
    iput-boolean v0,p0,Lcom/kannova/app/MainActivity;->activityResumed399:Z

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;
    if-nez v0, :has_air
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z
    if-nez v0, :cond_a
    const/4 v0, 0x1
    invoke-static {p0, v0}, Lcom/kannova/app/AirLink;->hasTrusted(Landroid/content/Context;Z)Z
    move-result v0
    if-eqz v0, :cond_a
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->airControl()Lcom/kannova/app/AirControl;
    move-result-object v0
    :has_air
    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->onResume()V

    :cond_a
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->onResume()V

    :cond_11
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->resumingNative:Z

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->resumingNative:Z

    :cond_1f
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->immersive()V
    invoke-static {p0}, Lcom/kannova/app/MediaUi399;->resumed(Lcom/kannova/app/MainActivity;)V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 6

    .line 495
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->downloads:Lcom/kannova/app/Downloads;

    if-eqz v0, :cond_b

    const-string v1, "downloadExportId"

    iget-wide v2, v0, Lcom/kannova/app/Downloads;->exportId:J

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    :cond_b
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->rememberable(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0, p1}, Lcom/kannova/app/GeckoBrowser;->saveState(Landroid/os/Bundle;)V

    :cond_1c
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public onTrimMemory(I)V
    .registers 3

    .line 739
    invoke-super {p0, p1}, Landroid/app/Activity;->onTrimMemory(I)V

    const/16 v0, 0xa

    if-lt p1, v0, :cond_d

    const-string p1, ""

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->darkScript:Ljava/lang/String;

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->adaptiveScript:Ljava/lang/String;

    :cond_d
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .registers 2

    .line 190
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_8

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->immersive()V

    :cond_8
    return-void
.end method

.method open(Ljava/lang/String;)V
    .registers 4

    .line 254
    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_c

    const-string p1, "Enter a valid HTTPS website."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 255
    :cond_c
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->closeAll()V

    .line 256
    :cond_13
    invoke-static {p0, p1}, Lcom/kannova/app/Startup418;->duplicate(Lcom/kannova/app/MainActivity;Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :open_418
    return-void
    :open_418
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->filtersReady:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1f

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->filtersBusy:Z

    if-nez v0, :cond_1f

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->loadFilters(Z)V

    .line 257
    :cond_1f
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->closeVideo()V

    iput-boolean v1, p0, Lcom/kannova/app/MainActivity;->pageReady:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->appliedThemeSignature:Ljava/lang/String;

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->redirects:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    iput-boolean v1, p0, Lcom/kannova/app/MainActivity;->redirectStopped:Z

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->topUrl:Ljava/lang/String;

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->applyDesktopFor(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyCookies()V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0, p1}, Lcom/kannova/app/GeckoBrowser;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method openAirControl()V
    .registers 3

    .line 51
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v0, :cond_a

    const-string v0, "Open Air Remote in a regular session."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 52
    :cond_a
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->airControl()Lcom/kannova/app/AirControl;

    move-result-object v0

    iget-boolean v1, p0, Lcom/kannova/app/MainActivity;->tv:Z

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->open(Z)V

    return-void
.end method

.method openAirHid()V
    .registers 3

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->tv:Z
    if-nez v0, :cond_34
    .line 63
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_34

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v0, :cond_b

    goto :goto_34

    .line 64
    :cond_b
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_23

    const-string v0, "android.permission.BLUETOOTH_CONNECT"

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_23

    .line 65
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xe76

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void

    .line 67
    :cond_23
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->hid:Lcom/kannova/app/AirHid;

    if-eqz v0, :cond_2a

    invoke-virtual {v0}, Lcom/kannova/app/AirHid;->close()V

    .line 68
    :cond_2a
    new-instance v0, Lcom/kannova/app/AirHid;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirHid;-><init>(Lcom/kannova/app/MainActivity;)V

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->hid:Lcom/kannova/app/AirHid;

    invoke-virtual {v0}, Lcom/kannova/app/AirHid;->start()V

    :cond_34
    :goto_34
    return-void
.end method

.method overEdge()Z
    .registers 3

    .line 433
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3e

    iget v0, p0, Lcom/kannova/app/MainActivity;->x:F

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getLeft()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_3e

    iget v0, p0, Lcom/kannova/app/MainActivity;->x:F

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getRight()I

    move-result v1

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_3e

    iget v0, p0, Lcom/kannova/app/MainActivity;->y:F

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getTop()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_3e

    iget v0, p0, Lcom/kannova/app/MainActivity;->y:F

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getBottom()I

    move-result v1

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_3e

    const/4 v0, 0x1

    return v0

    :cond_3e
    const/4 v0, 0x0

    return v0
.end method

.method pageFinished(Ljava/lang/String;)V
    .registers 7

    .line 208
    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_71

    :cond_7
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->pageReady:Z

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->topUrl:Ljava/lang/String;

    .line 209
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1f

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput v2, p0, Lcom/kannova/app/MainActivity;->tab:I

    goto :goto_30

    :cond_1f
    iget v1, p0, Lcom/kannova/app/MainActivity;->tab:I

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_30

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    iget v3, p0, Lcom/kannova/app/MainActivity;->tab:I

    invoke-virtual {v1, v3, p1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 210
    :cond_30
    :goto_30
    iput-boolean v2, p0, Lcom/kannova/app/MainActivity;->loadingTab:Z

    .line 211
    iget-boolean v1, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v1, :cond_4e

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->rememberable(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4e

    const-string v1, "last"

    invoke-virtual {p0, v1, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "historyEnabled"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->recordHistory(Ljava/lang/String;)V

    .line 212
    :cond_4e
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyWebsiteFeatures()V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applySiteTextZoom()V

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->maybeSponsors(Ljava/lang/String;)V

    .line 213
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->restoreScrollUrl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    iget v0, p0, Lcom/kannova/app/MainActivity;->restoreScroll:I

    const-string v1, ""

    iput-object v1, p0, Lcom/kannova/app/MainActivity;->restoreScrollUrl:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0, p1, v0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda16;-><init>(Lcom/kannova/app/MainActivity;Ljava/lang/String;I)V

    const-wide/16 v3, 0x320

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_71
    :goto_71
    return-void
.end method

.method pageScale()I
    .registers 2

    .line 44
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->zoomFor(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method pageStarted(Ljava/lang/String;)V
    .registers 3

    .line 205
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->endAirInput()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->smartCenter:Z

    iput v0, p0, Lcom/kannova/app/MainActivity;->smartDirection:I

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->pageReady:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->appliedThemeSignature:Ljava/lang/String;

    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1e

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->topUrl:Ljava/lang/String;

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->applyDesktopFor(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyCookies()V

    :cond_1e
    return-void
.end method

.method pageTheme()I
    .registers 2

    .line 292
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->localTheme()I

    move-result v0

    if-ltz v0, :cond_b

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->localTheme()I

    move-result v0

    goto :goto_d

    :cond_b
    iget v0, p0, Lcom/kannova/app/MainActivity;->theme:I

    :goto_d
    invoke-static {v0}, Lcom/kannova/app/Palettes;->valid(I)I

    move-result v0

    return v0
.end method

.method pairIntent(Landroid/content/Intent;)Z
    .registers 5

    .line 55
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    const/4 v1, 0x0

    if-nez v0, :cond_2f

    if-eqz p1, :cond_2f

    const-string v0, "android.intent.action.VIEW"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    goto :goto_2f

    .line 56
    :cond_14
    invoke-virtual {p1}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v0

    .line 57
    invoke-static {v0}, Lcom/kannova/app/AirLink;->valid(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1f

    return v1

    :cond_1f
    const/4 v1, 0x0

    .line 58
    invoke-virtual {p1, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 59
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda72;

    invoke-direct {v1, p0, v0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda72;-><init>(Lcom/kannova/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x1

    return p1

    :cond_2f
    :goto_2f
    return v1
.end method

.method palette(I)Lorg/json/JSONArray;
    .registers 12

    .line 305
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_7
    const/4 v3, 0x4

    if-ge v2, v3, :cond_b0

    .line 306
    sget-object v3, Lcom/kannova/app/Palettes;->COLORS:[[Ljava/lang/String;

    aget-object v3, v3, p1

    aget-object v3, v3, v2

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    iget v4, p0, Lcom/kannova/app/MainActivity;->themeBrightness:I

    int-to-float v4, v4

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v4, v5

    invoke-static {v3}, Landroid/graphics/Color;->red(I)I

    move-result v6

    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v7

    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    const/4 v8, 0x2

    if-lt v2, v8, :cond_50

    add-int/lit8 v6, v6, -0x80

    .line 307
    iget v8, p0, Lcom/kannova/app/MainActivity;->themeContrast:I

    mul-int/2addr v6, v8

    int-to-float v6, v6

    div-float/2addr v6, v5

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    add-int/lit16 v6, v6, 0x80

    add-int/lit8 v7, v7, -0x80

    iget v8, p0, Lcom/kannova/app/MainActivity;->themeContrast:I

    mul-int/2addr v7, v8

    int-to-float v7, v7

    div-float/2addr v7, v5

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    add-int/lit16 v7, v7, 0x80

    add-int/lit8 v3, v3, -0x80

    iget v8, p0, Lcom/kannova/app/MainActivity;->themeContrast:I

    mul-int/2addr v3, v8

    int-to-float v3, v3

    div-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/lit16 v3, v3, 0x80

    :cond_50
    int-to-float v5, v6

    mul-float/2addr v5, v4

    .line 308
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/16 v6, 0xff

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    int-to-float v7, v7

    mul-float/2addr v7, v4

    iget v8, p0, Lcom/kannova/app/MainActivity;->themeWarmth:I

    int-to-float v8, v8

    const v9, 0x3a83126f    # 0.001f

    mul-float/2addr v8, v9

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v8, v9, v8

    mul-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    int-to-float v3, v3

    mul-float/2addr v3, v4

    iget v4, p0, Lcom/kannova/app/MainActivity;->themeWarmth:I

    int-to-float v4, v4

    const v8, 0x3b23d70a    # 0.0025f

    mul-float/2addr v4, v8

    sub-float/2addr v9, v4

    mul-float/2addr v3, v9

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 309
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v5, v6, v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "#%02x%02x%02x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_7

    :cond_b0
    return-object v0
.end method

.method pinShortcut()V
    .registers 9

    .line 675
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 676
    :cond_9
    const-class v0, Landroid/content/pm/ShortcutManager;

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ShortcutManager;

    if-eqz v0, :cond_3f

    .line 677
    invoke-virtual {v0}, Landroid/content/pm/ShortcutManager;->isRequestPinShortcutSupported()Z

    move-result v1

    if-nez v1, :cond_1a

    goto :goto_3f

    .line 678
    :cond_1a
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v1}, Lcom/kannova/app/GeckoBrowser;->getTitle()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_29

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v1}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2f

    :cond_29
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v1}, Lcom/kannova/app/GeckoBrowser;->getTitle()Ljava/lang/String;

    move-result-object v1

    :goto_2f
    move-object v4, v1

    new-instance v7, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda26;

    invoke-direct {v7, p0, v0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda26;-><init>(Lcom/kannova/app/MainActivity;Landroid/content/pm/ShortcutManager;)V

    const-string v3, "Shortcut name"

    const-string v5, "Name"

    const/4 v6, 0x0

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/kannova/app/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/kannova/app/MainActivity$TextAction;)V

    return-void

    :cond_3f
    :goto_3f
    move-object v2, p0

    .line 677
    const-string v0, "This device\'s launcher does not support pinned shortcuts."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method pip()V
    .registers 1
    invoke-static {p0}, Lcom/kannova/app/MediaUi399;->pip(Lcom/kannova/app/MainActivity;)V
    return-void
.end method

.method playbackIsolation()V
    .registers 8

    .line 335
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    return-void

    .line 336
    :cond_d
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Kannova-only playback isolation \u00b7 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Kannova content filters and themes off (temporary)"

    const-string v3, "Kannova sponsor fallback off only"

    const-string v4, "Normal Kannova protection"

    const-string v5, "Original theme only"

    const-string v6, "Kannova cosmetic filtering off"

    filled-new-array {v4, v5, v6, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda36;

    invoke-direct {v3, p0, v0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda36;-><init>(Lcom/kannova/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v1, v2, v3}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method privacyAdvanced()V
    .registers 14

    .line 585
    const-string v0, "Strict"

    const-string v1, "Maximum"

    const-string v2, "Off"

    const-string v3, "Balanced"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 586
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Protection: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/kannova/app/MainActivity;->level:I

    const/4 v4, 0x3

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    aget-object v0, v0, v3

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->isException(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "On"

    if-eqz v0, :cond_34

    move-object v0, v1

    goto :goto_35

    :cond_34
    move-object v0, v2

    :goto_35
    const-string v4, "Website compatibility: "

    invoke-virtual {v4, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->thirdCookies:Z

    if-eqz v0, :cond_42

    const-string v0, "Allowed"

    goto :goto_44

    :cond_42
    const-string v0, "Blocked"

    :goto_44
    const-string v5, "Third-party cookies: "

    invoke-virtual {v5, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->stripTracking:Z

    if-eqz v0, :cond_50

    move-object v0, v1

    goto :goto_51

    :cond_50
    move-object v0, v2

    :goto_51
    const-string v6, "Strip known tracking links: "

    invoke-virtual {v6, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "Refresh filter lists ("

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lcom/kannova/app/MainActivity;->rules:Lcom/kannova/app/FilterRules;

    iget v7, v7, Lcom/kannova/app/FilterRules;->count:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " rules)"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "autoFilterUpdate"

    const/4 v9, 0x1

    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_7b

    move-object v0, v1

    goto :goto_7c

    :cond_7b
    move-object v0, v2

    :goto_7c
    const-string v8, "Automatic filter updates: "

    invoke-virtual {v8, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->stats:Z

    if-eqz v0, :cond_87

    move-object v2, v1

    :cond_87
    const-string v0, "Privacy counter: "

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v11, "Privacy information"

    const-string v12, "SponsorBlock creator segments (optional)"

    const-string v10, "Clear cookies / site data"

    filled-new-array/range {v3 .. v12}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda73;

    invoke-direct {v1, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda73;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v2, "Privacy & ad blocking"

    invoke-virtual {p0, v2, v0, v1}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method privacyMenu()V
    .registers 2

    .line 583
    new-instance v0, Lcom/kannova/app/ControlCenter;

    invoke-direct {v0, p0}, Lcom/kannova/app/ControlCenter;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->privacy()V

    return-void
.end method

.method privateMode()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method put(Ljava/lang/String;I)V
    .registers 4

    .line 129
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_11
    return-void
.end method

.method put(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 131
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_11
    return-void
.end method

.method put(Ljava/lang/String;Z)V
    .registers 4

    .line 130
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_11
    return-void
.end method

.method qr()V
    .registers 13

    .line 706
    :try_start_0
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    new-instance v0, Lcom/google/zxing/MultiFormatWriter;

    invoke-direct {v0}, Lcom/google/zxing/MultiFormatWriter;-><init>()V

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    sget-object v2, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;

    const/16 v3, 0x168

    invoke-virtual {v0, v1, v2, v3, v3}, Lcom/google/zxing/MultiFormatWriter;->encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;II)Lcom/google/zxing/common/BitMatrix;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v3, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    const v1, 0x1fa40

    new-array v5, v1, [I

    const/4 v1, 0x0

    move v2, v1

    :goto_25
    if-ge v2, v3, :cond_3f

    move v6, v1

    :goto_28
    if-ge v6, v3, :cond_3c

    mul-int/lit16 v7, v2, 0x168

    add-int/2addr v7, v6

    invoke-virtual {v0, v6, v2}, Lcom/google/zxing/common/BitMatrix;->get(II)Z

    move-result v8

    if-eqz v8, :cond_36

    const/high16 v8, -0x1000000

    goto :goto_37

    :cond_36
    const/4 v8, -0x1

    :goto_37
    aput v8, v5, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_28

    :cond_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    :cond_3f
    const/16 v10, 0x168

    const/16 v11, 0x168

    const/4 v6, 0x0

    const/16 v7, 0x168

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p0, v3}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v4

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v1

    invoke-virtual {p0, v3}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/ImageView;->setPadding(IIII)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Scan to open website"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Close"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    :try_end_87
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_87} :catch_88

    return-void

    :catch_88
    const-string v0, "Unable to create QR code."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method readNetwork(Ljava/io/File;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 383
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const v1, 0xb71b00

    invoke-static {v0, v1}, Lcom/kannova/app/MainActivity;->readText(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->updatedNetworkRules:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/kannova/app/MainActivity;->updatedNetworkVersion:Ljava/lang/String;

    return-void
.end method

.method readSettings()V
    .registers 7

    .line 176
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "home"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;

    .line 177
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "screenBrightness"

    const/16 v2, 0x64

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lcom/kannova/app/UiPolicy;->brightnessPercent(I)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/MainActivity;->screenBrightness:I

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "screenBrightnessAuto"

    invoke-static {v0}, Lcom/kannova/app/UiPolicy;->legacyBrightnessAuto(I)Z

    move-result v0

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->screenBrightnessAuto:Z

    .line 178
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "desktop"

    const/4 v3, 0x1

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->desktop:Z

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "cursorMode"

    const/4 v4, 0x0

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/MainActivity;->mode:I

    .line 179
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "cursorSize"

    const/16 v5, 0xa

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/MainActivity;->cursorSize:I

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "cursorSpeed"

    const/16 v5, 0xe

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/MainActivity;->cursorSpeed:I

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "cursorColor"

    const v5, -0x4d5f01

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/MainActivity;->cursorColor:I

    .line 180
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "uiTheme"

    const/4 v5, 0x5

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lcom/kannova/app/Palettes;->valid(I)I

    move-result v0

    invoke-static {v0}, Lcom/kannova/app/MainActivity;->resolvePalette(I)I
    move-result v0
    iput v0, p0, Lcom/kannova/app/MainActivity;->uiTheme:I

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "edgeFraction"

    const/16 v5, 0x1f4

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/kannova/app/MainActivity;->edgeFraction:F

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "orientation"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/MainActivity;->orientation:I

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "theme"

    const/4 v5, 0x4

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lcom/kannova/app/Palettes;->valid(I)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/MainActivity;->theme:I

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "themeEngine"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/MainActivity;->themeEngine:I

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "brightness"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/MainActivity;->themeBrightness:I

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "contrast"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/MainActivity;->themeContrast:I

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "sepia"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/MainActivity;->themeWarmth:I

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "performance"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :invalid_perf_399

    const/4 v1, 0x3

    if-le v0, v1, :valid_perf_399

    :invalid_perf_399
    const/4 v0, 0x0

    :valid_perf_399
    iput v0, p0, Lcom/kannova/app/MainActivity;->performance:I

    .line 181
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "edgePosition"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/MainActivity;->edgePosition:I

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "edgeOpacity"

    const/16 v2, 0x3a

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/MainActivity;->edgeOpacity:I

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "quality"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/MainActivity;->quality:I

    .line 182
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "level"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/kannova/app/MainActivity;->level:I

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_112

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "stats"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_112

    move v0, v3

    goto :goto_113

    :cond_112
    move v0, v4

    :goto_113
    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->stats:Z

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "thirdCookies"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->thirdCookies:Z

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "strip"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->stripTracking:Z

    .line 183
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "exceptions"

    sget-object v3, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->exceptions:Ljava/util/Set;

    return-void
.end method

.method reader()V
    .registers 3

    .line 709
    new-instance v0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda82;

    invoke-direct {v0, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda82;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v1, "(function(){var old=document.getElementById(\'kannova-reader\');if(old){old.remove();return \'off\';}var src=document.querySelector(\'article,main,[role=main]\');if(!src)return \'unavailable\';var wrap=document.createElement(\'section\');wrap.id=\'kannova-reader\';wrap.style=\'position:fixed;inset:0;overflow:auto;background:#17171f;color:#eee;z-index:2147483647;padding:5%;font:20px/1.7 sans-serif\';var t=document.createElement(\'h1\');t.textContent=document.title;wrap.appendChild(t);var text=document.createElement(\'div\');text.textContent=src.innerText;text.style=\'white-space:pre-wrap;max-width:800px;margin:auto\';wrap.appendChild(text);document.body.appendChild(wrap);return \'on\'})()"

    invoke-virtual {p0, v1, v0}, Lcom/kannova/app/MainActivity;->js(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method recordHistory(Ljava/lang/String;)V
    .registers 7

    .line 622
    const-string v0, "history"

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->list(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_18

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    return-void

    .line 623
    :cond_18
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v2, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :goto_20
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_3e

    const/16 v4, 0x4f

    if-ge v3, v4, :cond_3e

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3b

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_3b
    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    :cond_3e
    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method recoverEngine()V
    .registers 9

    .line 216
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_a8

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-nez v0, :cond_c

    goto/16 :goto_a8

    .line 217
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/kannova/app/MainActivity;->lastRecovery:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7530

    cmp-long v2, v2, v4

    const/4 v3, 0x0

    if-lez v2, :cond_1d

    iput v3, p0, Lcom/kannova/app/MainActivity;->recoveryAttempts:I

    :cond_1d
    iput-wide v0, p0, Lcom/kannova/app/MainActivity;->lastRecovery:J

    .line 218
    iget v0, p0, Lcom/kannova/app/MainActivity;->recoveryAttempts:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/kannova/app/MainActivity;->recoveryAttempts:I

    const/4 v2, 0x2

    if-le v0, v2, :cond_29

    goto :goto_2a

    :cond_29
    move v1, v3

    .line 219
    :goto_2a
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->endAirInput()V

    .line 220
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, ""

    if-nez v0, :cond_39

    move-object v4, v2

    goto :goto_3a

    :cond_39
    move-object v4, v0

    :goto_3a
    iput-object v4, p0, Lcom/kannova/app/MainActivity;->restoreScrollUrl:Ljava/lang/String;

    iget-object v4, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v4}, Lcom/kannova/app/GeckoBrowser;->pageScrollY()I

    move-result v4

    iput v4, p0, Lcom/kannova/app/MainActivity;->restoreScroll:I

    .line 221
    iput-boolean v3,p0,Lcom/kannova/app/MainActivity;->mediaPlaying:Z
    iput-boolean v3,p0,Lcom/kannova/app/MainActivity;->pageReady:Z
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->closeVideo()V

    iget-object v4, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v5, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    iget-object v4, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v4}, Lcom/kannova/app/GeckoBrowser;->destroy()V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->createWeb()V

    iget-object v4, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v4}, Lcom/kannova/app/GeckoBrowser;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    if-nez v4, :cond_6b

    iget-object v4, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v5, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v3, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    :cond_6b
    iget-object v4, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v4}, Lcom/kannova/app/GeckoBrowser;->requestFocus()Z
    invoke-static {p0, v0}, Lcom/kannova/app/Startup418;->stopRecovery(Lcom/kannova/app/MainActivity;Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :retry_418
    iput-object v2, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;
    iput-object v2, p0, Lcom/kannova/app/MainActivity;->topUrl:Ljava/lang/String;
    iput-object v2, p0, Lcom/kannova/app/MainActivity;->restoreScrollUrl:Ljava/lang/String;
    invoke-static {p0}, Lcom/kannova/app/Startup418;->launch(Lcom/kannova/app/MainActivity;)V
    return-void
    :retry_418

    if-eqz v1, :cond_9c

    .line 223
    iput-object v2, p0, Lcom/kannova/app/MainActivity;->restoreScrollUrl:Ljava/lang/String;

    iput-object v2, p0, Lcom/kannova/app/MainActivity;->topUrl:Ljava/lang/String;

    iput-object v2, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    iput-boolean v3, p0, Lcom/kannova/app/MainActivity;->pageReady:Z

    .line 224
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_93

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "scrollUrl"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 225
    :cond_93
    const-string v0, "Page stopped repeatedly. Choose another site or retry manually."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->master()V

    return-void

    :cond_9c
    if-nez v0, :cond_a0

    .line 226
    const-string v0, "https://www.amazon.ca/"

    :cond_a0
    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    const-string v0, "Restarting the page renderer\u2026"

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    :cond_a8
    :goto_a8
    return-void
.end method

.method reloadAppearance()V
    .registers 3

    .line 298
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_d

    goto :goto_33

    .line 299
    :cond_d
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->restoreScrollUrl:Ljava/lang/String;

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->pageScrollY()I

    move-result v0

    iput v0, p0, Lcom/kannova/app/MainActivity;->restoreScroll:I

    .line 300
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->filtersReady:Z

    const/4 v1, 0x0

    if-nez v0, :cond_25

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->filtersBusy:Z

    if-nez v0, :cond_25

    invoke-virtual {p0, v1}, Lcom/kannova/app/MainActivity;->loadFilters(Z)V

    .line 301
    :cond_25
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->closeVideo()V

    iput-boolean v1, p0, Lcom/kannova/app/MainActivity;->pageReady:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/kannova/app/MainActivity;->appliedThemeSignature:Ljava/lang/String;

    .line 302
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->reload()V

    :cond_33
    :goto_33
    return-void
.end method

.method rememberable(Ljava/lang/String;)Z
    .registers 3

    .line 206
    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_22

    invoke-static {p1}, Lcom/kannova/app/MediaPolicy;->googleLogin(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_22

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->challenge(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_22

    :cond_13
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, ".*[?&](code|token|access_token|id_token|state|signature|sig|password)=[^#]*.*"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1

    :cond_22
    :goto_22
    const/4 p1, 0x0

    return p1
.end method

.method resolvedTheme()I
    .registers 3

    .line 294
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->pageTheme()I

    move-result v0

    invoke-static {v0}, Lcom/kannova/app/MainActivity;->resolvePalette(I)I
    move-result v0
    return v0
.end method

.method static resolvePalette(I)I
    .registers 3
    move v0, p0
    if-nez v0, :cond_1b

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const/16 v1, 0x13

    if-ge v0, v1, :cond_1a

    const/4 v1, 0x7

    if-ge v0, v1, :cond_18

    goto :goto_1a

    :cond_18
    const/4 v0, 0x1

    return v0

    :cond_1a
    :goto_1a
    const/4 v0, 0x5

    :cond_1b
    return v0
.end method

.method restoreBookmark()V
    .registers 8

    .line 657
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_69

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->undoBookmark:Lorg/json/JSONObject;

    if-nez v0, :cond_9

    goto :goto_69

    .line 658
    :cond_9
    const-string v0, "favorites"

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->list(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/16 v3, 0x32

    const/4 v4, 0x0

    if-ge v2, v3, :cond_67

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->undoBookmark:Lorg/json/JSONObject;

    const-string v3, "url"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/kannova/app/MainActivity;->bookmarkIndex(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_27

    goto :goto_67

    .line 659
    :cond_27
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    iget v5, p0, Lcom/kannova/app/MainActivity;->undoBookmarkIndex:I

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v5, 0x0

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 660
    :goto_3b
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-gt v5, v6, :cond_58

    if-ne v5, v3, :cond_48

    iget-object v6, p0, Lcom/kannova/app/MainActivity;->undoBookmark:Lorg/json/JSONObject;

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_48
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_55

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_55
    add-int/lit8 v5, v5, 0x1

    goto :goto_3b

    .line 661
    :cond_58
    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v4, p0, Lcom/kannova/app/MainActivity;->undoBookmark:Lorg/json/JSONObject;

    const-string v0, "Bookmark restored."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 658
    :cond_67
    :goto_67
    iput-object v4, p0, Lcom/kannova/app/MainActivity;->undoBookmark:Lorg/json/JSONObject;

    :cond_69
    :goto_69
    return-void
.end method

.method revealEdge()V
    .registers 5

    .line 200
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    if-eqz v0, :cond_24

    iget-boolean v1, p0, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    if-eqz v1, :cond_9

    goto :goto_24

    :cond_9
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->edge:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->fadeEdge:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->fadeEdge:Ljava/lang/Runnable;

    const-wide/16 v2, 0x708

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_24
    :goto_24
    return-void
.end method

.method sameOrigin(Landroid/net/Uri;)Z
    .registers 6

    const/4 v0, 0x0

    .line 822
    :try_start_1
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "https"

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d

    invoke-virtual {p1}, Landroid/net/Uri;->getPort()I

    move-result p1

    invoke-virtual {v1}, Landroid/net/Uri;->getPort()I

    move-result v1
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_29} :catch_2d

    if-ne p1, v1, :cond_2d

    const/4 p1, 0x1

    return p1

    :catch_2d
    :cond_2d
    return v0
.end method

.method saveFavorite(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 640
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_54

    invoke-virtual {p0, p2}, Lcom/kannova/app/MainActivity;->rememberable(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_54

    .line 641
    :cond_b
    invoke-virtual {p0, p2}, Lcom/kannova/app/MainActivity;->bookmarkIndex(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_17

    const-string p1, "Already bookmarked."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 642
    :cond_17
    const-string v0, "favorites"

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->list(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/16 v3, 0x32

    if-lt v2, v3, :cond_2b

    const-string p1, "Bookmark limit reached. Remove one first."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 643
    :cond_2b
    :try_start_2b
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "name"

    invoke-virtual {p0, p1, p2}, Lcom/kannova/app/MainActivity;->bookmarkName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "url"

    invoke-virtual {v2, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "Bookmark saved."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_4d} :catch_4e

    return-void

    :catch_4e
    const-string p1, "Bookmark could not be saved."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 640
    :cond_54
    :goto_54
    const-string p1, "This page cannot be saved."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method savePageZoom(I)V
    .registers 5

    .line 264
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v1, :cond_14

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->privateZooms:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_14
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pageZoom:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    return-void
.end method

.method screenBrightnessMenu()V
    .registers 2

    .line 240
    new-instance v0, Lcom/kannova/app/ControlCenter;

    invoke-direct {v0, p0}, Lcom/kannova/app/ControlCenter;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->brightness()V

    return-void
.end method

.method scrollPanel(F)V
    .registers 6

    .line 77
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v0, :cond_42

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-eqz v0, :cond_d

    goto :goto_42

    .line 78
    :cond_d
    iget v0, p0, Lcom/kannova/app/MainActivity;->x:F

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget v1, p0, Lcom/kannova/app/MainActivity;->y:F

    iget-object v3, p0, Lcom/kannova/app/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 79
    iget-object v2, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v2, p1, v0, v1}, Lcom/kannova/app/GeckoBrowser;->panelScroll(FFF)Z

    move-result v0

    if-nez v0, :cond_42

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/GeckoBrowser;->scrollByPage(II)V

    :cond_42
    :goto_42
    return-void
.end method

.method setLocalTheme(I)V
    .registers 5

    .line 293
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    return-void

    :cond_d
    iget-boolean v1, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v1, :cond_1b

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->privateThemes:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_1b
    const-string v1, "theme:"

    if-gez p1, :cond_39

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :cond_39
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    return-void
.end method

.method setPageScale(I)V
    .registers 4

    .line 46
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_2e

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/kannova/app/GeckoBrowser;->protectedPage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_15

    goto :goto_2e

    :cond_15
    if-nez p1, :cond_19

    const/4 p1, 0x0

    goto :goto_25

    :cond_19
    const/16 v0, 0xc8

    .line 47
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v0, 0x32

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_25
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->savePageZoom(I)V

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->config()V

    return-void

    .line 46
    :cond_2e
    :goto_2e
    const-string p1, "Page scale unavailable here."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method setScreenBrightness(ZI)V
    .registers 4

    .line 242
    iput-boolean p1, p0, Lcom/kannova/app/MainActivity;->screenBrightnessAuto:Z

    invoke-static {p2}, Lcom/kannova/app/UiPolicy;->brightnessPercent(I)I

    move-result p2

    iput p2, p0, Lcom/kannova/app/MainActivity;->screenBrightness:I

    .line 243
    iget-boolean p2, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez p2, :cond_23

    iget-object p2, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "screenBrightnessAuto"

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "screenBrightness"

    iget v0, p0, Lcom/kannova/app/MainActivity;->screenBrightness:I

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_23
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyScreenBrightness()V

    return-void
.end method

.method setSiteDesktop(Z)V
    .registers 5

    .line 260
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->current:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-boolean p1, p0, Lcom/kannova/app/MainActivity;->desktop:Z

    iget-boolean v1, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v1, :cond_16

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->privateDesktops:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_27

    :cond_16
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "desktop:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    :goto_27
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->applyDesktop()V

    return-void
.end method

.method setSmartFocus(Z)V
    .registers 4

    .line 41
    const-string v0, "smartFocus"

    invoke-virtual {p0, v0, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->hidePointer()V

    .line 42
    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz p1, :cond_12

    const-string v0, "clear"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/kannova/app/GeckoBrowser;->navigate(Ljava/lang/String;I)Z

    :cond_12
    return-void
.end method

.method setStartupPage(Ljava/lang/String;)Z
    .registers 5

    .line 232
    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 233
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    const/4 v1, 0x0

    if-nez v0, :cond_34

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->rememberable(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_34

    .line 234
    :cond_10
    iput-object p1, p0, Lcom/kannova/app/MainActivity;->home:Ljava/lang/String;
    const/4 v0, 0x1
    invoke-static {p0, v0}, Lcom/kannova/app/Startup418;->choose(Lcom/kannova/app/MainActivity;I)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "home"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "restore"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "onboarded"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 235
    const-string p1, "Start page saved. Restore last page is off."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return v1

    .line 233
    :cond_34
    :goto_34
    const-string p1, "Enter a normal HTTPS website."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return v1
.end method

.method settingsAdvanced()V
    .registers 14

    .line 714
    const-string v0, "Cinema"

    const-string v1, "Battery saver"

    const-string v2, "Balanced"

    const-string v3, "Performance"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 715
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Performance profile: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/kannova/app/MainActivity;->performance:I

    const/4 v3, 0x3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    aget-object v2, v0, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "awake"

    const/4 v4, 0x1

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v2, "On"

    const-string v5, "Off"

    if-eqz v1, :cond_34

    move-object v1, v2

    goto :goto_35

    :cond_34
    move-object v1, v5

    :goto_35
    const-string v6, "Keep screen awake: "

    invoke-virtual {v6, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v6, "Startup settings"

    iget-object v7, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "historyEnabled"

    invoke-interface {v7, v8, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_59

    goto :goto_5a

    :cond_59
    move-object v2, v5

    :goto_5a
    const-string v4, "Save history: "

    invoke-virtual {v4, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v11, "What\'s new / licenses"

    const-string v12, "Clear / reset"

    const-string v7, "Screen brightness"

    const-string v8, "Export settings"

    const-string v9, "Import settings"

    const-string v10, "Troubleshooting"

    move-object v4, v1

    move-object v5, v6

    move-object v6, v2

    filled-new-array/range {v3 .. v12}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda70;

    invoke-direct {v2, p0, v0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda70;-><init>(Lcom/kannova/app/MainActivity;[Ljava/lang/String;)V

    const-string v0, "Performance & settings"

    invoke-virtual {p0, v0, v1, v2}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method settingsMenu()V
    .registers 2

    .line 712
    new-instance v0, Lcom/kannova/app/ControlCenter;

    invoke-direct {v0, p0}, Lcom/kannova/app/ControlCenter;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->settings()V

    return-void
.end method

.method shortcutUrl(Landroid/content/Intent;)Ljava/lang/String;
    .registers 4

    .line 186
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_29

    const-string v0, "kannova-edition"

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    const-string v0, "open"

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    const-string v0, "url"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_29
    const/4 p1, 0x0

    return-object p1
.end method

.method showPointer()V
    .registers 5

    .line 425
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->usePointer()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/MainActivity;->visiblePointer:Z

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->pointer:Lcom/kannova/app/MainActivity$Pointer;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity$Pointer;->invalidate()V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->hidePointer:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->hidePointer:Ljava/lang/Runnable;

    const-wide/16 v2, 0x9c4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method smartAvailable()Z
    .registers 3

    .line 401
    iget v0, p0, Lcom/kannova/app/MainActivity;->mode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_d

    if-nez v0, :cond_2b

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->smartFocus()Z

    move-result v0

    if-eqz v0, :cond_2b

    :cond_d
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_2b

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->navReady()Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-boolean v0, v0, Lcom/kannova/app/GeckoBrowser;->editing:Z

    if-nez v0, :cond_2b

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-nez v0, :cond_2b

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->fullscreen:Landroid/view/View;

    if-nez v0, :cond_2b

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->inMenu:Z

    if-nez v0, :cond_2b

    const/4 v0, 0x1

    return v0

    :cond_2b
    const/4 v0, 0x0

    return v0
.end method

.method smartFocus()Z
    .registers 4

    .line 39
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "smartFocus"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method smartKey(IZIJ)Z
    .registers 10

    const/16 v0, 0x17

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq p1, v0, :cond_11

    const/16 v0, 0x42

    if-eq p1, v0, :cond_11

    const/16 v0, 0x60

    if-ne p1, v0, :cond_f

    goto :goto_11

    :cond_f
    move v0, v2

    goto :goto_12

    :cond_11
    :goto_11
    move v0, v1

    :goto_12
    if-nez p2, :cond_34

    if-eqz v0, :cond_34

    .line 405
    iget-boolean v3, p0, Lcom/kannova/app/MainActivity;->smartCenter:Z

    if-eqz v3, :cond_34

    .line 406
    iput-boolean v2, p0, Lcom/kannova/app/MainActivity;->smartCenter:Z

    const-wide/16 p1, 0x226

    cmp-long p1, p4, p1

    if-lez p1, :cond_26

    .line 407
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->master()V

    goto :goto_33

    :cond_26
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->smartAvailable()Z

    move-result p1

    if-eqz p1, :cond_33

    iget-object p1, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    const-string p2, "ok"

    invoke-virtual {p1, p2, v2}, Lcom/kannova/app/GeckoBrowser;->navigate(Ljava/lang/String;I)Z

    :cond_33
    :goto_33
    return v1

    :cond_34
    if-nez p2, :cond_3d

    .line 410
    iget p4, p0, Lcom/kannova/app/MainActivity;->smartDirection:I

    if-ne p1, p4, :cond_3d

    iput v2, p0, Lcom/kannova/app/MainActivity;->smartDirection:I

    return v1

    :cond_3d
    if-eqz p2, :cond_7c

    .line 411
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->smartAvailable()Z

    move-result p2

    if-nez p2, :cond_46

    goto :goto_7c

    :cond_46
    const/16 p2, 0x14

    if-ne p1, p2, :cond_4d

    .line 412
    const-string p2, "down"

    goto :goto_63

    :cond_4d
    const/16 p2, 0x13

    if-ne p1, p2, :cond_54

    const-string p2, "up"

    goto :goto_63

    :cond_54
    const/16 p2, 0x15

    if-ne p1, p2, :cond_5b

    .line 413
    const-string p2, "left"

    goto :goto_63

    :cond_5b
    const/16 p2, 0x16

    if-ne p1, p2, :cond_62

    const-string p2, "right"

    goto :goto_63

    :cond_62
    const/4 p2, 0x0

    :goto_63
    if-nez v0, :cond_68

    if-nez p2, :cond_68

    return v2

    .line 415
    :cond_68
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->hidePointer()V

    if-eqz v0, :cond_70

    .line 416
    iput-boolean v1, p0, Lcom/kannova/app/MainActivity;->smartCenter:Z

    return v1

    .line 417
    :cond_70
    iget-object p4, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p4, p2, p3}, Lcom/kannova/app/GeckoBrowser;->navigate(Ljava/lang/String;I)Z

    move-result p2

    if-nez p2, :cond_79

    return v2

    .line 418
    :cond_79
    iput p1, p0, Lcom/kannova/app/MainActivity;->smartDirection:I

    return v1

    :cond_7c
    :goto_7c
    return v2
.end method

.method stepper(Ljava/lang/String;IIIILcom/kannova/app/MainActivity$IntAction;)V
    .registers 14

    .line 568
    new-instance v0, Lcom/kannova/app/ControlCenter;

    invoke-direct {v0, p0}, Lcom/kannova/app/ControlCenter;-><init>(Lcom/kannova/app/MainActivity;)V

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/ControlCenter;->slider(Ljava/lang/String;IIIILcom/kannova/app/MainActivity$IntAction;)V

    return-void
.end method

.method tabsMenu()V
    .registers 9

    .line 684
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Switch lightweight tab ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/kannova/app/MainActivity;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v6, "History"

    const-string v7, "Private window"

    const-string v3, "New tab"

    const-string v4, "Close current tab"

    const-string v5, "Restore last closed tab"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda68;

    invoke-direct {v1, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda68;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v2, "Tabs & history"

    invoke-virtual {p0, v2, v0, v1}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method testActive(Ljava/lang/String;I)Z
    .registers 4

    .line 333
    iget v0, p0, Lcom/kannova/app/MainActivity;->playbackTestMode:I

    if-ne v0, p2, :cond_12

    iget-object p2, p0, Lcom/kannova/app/MainActivity;->playbackTestHost:Ljava/lang/String;

    invoke-static {p1}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method themeOptions(Z)[Ljava/lang/String;
    .registers 4

    if-nez p1, :cond_5

    .line 815
    sget-object p1, Lcom/kannova/app/Palettes;->NAMES:[Ljava/lang/String;

    return-object p1

    :cond_5
    sget-object p1, Lcom/kannova/app/Palettes;->NAMES:[Ljava/lang/String;

    sget-object v0, Lcom/kannova/app/Palettes;->NAMES:[Ljava/lang/String;

    array-length v0, v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    const-string v1, "Use global theme"

    aput-object v1, p1, v0

    return-object p1
.end method

.method toast(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 128
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method toolsMenu()V
    .registers 10

    const-string v0, "Find in page"
    const-string v1, "Search the web"
    const-string v2, "Voice input (system app)"
    const-string v3, "Share current URL"
    const-string v4, "Show URL QR code"
    const-string v5, "Download direct media URL"
    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/kannova/app/MainActivity;)V

    const-string v2, "Tools"

    invoke-virtual {p0, v2, v0, v1}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method tracks()V
    .registers 9

    .line 775
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeMedia:Landroid/media/MediaPlayer;

    if-nez v0, :cond_a

    const-string v0, "Use website player for audio tracks and captions."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 776
    :cond_a
    :try_start_a
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getTrackInfo()[Landroid/media/MediaPlayer$TrackInfo;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    :goto_1a
    array-length v5, v0

    if-ge v4, v5, :cond_5a

    aget-object v5, v0, v4

    invoke-virtual {v5}, Landroid/media/MediaPlayer$TrackInfo;->getTrackType()I

    move-result v5

    const/4 v6, 0x2

    if-eq v5, v6, :cond_2c

    const/4 v7, 0x4

    if-eq v5, v7, :cond_2c

    const/4 v7, 0x3

    if-ne v5, v7, :cond_57

    :cond_2c
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    if-ne v5, v6, :cond_36

    const-string v5, "Audio"

    goto :goto_38

    :cond_36
    const-string v5, "Subtitle"

    :goto_38
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u2014 "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v5, v0, v4

    invoke-virtual {v5}, Landroid/media/MediaPlayer$TrackInfo;->getLanguage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_57
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    :cond_5a
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_66

    const-string v0, "No selectable tracks."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_66
    const-string v0, "Available tracks"

    new-array v3, v3, [Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    new-instance v3, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda71;

    invoke-direct {v3, p0, v2}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda71;-><init>(Lcom/kannova/app/MainActivity;Ljava/util/ArrayList;)V

    invoke-virtual {p0, v0, v1, v3}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V
    :try_end_78
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_78} :catch_79

    return-void

    :catch_79
    const-string v0, "Tracks unavailable."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method uiStyle()I
    .registers 3

    .line 814
    iget v0, p0, Lcom/kannova/app/MainActivity;->uiTheme:I

    const/4 v1, 0x1
    if-ne v0, v1, :not_light
    sget v0, Lcom/kannova/app/R$style;->KannovaLight:I
    return v0

    :not_light
    const/4 v1, 0x2

    if-eq v0, v1, :cond_21

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1e

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1b

    const/4 v1, 0x7

    if-eq v0, v1, :cond_18

    const/16 v1, 0x8

    if-eq v0, v1, :cond_15

    sget v0, Lcom/kannova/app/R$style;->KannovaTheme:I

    return v0

    :cond_15
    sget v0, Lcom/kannova/app/R$style;->KannovaGreen:I

    return v0

    :cond_18
    sget v0, Lcom/kannova/app/R$style;->KannovaRed:I

    return v0

    :cond_1b
    sget v0, Lcom/kannova/app/R$style;->KannovaGold:I

    return v0

    :cond_1e
    sget v0, Lcom/kannova/app/R$style;->KannovaBlack:I

    return v0

    :cond_21
    sget v0, Lcom/kannova/app/R$style;->KannovaMidnight:I

    return v0
.end method

.method usePointer()Z
    .registers 3

    .line 399
    iget v0, p0, Lcom/kannova/app/MainActivity;->mode:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_16

    if-nez v0, :cond_14

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->remoteInput:Z

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->airInput:Lcom/kannova/app/AirInput;

    if-eqz v0, :cond_14

    iget-boolean v0, v0, Lcom/kannova/app/AirInput;->visible:Z

    if-eqz v0, :cond_14

    goto :goto_16

    :cond_14
    const/4 v0, 0x0

    return v0

    :cond_16
    :goto_16
    return v1
.end method

.method videoAction(Ljava/lang/String;)V
    .registers 5

    const-string v0, "Resolution: "

    .line 795
    iget-object v1, p0, Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;

    if-eqz v1, :cond_122

    .line 797
    :try_start_6
    const-string v2, "toggle"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-virtual {v1}, Landroid/widget/VideoView;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_18

    :goto_14
    invoke-virtual {v1}, Landroid/widget/VideoView;->pause()V

    return-void

    :cond_18
    :goto_18
    invoke-virtual {v1}, Landroid/widget/VideoView;->start()V

    return-void

    :cond_1c
    const-string v2, "play"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    goto :goto_18

    :cond_25
    const-string v2, "pause"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    goto :goto_14

    .line 798
    :cond_2e
    const-string v2, "rewind"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_45

    invoke-virtual {v1}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result p1

    add-int/lit16 p1, p1, -0x2710

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_41
    invoke-virtual {v1, p1}, Landroid/widget/VideoView;->seekTo(I)V

    return-void

    :cond_45
    const-string v2, "forward"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_69

    invoke-virtual {v1}, Landroid/widget/VideoView;->getDuration()I

    move-result p1

    if-lez p1, :cond_62

    invoke-virtual {v1}, Landroid/widget/VideoView;->getDuration()I

    move-result p1

    invoke-virtual {v1}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v0

    add-int/lit16 v0, v0, 0x2710

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_41

    :cond_62
    invoke-virtual {v1}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result p1

    add-int/lit16 p1, p1, 0x2710

    goto :goto_41

    .line 799
    :cond_69
    const-string v2, "unmute"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7b

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->nativeMedia:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_7b

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {v2, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    return-void

    :cond_7b
    const-string v2, "mute"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8c

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->nativeMedia:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_8c

    const/4 p1, 0x0

    invoke-virtual {v2, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    return-void

    .line 800
    :cond_8c
    const-string v2, "speed:"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_ad

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->nativeMedia:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_ad

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getPlaybackParams()Landroid/media/PlaybackParams;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/media/MediaPlayer;->setPlaybackParams(Landroid/media/PlaybackParams;)V

    return-void

    .line 801
    :cond_ad
    const-string v2, "diagnostic"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_103

    const-string p1, "Native playback"

    iget-object v2, p0, Lcom/kannova/app/MainActivity;->nativeMedia:Landroid/media/MediaPlayer;

    if-nez v2, :cond_be

    const-string v0, "Preparing\u2026"

    goto :goto_ff

    :cond_be
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeMedia:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u00d7 "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->nativeMedia:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "\nPosition: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v0

    div-int/lit16 v0, v0, 0x3e8

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " s\nDuration: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/widget/VideoView;->getDuration()I

    move-result v0

    div-int/lit16 v0, v0, 0x3e8

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " s"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_ff
    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 802
    :cond_103
    const-string v0, "retry"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_116

    invoke-virtual {v1}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/VideoView;->seekTo(I)V

    invoke-virtual {v1}, Landroid/widget/VideoView;->start()V

    return-void

    :cond_116
    const-string p1, "Use the native player\'s aspect ratio."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V
    :try_end_11b
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_11b} :catch_11c

    return-void

    .line 803
    :catch_11c
    const-string p1, "Native control unavailable."

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 805
    :cond_122
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;
    if-eqz v0, :k399_media_no
    new-instance v1, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda77;
    invoke-direct {v1, p0, p1}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda77;-><init>(Lcom/kannova/app/MainActivity;Ljava/lang/String;)V
    invoke-virtual {v0, p1, v1}, Lcom/kannova/app/GeckoBrowser;->mediaCommand(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :k399_media_no
    return-void
.end method

.method videoMenu()V
    .registers 9

    const-string v1, "Playback speed"
    const-string v2, "Video fit / fill"
    const-string v3, "Open direct media in native player"
    const-string v4, "Playback diagnostics"
    const-string v5, "Retry video"
    const-string v6, "Audio / subtitle tracks"
    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;
    move-result-object v1
    new-instance v2, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda46;
    invoke-direct {v2, p0}, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda46;-><init>(Lcom/kannova/app/MainActivity;)V
    const-string v3, "Playback settings"
    invoke-virtual {p0, v3, v1, v2}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V
    return-void
.end method

.method writeNetwork(Ljava/io/File;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 381
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".tmp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    :try_start_1f
    const-string v2, "UTF-8"

    invoke-virtual {p2, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_28
    .catchall {:try_start_1f .. :try_end_28} :catchall_3a

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_32

    return-void

    :cond_32
    new-instance p1, Ljava/io/IOException;

    const-string p2, "network cache replace"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_3a
    move-exception p1

    :try_start_3b
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_3f

    goto :goto_43

    :catchall_3f
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_43
    throw p1
.end method

.method youtubeId(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 847
    const-string v0, ""

    :try_start_2
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_27

    const-string v2, "youtube.com"

    invoke-static {v1, v2}, Lcom/kannova/app/FilterRules;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_15

    goto :goto_27

    :cond_15
    const-string v1, "v"

    invoke-virtual {p1, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_27

    const-string v1, "[A-Za-z0-9_-]{11}"

    invoke-virtual {p1, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_23} :catch_27

    if-nez v1, :cond_26

    goto :goto_27

    :cond_26
    return-object p1

    :catch_27
    :cond_27
    :goto_27
    return-object v0
.end method

.method zoomFor(Ljava/lang/String;)I
    .registers 5

    .line 263
    invoke-static {p1}, Lcom/kannova/app/FilterRules;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->privateZooms:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->privateZooms:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_1d
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pageZoom:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V
    .registers 3
    invoke-super {p0,p1,p2}, Landroid/app/Activity;->onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V
    invoke-static {p0,p1}, Lcom/kannova/app/MediaUi399;->mode(Lcom/kannova/app/MainActivity;Z)V
    return-void
.end method

.method protected onStop()V
    .registers 3
    # A PiP Activity is paused while visible but when it stops it is no longer visible.
    const/4 v0,0x0
    iput-boolean v0,p0,Lcom/kannova/app/MainActivity;->activityResumed399:Z
    iget-object v0,p0,Lcom/kannova/app/MainActivity;->nativeVideo:Landroid/widget/VideoView;
    if-eqz v0,:k399_web
    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z
    move-result v1
    if-eqz v1,:k399_web
    iput-boolean v1,p0,Lcom/kannova/app/MainActivity;->resumingNative:Z
    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V
    :k399_web
    iget-object v0,p0,Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;
    if-eqz v0,:k399_done
    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->onPause()V
    :k399_done
    invoke-super {p0}, Landroid/app/Activity;->onStop()V
    invoke-static {p0}, Lcom/kannova/app/updates/Updates;->onStop(Landroid/app/Activity;)V
    return-void
.end method


.method routeDisplay415(I)V
    .registers 2
    invoke-virtual {p0,p1}, Lcom/kannova/app/MainActivity;->lambda$displayAdvanced$28$com-kannova-app-MainActivity(I)V
    return-void
.end method

.method home418()V
    .locals 0
    invoke-static {p0}, Lcom/kannova/app/Startup418;->home(Lcom/kannova/app/MainActivity;)V
    return-void
.end method
