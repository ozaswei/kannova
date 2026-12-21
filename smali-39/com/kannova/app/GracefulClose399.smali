.class final Lcom/kannova/app/GracefulClose399;
.super Ljava/lang/Object;
.source "GracefulClose399.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/GracefulClose399$Request;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "KannovaClose"

.field private static final closing:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/kannova/app/GracefulClose399$Request;",
            ">;"
        }
    .end annotation
.end field

.field private static generation:J

.field private static final live:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/kannova/app/MainActivity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final main:Landroid/os/Handler;

.field private static shutdownPending:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 16
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/kannova/app/GracefulClose399;->main:Landroid/os/Handler;

    .line 17
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    sput-object v0, Lcom/kannova/app/GracefulClose399;->live:Ljava/util/Map;

    .line 18
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/kannova/app/GracefulClose399;->closing:Ljava/util/Map;

    .line 19
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/kannova/app/GracefulClose399;->generation:J

    .line 20
    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0()Ljava/util/Map;
    .registers 1

    .line 18
    sget-object v0, Lcom/kannova/app/GracefulClose399;->closing:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$1()Ljava/util/Map;
    .registers 1

    .line 17
    sget-object v0, Lcom/kannova/app/GracefulClose399;->live:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$2()Landroid/os/Handler;
    .registers 1

    .line 16
    sget-object v0, Lcom/kannova/app/GracefulClose399;->main:Landroid/os/Handler;

    return-object v0
.end method

.method static busy(I)Z
    .registers 4

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lcom/kannova/app/GracefulClose399;->live:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_17

    .line 52
    const/4 p0, 0x0

    return p0

    .line 49
    :cond_17
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 50
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, p0, :cond_f

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kannova/app/MainActivity;

    invoke-static {v1}, Lcom/kannova/app/Upstream399;->busy(Lcom/kannova/app/MainActivity;)Z

    move-result v1

    if-eqz v1, :cond_f

    const/4 p0, 0x1

    return p0
.end method

