.class final Lcom/kannova/app/NavGuard39a;
.super Ljava/lang/Object;
.source "NavGuard39a.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/NavGuard39a$ContextLoader;
    }
.end annotation


# static fields
.field private static final POPUP_EXCEPTION_SOURCES:[Ljava/lang/String;

.field private static final hostsLoading:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static volatile popupHosts:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final secureRetryActive:Ljava/util/concurrent/atomic/AtomicBoolean;


# instance fields
.field private final b:Lcom/kannova/app/GeckoBrowser;

.field private blockedLoop:I

.field private blockedPopup:I

.field private certificateDetail:Ljava/lang/String;

.field private documentGeneration:I

.field private errorCategory:I

.field private errorCode:I

.field private failedSecureUrl:Ljava/lang/String;

.field private generation:I

.field private lastNotice:J

.field private mediaCode:I

.field private mediaStatus:Ljava/lang/String;

.field private pageState:Ljava/lang/String;

.field private pendingDest:Ljava/lang/String;

.field private pendingSource:Ljava/lang/String;

.field private pendingUrl:Ljava/lang/String;

.field private final policy:Lcom/kannova/app/NavigationPolicy39a;

.field private promptPanel:Lcom/kannova/app/ControlCenter;

.field private promptUntil:J

.field private storage:Lcom/kannova/app/SiteStorage399;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 19
    nop

    .line 20
    nop

    .line 21
    const-string v5, "labcorp.com"

    const-string v6, "top5casinosites.co.uk"

    const-string v0, "adclick.g.doubleclick.net"

    const-string v1, "box.com"

    const-string v2, "clker.com"

    const-string v3, "gamble.co.uk"

    const-string v4, "gokkeninonlinecasino.nl"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    .line 19
    sput-object v0, Lcom/kannova/app/NavGuard39a;->POPUP_EXCEPTION_SOURCES:[Ljava/lang/String;

    .line 24
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/kannova/app/NavGuard39a;->hostsLoading:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 32
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/kannova/app/NavGuard39a;->secureRetryActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private constructor <init>(Lcom/kannova/app/GeckoBrowser;)V
    .registers 4

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Lcom/kannova/app/NavigationPolicy39a;

    invoke-direct {v0}, Lcom/kannova/app/NavigationPolicy39a;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/NavGuard39a;->policy:Lcom/kannova/app/NavigationPolicy39a;

    .line 33
    const/4 v0, -0x1

    iput v0, p0, Lcom/kannova/app/NavGuard39a;->mediaCode:I

    .line 36
    const-string v0, ""

    iput-object v0, p0, Lcom/kannova/app/NavGuard39a;->mediaStatus:Ljava/lang/String;

    const-string v1, "No page result yet"

    iput-object v1, p0, Lcom/kannova/app/NavGuard39a;->pageState:Ljava/lang/String;

    iput-object v0, p0, Lcom/kannova/app/NavGuard39a;->certificateDetail:Ljava/lang/String;

    .line 40
    iput-object p1, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p0, Lcom/kannova/app/NavGuard39a;->policy:Lcom/kannova/app/NavigationPolicy39a;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/kannova/app/NavigationPolicy39a;->reset(J)V

    return-void
.end method

.method static synthetic access$0(Landroid/content/Context;)V
    .registers 1

    .line 55
    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->loadHosts(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1(Lcom/kannova/app/NavGuard39a;)Z
    .registers 1

    .line 85
    invoke-direct {p0}, Lcom/kannova/app/NavGuard39a;->validSession()Z

    move-result p0

    return p0
.end method

.method static synthetic access$10(Lcom/kannova/app/NavGuard39a;Z)V
    .registers 2

    .line 98
    invoke-direct {p0, p1}, Lcom/kannova/app/NavGuard39a;->cancelPrompt(Z)V

    return-void
.end method

.method static synthetic access$11(Lcom/kannova/app/NavGuard39a;)I
    .registers 1

    .line 33
    iget p0, p0, Lcom/kannova/app/NavGuard39a;->documentGeneration:I

    return p0
.end method

.method static synthetic access$12(Lcom/kannova/app/NavGuard39a;)I
    .registers 1

    .line 33
    iget p0, p0, Lcom/kannova/app/NavGuard39a;->errorCode:I

    return p0
.end method

.method static synthetic access$13(Lcom/kannova/app/NavGuard39a;Ljava/lang/String;)V
    .registers 2

    .line 36
    iput-object p1, p0, Lcom/kannova/app/NavGuard39a;->pageState:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$14(Lcom/kannova/app/NavGuard39a;)V
    .registers 1

    .line 219
    invoke-direct {p0}, Lcom/kannova/app/NavGuard39a;->clearFailedPage()V

    return-void
.end method

.method static synthetic access$15(Lcom/kannova/app/NavGuard39a;)I
    .registers 1

    .line 33
    iget p0, p0, Lcom/kannova/app/NavGuard39a;->blockedLoop:I

    return p0
.end method

.method static synthetic access$16(Lcom/kannova/app/NavGuard39a;Ljava/lang/String;)V
    .registers 2

    .line 157
    invoke-direct {p0, p1}, Lcom/kannova/app/NavGuard39a;->notice(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$17()Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    .line 32
    sget-object v0, Lcom/kannova/app/NavGuard39a;->secureRetryActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic access$18(Lcom/kannova/app/NavGuard39a;)Ljava/lang/String;
    .registers 1

    .line 35
    iget-object p0, p0, Lcom/kannova/app/NavGuard39a;->failedSecureUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$19(Lcom/kannova/app/NavGuard39a;Lcom/kannova/app/ControlCenter;Ljava/lang/String;I)V
    .registers 4

    .line 332
    invoke-direct {p0, p1, p2, p3}, Lcom/kannova/app/NavGuard39a;->retrySecure(Lcom/kannova/app/ControlCenter;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$2(Lcom/kannova/app/NavGuard39a;)Lcom/kannova/app/GeckoBrowser;
    .registers 1

    .line 25
    iget-object p0, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    return-object p0
.end method

.method static synthetic access$3(Lcom/kannova/app/NavGuard39a;)I
    .registers 1

    .line 33
    iget p0, p0, Lcom/kannova/app/NavGuard39a;->generation:I

    return p0
.end method

.method static synthetic access$4(Lcom/kannova/app/NavGuard39a;J)Z
    .registers 3

    .line 86
    invoke-direct {p0, p1, p2}, Lcom/kannova/app/NavGuard39a;->pending(J)Z

    move-result p0

    return p0
.end method

.method static synthetic access$5(Lcom/kannova/app/NavGuard39a;Z)V
    .registers 2

    .line 93
    invoke-direct {p0, p1}, Lcom/kannova/app/NavGuard39a;->rejectPrompt(Z)V

    return-void
.end method

.method static synthetic access$6(Lcom/kannova/app/NavGuard39a;Lcom/kannova/app/ControlCenter;)V
    .registers 2

    .line 38
    iput-object p1, p0, Lcom/kannova/app/NavGuard39a;->promptPanel:Lcom/kannova/app/ControlCenter;

    return-void
.end method

.method static synthetic access$7(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V
    .registers 2

    .line 438
    invoke-static {p0, p1}, Lcom/kannova/app/NavGuard39a;->addText(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8(Lcom/kannova/app/NavGuard39a;)Lcom/kannova/app/NavigationPolicy39a;
    .registers 1

    .line 26
    iget-object p0, p0, Lcom/kannova/app/NavGuard39a;->policy:Lcom/kannova/app/NavigationPolicy39a;

    return-object p0
.end method

.method static synthetic access$9(Lcom/kannova/app/NavGuard39a;)Ljava/lang/String;
    .registers 1

    .line 39
    iget-object p0, p0, Lcom/kannova/app/NavGuard39a;->pendingUrl:Ljava/lang/String;

    return-object p0
.end method

.method private static addText(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V
    .registers 5

    .line 439
    iget v0, p0, Lcom/kannova/app/ControlCenter;->fg:I

    const/16 v1, 0xe

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v1, v0, v2}, Lcom/kannova/app/ControlCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 440
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 441
    const/high16 v0, 0x41000000    # 8.0f

    invoke-virtual {p0, v0}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v0

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/kannova/app/ControlCenter;->dp(F)I

    move-result v1

    invoke-virtual {p1, v2, v0, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 442
    iget-object p0, p0, Lcom/kannova/app/ControlCenter;->content:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 443
    return-void
.end method

.method static appendMedia(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 437
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->get(Lcom/kannova/app/GeckoBrowser;)Lcom/kannova/app/NavGuard39a;

    move-result-object p0

    invoke-virtual {p0}, Lcom/kannova/app/NavGuard39a;->mediaText()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    .registers 8

    .line 164
    invoke-direct {p0, p4, p5}, Lcom/kannova/app/NavGuard39a;->pending(J)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 165
    :cond_7
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->inMenu:Z

    if-eqz v0, :cond_15

    iget-object p1, p0, Lcom/kannova/app/NavGuard39a;->policy:Lcom/kannova/app/NavigationPolicy39a;

    invoke-virtual {p1, p2, p3, p4, p5}, Lcom/kannova/app/NavigationPolicy39a;->decline(Ljava/lang/String;Ljava/lang/String;J)V

    return-void

    .line 166
    :cond_15
    iput-object p1, p0, Lcom/kannova/app/NavGuard39a;->pendingUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/kannova/app/NavGuard39a;->pendingSource:Ljava/lang/String;

    iput-object p3, p0, Lcom/kannova/app/NavGuard39a;->pendingDest:Ljava/lang/String;

    const-wide/16 p1, 0x7530

    add-long/2addr p4, p1

    iput-wide p4, p0, Lcom/kannova/app/NavGuard39a;->promptUntil:J

    .line 167
    iget p1, p0, Lcom/kannova/app/NavGuard39a;->generation:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/kannova/app/NavGuard39a;->generation:I

    .line 168
    iget-object p2, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object p2, p2, Lcom/kannova/app/GeckoBrowser;->handler:Landroid/os/Handler;

    new-instance p4, Lcom/kannova/app/NavGuard39a$2;

    invoke-direct {p4, p0, p1, p3, p6}, Lcom/kannova/app/NavGuard39a$2;-><init>(Lcom/kannova/app/NavGuard39a;ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 189
    iget-object p2, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object p2, p2, Lcom/kannova/app/GeckoBrowser;->handler:Landroid/os/Handler;

    new-instance p3, Lcom/kannova/app/NavGuard39a$3;

    invoke-direct {p3, p0, p1}, Lcom/kannova/app/NavGuard39a$3;-><init>(Lcom/kannova/app/NavGuard39a;I)V

    const-wide/16 p4, 0x753a

    invoke-virtual {p2, p3, p4, p5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 190
    return-void
.end method

.method private cancelPrompt(Z)V
    .registers 5

    .line 99
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->promptPanel:Lcom/kannova/app/ControlCenter;

    .line 100
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/kannova/app/NavGuard39a;->pendingUrl:Ljava/lang/String;

    iput-object v1, p0, Lcom/kannova/app/NavGuard39a;->pendingSource:Ljava/lang/String;

    iput-object v1, p0, Lcom/kannova/app/NavGuard39a;->pendingDest:Ljava/lang/String;

    iput-object v1, p0, Lcom/kannova/app/NavGuard39a;->promptPanel:Lcom/kannova/app/ControlCenter;

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/kannova/app/NavGuard39a;->promptUntil:J

    .line 101
    if-eqz p1, :cond_1e

    if-eqz v0, :cond_1e

    iget-object p1, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-ne p1, v0, :cond_1e

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->closeAll()V

    .line 102
    :cond_1e
    return-void
.end method

.method static cancelStorage(Lcom/kannova/app/GeckoBrowser;Z)V
    .registers 3

    .line 31
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->nav39a:Lcom/kannova/app/NavGuard39a;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->nav39a:Lcom/kannova/app/NavGuard39a;

    iget-object v0, v0, Lcom/kannova/app/NavGuard39a;->storage:Lcom/kannova/app/SiteStorage399;

    if-eqz v0, :cond_11

    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->nav39a:Lcom/kannova/app/NavGuard39a;

    iget-object p0, p0, Lcom/kannova/app/NavGuard39a;->storage:Lcom/kannova/app/SiteStorage399;

    invoke-virtual {p0, p1}, Lcom/kannova/app/SiteStorage399;->cancel(Z)V

    :cond_11
    return-void
.end method

.method static certificateInfo(Ljava/security/cert/X509Certificate;J)Ljava/lang/String;
    .registers 9

    .line 249
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Device time: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/kannova/app/NavGuard39a;->utc(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 250
    if-nez p0, :cond_29

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, ". Certificate dates were not supplied by the engine. Check automatic date/time and network."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 252
    :cond_29
    :try_start_29
    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getNotBefore()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getNotAfter()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    .line 253
    cmp-long v5, p1, v1

    if-gez v5, :cond_40

    const-string p1, "Certificate not yet valid"

    goto :goto_49

    :cond_40
    cmp-long p1, p1, v3

    if-lez p1, :cond_47

    const-string p1, "Certificate expired"

    goto :goto_49

    :cond_47
    const-string p1, "Certificate dates include device time; trust or hostname may still be invalid"

    .line 254
    :goto_49
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "\n"

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\nValid from: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v1, v2}, Lcom/kannova/app/NavGuard39a;->utc(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\nValid until: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v3, v4}, Lcom/kannova/app/NavGuard39a;->utc(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 255
    const-string p2, "\nPresented issuer: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Lcom/kannova/app/SecureRetry410;->safeIssuer(Ljava/security/cert/X509Certificate;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 256
    const-string p2, "\nPresented certificate SHA-256: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Lcom/kannova/app/SecureRetry410;->fingerprint(Ljava/security/cert/X509Certificate;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 254
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_98
    .catch Ljava/lang/RuntimeException; {:try_start_29 .. :try_end_98} :catch_99

    return-object p0

    .line 257
    :catch_99
    move-exception p0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, ". Certificate dates unavailable."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private clearFailedPage()V
    .registers 3

    .line 220
    invoke-direct {p0}, Lcom/kannova/app/NavGuard39a;->validSession()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 221
    :cond_7
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/kannova/app/GeckoBrowser;->loading:Z

    .line 222
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iput-boolean v1, v0, Lcom/kannova/app/MainActivity;->loadingTab:Z

    .line 223
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iput-boolean v1, v0, Lcom/kannova/app/MainActivity;->pageReady:Z

    .line 224
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iput-boolean v1, v0, Lcom/kannova/app/MainActivity;->mediaPlaying:Z

    .line 225
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->applyAwake()V

    .line 226
    return-void
.end method

.method static direct(Lcom/kannova/app/GeckoBrowser;)V
    .registers 5

    .line 104
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/kannova/app/NavGuard39a;->cancelStorage(Lcom/kannova/app/GeckoBrowser;Z)V

    .line 105
    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->get(Lcom/kannova/app/GeckoBrowser;)Lcom/kannova/app/NavGuard39a;

    move-result-object v1

    .line 106
    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->warm(Lcom/kannova/app/MainActivity;)V

    .line 107
    invoke-direct {v1, v0}, Lcom/kannova/app/NavGuard39a;->cancelPrompt(Z)V

    .line 108
    iget p0, v1, Lcom/kannova/app/NavGuard39a;->generation:I

    add-int/2addr p0, v0

    iput p0, v1, Lcom/kannova/app/NavGuard39a;->generation:I

    iget p0, v1, Lcom/kannova/app/NavGuard39a;->documentGeneration:I

    add-int/2addr p0, v0

    iput p0, v1, Lcom/kannova/app/NavGuard39a;->documentGeneration:I

    const-string p0, ""

    iput-object p0, v1, Lcom/kannova/app/NavGuard39a;->certificateDetail:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, v1, Lcom/kannova/app/NavGuard39a;->failedSecureUrl:Ljava/lang/String;

    .line 109
    iget-object v0, v1, Lcom/kannova/app/NavGuard39a;->policy:Lcom/kannova/app/NavigationPolicy39a;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/kannova/app/NavigationPolicy39a;->reset(J)V

    .line 110
    const/4 v0, 0x0

    iput v0, v1, Lcom/kannova/app/NavGuard39a;->errorCategory:I

    iput v0, v1, Lcom/kannova/app/NavGuard39a;->errorCode:I

    const/4 v0, -0x1

    iput v0, v1, Lcom/kannova/app/NavGuard39a;->mediaCode:I

    iput-object p0, v1, Lcom/kannova/app/NavGuard39a;->mediaStatus:Ljava/lang/String;

    .line 111
    const-string p0, "Opening page"

    iput-object p0, v1, Lcom/kannova/app/NavGuard39a;->pageState:Ljava/lang/String;

    .line 112
    return-void
.end method

.method static dispose(Lcom/kannova/app/GeckoBrowser;)V
    .registers 4

    .line 113
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/kannova/app/NavGuard39a;->cancelStorage(Lcom/kannova/app/GeckoBrowser;Z)V

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->nav39a:Lcom/kannova/app/NavGuard39a;

    if-eqz v1, :cond_1f

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->nav39a:Lcom/kannova/app/NavGuard39a;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/kannova/app/NavGuard39a;->cancelPrompt(Z)V

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->nav39a:Lcom/kannova/app/NavGuard39a;

    iget v2, v1, Lcom/kannova/app/NavGuard39a;->generation:I

    add-int/2addr v2, v0

    iput v2, v1, Lcom/kannova/app/NavGuard39a;->generation:I

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->nav39a:Lcom/kannova/app/NavGuard39a;

    iget v2, v1, Lcom/kannova/app/NavGuard39a;->documentGeneration:I

    add-int/2addr v2, v0

    iput v2, v1, Lcom/kannova/app/NavGuard39a;->documentGeneration:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/kannova/app/GeckoBrowser;->nav39a:Lcom/kannova/app/NavGuard39a;

    :cond_1f
    return-void
.end method

.method static errorLabel(II)Ljava/lang/String;
    .registers 2

    .line 366
    sparse-switch p0, :sswitch_data_70

    .line 397
    packed-switch p1, :pswitch_data_ea

    .line 404
    const-string p0, "Page load failed (unknown cause)"

    return-object p0

    .line 380
    :sswitch_9
    const-string p0, "Local network access denied"

    return-object p0

    .line 377
    :sswitch_c
    const-string p0, "Certificate validation failed (site forbids security overrides)"

    return-object p0

    .line 379
    :sswitch_f
    const-string p0, "HTTPS-only policy refused navigation"

    return-object p0

    .line 374
    :sswitch_12
    const-string p0, "Network port blocked"

    return-object p0

    .line 389
    :sswitch_15
    const-string p0, "Data URI exceeds supported size"

    return-object p0

    .line 372
    :sswitch_18
    const-string p0, "Device appears offline"

    return-object p0

    .line 394
    :sswitch_1b
    const-string p0, "Gecko Safe Browsing harmful add-on warning"

    return-object p0

    .line 385
    :sswitch_1e
    const-string p0, "Resource access denied"

    return-object p0

    .line 375
    :sswitch_21
    const-string p0, "Server redirect loop"

    return-object p0

    .line 393
    :sswitch_24
    const-string p0, "Gecko Safe Browsing phishing warning"

    return-object p0

    .line 384
    :sswitch_27
    const-string p0, "Resource not found"

    return-object p0

    .line 388
    :sswitch_2a
    const-string p0, "Network socket type unsupported"

    return-object p0

    .line 392
    :sswitch_2d
    const-string p0, "Gecko Safe Browsing harmful URI warning"

    return-object p0

    .line 387
    :sswitch_30
    const-string p0, "Website protocol unsupported"

    return-object p0

    .line 382
    :sswitch_33
    const-string p0, "Page renderer crashed"

    return-object p0

    .line 370
    :sswitch_36
    const-string p0, "Connection refused"

    return-object p0

    .line 391
    :sswitch_39
    const-string p0, "Gecko Safe Browsing unwanted software warning"

    return-object p0

    .line 368
    :sswitch_3c
    const-string p0, "Proxy hostname not resolved"

    return-object p0

    .line 386
    :sswitch_3f
    const-string p0, "Malformed website address"

    return-object p0

    .line 381
    :sswitch_42
    const-string p0, "Server returned corrupted or unsupported encoded content"

    return-object p0

    .line 369
    :sswitch_45
    const-string p0, "Connection timed out"

    return-object p0

    .line 376
    :sswitch_48
    const-string p0, "Certificate validation failed"

    return-object p0

    .line 390
    :sswitch_4b
    const-string p0, "Gecko Safe Browsing malware warning"

    return-object p0

    .line 373
    :sswitch_4e
    const-string p0, "Proxy connection refused"

    return-object p0

    .line 367
    :sswitch_51
    const-string p0, "DNS: hostname not resolved"

    return-object p0

    .line 383
    :sswitch_54
    const-string p0, "Unsafe content type blocked"

    return-object p0

    .line 371
    :sswitch_57
    const-string p0, "Network connection interrupted"

    return-object p0

    .line 378
    :sswitch_5a
    const-string p0, "Secure TLS connection failed"

    return-object p0

    .line 398
    :pswitch_5d
    const-string p0, "Gecko Safe Browsing blocked this page"

    return-object p0

    .line 403
    :pswitch_60
    const-string p0, "Proxy request failed"

    return-object p0

    .line 402
    :pswitch_63
    const-string p0, "Website address or protocol unsupported"

    return-object p0

    .line 401
    :pswitch_66
    const-string p0, "Website content failed"

    return-object p0

    .line 400
    :pswitch_69
    const-string p0, "Network request failed"

    return-object p0

    .line 399
    :pswitch_6c
    const-string p0, "Secure connection rejected"

    return-object p0

    nop

    :sswitch_data_70
    .sparse-switch
        0x22 -> :sswitch_5a
        0x23 -> :sswitch_57
        0x24 -> :sswitch_54
        0x25 -> :sswitch_51
        0x26 -> :sswitch_4e
        0x27 -> :sswitch_4b
        0x32 -> :sswitch_48
        0x33 -> :sswitch_45
        0x34 -> :sswitch_42
        0x35 -> :sswitch_3f
        0x36 -> :sswitch_3c
        0x37 -> :sswitch_39
        0x43 -> :sswitch_36
        0x44 -> :sswitch_33
        0x45 -> :sswitch_30
        0x47 -> :sswitch_2d
        0x53 -> :sswitch_2a
        0x54 -> :sswitch_42
        0x55 -> :sswitch_27
        0x57 -> :sswitch_24
        0x63 -> :sswitch_21
        0x65 -> :sswitch_1e
        0x67 -> :sswitch_1b
        0x73 -> :sswitch_18
        0x75 -> :sswitch_15
        0x83 -> :sswitch_12
        0x93 -> :sswitch_57
        0xa3 -> :sswitch_f
        0xb3 -> :sswitch_c
        0xc3 -> :sswitch_9
    .end sparse-switch

    :pswitch_data_ea
    .packed-switch 0x2
        :pswitch_6c
        :pswitch_69
        :pswitch_66
        :pswitch_63
        :pswitch_60
        :pswitch_5d
    .end packed-switch
.end method

.method static focusedRetryPanel(Lcom/kannova/app/ControlCenter;)Z
    .registers 3

    .line 489
    const/4 v0, 0x0

    if-eqz p0, :cond_2f

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    if-eqz v1, :cond_2f

    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-nez v1, :cond_10

    goto :goto_2f

    .line 490
    :cond_10
    iget-object p0, p0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 491
    if-nez p0, :cond_1a

    const/4 p0, 0x0

    goto :goto_1e

    :cond_1a
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 492
    :goto_1e
    if-eqz p0, :cond_2e

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-virtual {p0}, Landroid/view/View;->hasWindowFocus()Z

    move-result p0

    if-eqz p0, :cond_2e

    const/4 p0, 0x1

    return p0

    :cond_2e
    return v0

    .line 489
    :cond_2f
    :goto_2f
    return v0
.end method

.method private static get(Lcom/kannova/app/GeckoBrowser;)Lcom/kannova/app/NavGuard39a;
    .registers 2

    .line 42
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->nav39a:Lcom/kannova/app/NavGuard39a;

    if-nez v0, :cond_b

    new-instance v0, Lcom/kannova/app/NavGuard39a;

    invoke-direct {v0, p0}, Lcom/kannova/app/NavGuard39a;-><init>(Lcom/kannova/app/GeckoBrowser;)V

    iput-object v0, p0, Lcom/kannova/app/GeckoBrowser;->nav39a:Lcom/kannova/app/NavGuard39a;

    .line 43
    :cond_b
    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->nav39a:Lcom/kannova/app/NavGuard39a;

    return-object p0
.end method

.method private knownPopup(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 9

    .line 69
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    .line 70
    iget v1, v0, Lcom/kannova/app/MainActivity;->level:I

    const/4 v2, 0x0

    if-lez v1, :cond_5a

    invoke-virtual {v0, p3}, Lcom/kannova/app/MainActivity;->isException(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5a

    invoke-virtual {v0, p3}, Lcom/kannova/app/MainActivity;->challenge(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5a

    invoke-static {p3}, Lcom/kannova/app/MediaPolicy;->googleLogin(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_1c

    goto :goto_5a

    .line 71
    :cond_1c
    sget-object p3, Lcom/kannova/app/NavGuard39a;->POPUP_EXCEPTION_SOURCES:[Ljava/lang/String;

    array-length v0, p3

    move v1, v2

    :goto_20
    if-lt v1, v0, :cond_4e

    .line 74
    invoke-static {p2}, Lcom/kannova/app/NavigationPolicy39a;->observedAd(Ljava/lang/String;)Z

    move-result p1

    const/4 v3, 0x1

    if-eqz p1, :cond_2a

    return v3

    .line 75
    :cond_2a
    sget-object v4, Lcom/kannova/app/NavGuard39a;->popupHosts:Ljava/util/Set;

    .line 76
    if-nez v4, :cond_2f

    return v2

    .line 77
    :cond_2f
    nop

    :goto_30
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_37

    goto :goto_46

    .line 78
    :cond_37
    invoke-interface {v4, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3e

    return v3

    .line 79
    :cond_3e
    const/16 p1, 0x2e

    invoke-virtual {p2, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    .line 80
    if-gez p1, :cond_47

    .line 83
    :goto_46
    return v2

    .line 81
    :cond_47
    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p2, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_30

    .line 71
    :cond_4e
    aget-object v3, p3, v1

    invoke-static {p1, v3}, Lcom/kannova/app/NavigationPolicy39a;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_57

    return v2

    :cond_57
    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    .line 70
    :cond_5a
    :goto_5a
    return v2
.end method

.method static load(Lcom/kannova/app/GeckoBrowser;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/kannova/app/GeckoBrowser;",
            "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    .line 115
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {p0 .. p0}, Lcom/kannova/app/NavGuard39a;->get(Lcom/kannova/app/GeckoBrowser;)Lcom/kannova/app/NavGuard39a;

    move-result-object v2

    iget-object v3, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    .line 116
    iget-boolean v4, v0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-eqz v4, :cond_13

    invoke-static {}, Lorg/mozilla/geckoview/GeckoResult;->deny()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    .line 117
    :cond_13
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v14

    .line 118
    iget-object v4, v1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    invoke-static {v4}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 119
    if-eqz v4, :cond_2b

    iget-object v5, v1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2b

    const/4 v4, 0x0

    move-object/from16 v18, v4

    goto :goto_2d

    .line 120
    :cond_2b
    move-object/from16 v18, v4

    :goto_2d
    iget-object v4, v1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->triggerUri:Ljava/lang/String;

    .line 121
    if-eqz v4, :cond_3b

    invoke-static {v4}, Lcom/kannova/app/NavigationPolicy39a;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3d

    :cond_3b
    iget-object v4, v0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    .line 122
    :cond_3d
    const-string v19, ""

    if-nez v4, :cond_43

    move-object/from16 v4, v19

    .line 123
    :cond_43
    invoke-static {v4}, Lcom/kannova/app/NavigationPolicy39a;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static/range {v18 .. v18}, Lcom/kannova/app/NavigationPolicy39a;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 124
    iget v5, v1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->target:I

    const/4 v11, 0x2

    const/4 v6, 0x0

    const/4 v10, 0x1

    if-ne v5, v11, :cond_55

    move/from16 v16, v10

    goto :goto_57

    :cond_55
    move/from16 v16, v6

    .line 125
    :goto_57
    iget-boolean v5, v1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->isDirectNavigation:Z

    if-eqz v5, :cond_64

    if-nez v16, :cond_64

    iget-boolean v5, v1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->isRedirect:Z

    if-nez v5, :cond_64

    invoke-direct {v2, v10}, Lcom/kannova/app/NavGuard39a;->cancelPrompt(Z)V

    .line 126
    :cond_64
    iget v5, v3, Lcom/kannova/app/MainActivity;->level:I

    if-lez v5, :cond_83

    invoke-virtual {v3, v4}, Lcom/kannova/app/MainActivity;->isException(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_83

    .line 127
    invoke-static {v4}, Lcom/kannova/app/NavigationPolicy39a;->protectedVerification(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_83

    .line 128
    invoke-static/range {v18 .. v18}, Lcom/kannova/app/NavigationPolicy39a;->protectedVerification(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_83

    .line 129
    invoke-static {v4}, Lcom/kannova/app/MediaPolicy;->googleLogin(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_83

    .line 126
    move/from16 v17, v10

    goto :goto_85

    :cond_83
    move/from16 v17, v6

    .line 130
    :goto_85
    iget-object v5, v0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v5}, Lcom/kannova/app/NavigationPolicy39a;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 131
    if-eqz v17, :cond_b5

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_b5

    iget-object v5, v0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v3, v5}, Lcom/kannova/app/MainActivity;->isException(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_b5

    .line 132
    iget-object v5, v0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v3, v5}, Lcom/kannova/app/MainActivity;->challenge(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_b5

    iget-object v5, v0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v5}, Lcom/kannova/app/NavigationPolicy39a;->protectedVerification(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_b5

    .line 133
    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v0}, Lcom/kannova/app/MediaPolicy;->googleLogin(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b5

    .line 131
    move v0, v10

    goto :goto_b6

    :cond_b5
    move v0, v6

    .line 134
    :goto_b6
    if-eqz v16, :cond_cf

    if-eqz v17, :cond_cf

    invoke-direct {v2, v13, v12, v4}, Lcom/kannova/app/NavGuard39a;->knownPopup(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_cc

    .line 135
    if-eqz v0, :cond_cf

    iget-object v4, v2, Lcom/kannova/app/NavGuard39a;->policy:Lcom/kannova/app/NavigationPolicy39a;

    iget v5, v3, Lcom/kannova/app/MainActivity;->level:I

    invoke-virtual {v4, v5, v9, v12}, Lcom/kannova/app/NavigationPolicy39a;->silentNewWindow(ILjava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_cf

    .line 134
    :cond_cc
    move/from16 v20, v10

    goto :goto_d1

    :cond_cf
    move/from16 v20, v6

    .line 136
    :goto_d1
    iget-object v4, v2, Lcom/kannova/app/NavGuard39a;->policy:Lcom/kannova/app/NavigationPolicy39a;

    if-eqz v18, :cond_dd

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_dd

    move v7, v10

    goto :goto_de

    :cond_dd
    move v7, v6

    :goto_de
    const-string v5, "about:blank"

    iget-object v6, v1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 137
    iget-boolean v5, v1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->isDirectNavigation:Z

    iget-boolean v6, v1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->hasUserGesture:Z

    move/from16 p0, v0

    iget-boolean v0, v1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->isRedirect:Z

    .line 138
    invoke-direct {v2, v14, v15}, Lcom/kannova/app/NavGuard39a;->pending(J)Z

    move-result v21

    .line 136
    move/from16 v22, v5

    move/from16 v23, v6

    move-wide v5, v14

    move-object/from16 v24, v2

    move-object v2, v9

    move-object v9, v13

    move-object v10, v12

    move-object/from16 v25, v2

    move v2, v11

    move/from16 v11, v16

    move-object/from16 v26, v12

    move/from16 v12, v22

    move-object/from16 v22, v13

    move/from16 v13, v23

    move-wide/from16 v27, v14

    move v14, v0

    move/from16 v15, v20

    move/from16 v16, v21

    invoke-virtual/range {v4 .. v17}, Lcom/kannova/app/NavigationPolicy39a;->decide(JZZLjava/lang/String;Ljava/lang/String;ZZZZZZZ)I

    move-result v0

    .line 139
    if-nez v0, :cond_122

    .line 140
    if-eqz v18, :cond_11d

    iget-object v0, v1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/kannova/app/MainActivity;->applyDesktopFor(Ljava/lang/String;)V

    .line 141
    :cond_11d
    invoke-static {}, Lorg/mozilla/geckoview/GeckoResult;->allow()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    .line 143
    :cond_122
    if-ne v0, v2, :cond_148

    if-eqz v18, :cond_148

    .line 144
    if-eqz p0, :cond_134

    move-object/from16 v0, v25

    move-object/from16 v3, v26

    invoke-static {v0, v3}, Lcom/kannova/app/NavigationPolicy39a;->same(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_136

    move-object v6, v0

    goto :goto_138

    :cond_134
    move-object/from16 v3, v26

    :cond_136
    move-object/from16 v6, v19

    :goto_138
    move-object/from16 v0, v24

    move-object/from16 v1, v18

    move-object/from16 v2, v22

    move-wide/from16 v4, v27

    invoke-direct/range {v0 .. v6}, Lcom/kannova/app/NavGuard39a;->ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    invoke-static {}, Lorg/mozilla/geckoview/GeckoResult;->deny()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    .line 146
    :cond_148
    const/16 v1, 0x270f

    const/4 v2, 0x1

    if-ne v0, v2, :cond_16b

    .line 147
    move-object/from16 v4, v24

    iget v0, v4, Lcom/kannova/app/NavGuard39a;->blockedPopup:I

    add-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, v4, Lcom/kannova/app/NavGuard39a;->blockedPopup:I

    .line 148
    iget-boolean v0, v3, Lcom/kannova/app/MainActivity;->stats:Z

    if-eqz v0, :cond_184

    iget-object v0, v3, Lcom/kannova/app/MainActivity;->popups:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    const v2, 0xf423f

    if-ge v1, v2, :cond_184

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    goto :goto_183

    .line 150
    :cond_16b
    move-object/from16 v4, v24

    const/4 v3, 0x3

    if-ne v0, v3, :cond_183

    .line 151
    iget v0, v4, Lcom/kannova/app/NavGuard39a;->blockedLoop:I

    add-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, v4, Lcom/kannova/app/NavGuard39a;->blockedLoop:I

    .line 152
    const-string v0, "Redirect loop stopped"

    iput-object v0, v4, Lcom/kannova/app/NavGuard39a;->pageState:Ljava/lang/String;

    .line 153
    const-string v0, "Too many rapid redirects. Open the intended website directly."

    invoke-direct {v4, v0}, Lcom/kannova/app/NavGuard39a;->notice(Ljava/lang/String;)V

    goto :goto_184

    .line 150
    :cond_183
    :goto_183
    nop

    .line 155
    :cond_184
    :goto_184
    invoke-static {}, Lorg/mozilla/geckoview/GeckoResult;->deny()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method static loadError(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)V
    .registers 7

    .line 308
    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->get(Lcom/kannova/app/GeckoBrowser;)Lcom/kannova/app/NavGuard39a;

    move-result-object v0

    .line 309
    invoke-direct {v0}, Lcom/kannova/app/NavGuard39a;->validSession()Z

    move-result v1

    if-nez v1, :cond_b

    return-void

    .line 310
    :cond_b
    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/kannova/app/NavGuard39a;->cancelStorage(Lcom/kannova/app/GeckoBrowser;Z)V

    .line 311
    iget p0, v0, Lcom/kannova/app/NavGuard39a;->documentGeneration:I

    add-int/2addr p0, v1

    iput p0, v0, Lcom/kannova/app/NavGuard39a;->documentGeneration:I

    .line 312
    const/4 p0, 0x0

    if-nez p2, :cond_19

    move v1, p0

    goto :goto_1b

    :cond_19
    iget v1, p2, Lorg/mozilla/geckoview/WebRequestError;->category:I

    :goto_1b
    iput v1, v0, Lcom/kannova/app/NavGuard39a;->errorCategory:I

    .line 313
    if-nez p2, :cond_20

    goto :goto_22

    :cond_20
    iget p0, p2, Lorg/mozilla/geckoview/WebRequestError;->code:I

    :goto_22
    iput p0, v0, Lcom/kannova/app/NavGuard39a;->errorCode:I

    .line 314
    iget p0, v0, Lcom/kannova/app/NavGuard39a;->errorCode:I

    iget v1, v0, Lcom/kannova/app/NavGuard39a;->errorCategory:I

    invoke-static {p0, v1}, Lcom/kannova/app/NavGuard39a;->errorLabel(II)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/kannova/app/NavGuard39a;->pageState:Ljava/lang/String;

    .line 315
    const-string p0, ""

    iput-object p0, v0, Lcom/kannova/app/NavGuard39a;->certificateDetail:Ljava/lang/String;

    .line 316
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/kannova/app/NavGuard39a;->failedSecureUrl:Ljava/lang/String;

    .line 317
    iget v1, v0, Lcom/kannova/app/NavGuard39a;->errorCode:I

    iget v2, v0, Lcom/kannova/app/NavGuard39a;->errorCategory:I

    invoke-static {v1, v2}, Lcom/kannova/app/SecureRetry410;->isBadCertificate(II)Z

    move-result v1

    if-eqz v1, :cond_7f

    .line 318
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 319
    iget-object v3, p2, Lorg/mozilla/geckoview/WebRequestError;->certificate:Ljava/security/cert/X509Certificate;

    invoke-static {p1, v3, v1, v2}, Lcom/kannova/app/SecureRetry410;->failureHint(Ljava/lang/String;Ljava/security/cert/X509Certificate;J)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/kannova/app/NavGuard39a;->pageState:Ljava/lang/String;

    .line 320
    new-instance v3, Ljava/lang/StringBuilder;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebRequestError;->certificate:Ljava/security/cert/X509Certificate;

    invoke-static {p2, v1, v2}, Lcom/kannova/app/NavGuard39a;->certificateInfo(Ljava/security/cert/X509Certificate;J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v3, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 321
    iget p2, v0, Lcom/kannova/app/NavGuard39a;->errorCode:I

    const/16 v1, 0xb3

    if-ne p2, v1, :cond_62

    const-string p0, "\nThis site requires a valid secure connection."

    :cond_62
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 320
    iput-object p0, v0, Lcom/kannova/app/NavGuard39a;->certificateDetail:Ljava/lang/String;

    .line 323
    invoke-static {p1}, Lcom/kannova/app/SecureRetry410;->candidate(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p0

    if-eqz p0, :cond_98

    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_98

    .line 324
    iput-object p1, v0, Lcom/kannova/app/NavGuard39a;->failedSecureUrl:Ljava/lang/String;

    goto :goto_97

    .line 325
    :cond_7f
    iget p0, v0, Lcom/kannova/app/NavGuard39a;->errorCategory:I

    const/4 p1, 0x2

    if-ne p0, p1, :cond_97

    if-eqz p2, :cond_97

    iget-object p0, p2, Lorg/mozilla/geckoview/WebRequestError;->certificate:Ljava/security/cert/X509Certificate;

    if-eqz p0, :cond_97

    .line 326
    iget-object p0, p2, Lorg/mozilla/geckoview/WebRequestError;->certificate:Ljava/security/cert/X509Certificate;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    invoke-static {p0, p1, p2}, Lcom/kannova/app/NavGuard39a;->certificateInfo(Ljava/security/cert/X509Certificate;J)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/kannova/app/NavGuard39a;->certificateDetail:Ljava/lang/String;

    goto :goto_98

    .line 325
    :cond_97
    :goto_97
    nop

    .line 328
    :cond_98
    :goto_98
    invoke-direct {v0}, Lcom/kannova/app/NavGuard39a;->clearFailedPage()V

    .line 329
    new-instance p0, Ljava/lang/StringBuilder;

    iget-object p1, v0, Lcom/kannova/app/NavGuard39a;->pageState:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, ". See Main Control > Diagnostics."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/kannova/app/NavGuard39a;->notice(Ljava/lang/String;)V

    .line 331
    return-void
.end method

.method private static declared-synchronized loadHosts(Landroid/content/Context;)V
    .registers 8

    const-class v0, Lcom/kannova/app/NavGuard39a;

    monitor-enter v0

    .line 56
    :try_start_3
    sget-object v1, Lcom/kannova/app/NavGuard39a;->popupHosts:Ljava/util/Set;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_6e

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    .line 57
    :cond_9
    :try_start_9
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_6e

    .line 58
    const/4 v2, 0x0

    :try_start_f
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v5, "kannova-extension/popup-hosts.txt"

    invoke-virtual {p0, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    const-string v5, "UTF-8"

    invoke-direct {v4, p0, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_25
    .catchall {:try_start_f .. :try_end_25} :catchall_5f

    .line 59
    nop

    .line 60
    const/4 p0, 0x0

    :goto_27
    :try_start_27
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_55

    add-int/lit8 v5, p0, 0x1

    const/16 v6, 0x4e20

    if-lt p0, v6, :cond_34

    goto :goto_55

    .line 61
    :cond_34
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 62
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v6, 0xfd

    if-gt v4, v6, :cond_53

    const-string v4, "[a-z0-9.-]+"

    invoke-virtual {p0, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_53

    const/16 v4, 0x2e

    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-ltz v4, :cond_53

    .line 63
    invoke-virtual {v1, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_53
    .catchall {:try_start_27 .. :try_end_53} :catchall_59

    .line 60
    :cond_53
    move p0, v5

    goto :goto_27

    .line 65
    :cond_55
    :goto_55
    :try_start_55
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    goto :goto_6a

    :catchall_59
    move-exception p0

    move-object v2, p0

    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    throw v2
    :try_end_5f
    .catchall {:try_start_55 .. :try_end_5f} :catchall_5f

    :catchall_5f
    move-exception p0

    if-eqz v2, :cond_68

    if-eq v2, p0, :cond_67

    :try_start_64
    invoke-virtual {v2, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_67
    move-object p0, v2

    :cond_68
    throw p0
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_64 .. :try_end_69} :catch_69
    .catchall {:try_start_64 .. :try_end_69} :catchall_6e

    :catch_69
    move-exception p0

    .line 66
    :goto_6a
    :try_start_6a
    sput-object v1, Lcom/kannova/app/NavGuard39a;->popupHosts:Ljava/util/Set;
    :try_end_6c
    .catchall {:try_start_6a .. :try_end_6c} :catchall_6e

    .line 67
    monitor-exit v0

    return-void

    .line 55
    :catchall_6e
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static location(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)V
    .registers 3

    .line 214
    if-eqz p1, :cond_28

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/kannova/app/NavGuard39a;->cancelStorage(Lcom/kannova/app/GeckoBrowser;Z)V

    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->get(Lcom/kannova/app/GeckoBrowser;)Lcom/kannova/app/NavGuard39a;

    move-result-object p0

    const/4 v0, -0x1

    iput v0, p0, Lcom/kannova/app/NavGuard39a;->mediaCode:I

    const-string v0, ""

    iput-object v0, p0, Lcom/kannova/app/NavGuard39a;->mediaStatus:Ljava/lang/String;

    .line 215
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->failedSecureUrl:Ljava/lang/String;

    if-eqz v0, :cond_28

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->failedSecureUrl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_28

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/kannova/app/NavGuard39a;->failedSecureUrl:Ljava/lang/String;

    .line 217
    :cond_28
    return-void
.end method

.method static media(Lcom/kannova/app/GeckoBrowser;Lorg/json/JSONObject;)Z
    .registers 7

    .line 408
    const-string v0, "mediaError"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "mediaStatus"

    if-nez v1, :cond_12

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_12

    const/4 p0, 0x0

    return p0

    .line 409
    :cond_12
    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    const-string v3, "url"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_6c

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/kannova/app/GeckoBrowser;->protectedPage(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a

    goto :goto_6c

    .line 410
    :cond_2a
    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->get(Lcom/kannova/app/GeckoBrowser;)Lcom/kannova/app/NavGuard39a;

    move-result-object p0

    .line 411
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    const/4 v4, -0x1

    if-eqz v1, :cond_45

    .line 412
    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    .line 413
    if-ltz p1, :cond_6b

    const/4 v0, 0x4

    if-gt p1, v0, :cond_6b

    iput p1, p0, Lcom/kannova/app/NavGuard39a;->mediaCode:I

    const-string p1, ""

    iput-object p1, p0, Lcom/kannova/app/NavGuard39a;->mediaStatus:Ljava/lang/String;

    .line 414
    goto :goto_6b

    .line 415
    :cond_45
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 416
    const-string v0, "waiting"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_61

    const-string v1, "playing"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_61

    const-string v1, "rebuffered"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6b

    .line 417
    :cond_61
    iput-object p1, p0, Lcom/kannova/app/NavGuard39a;->mediaStatus:Ljava/lang/String;

    .line 418
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6b

    iput v4, p0, Lcom/kannova/app/NavGuard39a;->mediaCode:I

    .line 421
    :cond_6b
    :goto_6b
    return v3

    .line 409
    :cond_6c
    :goto_6c
    return v3
.end method

.method static networkLabel(IZZZZII)Ljava/lang/String;
    .registers 8

    .line 266
    const/4 v0, 0x1

    if-nez p0, :cond_6

    const-string p1, "No active Android default network reported. Local connections may still work."

    goto :goto_1c

    .line 267
    :cond_6
    if-eq p0, v0, :cond_b

    const-string p1, "Android default network status unavailable."

    goto :goto_1c

    .line 268
    :cond_b
    if-eqz p3, :cond_10

    const-string p1, "Android reports a captive portal; complete the network\'s own sign-in if required."

    goto :goto_1c

    .line 269
    :cond_10
    if-nez p1, :cond_15

    const-string p1, "Android does not report Internet capability for this default network. Local connections may still work."

    goto :goto_1c

    .line 270
    :cond_15
    if-eqz p2, :cond_1a

    const-string p1, "Android validated Internet connectivity. Individual sites may still fail."

    goto :goto_1c

    .line 271
    :cond_1a
    const-string p1, "Internet capability reported but Android validation not confirmed. This does not prove the Internet is offline."

    .line 272
    :goto_1c
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "\nVPN: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "Not reported"

    const-string p3, "Unknown"

    if-ne p0, v0, :cond_38

    if-eqz p4, :cond_36

    const-string p0, "Detected"

    goto :goto_39

    :cond_36
    move-object p0, p2

    goto :goto_39

    :cond_38
    move-object p0, p3

    :goto_39
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 273
    const-string p1, "\nSystem proxy: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-ne p5, v0, :cond_48

    const-string p2, "Configured"

    goto :goto_4c

    :cond_48
    if-nez p5, :cond_4b

    goto :goto_4c

    :cond_4b
    move-object p2, p3

    :goto_4c
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 274
    const-string p1, "\nPrivate DNS: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-ne p6, v0, :cond_5b

    const-string p3, "Active"

    goto :goto_5f

    :cond_5b
    if-nez p6, :cond_5f

    const-string p3, "Not active"

    :cond_5f
    :goto_5f
    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 272
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static networkSnapshot(Landroid/content/Context;)Ljava/lang/String;
    .registers 18

    .line 277
    nop

    .line 278
    nop

    .line 280
    const/4 v1, -0x1

    const/4 v2, 0x0

    :try_start_4
    const-class v0, Landroid/net/ConnectivityManager;

    move-object/from16 v3, p0

    invoke-virtual {v3, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/net/ConnectivityManager;
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_f} :catch_94

    .line 281
    if-eqz v3, :cond_8b

    .line 284
    const/4 v4, 0x1

    :try_start_12
    invoke-virtual {v3}, Landroid/net/ConnectivityManager;->getDefaultProxy()Landroid/net/ProxyInfo;

    move-result-object v0
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_16} :catch_1d

    if-eqz v0, :cond_1a

    move v0, v4

    goto :goto_1b

    :cond_1a
    move v0, v2

    :goto_1b
    move v5, v0

    goto :goto_1f

    :catch_1d
    move-exception v0

    move v5, v1

    .line 285
    :goto_1f
    :try_start_1f
    invoke-virtual {v3}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    .line 286
    if-nez v0, :cond_2f

    move/from16 v16, v1

    move v10, v2

    move v11, v10

    move v12, v11

    move v13, v12

    move v14, v13

    move v15, v5

    goto/16 :goto_a1

    .line 288
    :cond_2f
    invoke-virtual {v3, v0}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v6

    .line 289
    if-eqz v6, :cond_5f

    .line 290
    nop

    .line 291
    const/16 v7, 0xc

    invoke-virtual {v6, v7}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v7
    :try_end_3c
    .catch Ljava/lang/RuntimeException; {:try_start_1f .. :try_end_3c} :catch_89

    .line 292
    const/16 v8, 0x10

    :try_start_3e
    invoke-virtual {v6, v8}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v8
    :try_end_42
    .catch Ljava/lang/RuntimeException; {:try_start_3e .. :try_end_42} :catch_58

    .line 293
    const/16 v9, 0x11

    :try_start_44
    invoke-virtual {v6, v9}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v9
    :try_end_48
    .catch Ljava/lang/RuntimeException; {:try_start_44 .. :try_end_48} :catch_54

    .line 294
    const/4 v10, 0x4

    :try_start_49
    invoke-virtual {v6, v10}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v2
    :try_end_4d
    .catch Ljava/lang/RuntimeException; {:try_start_49 .. :try_end_4d} :catch_51

    move v6, v4

    move v4, v2

    move v2, v7

    goto :goto_63

    .line 304
    :catch_51
    move-exception v0

    move v4, v2

    goto :goto_5c

    :catch_54
    move-exception v0

    move v4, v2

    move v9, v4

    goto :goto_5c

    :catch_58
    move-exception v0

    move v4, v2

    move v8, v4

    move v9, v8

    :goto_5c
    move v2, v7

    goto/16 :goto_99

    .line 289
    :cond_5f
    move v6, v1

    move v4, v2

    move v8, v4

    move v9, v8

    .line 296
    :goto_63
    :try_start_63
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_65
    .catch Ljava/lang/RuntimeException; {:try_start_63 .. :try_end_65} :catch_87

    const/16 v10, 0x1c

    if-lt v7, v10, :cond_7e

    .line 298
    :try_start_69
    invoke-virtual {v3, v0}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v0

    .line 299
    if-eqz v0, :cond_7e

    invoke-virtual {v0}, Landroid/net/LinkProperties;->isPrivateDnsActive()Z

    move-result v1
    :try_end_73
    .catch Ljava/lang/RuntimeException; {:try_start_69 .. :try_end_73} :catch_7c

    .line 300
    move/from16 v16, v1

    move v11, v2

    move v14, v4

    move v15, v5

    move v10, v6

    move v12, v8

    move v13, v9

    goto :goto_a1

    :catch_7c
    move-exception v0

    .line 304
    nop

    .line 305
    :cond_7e
    move/from16 v16, v1

    move v11, v2

    move v14, v4

    move v15, v5

    move v10, v6

    move v12, v8

    move v13, v9

    goto :goto_a1

    .line 304
    :catch_87
    move-exception v0

    goto :goto_99

    :catch_89
    move-exception v0

    goto :goto_96

    .line 281
    :cond_8b
    move v10, v1

    move v15, v10

    move/from16 v16, v15

    move v11, v2

    move v12, v11

    move v13, v12

    move v14, v13

    goto :goto_a1

    .line 304
    :catch_94
    move-exception v0

    move v5, v1

    :goto_96
    move v4, v2

    move v8, v4

    move v9, v8

    :goto_99
    move v10, v1

    move/from16 v16, v10

    move v11, v2

    move v14, v4

    move v15, v5

    move v12, v8

    move v13, v9

    .line 305
    :goto_a1
    invoke-static/range {v10 .. v16}, Lcom/kannova/app/NavGuard39a;->networkLabel(IZZZZII)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private notice(Ljava/lang/String;)V
    .registers 8

    .line 158
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 159
    iget-wide v2, p0, Lcom/kannova/app/NavGuard39a;->lastNotice:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x9c4

    cmp-long v2, v2, v4

    if-gez v2, :cond_f

    return-void

    .line 160
    :cond_f
    iput-wide v0, p0, Lcom/kannova/app/NavGuard39a;->lastNotice:J

    .line 161
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/NavGuard39a$1;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/NavGuard39a$1;-><init>(Lcom/kannova/app/NavGuard39a;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 162
    return-void
.end method

.method static pageStart(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)V
    .registers 4

    .line 206
    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/kannova/app/NavGuard39a;->cancelStorage(Lcom/kannova/app/GeckoBrowser;Z)V

    .line 207
    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->get(Lcom/kannova/app/GeckoBrowser;)Lcom/kannova/app/NavGuard39a;

    move-result-object p0

    .line 208
    iget v0, p0, Lcom/kannova/app/NavGuard39a;->generation:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/kannova/app/NavGuard39a;->generation:I

    iget v0, p0, Lcom/kannova/app/NavGuard39a;->documentGeneration:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/kannova/app/NavGuard39a;->documentGeneration:I

    const-string v0, ""

    iput-object v0, p0, Lcom/kannova/app/NavGuard39a;->certificateDetail:Ljava/lang/String;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/kannova/app/NavGuard39a;->failedSecureUrl:Ljava/lang/String;

    .line 209
    invoke-direct {p0, p1}, Lcom/kannova/app/NavGuard39a;->cancelPrompt(Z)V

    .line 210
    const/4 p1, 0x0

    iput p1, p0, Lcom/kannova/app/NavGuard39a;->errorCategory:I

    iput p1, p0, Lcom/kannova/app/NavGuard39a;->errorCode:I

    const/4 p1, -0x1

    iput p1, p0, Lcom/kannova/app/NavGuard39a;->mediaCode:I

    iput-object v0, p0, Lcom/kannova/app/NavGuard39a;->mediaStatus:Ljava/lang/String;

    .line 211
    const-string p1, "Loading page"

    iput-object p1, p0, Lcom/kannova/app/NavGuard39a;->pageState:Ljava/lang/String;

    .line 212
    return-void
.end method

.method static pageStop(Lcom/kannova/app/GeckoBrowser;Z)V
    .registers 6

    .line 228
    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->get(Lcom/kannova/app/GeckoBrowser;)Lcom/kannova/app/NavGuard39a;

    move-result-object v0

    .line 229
    if-eqz p1, :cond_1d

    .line 230
    iget p0, v0, Lcom/kannova/app/NavGuard39a;->documentGeneration:I

    add-int/lit8 p0, p0, 0x1

    iput p0, v0, Lcom/kannova/app/NavGuard39a;->documentGeneration:I

    .line 231
    const-string p0, "Page loaded"

    iput-object p0, v0, Lcom/kannova/app/NavGuard39a;->pageState:Ljava/lang/String;

    const/4 p0, 0x0

    iput p0, v0, Lcom/kannova/app/NavGuard39a;->errorCode:I

    iput p0, v0, Lcom/kannova/app/NavGuard39a;->errorCategory:I

    const-string p0, ""

    iput-object p0, v0, Lcom/kannova/app/NavGuard39a;->certificateDetail:Ljava/lang/String;

    const/4 p0, 0x0

    iput-object p0, v0, Lcom/kannova/app/NavGuard39a;->failedSecureUrl:Ljava/lang/String;

    .line 232
    return-void

    .line 234
    :cond_1d
    iget p1, v0, Lcom/kannova/app/NavGuard39a;->documentGeneration:I

    .line 235
    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/NavGuard39a$4;

    invoke-direct {v1, v0, p1}, Lcom/kannova/app/NavGuard39a$4;-><init>(Lcom/kannova/app/NavGuard39a;I)V

    .line 241
    nop

    .line 235
    const-wide/16 v2, 0x12c

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 242
    return-void
.end method

.method private pending(J)Z
    .registers 7

    .line 87
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->pendingUrl:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 88
    :cond_6
    iget-wide v2, p0, Lcom/kannova/app/NavGuard39a;->promptUntil:J

    cmp-long p1, p1, v2

    const/4 p2, 0x1

    if-gtz p1, :cond_1d

    iget-object p1, p0, Lcom/kannova/app/NavGuard39a;->promptPanel:Lcom/kannova/app/ControlCenter;

    if-eqz p1, :cond_1c

    iget-object p1, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->promptPanel:Lcom/kannova/app/ControlCenter;

    if-eq p1, v0, :cond_1c

    goto :goto_1d

    .line 91
    :cond_1c
    return p2

    .line 89
    :cond_1d
    :goto_1d
    invoke-direct {p0, p2}, Lcom/kannova/app/NavGuard39a;->rejectPrompt(Z)V

    return v1
.end method

.method private rejectPrompt(Z)V
    .registers 7

    .line 94
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->pendingSource:Ljava/lang/String;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->pendingDest:Ljava/lang/String;

    if-eqz v0, :cond_15

    .line 95
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->policy:Lcom/kannova/app/NavigationPolicy39a;

    iget-object v1, p0, Lcom/kannova/app/NavGuard39a;->pendingSource:Ljava/lang/String;

    iget-object v2, p0, Lcom/kannova/app/NavGuard39a;->pendingDest:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/kannova/app/NavigationPolicy39a;->decline(Ljava/lang/String;Ljava/lang/String;J)V

    .line 96
    :cond_15
    invoke-direct {p0, p1}, Lcom/kannova/app/NavGuard39a;->cancelPrompt(Z)V

    .line 97
    return-void
.end method

.method private retrySecure(Lcom/kannova/app/ControlCenter;Ljava/lang/String;I)V
    .registers 15

    .line 333
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    .line 334
    invoke-direct {p0}, Lcom/kannova/app/NavGuard39a;->validSession()Z

    move-result v1

    if-eqz v1, :cond_81

    iget-object v1, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-ne v1, p1, :cond_81

    iget v1, p0, Lcom/kannova/app/NavGuard39a;->documentGeneration:I

    if-ne p3, v1, :cond_81

    .line 335
    if-eqz p2, :cond_81

    iget-object v1, p0, Lcom/kannova/app/NavGuard39a;->failedSecureUrl:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_81

    invoke-static {p1}, Lcom/kannova/app/NavGuard39a;->focusedRetryPanel(Lcom/kannova/app/ControlCenter;)Z

    move-result v1

    if-nez v1, :cond_23

    goto :goto_81

    .line 339
    :cond_23
    const/4 v1, 0x3

    :try_start_24
    const-class v2, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v2}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/ConnectivityManager;

    .line 340
    if-eqz v2, :cond_70

    invoke-virtual {v2}, Landroid/net/ConnectivityManager;->getDefaultProxy()Landroid/net/ProxyInfo;

    move-result-object v2
    :try_end_32
    .catch Ljava/lang/RuntimeException; {:try_start_24 .. :try_end_32} :catch_78

    if-eqz v2, :cond_35

    goto :goto_70

    .line 344
    :cond_35
    sget-object v1, Lcom/kannova/app/NavGuard39a;->secureRetryActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-virtual {v1, v7, v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-nez v1, :cond_45

    const-string p1, "A secure connection check is running."

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 345
    :cond_45
    const-string v1, "Checking Android TLS. No web content or credentials are sent."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 347
    new-instance v9, Ljava/lang/Thread;

    new-instance v10, Lcom/kannova/app/NavGuard39a$5;

    move-object v1, v10

    move-object v2, p0

    move-object v3, v0

    move-object v4, p2

    move-object v5, p1

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/kannova/app/NavGuard39a$5;-><init>(Lcom/kannova/app/NavGuard39a;Lcom/kannova/app/MainActivity;Ljava/lang/String;Lcom/kannova/app/ControlCenter;I)V

    .line 361
    nop

    .line 347
    const-string p1, "Kannova TLS check"

    invoke-direct {v9, v10, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 362
    invoke-virtual {v9, v8}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 363
    :try_start_60
    invoke-virtual {v9}, Ljava/lang/Thread;->start()V
    :try_end_63
    .catch Ljava/lang/RuntimeException; {:try_start_60 .. :try_end_63} :catch_64

    goto :goto_6f

    :catch_64
    move-exception p1

    sget-object p1, Lcom/kannova/app/NavGuard39a;->secureRetryActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const-string p1, "Secure connection check unavailable."

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 364
    :goto_6f
    return-void

    .line 341
    :cond_70
    :goto_70
    :try_start_70
    invoke-static {v1}, Lcom/kannova/app/SecureRetry410;->resultMessage(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V
    :try_end_77
    .catch Ljava/lang/RuntimeException; {:try_start_70 .. :try_end_77} :catch_78

    return-void

    .line 343
    :catch_78
    move-exception p1

    invoke-static {v1}, Lcom/kannova/app/SecureRetry410;->resultMessage(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 335
    :cond_81
    :goto_81
    return-void
.end method

.method static showDiagnostics(Lcom/kannova/app/MainActivity;)V
    .registers 8

    .line 445
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-nez v0, :cond_5

    return-void

    .line 446
    :cond_5
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->get(Lcom/kannova/app/GeckoBrowser;)Lcom/kannova/app/NavGuard39a;

    move-result-object v0

    .line 447
    new-instance v1, Lcom/kannova/app/ControlCenter;

    invoke-direct {v1, p0}, Lcom/kannova/app/ControlCenter;-><init>(Lcom/kannova/app/MainActivity;)V

    .line 448
    const-string v2, "Connection diagnostics"

    const-string v3, "Current session only \u2014 no URL history"

    invoke-virtual {v1, v2, v3}, Lcom/kannova/app/ControlCenter;->start(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1b

    return-void

    .line 449
    :cond_1b
    const-string v2, "Page"

    invoke-virtual {v1, v2}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    .line 450
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/kannova/app/NavGuard39a;->pageState:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v0, Lcom/kannova/app/NavGuard39a;->errorCode:I

    if-nez v3, :cond_32

    const-string v3, ""

    goto :goto_4d

    :cond_32
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, " (Gecko code 0x"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v0, Lcom/kannova/app/NavGuard39a;->errorCode:I

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_4d
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/kannova/app/NavGuard39a;->addText(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V

    .line 451
    iget-object v2, v0, Lcom/kannova/app/NavGuard39a;->certificateDetail:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_bd

    .line 452
    iget-object v2, v0, Lcom/kannova/app/NavGuard39a;->certificateDetail:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/kannova/app/NavGuard39a;->addText(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V

    .line 453
    iget-object v2, v0, Lcom/kannova/app/NavGuard39a;->failedSecureUrl:Ljava/lang/String;

    if-eqz v2, :cond_7c

    .line 454
    iget-object v2, v0, Lcom/kannova/app/NavGuard39a;->failedSecureUrl:Ljava/lang/String;

    .line 455
    iget v4, v0, Lcom/kannova/app/NavGuard39a;->documentGeneration:I

    .line 456
    const-string v5, "Check & retry secure connection"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/kannova/app/NavGuard39a$6;

    invoke-direct {v6, v0, v1, v2, v4}, Lcom/kannova/app/NavGuard39a$6;-><init>(Lcom/kannova/app/NavGuard39a;Lcom/kannova/app/ControlCenter;Ljava/lang/String;I)V

    invoke-virtual {v1, v5, v3, v3, v6}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    .line 460
    :cond_7c
    nop

    .line 461
    const/4 v2, -0x1

    :try_start_7e
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "auto_time"

    invoke-static {v4, v5, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2
    :try_end_88
    .catch Ljava/lang/RuntimeException; {:try_start_7e .. :try_end_88} :catch_89

    goto :goto_8a

    :catch_89
    move-exception v4

    .line 462
    :goto_8a
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Automatic date/time: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x1

    if-ne v2, v5, :cond_97

    const-string v2, "On"

    goto :goto_9e

    :cond_97
    if-nez v2, :cond_9c

    const-string v2, "Off"

    goto :goto_9e

    :cond_9c
    const-string v2, "Unavailable"

    :goto_9e
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " (Android system setting)"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/kannova/app/NavGuard39a;->addText(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V

    .line 463
    const-string v2, "Open date & time settings"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lcom/kannova/app/NavGuard39a$7;

    invoke-direct {v4, p0}, Lcom/kannova/app/NavGuard39a$7;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v1, v2, v3, v3, v4}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    .line 469
    :cond_bd
    const-string v2, "Network"

    invoke-virtual {v1, v2}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    .line 470
    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->networkSnapshot(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/kannova/app/NavGuard39a;->addText(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V

    .line 471
    const-string v2, "Open network settings"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lcom/kannova/app/NavGuard39a$8;

    invoke-direct {v4, p0}, Lcom/kannova/app/NavGuard39a$8;-><init>(Lcom/kannova/app/MainActivity;)V

    invoke-virtual {v1, v2, v3, v3, v4}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    .line 476
    const-string v2, "DNS, VPN, proxy or network routing can differ across your devices. An HTTP site denial, login challenge or video codec failure is not fixed by bypassing TLS or Safe Browsing."

    invoke-static {v1, v2}, Lcom/kannova/app/NavGuard39a;->addText(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V

    .line 477
    const-string v2, "Navigation"

    invoke-virtual {v1, v2}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    .line 478
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Unwanted windows / redirects stopped: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v0, Lcom/kannova/app/NavGuard39a;->blockedPopup:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\nRedirect loops stopped: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v0, Lcom/kannova/app/NavGuard39a;->blockedLoop:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\nThese counts cover native top-level navigation only."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/kannova/app/NavGuard39a;->addText(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V

    .line 479
    const-string v2, "Playback"

    invoke-virtual {v1, v2}, Lcom/kannova/app/ControlCenter;->section(Ljava/lang/String;)V

    .line 480
    invoke-virtual {v0}, Lcom/kannova/app/NavGuard39a;->mediaText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/kannova/app/NavGuard39a;->addText(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V

    .line 481
    iget-object p0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {p0}, Lcom/kannova/app/NavigationPolicy39a;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 482
    const-string v0, "youtube.com"

    invoke-static {p0, v0}, Lcom/kannova/app/NavigationPolicy39a;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12b

    const-string v0, "youtu.be"

    invoke-static {p0, v0}, Lcom/kannova/app/NavigationPolicy39a;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_130

    .line 483
    :cond_12b
    const-string p0, "If YouTube explicitly asks you to sign in, complete its own sign-in flow. That requirement comes from the service; it is distinct from a decoder failure. A normal page load does not guarantee video playback."

    invoke-static {v1, p0}, Lcom/kannova/app/NavGuard39a;->addText(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V

    .line 484
    :cond_130
    const-string p0, "Back"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lcom/kannova/app/NavGuard39a$9;

    invoke-direct {v0, v1}, Lcom/kannova/app/NavGuard39a$9;-><init>(Lcom/kannova/app/ControlCenter;)V

    invoke-virtual {v1, p0, v3, v3, v0}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    .line 485
    return-void
.end method

.method static storageAccess(Lcom/kannova/app/GeckoBrowser;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/kannova/app/GeckoBrowser;",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 29
    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->get(Lcom/kannova/app/GeckoBrowser;)Lcom/kannova/app/NavGuard39a;

    move-result-object v0

    iget-object v1, v0, Lcom/kannova/app/NavGuard39a;->storage:Lcom/kannova/app/SiteStorage399;

    if-nez v1, :cond_f

    new-instance v1, Lcom/kannova/app/SiteStorage399;

    invoke-direct {v1, p0}, Lcom/kannova/app/SiteStorage399;-><init>(Lcom/kannova/app/GeckoBrowser;)V

    iput-object v1, v0, Lcom/kannova/app/NavGuard39a;->storage:Lcom/kannova/app/SiteStorage399;

    :cond_f
    iget-object p0, v0, Lcom/kannova/app/NavGuard39a;->storage:Lcom/kannova/app/SiteStorage399;

    invoke-virtual {p0, p1, p2}, Lcom/kannova/app/SiteStorage399;->request(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static suppressPrompt(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)Z
    .registers 6

    .line 192
    const/4 v0, 0x0

    if-eqz p1, :cond_92

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x800

    if-gt v1, v2, :cond_92

    iget-boolean v1, p0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-eqz v1, :cond_11

    goto/16 :goto_92

    .line 193
    :cond_11
    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v2, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    .line 194
    if-eqz v2, :cond_91

    iget v3, v1, Lcom/kannova/app/MainActivity;->level:I

    if-lez v3, :cond_91

    invoke-virtual {v1, v2}, Lcom/kannova/app/MainActivity;->isException(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_91

    invoke-virtual {v1, v2}, Lcom/kannova/app/MainActivity;->challenge(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_91

    .line 195
    invoke-static {v2}, Lcom/kannova/app/NavigationPolicy39a;->protectedVerification(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_91

    .line 196
    invoke-static {v2}, Lcom/kannova/app/MediaPolicy;->googleLogin(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_91

    invoke-virtual {p0, v2}, Lcom/kannova/app/GeckoBrowser;->protectedPage(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3a

    goto :goto_91

    .line 197
    :cond_3a
    invoke-static {v2}, Lcom/kannova/app/NavigationPolicy39a;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 198
    invoke-static {p0}, Lcom/kannova/app/NavGuard39a;->get(Lcom/kannova/app/GeckoBrowser;)Lcom/kannova/app/NavGuard39a;

    move-result-object p0

    iget-object p0, p0, Lcom/kannova/app/NavGuard39a;->policy:Lcom/kannova/app/NavigationPolicy39a;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {p0, v1, v2, v3}, Lcom/kannova/app/NavigationPolicy39a;->unwantedRecently(Ljava/lang/String;J)Z

    move-result p0

    if-nez p0, :cond_4f

    return v0

    .line 199
    :cond_4f
    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "\\s+"

    const-string v1, " "

    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 202
    const-string p1, "click allow"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_75

    const-string p1, "click \"allow\""

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_75

    const-string p1, "press allow"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_8e

    .line 203
    :cond_75
    const-string p1, "not a robot"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_8f

    const-string p1, "over 18"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_8f

    const-string p1, "view the site"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_8e

    goto :goto_8f

    .line 202
    :cond_8e
    return v0

    :cond_8f
    :goto_8f
    const/4 p0, 0x1

    return p0

    .line 196
    :cond_91
    :goto_91
    return v0

    .line 192
    :cond_92
    :goto_92
    return v0
.end method

.method static utc(J)Ljava/lang/String;
    .registers 5

    .line 244
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss \'UTC\'"

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 245
    const-string v1, "UTC"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 246
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private validSession()Z
    .registers 3

    .line 85
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    iget-boolean v0, v0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    if-ne v0, v1, :cond_1c

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1c

    const/4 v0, 0x1

    return v0

    :cond_1c
    const/4 v0, 0x0

    return v0
.end method

.method static warm(Lcom/kannova/app/MainActivity;)V
    .registers 4

    .line 46
    sget-object v0, Lcom/kannova/app/NavGuard39a;->popupHosts:Ljava/util/Set;

    if-nez v0, :cond_13

    sget-object v0, Lcom/kannova/app/NavGuard39a;->hostsLoading:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_13

    .line 47
    :cond_f
    invoke-static {p0}, Lcom/kannova/app/NavGuard39a$ContextLoader;->schedule(Lcom/kannova/app/MainActivity;)V

    .line 48
    return-void

    .line 46
    :cond_13
    :goto_13
    return-void
.end method


# virtual methods
.method mediaText()Ljava/lang/String;
    .registers 3

    .line 424
    iget v0, p0, Lcom/kannova/app/NavGuard39a;->mediaCode:I

    packed-switch v0, :pswitch_data_3e

    .line 432
    const-string v0, "waiting"

    iget-object v1, p0, Lcom/kannova/app/NavGuard39a;->mediaStatus:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string v0, "Player reported continuous buffering (12+ seconds)."

    return-object v0

    .line 429
    :pswitch_12
    const-string v0, "Player reported an unsupported or unavailable source (codec/DRM/site restrictions possible)."

    return-object v0

    .line 428
    :pswitch_15
    const-string v0, "Player reported a decode error (corrupt media/unsupported decoder possible)."

    return-object v0

    .line 427
    :pswitch_18
    const-string v0, "Player reported a network error."

    return-object v0

    .line 426
    :pswitch_1b
    const-string v0, "Playback was aborted."

    return-object v0

    .line 425
    :pswitch_1e
    const-string v0, "Player reported an unspecified error."

    return-object v0

    .line 433
    :cond_21
    const-string v0, "rebuffered"

    iget-object v1, p0, Lcom/kannova/app/NavGuard39a;->mediaStatus:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    const-string v0, "Playback resumed after repeated buffering. Try Auto or a lower quality in the player."

    return-object v0

    .line 434
    :cond_2e
    const-string v0, "playing"

    iget-object v1, p0, Lcom/kannova/app/NavGuard39a;->mediaStatus:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3b

    const-string v0, "Player reported resumed playback."

    return-object v0

    .line 435
    :cond_3b
    const-string v0, "No top-frame playback error reported. Embedded players may not expose diagnostics."

    return-object v0

    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
    .end packed-switch
.end method
