.class final Lcom/kannova/app/MediaRecovery399;
.super Ljava/lang/Object;
.source "MediaRecovery399.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/MediaRecovery399$Task;
    }
.end annotation


# static fields
.field static final LIMIT:J = 0x80000000L

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAX_TIME:J = 0x1499700L

.field static final RESERVE:J = 0x4000000L

.field private static final TEMP_DIR:Ljava/lang/String; = "kannova-recovery-v1"

.field private static final cleanedDirs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final pending:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/kannova/app/MediaRecovery399$Task;",
            ">;"
        }
    .end annotation
.end field

.field private static final pool:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static serial:J


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 34
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/kannova/app/MediaRecovery399;->LOCK:Ljava/lang/Object;

    .line 35
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/kannova/app/MediaRecovery399;->pending:Ljava/util/Map;

    .line 36
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/kannova/app/MediaRecovery399;->serial:J

    .line 37
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/kannova/app/MediaRecovery399;->cleanedDirs:Ljava/util/Set;

    .line 38
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 39
    new-instance v7, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v1, 0x2

    invoke-direct {v7, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/kannova/app/MediaRecovery399$$ExternalSyntheticLambda1;

    invoke-direct {v8}, Lcom/kannova/app/MediaRecovery399$$ExternalSyntheticLambda1;-><init>()V

    .line 38
    const/4 v2, 0x1

    const/4 v3, 0x1

    const-wide/16 v4, 0x14

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v0, Lcom/kannova/app/MediaRecovery399;->pool:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 40
    sget-object v0, Lcom/kannova/app/MediaRecovery399;->pool:Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kannova/app/MainActivity;Ljava/lang/String;Z)Z
    .registers 3

    .line 72
    invoke-static {p0, p1, p2}, Lcom/kannova/app/MediaRecovery399;->localEligible(Lcom/kannova/app/MainActivity;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1(Lcom/kannova/app/MainActivity;)Landroid/net/Network;
    .registers 1

    .line 46
    invoke-static {p0}, Lcom/kannova/app/MediaRecovery399;->eligible(Lcom/kannova/app/MainActivity;)Landroid/net/Network;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2()Ljava/lang/Object;
    .registers 1

    .line 34
    sget-object v0, Lcom/kannova/app/MediaRecovery399;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$3()Ljava/util/Map;
    .registers 1

    .line 35
    sget-object v0, Lcom/kannova/app/MediaRecovery399;->pending:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$4(Lcom/kannova/app/MainActivity;)Ljava/io/File;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 191
    invoke-static {p0}, Lcom/kannova/app/MediaRecovery399;->directory(Lcom/kannova/app/MainActivity;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static allowed(Lcom/kannova/app/MainActivity;)Z
    .registers 2

    .line 43
    if-eqz p0, :cond_14

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_14

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_14

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result p0

    if-nez p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method static append(Lcom/kannova/app/Downloads;Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/kannova/app/Downloads;",
            "Ljava/util/List<",
            "Lcom/kannova/app/Downloads$Item;",
            ">;)V"
        }
    .end annotation

    .line 158
    iget-object v0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 159
    :cond_9
    sget-object v0, Lcom/kannova/app/MediaRecovery399;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 160
    :try_start_c
    sget-object v1, Lcom/kannova/app/MediaRecovery399;->pending:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_16
    :goto_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1e

    .line 159
    monitor-exit v0

    .line 169
    return-void

    .line 160
    :cond_1e
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/kannova/app/MediaRecovery399$Task;

    .line 161
    iget-object v3, v2, Lcom/kannova/app/MediaRecovery399$Task;->owner:Lcom/kannova/app/Downloads;

    if-ne v3, p0, :cond_16

    iget-boolean v3, v2, Lcom/kannova/app/MediaRecovery399$Task;->cancelled:Z

    if-eqz v3, :cond_2d

    goto :goto_16

    .line 162
    :cond_2d
    new-instance v3, Lcom/kannova/app/Downloads$Item;

    invoke-direct {v3}, Lcom/kannova/app/Downloads$Item;-><init>()V

    .line 163
    iget-wide v4, v2, Lcom/kannova/app/MediaRecovery399$Task;->id:J

    iput-wide v4, v3, Lcom/kannova/app/Downloads$Item;->id:J

    iget-object v4, v2, Lcom/kannova/app/MediaRecovery399$Task;->title:Ljava/lang/String;

    iput-object v4, v3, Lcom/kannova/app/Downloads$Item;->title:Ljava/lang/String;

    iget-object v4, v2, Lcom/kannova/app/MediaRecovery399$Task;->requestedMime:Ljava/lang/String;

    iput-object v4, v3, Lcom/kannova/app/Downloads$Item;->mime:Ljava/lang/String;

    .line 164
    iget-boolean v4, v2, Lcom/kannova/app/MediaRecovery399$Task;->running:Z

    if-eqz v4, :cond_44

    const/4 v4, 0x2

    goto :goto_45

    :cond_44
    const/4 v4, 0x1

    :goto_45
    iput v4, v3, Lcom/kannova/app/Downloads$Item;->status:I

    .line 165
    iget-wide v4, v2, Lcom/kannova/app/MediaRecovery399$Task;->bytes:J

    iput-wide v4, v3, Lcom/kannova/app/Downloads$Item;->bytes:J

    iget-wide v4, v2, Lcom/kannova/app/MediaRecovery399$Task;->total:J

    iput-wide v4, v3, Lcom/kannova/app/Downloads$Item;->total:J

    .line 166
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 159
    :catchall_53
    move-exception p0

    monitor-exit v0
    :try_end_55
    .catchall {:try_start_c .. :try_end_55} :catchall_53

    throw p0
.end method

.method static cancel(Lcom/kannova/app/Downloads;Lcom/kannova/app/Downloads$Item;)Z
    .registers 6

    .line 172
    iget-wide v0, p1, Lcom/kannova/app/Downloads$Item;->id:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 173
    :cond_a
    sget-object v0, Lcom/kannova/app/MediaRecovery399;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 174
    :try_start_d
    sget-object v1, Lcom/kannova/app/MediaRecovery399;->pending:Ljava/util/Map;

    iget-wide v2, p1, Lcom/kannova/app/Downloads$Item;->id:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/kannova/app/MediaRecovery399$Task;

    .line 175
    if-eqz p1, :cond_24

    iget-object v1, p1, Lcom/kannova/app/MediaRecovery399$Task;->owner:Lcom/kannova/app/Downloads;

    if-ne v1, p0, :cond_24

    invoke-static {p1}, Lcom/kannova/app/MediaRecovery399;->cancelLocked(Lcom/kannova/app/MediaRecovery399$Task;)V

    .line 173
    :cond_24
    monitor-exit v0

    .line 177
    const/4 p0, 0x1

    return p0

    .line 173
    :catchall_27
    move-exception p0

    monitor-exit v0
    :try_end_29
    .catchall {:try_start_d .. :try_end_29} :catchall_27

    throw p0
.end method

.method private static cancelLocked(Lcom/kannova/app/MediaRecovery399$Task;)V
    .registers 4

    .line 185
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kannova/app/MediaRecovery399$Task;->cancelled:Z

    .line 186
    sget-object v0, Lcom/kannova/app/MediaRecovery399;->pool:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ThreadPoolExecutor;->remove(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_16

    sget-object v0, Lcom/kannova/app/MediaRecovery399;->pending:Ljava/util/Map;

    iget-wide v1, p0, Lcom/kannova/app/MediaRecovery399$Task;->id:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    :cond_16
    return-void
.end method

.method static cancelOwner(Lcom/kannova/app/MainActivity;)V
    .registers 5

    .line 180
    sget-object v0, Lcom/kannova/app/MediaRecovery399;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 181
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Lcom/kannova/app/MediaRecovery399;->pending:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_12
    :goto_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1a

    .line 180
    monitor-exit v0

    .line 183
    return-void

    .line 181
    :cond_1a
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/kannova/app/MediaRecovery399$Task;

    iget-object v3, v2, Lcom/kannova/app/MediaRecovery399$Task;->owner:Lcom/kannova/app/Downloads;

    iget-object v3, v3, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    if-ne v3, p0, :cond_12

    invoke-static {v2}, Lcom/kannova/app/MediaRecovery399;->cancelLocked(Lcom/kannova/app/MediaRecovery399$Task;)V

    goto :goto_12

    .line 180
    :catchall_2a
    move-exception p0

    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_2a

    throw p0
.end method

.method static cleanupOnOpen(Lcom/kannova/app/MainActivity;)V
    .registers 4

    .line 209
    invoke-static {p0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 210
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 211
    if-eqz v0, :cond_22

    new-instance v1, Ljava/io/File;

    const-string v2, "kannova-recovery-v1"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 212
    :try_start_1b
    invoke-static {p0}, Lcom/kannova/app/MediaRecovery399;->directory(Lcom/kannova/app/MainActivity;)Ljava/io/File;
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1e} :catch_21
    .catch Ljava/lang/RuntimeException; {:try_start_1b .. :try_end_1e} :catch_1f

    goto :goto_22

    :catch_1f
    move-exception p0

    goto :goto_22

    :catch_21
    move-exception p0

    .line 215
    :cond_22
    :goto_22
    return-void
.end method

.method private static directory(Lcom/kannova/app/MainActivity;)Ljava/io/File;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 192
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 193
    if-eqz p0, :cond_76

    .line 194
    new-instance v0, Ljava/io/File;

    const-string v1, "kannova-recovery-v1"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 195
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_2a

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_2a

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_22

    goto :goto_2a

    :cond_22
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Cannot create download storage"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 196
    :cond_2a
    :goto_2a
    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6e

    .line 197
    sget-object p0, Lcom/kannova/app/MediaRecovery399;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 198
    :try_start_3f
    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    .line 199
    sget-object v2, Lcom/kannova/app/MediaRecovery399;->cleanedDirs:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_69

    .line 200
    new-instance v1, Lcom/kannova/app/MediaRecovery399$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/kannova/app/MediaRecovery399$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v1

    .line 201
    if-eqz v1, :cond_69

    array-length v2, v1

    const/4 v3, 0x0

    :goto_58
    if-lt v3, v2, :cond_5b

    goto :goto_69

    :cond_5b
    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_66

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    :cond_66
    add-int/lit8 v3, v3, 0x1

    goto :goto_58

    .line 197
    :cond_69
    :goto_69
    monitor-exit p0

    .line 204
    return-object v0

    .line 197
    :catchall_6b
    move-exception v0

    monitor-exit p0
    :try_end_6d
    .catchall {:try_start_3f .. :try_end_6d} :catchall_6b

    throw v0

    .line 196
    :cond_6e
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid storage"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 193
    :cond_76
    new-instance p0, Ljava/io/IOException;

    const-string v0, "No app download storage"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static eligible(Lcom/kannova/app/MainActivity;)Landroid/net/Network;
    .registers 5

    .line 47
    invoke-static {p0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 49
    :cond_8
    :try_start_8
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    .line 50
    if-eqz p0, :cond_7f

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->isActiveNetworkMetered()Z

    move-result v0

    if-nez v0, :cond_7f

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getDefaultProxy()Landroid/net/ProxyInfo;

    move-result-object v0

    if-eqz v0, :cond_1f

    goto :goto_7f

    .line 51
    :cond_1f
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    if-nez v0, :cond_26

    return-object v1

    .line 52
    :cond_26
    invoke-virtual {p0, v0}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v2

    .line 53
    invoke-virtual {p0, v0}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object p0

    .line 54
    if-eqz v2, :cond_7e

    if-eqz p0, :cond_7e

    invoke-virtual {p0}, Landroid/net/LinkProperties;->getHttpProxy()Landroid/net/ProxyInfo;

    move-result-object p0

    if-nez p0, :cond_7e

    const/4 p0, 0x1

    invoke-virtual {v2, p0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p0

    if-eqz p0, :cond_7e

    .line 55
    const/4 p0, 0x4

    invoke-virtual {v2, p0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p0

    if-nez p0, :cond_7e

    const/16 p0, 0xf

    invoke-virtual {v2, p0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-eqz p0, :cond_7e

    .line 56
    const/16 p0, 0xc

    invoke-virtual {v2, p0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-eqz p0, :cond_7e

    const/16 p0, 0x10

    invoke-virtual {v2, p0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-nez p0, :cond_7e

    .line 57
    const/16 p0, 0xb

    invoke-virtual {v2, p0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-nez p0, :cond_67

    goto :goto_7e

    .line 58
    :cond_67
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt p0, v3, :cond_76

    const/16 p0, 0x12

    invoke-virtual {v2, p0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-nez p0, :cond_76

    return-object v1

    .line 60
    :cond_76
    invoke-static {}, Ljava/net/CookieHandler;->getDefault()Ljava/net/CookieHandler;

    move-result-object p0
    :try_end_7a
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_7a} :catch_80

    if-eqz p0, :cond_7d

    return-object v1

    .line 61
    :cond_7d
    return-object v0

    .line 57
    :cond_7e
    :goto_7e
    return-object v1

    .line 50
    :cond_7f
    :goto_7f
    return-object v1

    .line 62
    :catch_80
    move-exception p0

    return-object v1
.end method

.method static export(Lcom/kannova/app/Downloads;JLandroid/net/Uri;)V
    .registers 22

    .line 125
    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-object/from16 v0, p3

    iget-object v4, v1, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v4}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v4

    if-eqz v4, :cond_12c

    if-eqz v0, :cond_12c

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gez v6, :cond_18

    goto/16 :goto_12c

    .line 128
    :cond_18
    const/4 v6, 0x0

    :try_start_19
    iget-object v7, v1, Lcom/kannova/app/Downloads;->dm:Landroid/app/DownloadManager;

    new-instance v8, Landroid/app/DownloadManager$Query;

    invoke-direct {v8}, Landroid/app/DownloadManager$Query;-><init>()V

    const/4 v9, 0x1

    new-array v9, v9, [J

    const/4 v10, 0x0

    aput-wide v2, v9, v10

    invoke-virtual {v8, v9}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v7
    :try_end_2e
    .catchall {:try_start_19 .. :try_end_2e} :catchall_119

    .line 129
    if-eqz v7, :cond_109

    :try_start_30
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v8

    if-eqz v8, :cond_109

    const-string v8, "status"

    invoke-interface {v7, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {v7, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    const/16 v9, 0x8

    if-ne v8, v9, :cond_109

    .line 131
    const-string v8, "total_size"

    invoke-interface {v7, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {v7, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8
    :try_end_4e
    .catchall {:try_start_30 .. :try_end_4e} :catchall_111

    .line 132
    if-eqz v7, :cond_53

    :try_start_50
    invoke-interface {v7}, Landroid/database/Cursor;->close()V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_119

    .line 133
    :cond_53
    :try_start_53
    iget-object v7, v1, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v7}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v7
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_59} :catch_123

    const-string v11, "Export cancelled"

    if-eqz v7, :cond_103

    .line 134
    :try_start_5d
    new-instance v7, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    iget-object v12, v1, Lcom/kannova/app/Downloads;->dm:Landroid/app/DownloadManager;

    invoke-virtual {v12, v2, v3}, Landroid/app/DownloadManager;->openDownloadedFile(J)Landroid/os/ParcelFileDescriptor;

    move-result-object v2

    invoke-direct {v7, v2}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_68
    .catchall {:try_start_5d .. :try_end_68} :catchall_f8

    .line 135
    :try_start_68
    iget-object v2, v1, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v2}, Lcom/kannova/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "w"

    invoke-virtual {v2, v0, v3}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v2
    :try_end_74
    .catchall {:try_start_68 .. :try_end_74} :catchall_ea

    .line 136
    if-eqz v2, :cond_dc

    .line 137
    const/high16 v0, 0x10000

    :try_start_78
    new-array v0, v0, [B

    .line 138
    nop

    .line 140
    move-wide v12, v4

    :goto_7c
    invoke-virtual {v7, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v14, -0x1

    if-ne v3, v14, :cond_ae

    .line 147
    iget-object v0, v1, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v0
    :try_end_89
    .catchall {:try_start_78 .. :try_end_89} :catchall_d9

    if-eqz v0, :cond_a6

    cmp-long v0, v8, v4

    if-ltz v0, :cond_93

    cmp-long v0, v12, v8

    if-nez v0, :cond_a6

    .line 149
    :cond_93
    if-eqz v2, :cond_98

    :try_start_95
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_98
    .catchall {:try_start_95 .. :try_end_98} :catchall_ea

    :cond_98
    :try_start_98
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_9b
    .catchall {:try_start_98 .. :try_end_9b} :catchall_f8

    .line 155
    iget-object v0, v1, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    new-instance v2, Lcom/kannova/app/MediaRecovery399$$ExternalSyntheticLambda2;

    invoke-direct {v2, v1}, Lcom/kannova/app/MediaRecovery399$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/Downloads;)V

    invoke-virtual {v0, v2}, Lcom/kannova/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 156
    return-void

    .line 148
    :cond_a6
    :try_start_a6
    new-instance v0, Ljava/io/IOException;

    const-string v3, "Incomplete export"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 141
    :cond_ae
    iget-object v14, v1, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v14}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v14

    if-eqz v14, :cond_d3

    .line 142
    if-nez v3, :cond_b9

    goto :goto_7c

    .line 143
    :cond_b9
    cmp-long v14, v8, v4

    if-ltz v14, :cond_cd

    int-to-long v14, v3

    sub-long v16, v8, v12

    cmp-long v14, v14, v16

    if-gtz v14, :cond_c5

    goto :goto_cd

    :cond_c5
    new-instance v0, Ljava/io/IOException;

    const-string v3, "Source exceeds reported length"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 144
    :cond_cd
    :goto_cd
    invoke-virtual {v2, v0, v10, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 145
    int-to-long v14, v3

    add-long/2addr v12, v14

    goto :goto_7c

    .line 141
    :cond_d3
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v11}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 149
    :catchall_d9
    move-exception v0

    move-object v6, v0

    goto :goto_e4

    .line 136
    :cond_dc
    new-instance v0, Ljava/io/IOException;

    const-string v3, "No output stream"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_e4
    .catchall {:try_start_a6 .. :try_end_e4} :catchall_d9

    .line 149
    :goto_e4
    if-eqz v2, :cond_e9

    :try_start_e6
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    :cond_e9
    throw v6
    :try_end_ea
    .catchall {:try_start_e6 .. :try_end_ea} :catchall_ea

    :catchall_ea
    move-exception v0

    if-eqz v6, :cond_f3

    if-eq v6, v0, :cond_f4

    :try_start_ef
    invoke-virtual {v6, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_f4

    :cond_f3
    move-object v6, v0

    :cond_f4
    :goto_f4
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    throw v6
    :try_end_f8
    .catchall {:try_start_ef .. :try_end_f8} :catchall_f8

    :catchall_f8
    move-exception v0

    if-eqz v6, :cond_101

    if-eq v6, v0, :cond_102

    :try_start_fd
    invoke-virtual {v6, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_102

    :cond_101
    move-object v6, v0

    :cond_102
    :goto_102
    throw v6

    .line 133
    :cond_103
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v11}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_109
    .catch Ljava/lang/Exception; {:try_start_fd .. :try_end_109} :catch_123

    .line 130
    :cond_109
    :try_start_109
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Source is not a completed download"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_111
    .catchall {:try_start_109 .. :try_end_111} :catchall_111

    .line 132
    :catchall_111
    move-exception v0

    move-object v6, v0

    if-eqz v7, :cond_118

    :try_start_115
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    :cond_118
    throw v6
    :try_end_119
    .catchall {:try_start_115 .. :try_end_119} :catchall_119

    :catchall_119
    move-exception v0

    if-eqz v6, :cond_122

    if-eq v6, v0, :cond_121

    :try_start_11e
    invoke-virtual {v6, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_121
    move-object v0, v6

    :cond_122
    throw v0
    :try_end_123
    .catch Ljava/lang/Exception; {:try_start_11e .. :try_end_123} :catch_123

    .line 150
    :catch_123
    move-exception v0

    .line 151
    iget-object v0, v1, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Export failed. Review any partial file at the selected destination."

    invoke-static {v0, v1}, Lcom/kannova/app/MediaRecovery399;->tell(Lcom/kannova/app/MainActivity;Ljava/lang/String;)V

    .line 152
    return-void

    .line 125
    :cond_12c
    :goto_12c
    return-void
.end method

.method static synthetic lambda$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 39
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "kannova-explicit-save"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic lambda$1(Lcom/kannova/app/MainActivity;Ljava/lang/String;)V
    .registers 3

    .line 119
    invoke-static {p0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method static synthetic lambda$2(Lcom/kannova/app/Downloads;)V
    .registers 2

    .line 155
    iget-object v0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object p0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "Export complete."

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    :cond_f
    return-void
.end method

.method static synthetic lambda$3(Ljava/io/File;Ljava/lang/String;)Z
    .registers 2

    .line 200
    const-string p0, ".k399part"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static localEligible(Lcom/kannova/app/MainActivity;Ljava/lang/String;Z)Z
    .registers 6

    .line 73
    const/4 v0, 0x0

    if-nez p2, :cond_9b

    invoke-static {p0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result p2

    if-nez p2, :cond_b

    goto/16 :goto_9b

    .line 75
    :cond_b
    :try_start_b
    new-instance p2, Ljava/net/URI;

    invoke-direct {p2, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 76
    invoke-virtual {p2}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p1

    .line 77
    const-string v1, "https"

    invoke-virtual {p2}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_98

    invoke-virtual {p2}, Ljava/net/URI;->getUserInfo()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_98

    .line 78
    const-string v1, "127.0.0.1"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_37

    const-string v1, "[::1]"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_37

    goto :goto_98

    .line 79
    :cond_37
    const-string p1, "connectivity"

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    .line 80
    if-eqz p0, :cond_97

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object p1

    if-nez p1, :cond_97

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getBoundNetworkForProcess()Landroid/net/Network;

    move-result-object p1

    if-nez p1, :cond_97

    .line 81
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getDefaultProxy()Landroid/net/ProxyInfo;

    move-result-object p1

    if-nez p1, :cond_97

    invoke-static {}, Ljava/net/CookieHandler;->getDefault()Ljava/net/CookieHandler;

    move-result-object p1

    if-eqz p1, :cond_5a

    goto :goto_97

    .line 82
    :cond_5a
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object p0

    .line 83
    if-eqz p0, :cond_96

    array-length p0, p0

    if-eqz p0, :cond_64

    goto :goto_96

    .line 84
    :cond_64
    invoke-static {}, Ljava/net/ProxySelector;->getDefault()Ljava/net/ProxySelector;

    move-result-object p0

    .line 85
    if-eqz p0, :cond_94

    .line 86
    invoke-virtual {p0, p2}, Ljava/net/ProxySelector;->select(Ljava/net/URI;)Ljava/util/List;

    move-result-object p0

    .line 87
    if-eqz p0, :cond_93

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_77

    goto :goto_93

    .line 88
    :cond_77
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_7b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_82

    goto :goto_94

    :cond_82
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/net/Proxy;

    if-eqz p1, :cond_92

    invoke-virtual {p1}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object p1

    sget-object p2, Ljava/net/Proxy$Type;->DIRECT:Ljava/net/Proxy$Type;
    :try_end_90
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_90} :catch_99

    if-eq p1, p2, :cond_7b

    :cond_92
    return v0

    .line 87
    :cond_93
    :goto_93
    return v0

    .line 90
    :cond_94
    :goto_94
    const/4 p0, 0x1

    return p0

    .line 83
    :cond_96
    :goto_96
    return v0

    .line 81
    :cond_97
    :goto_97
    return v0

    .line 78
    :cond_98
    :goto_98
    return v0

    .line 91
    :catch_99
    move-exception p0

    return v0

    .line 73
    :cond_9b
    :goto_9b
    return v0
.end method

.method static normalize(Lcom/kannova/app/Downloads$Item;)V
    .registers 6

    .line 122
    iget v0, p0, Lcom/kannova/app/Downloads$Item;->status:I

    iget-wide v1, p0, Lcom/kannova/app/Downloads$Item;->bytes:J

    iget-wide v3, p0, Lcom/kannova/app/Downloads$Item;->total:J

    invoke-static {v0, v1, v2, v3, v4}, Lcom/kannova/app/MediaFormat399;->completeDisplay(IJJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/kannova/app/Downloads$Item;->bytes:J

    .line 123
    return-void
.end method

.method private static tell(Lcom/kannova/app/MainActivity;Ljava/lang/String;)V
    .registers 3

    .line 119
    new-instance v0, Lcom/kannova/app/MediaRecovery399$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/kannova/app/MediaRecovery399$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/kannova/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 120
    return-void
.end method

.method static tryStart(Lcom/kannova/app/Downloads;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 98
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, p3, v0}, Lcom/kannova/app/MediaRecovery399;->tryStart(Lcom/kannova/app/Downloads;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static tryStart(Lcom/kannova/app/Downloads;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 21

    .line 101
    move-object/from16 v0, p1

    move-object/from16 v8, p3

    move-object/from16 v2, p0

    iget-object v10, v2, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    .line 102
    invoke-static {v10}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v1

    const/4 v11, 0x1

    if-nez v1, :cond_10

    return v11

    .line 103
    :cond_10
    invoke-static/range {p1 .. p1}, Lcom/kannova/app/MediaPolicy;->https(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_99

    invoke-static/range {p1 .. p1}, Lcom/kannova/app/MediaPolicy;->restricted(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_99

    invoke-static {v0, v8}, Lcom/kannova/app/MediaPolicy;->directMedia(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_25

    goto/16 :goto_99

    .line 104
    :cond_25
    invoke-static {v0, v8}, Lcom/kannova/app/MediaFormat399;->directCompatible(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2c

    return v3

    .line 105
    :cond_2c
    invoke-static {v10}, Lcom/kannova/app/MediaRecovery399;->eligible(Lcom/kannova/app/MainActivity;)Landroid/net/Network;

    move-result-object v4

    .line 106
    if-nez v4, :cond_3b

    move/from16 v9, p4

    invoke-static {v10, v0, v9}, Lcom/kannova/app/MediaRecovery399;->localEligible(Lcom/kannova/app/MainActivity;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_3d

    return v3

    :cond_3b
    move/from16 v9, p4

    .line 107
    :cond_3d
    sget-object v12, Lcom/kannova/app/MediaRecovery399;->LOCK:Ljava/lang/Object;

    monitor-enter v12

    .line 108
    :try_start_40
    sget-object v1, Lcom/kannova/app/MediaRecovery399;->pending:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/4 v3, 0x3

    if-lt v1, v3, :cond_50

    const-string v0, "Download queue full. Try again after another download finishes."

    invoke-static {v10, v0}, Lcom/kannova/app/MediaRecovery399;->tell(Lcom/kannova/app/MainActivity;Ljava/lang/String;)V

    monitor-exit v12

    return v11

    .line 109
    :cond_50
    new-instance v13, Lcom/kannova/app/MediaRecovery399$Task;

    sget-wide v5, Lcom/kannova/app/MediaRecovery399;->serial:J

    const-wide/16 v14, 0x1

    sub-long v14, v5, v14

    sput-wide v14, Lcom/kannova/app/MediaRecovery399;->serial:J

    invoke-static/range {p2 .. p2}, Lcom/kannova/app/MediaPolicy;->filename(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object v1, v13

    move-object/from16 v2, p0

    move-object v3, v4

    move-wide v4, v5

    move-object/from16 v6, p1

    move-object/from16 v8, p3

    move/from16 v9, p4

    invoke-direct/range {v1 .. v9}, Lcom/kannova/app/MediaRecovery399$Task;-><init>(Lcom/kannova/app/Downloads;Landroid/net/Network;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 110
    sget-object v0, Lcom/kannova/app/MediaRecovery399;->pending:Ljava/util/Map;

    iget-wide v1, v13, Lcom/kannova/app/MediaRecovery399$Task;->id:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_77
    .catchall {:try_start_40 .. :try_end_77} :catchall_96

    .line 111
    :try_start_77
    sget-object v0, Lcom/kannova/app/MediaRecovery399;->pool:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0, v13}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_7c
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_77 .. :try_end_7c} :catch_83
    .catchall {:try_start_77 .. :try_end_7c} :catchall_96

    .line 107
    :try_start_7c
    monitor-exit v12
    :try_end_7d
    .catchall {:try_start_7c .. :try_end_7d} :catchall_96

    .line 114
    const-string v0, "Direct media download queued. Keep Kannova open until it completes."

    invoke-static {v10, v0}, Lcom/kannova/app/MediaRecovery399;->tell(Lcom/kannova/app/MainActivity;Ljava/lang/String;)V

    .line 115
    return v11

    .line 112
    :catch_83
    move-exception v0

    :try_start_84
    sget-object v0, Lcom/kannova/app/MediaRecovery399;->pending:Ljava/util/Map;

    iget-wide v1, v13, Lcom/kannova/app/MediaRecovery399$Task;->id:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Download queue full."

    invoke-static {v10, v0}, Lcom/kannova/app/MediaRecovery399;->tell(Lcom/kannova/app/MainActivity;Ljava/lang/String;)V

    monitor-exit v12

    return v11

    .line 107
    :catchall_96
    move-exception v0

    monitor-exit v12
    :try_end_98
    .catchall {:try_start_84 .. :try_end_98} :catchall_96

    throw v0

    .line 103
    :cond_99
    :goto_99
    return v3
.end method