.method static destroyed(Lcom/kannova/app/MainActivity;)V
    .registers 5

    .line 26
    sget-object v0, Lcom/kannova/app/GracefulClose399;->live:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    .line 27
    if-nez p0, :cond_b

    return-void

    .line 28
    :cond_b
    sget-object v0, Lcom/kannova/app/GracefulClose399;->closing:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/kannova/app/GracefulClose399$Request;

    .line 29
    if-nez v0, :cond_16

    return-void

    .line 31
    :cond_16
    sget-object v1, Lcom/kannova/app/GracefulClose399;->live:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    return-void

    .line 32
    :cond_1f
    sget-object v1, Lcom/kannova/app/GracefulClose399;->closing:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    iget-boolean p0, v0, Lcom/kannova/app/GracefulClose399$Request;->finishRequested:Z

    if-eqz p0, :cond_47

    sget-object p0, Lcom/kannova/app/GracefulClose399;->live:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_47

    sget-boolean p0, Lcom/kannova/app/GracefulClose399;->shutdownPending:Z

    if-eqz p0, :cond_35

    goto :goto_47

    .line 34
    :cond_35
    sget-wide v0, Lcom/kannova/app/GracefulClose399;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/kannova/app/GracefulClose399;->generation:J

    .line 36
    sget-object p0, Lcom/kannova/app/GracefulClose399;->main:Landroid/os/Handler;

    new-instance v2, Lcom/kannova/app/GracefulClose399$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0, v1}, Lcom/kannova/app/GracefulClose399$$ExternalSyntheticLambda1;-><init>(J)V

    invoke-virtual {p0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 37
    return-void

    .line 33
    :cond_47
    :goto_47
    return-void
.end method

.method static synthetic lambda$0(J)V
    .registers 2

    .line 36
    invoke-static {p0, p1}, Lcom/kannova/app/GracefulClose399;->shutdown(J)V

    return-void
.end method

.method static synthetic lambda$1(Lorg/mozilla/geckoview/GeckoRuntime$Delegate;J)V
    .registers 6

    .line 98
    if-eqz p0, :cond_5

    invoke-interface {p0}, Lorg/mozilla/geckoview/GeckoRuntime$Delegate;->onShutdown()V

    .line 99
    :cond_5
    const-string p0, "Gecko native exit confirmed"

    const-string v0, "KannovaClose"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    sget-boolean p0, Lcom/kannova/app/GracefulClose399;->shutdownPending:Z

    if-eqz p0, :cond_2a

    sget-wide v1, Lcom/kannova/app/GracefulClose399;->generation:J

    cmp-long p0, v1, p1

    if-nez p0, :cond_2a

    sget-object p0, Lcom/kannova/app/GracefulClose399;->live:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2a

    .line 101
    const-string p0, "Graceful shutdown complete"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p0

    invoke-static {p0}, Landroid/os/Process;->killProcess(I)V

    .line 106
    :cond_2a
    return-void
.end method

.method static register(Lcom/kannova/app/MainActivity;)V
    .registers 5

    .line 22
    sget-wide v0, Lcom/kannova/app/GracefulClose399;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/kannova/app/GracefulClose399;->generation:J

    .line 23
    sget-object v0, Lcom/kannova/app/GracefulClose399;->live:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getTaskId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    return-void
.end method

.method static request(Lcom/kannova/app/MainActivity;)V
    .registers 5

    .line 39
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_4b

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_4b

    .line 40
    :cond_d
    sget-object v0, Lcom/kannova/app/GracefulClose399;->live:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    invoke-static {p0}, Lcom/kannova/app/GracefulClose399;->register(Lcom/kannova/app/MainActivity;)V

    .line 41
    :cond_18
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getTaskId()I

    move-result v0

    .line 42
    sget-object v1, Lcom/kannova/app/GracefulClose399;->closing:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    const-string v0, "Close requested; waiting for current work."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 43
    :cond_2e
    new-instance v1, Lcom/kannova/app/GracefulClose399$Request;

    invoke-direct {v1, p0, v0}, Lcom/kannova/app/GracefulClose399$Request;-><init>(Lcom/kannova/app/MainActivity;I)V

    .line 44
    sget-object v2, Lcom/kannova/app/GracefulClose399;->closing:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    invoke-static {v0}, Lcom/kannova/app/GracefulClose399;->busy(I)Z

    move-result v0

    if-eqz v0, :cond_47

    const-string v0, "Waiting for active extension setup before closing."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 46
    :cond_47
    invoke-virtual {v1}, Lcom/kannova/app/GracefulClose399$Request;->poll()V

    .line 47
    return-void

    .line 39
    :cond_4b
    :goto_4b
    return-void
.end method

.method private static shutdown(J)V
    .registers 6

    .line 91
    const-string v0, "KannovaClose"

    sget-wide v1, Lcom/kannova/app/GracefulClose399;->generation:J

    cmp-long v1, v1, p0

    if-nez v1, :cond_3f

    sget-object v1, Lcom/kannova/app/GracefulClose399;->live:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3f

    sget-boolean v1, Lcom/kannova/app/GracefulClose399;->shutdownPending:Z

    if-eqz v1, :cond_15

    goto :goto_3f

    .line 92
    :cond_15
    sget-object v1, Lcom/kannova/app/GeckoBrowser;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 93
    if-nez v1, :cond_1a

    return-void

    .line 95
    :cond_1a
    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoRuntime;->getDelegate()Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

    move-result-object v2

    .line 96
    const/4 v3, 0x1

    sput-boolean v3, Lcom/kannova/app/GracefulClose399;->shutdownPending:Z

    .line 97
    new-instance v3, Lcom/kannova/app/GracefulClose399$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2, p0, p1}, Lcom/kannova/app/GracefulClose399$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoRuntime$Delegate;J)V

    invoke-virtual {v1, v3}, Lorg/mozilla/geckoview/GeckoRuntime;->setDelegate(Lorg/mozilla/geckoview/GeckoRuntime$Delegate;)V

    .line 108
    :try_start_29
    const-string p0, "All browser Activities cleaned up; requesting Gecko shutdown"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoRuntime;->shutdown()V
    :try_end_31
    .catch Ljava/lang/RuntimeException; {:try_start_29 .. :try_end_31} :catch_32

    .line 110
    goto :goto_3e

    :catch_32
    move-exception p0

    .line 111
    const/4 p1, 0x0

    sput-boolean p1, Lcom/kannova/app/GracefulClose399;->shutdownPending:Z

    .line 112
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoRuntime;->setDelegate(Lorg/mozilla/geckoview/GeckoRuntime$Delegate;)V

    .line 113
    const-string p1, "Gecko shutdown request rejected"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 115
    :goto_3e
    return-void

    .line 91
    :cond_3f
    :goto_3f
    return-void
.end method
