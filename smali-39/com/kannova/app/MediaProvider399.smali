.class final Lcom/kannova/app/MediaProvider399;
.super Ljava/lang/Object;
.source "MediaProvider399.java"


# static fields
.field private static final work:Ljava/util/concurrent/ThreadPoolExecutor;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 18
    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 19
    new-instance v6, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v0, 0x4

    invoke-direct {v6, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    new-instance v7, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda0;

    invoke-direct {v7}, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda0;-><init>()V

    .line 18
    const/4 v1, 0x1

    const/4 v2, 0x1

    const-wide/16 v3, 0xf

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v8, Lcom/kannova/app/MediaProvider399;->work:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 20
    sget-object v0, Lcom/kannova/app/MediaProvider399;->work:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static export(Lcom/kannova/app/Downloads;JLandroid/net/Uri;)V
    .registers 6

    .line 88
    iget-object v0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_22

    if-eqz p3, :cond_22

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_11

    goto :goto_22

    .line 89
    :cond_11
    new-instance v0, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/Downloads;JLandroid/net/Uri;)V

    invoke-static {v0}, Lcom/kannova/app/MediaProvider399;->submit(Ljava/lang/Runnable;)Z

    move-result p1

    if-nez p1, :cond_21

    const-string p1, "Download service busy. Reopen export when ready."

    invoke-static {p0, p1}, Lcom/kannova/app/MediaProvider399;->tell(Lcom/kannova/app/Downloads;Ljava/lang/String;)V

    .line 90
    :cond_21
    return-void

    .line 88
    :cond_22
    :goto_22
    return-void
.end method

.method static items(Lcom/kannova/app/Downloads;)Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/kannova/app/Downloads;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/kannova/app/Downloads$Item;",
            ">;"
        }
    .end annotation

    .line 83
    iget-object v0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_e

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 84
    :cond_e
    :try_start_e
    invoke-static {p0}, Lcom/kannova/app/MediaProvider399;->snapshot(Lcom/kannova/app/Downloads;)Ljava/util/ArrayList;

    move-result-object p0
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_12} :catch_13

    return-object p0

    .line 85
    :catch_13
    move-exception v0

    const-string v0, "Download list unavailable."

    invoke-static {p0, v0}, Lcom/kannova/app/MediaProvider399;->tell(Lcom/kannova/app/Downloads;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0, v0}, Lcom/kannova/app/MediaRecovery399;->append(Lcom/kannova/app/Downloads;Ljava/util/List;)V

    return-object v0
.end method

