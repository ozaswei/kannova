.class final Lcom/kannova/app/NavigationPolicy39a;
.super Ljava/lang/Object;
.source "NavigationPolicy39a.java"


# static fields
.field static final ALLOW:I = 0x0

.field static final ASK_POPUP:I = 0x2

.field static final BLOCK_LOOP:I = 0x3

.field static final BLOCK_POPUP:I = 0x1

.field static final BLOCK_UNSAFE:I = 0x4

.field private static final BURST_MS:J = 0x1f40L

.field private static final DECLINE_MS:J = 0xdbba0L

.field private static final MAX_REMEMBERED:I = 0x80

.field private static final POPUP_COOLDOWN_MS:J = 0x7530L

.field private static final POPUP_HOLD_MS:J = 0x7d0L


# instance fields
.field private final cooldowns:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final declined:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private holdUntil:J

.field private lastRedirect:J

.field private lastReset:J

.field private final quietSites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private redirects:I

.field private siteHops:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/NavigationPolicy39a;->declined:Ljava/util/Map;

    .line 18
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/NavigationPolicy39a;->cooldowns:Ljava/util/Map;

    .line 59
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/NavigationPolicy39a;->quietSites:Ljava/util/Map;

    .line 9
    return-void
.end method

.method private static active(Ljava/util/Map;Ljava/lang/String;J)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/lang/String;",
            "J)Z"
        }
    .end annotation

    .line 26
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 27
    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 28
    :cond_a
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long p2, p2, v2

    if-ltz p2, :cond_16

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return v1

    .line 29
    :cond_16
    const/4 p0, 0x1

    return p0
.end method

.method static host(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 43
    const-string v0, ""

    if-eqz p0, :cond_58

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/high16 v2, 0x10000

    if-le v1, v2, :cond_d

    goto :goto_58

    .line 45
    :cond_d
    :try_start_d
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 46
    const-string p0, "http"

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2b

    const-string p0, "https"

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2b

    return-object v0

    .line 47
    :cond_2b
    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p0

    .line 48
    if-eqz p0, :cond_55

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xfd

    if-le v1, v2, :cond_3a

    goto :goto_55

    .line 49
    :cond_3a
    :goto_3a
    const-string v1, "."

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_49

    .line 50
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 49
    :cond_49
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_54} :catch_56

    goto :goto_3a

    .line 48
    :cond_55
    :goto_55
    return-object v0

    .line 51
    :catch_56
    move-exception p0

    return-object v0

    .line 43
    :cond_58
    :goto_58
    return-object v0
.end method

.method private static keyHost(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 19
    const-string v0, "www."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_d
    return-object p0
.end method

.method static observedAd(Ljava/lang/String;)Z
    .registers 2

    .line 70
    const-string v0, "jc.oofierkouroi.qpon"

    invoke-static {p0, v0}, Lcom/kannova/app/NavigationPolicy39a;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static protectedVerification(Ljava/lang/String;)Z
    .registers 4

    .line 73
    invoke-static {p0}, Lcom/kannova/app/NavigationPolicy39a;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 74
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_c

    return v2

    .line 76
    :cond_c
    :try_start_c
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object p0

    .line 77
    if-nez p0, :cond_19

    const-string p0, ""

    .line 78
    :cond_19
    const-string v1, "accounts.google.com"

    invoke-static {v0, v1}, Lcom/kannova/app/NavigationPolicy39a;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5a

    const-string v1, "cloudflare.com"

    invoke-static {v0, v1}, Lcom/kannova/app/NavigationPolicy39a;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5a

    .line 79
    const-string v1, "hcaptcha.com"

    invoke-static {v0, v1}, Lcom/kannova/app/NavigationPolicy39a;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5a

    const-string v1, "recaptcha.net"

    invoke-static {v0, v1}, Lcom/kannova/app/NavigationPolicy39a;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5a

    .line 80
    const-string v1, "/cdn-cgi/challenge"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5a

    .line 81
    const-string v1, "google.com"

    invoke-static {v0, v1}, Lcom/kannova/app/NavigationPolicy39a;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_51

    const-string v1, "gstatic.com"

    invoke-static {v0, v1}, Lcom/kannova/app/NavigationPolicy39a;->suffix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_59

    .line 82
    :cond_51
    const-string v0, "/recaptcha/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_57} :catch_5c

    if-nez p0, :cond_5a

    .line 78
    :cond_59
    return v2

    :cond_5a
    const/4 p0, 0x1

    return p0

    .line 83
    :catch_5c
    move-exception p0

    return v2
.end method

.method private static remember(Ljava/util/Map;Ljava/lang/String;J)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/lang/String;",
            "J)V"
        }
    .end annotation

    .line 21
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result v0

    const/16 v1, 0x80

    if-lt v0, v1, :cond_1a

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    :cond_1a
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    return-void
.end method

.method static same(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 86
    const-string v0, "www."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x4

    if-eqz v1, :cond_d

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 87
    :cond_d
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 88
    :cond_17
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_25

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_25

    const/4 p0, 0x1

    return p0

    :cond_25
    const/4 p0, 0x0

    return p0
.end method

.method static suffix(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 54
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_23

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_23

    :cond_21
    const/4 p0, 0x1

    return p0

    :cond_23
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method decide(JZZLjava/lang/String;Ljava/lang/String;ZZZZZZZ)I
    .registers 16

    .line 97
    if-nez p3, :cond_6

    if-nez p4, :cond_6

    const/4 p1, 0x4

    return p1

    .line 98
    :cond_6
    const/4 p3, 0x1

    if-eqz p7, :cond_6c

    .line 101
    invoke-virtual {p0, p1, p2}, Lcom/kannova/app/NavigationPolicy39a;->suppress(J)V

    .line 102
    if-eqz p11, :cond_28

    if-eqz p13, :cond_28

    invoke-static {p5, p6}, Lcom/kannova/app/NavigationPolicy39a;->same(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p7

    if-nez p7, :cond_28

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p7

    if-nez p7, :cond_28

    .line 103
    iget-object p7, p0, Lcom/kannova/app/NavigationPolicy39a;->cooldowns:Ljava/util/Map;

    invoke-static {p5}, Lcom/kannova/app/NavigationPolicy39a;->keyHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p8

    const-wide/16 v0, 0x7530

    add-long/2addr v0, p1

    invoke-static {p7, p8, v0, v1}, Lcom/kannova/app/NavigationPolicy39a;->remember(Ljava/util/Map;Ljava/lang/String;J)V

    .line 104
    :cond_28
    if-nez p4, :cond_6b

    if-eqz p9, :cond_6b

    if-nez p10, :cond_6b

    if-nez p11, :cond_6b

    if-eqz p12, :cond_33

    goto :goto_6b

    .line 105
    :cond_33
    if-eqz p13, :cond_69

    iget-object p4, p0, Lcom/kannova/app/NavigationPolicy39a;->declined:Ljava/util/Map;

    new-instance p7, Ljava/lang/StringBuilder;

    invoke-static {p5}, Lcom/kannova/app/NavigationPolicy39a;->keyHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p8

    invoke-static {p8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p8

    invoke-direct {p7, p8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p8, "|"

    invoke-virtual {p7, p8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p7

    invoke-static {p6}, Lcom/kannova/app/NavigationPolicy39a;->keyHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p8

    invoke-virtual {p7, p8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p7

    invoke-virtual {p7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p7

    invoke-static {p4, p7, p1, p2}, Lcom/kannova/app/NavigationPolicy39a;->active(Ljava/util/Map;Ljava/lang/String;J)Z

    move-result p4

    if-nez p4, :cond_68

    .line 106
    invoke-static {p5, p6}, Lcom/kannova/app/NavigationPolicy39a;->same(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_69

    invoke-virtual {p0, p5, p1, p2}, Lcom/kannova/app/NavigationPolicy39a;->unwantedRecently(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_69

    :cond_68
    return p3

    .line 107
    :cond_69
    const/4 p1, 0x2

    return p1

    .line 104
    :cond_6b
    :goto_6b
    return p3

    .line 109
    :cond_6c
    const/4 p4, 0x0

    if-eqz p8, :cond_75

    if-nez p10, :cond_75

    invoke-virtual {p0, p1, p2}, Lcom/kannova/app/NavigationPolicy39a;->reset(J)V

    return p4

    .line 110
    :cond_75
    invoke-static {p5, p6}, Lcom/kannova/app/NavigationPolicy39a;->same(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p7

    if-nez p7, :cond_89

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-nez p5, :cond_89

    invoke-virtual {p6}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-nez p5, :cond_89

    move p5, p3

    goto :goto_8a

    :cond_89
    move p5, p4

    .line 111
    :goto_8a
    if-eqz p13, :cond_9d

    if-eqz p5, :cond_9d

    iget-wide p7, p0, Lcom/kannova/app/NavigationPolicy39a;->holdUntil:J

    cmp-long p7, p1, p7

    if-ltz p7, :cond_9c

    if-nez p12, :cond_9c

    invoke-static {p6}, Lcom/kannova/app/NavigationPolicy39a;->observedAd(Ljava/lang/String;)Z

    move-result p6

    if-eqz p6, :cond_9d

    :cond_9c
    return p3

    .line 112
    :cond_9d
    if-eqz p9, :cond_a5

    if-nez p10, :cond_a5

    invoke-virtual {p0, p1, p2}, Lcom/kannova/app/NavigationPolicy39a;->reset(J)V

    return p4

    .line 113
    :cond_a5
    iget-wide p6, p0, Lcom/kannova/app/NavigationPolicy39a;->lastRedirect:J

    sub-long p6, p1, p6

    const-wide/16 p8, 0x1f40

    cmp-long p6, p6, p8

    if-gtz p6, :cond_b9

    iget-wide p6, p0, Lcom/kannova/app/NavigationPolicy39a;->lastReset:J

    sub-long p6, p1, p6

    const-wide/16 p8, 0x3e80

    cmp-long p6, p6, p8

    if-lez p6, :cond_bf

    .line 114
    :cond_b9
    iput-wide p1, p0, Lcom/kannova/app/NavigationPolicy39a;->lastReset:J

    iput p4, p0, Lcom/kannova/app/NavigationPolicy39a;->redirects:I

    iput p4, p0, Lcom/kannova/app/NavigationPolicy39a;->siteHops:I

    .line 116
    :cond_bf
    iput-wide p1, p0, Lcom/kannova/app/NavigationPolicy39a;->lastRedirect:J

    .line 117
    const/4 p1, 0x3

    if-eqz p10, :cond_ce

    iget p2, p0, Lcom/kannova/app/NavigationPolicy39a;->redirects:I

    add-int/2addr p2, p3

    iput p2, p0, Lcom/kannova/app/NavigationPolicy39a;->redirects:I

    const/16 p6, 0xf

    if-le p2, p6, :cond_ce

    return p1

    .line 118
    :cond_ce
    if-eqz p13, :cond_db

    if-eqz p5, :cond_db

    iget p2, p0, Lcom/kannova/app/NavigationPolicy39a;->siteHops:I

    add-int/2addr p2, p3

    iput p2, p0, Lcom/kannova/app/NavigationPolicy39a;->siteHops:I

    const/4 p3, 0x6

    if-le p2, p3, :cond_db

    return p1

    .line 119
    :cond_db
    return p4
.end method

.method decline(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 9

    .line 32
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_47

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_47

    .line 33
    :cond_d
    invoke-static {p1}, Lcom/kannova/app/NavigationPolicy39a;->keyHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Lcom/kannova/app/NavigationPolicy39a;->keyHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 34
    iget-object v0, p0, Lcom/kannova/app/NavigationPolicy39a;->declined:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-wide/32 v2, 0xdbba0

    add-long/2addr v2, p3

    invoke-static {v0, v1, v2, v3}, Lcom/kannova/app/NavigationPolicy39a;->remember(Ljava/util/Map;Ljava/lang/String;J)V

    .line 35
    invoke-static {p1, p2}, Lcom/kannova/app/NavigationPolicy39a;->same(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_43

    iget-object p2, p0, Lcom/kannova/app/NavigationPolicy39a;->cooldowns:Ljava/util/Map;

    const-wide/16 v0, 0x7530

    add-long/2addr v0, p3

    invoke-static {p2, p1, v0, v1}, Lcom/kannova/app/NavigationPolicy39a;->remember(Ljava/util/Map;Ljava/lang/String;J)V

    .line 36
    :cond_43
    invoke-virtual {p0, p3, p4}, Lcom/kannova/app/NavigationPolicy39a;->suppress(J)V

    .line 37
    return-void

    .line 32
    :cond_47
    :goto_47
    return-void
.end method

.method quiet(Ljava/lang/String;)V
    .registers 5

    .line 60
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/kannova/app/NavigationPolicy39a;->quietSites:Ljava/util/Map;

    invoke-static {p1}, Lcom/kannova/app/NavigationPolicy39a;->keyHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v1, 0x7fffffffffffffffL

    invoke-static {v0, p1, v1, v2}, Lcom/kannova/app/NavigationPolicy39a;->remember(Ljava/util/Map;Ljava/lang/String;J)V

    :cond_14
    return-void
.end method

.method reset(J)V
    .registers 3

    .line 91
    iput-wide p1, p0, Lcom/kannova/app/NavigationPolicy39a;->lastReset:J

    iput-wide p1, p0, Lcom/kannova/app/NavigationPolicy39a;->lastRedirect:J

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/kannova/app/NavigationPolicy39a;->holdUntil:J

    const/4 p1, 0x0

    iput p1, p0, Lcom/kannova/app/NavigationPolicy39a;->redirects:I

    iput p1, p0, Lcom/kannova/app/NavigationPolicy39a;->siteHops:I

    .line 92
    return-void
.end method

.method silentNewWindow(ILjava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 62
    const/4 v0, 0x0

    if-lez p1, :cond_3a

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3a

    invoke-static {p2, p3}, Lcom/kannova/app/NavigationPolicy39a;->same(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_10

    goto :goto_3a

    .line 63
    :cond_10
    invoke-static {p2}, Lcom/kannova/app/NavigationPolicy39a;->keyHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 64
    const/4 p3, 0x3

    if-ge p1, p3, :cond_38

    iget-object p1, p0, Lcom/kannova/app/NavigationPolicy39a;->quietSites:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_38

    .line 65
    const-string p1, "watchseries.sc"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_38

    const-string p1, "watchseries.bar"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_38

    const-string p1, "miruro.cx"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_38

    .line 64
    return v0

    :cond_38
    const/4 p1, 0x1

    return p1

    .line 62
    :cond_3a
    :goto_3a
    return v0
.end method

.method suppress(J)V
    .registers 7

    .line 93
    iget-wide v0, p0, Lcom/kannova/app/NavigationPolicy39a;->holdUntil:J

    const-wide/16 v2, 0x7d0

    add-long/2addr p1, v2

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/kannova/app/NavigationPolicy39a;->holdUntil:J

    return-void
.end method

.method unwantedRecently(Ljava/lang/String;J)Z
    .registers 5

    .line 39
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/kannova/app/NavigationPolicy39a;->cooldowns:Ljava/util/Map;

    invoke-static {p1}, Lcom/kannova/app/NavigationPolicy39a;->keyHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p2, p3}, Lcom/kannova/app/NavigationPolicy39a;->active(Ljava/util/Map;Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_14

    const/4 p1, 0x1

    return p1

    :cond_14
    const/4 p1, 0x0

    return p1
.end method