.method static synthetic lambda$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 19
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "kannova-download-provider"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic lambda$1(Lcom/kannova/app/Downloads;Ljava/lang/String;)V
    .registers 3

    .line 25
    iget-object v0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object p0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method static synthetic lambda$2(Lcom/kannova/app/Downloads;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 9

    .line 32
    iget-object v0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 34
    :cond_9
    :try_start_9
    invoke-static {p0, p1, p2, p3, p4}, Lcom/kannova/app/MediaRecovery399;->tryStart(Lcom/kannova/app/Downloads;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_10

    return-void

    .line 35
    :cond_10
    iget-object v0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_19

    return-void

    .line 36
    :cond_19
    new-instance v0, Landroid/app/DownloadManager$Request;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    .line 37
    invoke-virtual {v0, p2}, Landroid/app/DownloadManager$Request;->setTitle(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    .line 38
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/app/DownloadManager$Request;->setNotificationVisibility(I)Landroid/app/DownloadManager$Request;

    .line 39
    if-eqz p3, :cond_34

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_34

    invoke-virtual {v0, p3}, Landroid/app/DownloadManager$Request;->setMimeType(Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 40
    :cond_34
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/app/DownloadManager$Request;->setAllowedOverRoaming(Z)Landroid/app/DownloadManager$Request;

    .line 41
    if-eqz p4, :cond_41

    .line 42
    const/4 p3, 0x2

    invoke-virtual {v0, p3}, Landroid/app/DownloadManager$Request;->setAllowedNetworkTypes(I)Landroid/app/DownloadManager$Request;

    .line 43
    invoke-virtual {v0, p1}, Landroid/app/DownloadManager$Request;->setAllowedOverMetered(Z)Landroid/app/DownloadManager$Request;

    .line 45
    :cond_41
    iget-object p3, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    sget-object p4, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    .line 46
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, p1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "-"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 45
    invoke-virtual {v0, p3, p4, p1}, Landroid/app/DownloadManager$Request;->setDestinationInExternalFilesDir(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 47
    iget-object p1, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {p1}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result p1

    if-nez p1, :cond_76

    return-void

    .line 48
    :cond_76
    iget-object p1, p0, Lcom/kannova/app/Downloads;->dm:Landroid/app/DownloadManager;

    invoke-virtual {p1, v0}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    move-result-wide p1

    .line 49
    const-wide/16 p3, 0x0

    cmp-long p1, p1, p3

    if-ltz p1, :cond_88

    .line 52
    const-string p1, "Download queued. View progress in Downloads."

    invoke-static {p0, p1}, Lcom/kannova/app/MediaProvider399;->tell(Lcom/kannova/app/Downloads;Ljava/lang/String;)V

    .line 53
    goto :goto_ab

    .line 49
    :cond_88
    new-instance p1, Ljava/io/IOException;

    const-string p2, "No download ID"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_90
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_90} :catch_90

    .line 53
    :catch_90
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Unable to start download: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/kannova/app/MediaProvider399;->tell(Lcom/kannova/app/Downloads;Ljava/lang/String;)V

    .line 54
    :goto_ab
    return-void
.end method

.method static synthetic lambda$3(Lcom/kannova/app/Downloads$Item;Lcom/kannova/app/Downloads$Item;)I
    .registers 4

    .line 79
    iget-wide v0, p1, Lcom/kannova/app/Downloads$Item;->id:J

    iget-wide p0, p0, Lcom/kannova/app/Downloads$Item;->id:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$4(Lcom/kannova/app/Downloads;JLandroid/net/Uri;)V
    .registers 4

    .line 89
    invoke-static {p0, p1, p2, p3}, Lcom/kannova/app/MediaRecovery399;->export(Lcom/kannova/app/Downloads;JLandroid/net/Uri;)V

    return-void
.end method

.method static save(Lcom/kannova/app/Downloads;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 12

    .line 28
    iget-object v0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 29
    :cond_9
    invoke-static {p1}, Lcom/kannova/app/MediaPolicy;->https(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-static {p1}, Lcom/kannova/app/MediaPolicy;->restricted(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_32

    .line 30
    :cond_16
    const-string v0, "Preparing download\u2026"

    invoke-static {p0, v0}, Lcom/kannova/app/MediaProvider399;->tell(Lcom/kannova/app/Downloads;Ljava/lang/String;)V

    .line 31
    new-instance v0, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda4;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/Downloads;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/kannova/app/MediaProvider399;->submit(Ljava/lang/Runnable;)Z

    move-result p1

    .line 54
    if-nez p1, :cond_31

    const-string p1, "Download service busy. Try again shortly."

    invoke-static {p0, p1}, Lcom/kannova/app/MediaProvider399;->tell(Lcom/kannova/app/Downloads;Ljava/lang/String;)V

    .line 55
    :cond_31
    return-void

    .line 29
    :cond_32
    :goto_32
    const-string p1, "Download URL unavailable."

    invoke-static {p0, p1}, Lcom/kannova/app/MediaProvider399;->tell(Lcom/kannova/app/Downloads;Ljava/lang/String;)V

    return-void
.end method

.method static snapshot(Lcom/kannova/app/Downloads;)Ljava/util/ArrayList;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/kannova/app/Downloads;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/kannova/app/Downloads$Item;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 59
    const/4 v1, 0x0

    :try_start_6
    iget-object v2, p0, Lcom/kannova/app/Downloads;->dm:Landroid/app/DownloadManager;

    new-instance v3, Landroid/app/DownloadManager$Query;

    invoke-direct {v3}, Landroid/app/DownloadManager$Query;-><init>()V

    invoke-virtual {v2, v3}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_b0

    .line 60
    if-eqz v2, :cond_a2

    .line 61
    :try_start_13
    const-string v3, "_id"

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 62
    const-string v4, "bytes_so_far"

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 63
    const-string v5, "total_size"

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    .line 64
    const-string v6, "status"

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 65
    const-string v7, "reason"

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    .line 66
    const-string v8, "title"

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    .line 67
    const-string v9, "media_type"

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    .line 68
    nop

    :goto_3e
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v10
    :try_end_42
    .catchall {:try_start_13 .. :try_end_42} :catchall_9f

    if-nez v10, :cond_55

    .line 77
    if-eqz v2, :cond_49

    :try_start_46
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_49
    .catchall {:try_start_46 .. :try_end_49} :catchall_b0

    .line 78
    :cond_49
    invoke-static {p0, v0}, Lcom/kannova/app/MediaRecovery399;->append(Lcom/kannova/app/Downloads;Ljava/util/List;)V

    .line 79
    new-instance p0, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda3;

    invoke-direct {p0}, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 80
    return-object v0

    .line 69
    :cond_55
    :try_start_55
    new-instance v10, Lcom/kannova/app/Downloads$Item;

    invoke-direct {v10}, Lcom/kannova/app/Downloads$Item;-><init>()V

    .line 70
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    iput-wide v11, v10, Lcom/kannova/app/Downloads$Item;->id:J

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    iput-wide v11, v10, Lcom/kannova/app/Downloads$Item;->bytes:J

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    iput-wide v11, v10, Lcom/kannova/app/Downloads$Item;->total:J

    .line 71
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v11

    iput v11, v10, Lcom/kannova/app/Downloads$Item;->status:I

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v11

    iput v11, v10, Lcom/kannova/app/Downloads$Item;->reason:I

    .line 72
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lcom/kannova/app/Downloads$Item;->title:Ljava/lang/String;

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lcom/kannova/app/Downloads$Item;->mime:Ljava/lang/String;

    .line 73
    iget-object v11, v10, Lcom/kannova/app/Downloads$Item;->title:Ljava/lang/String;

    if-eqz v11, :cond_94

    iget-object v11, v10, Lcom/kannova/app/Downloads$Item;->title:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_98

    :cond_94
    const-string v11, "Download"

    iput-object v11, v10, Lcom/kannova/app/Downloads$Item;->title:Ljava/lang/String;

    .line 74
    :cond_98
    invoke-static {v10}, Lcom/kannova/app/MediaRecovery399;->normalize(Lcom/kannova/app/Downloads$Item;)V

    .line 75
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    .line 77
    :catchall_9f
    move-exception p0

    move-object v1, p0

    goto :goto_aa

    .line 60
    :cond_a2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Download list unavailable"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_aa
    .catchall {:try_start_55 .. :try_end_aa} :catchall_9f

    .line 77
    :goto_aa
    if-eqz v2, :cond_af

    :try_start_ac
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_af
    throw v1
    :try_end_b0
    .catchall {:try_start_ac .. :try_end_b0} :catchall_b0

    :catchall_b0
    move-exception p0

    if-eqz v1, :cond_b9

    if-eq v1, p0, :cond_b8

    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b8
    move-object p0, v1

    :cond_b9
    throw p0
.end method

.method static submit(Ljava/lang/Runnable;)Z
    .registers 2

    .line 22
    :try_start_0
    sget-object v0, Lcom/kannova/app/MediaProvider399;->work:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_5
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_5} :catch_7

    const/4 p0, 0x1

    return p0

    :catch_7
    move-exception p0

    const/4 p0, 0x0

    return p0
.end method

.method static tell(Lcom/kannova/app/Downloads;Ljava/lang/String;)V
    .registers 4

    .line 25
    iget-object v0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    new-instance v1, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/Downloads;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 26
    return-void
.end method
