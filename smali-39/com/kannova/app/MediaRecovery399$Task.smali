.class final Lcom/kannova/app/MediaRecovery399$Task;
.super Ljava/lang/Object;
.source "MediaRecovery399.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/MediaRecovery399;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Task"
.end annotation


# instance fields
.field volatile bytes:J

.field volatile cancelled:Z

.field final id:J

.field final network:Landroid/net/Network;

.field final owner:Lcom/kannova/app/Downloads;

.field final requestedMime:Ljava/lang/String;

.field volatile running:Z

.field final title:Ljava/lang/String;

.field volatile total:J

.field final url:Ljava/lang/String;

.field final wifiOnly:Z


# direct methods
.method constructor <init>(Lcom/kannova/app/Downloads;Landroid/net/Network;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 11

    .line 222
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 220
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/kannova/app/MediaRecovery399$Task;->bytes:J

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/kannova/app/MediaRecovery399$Task;->total:J

    .line 223
    iput-object p1, p0, Lcom/kannova/app/MediaRecovery399$Task;->owner:Lcom/kannova/app/Downloads;

    iput-object p2, p0, Lcom/kannova/app/MediaRecovery399$Task;->network:Landroid/net/Network;

    iput-wide p3, p0, Lcom/kannova/app/MediaRecovery399$Task;->id:J

    iput-object p5, p0, Lcom/kannova/app/MediaRecovery399$Task;->url:Ljava/lang/String;

    iput-object p6, p0, Lcom/kannova/app/MediaRecovery399$Task;->title:Ljava/lang/String;

    iput-object p7, p0, Lcom/kannova/app/MediaRecovery399$Task;->requestedMime:Ljava/lang/String;

    iput-boolean p8, p0, Lcom/kannova/app/MediaRecovery399$Task;->wifiOnly:Z

    .line 224
    return-void
.end method

.method private check(J)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 226
    iget-boolean v0, p0, Lcom/kannova/app/MediaRecovery399$Task;->cancelled:Z

    if-nez v0, :cond_34

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr v0, p1

    const-wide/32 p1, 0x1499700

    cmp-long p1, v0, p1

    if-gtz p1, :cond_34

    .line 227
    iget-object p1, p0, Lcom/kannova/app/MediaRecovery399$Task;->network:Landroid/net/Network;

    if-nez p1, :cond_23

    iget-object p1, p0, Lcom/kannova/app/MediaRecovery399$Task;->owner:Lcom/kannova/app/Downloads;

    iget-object p1, p1, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    iget-object p2, p0, Lcom/kannova/app/MediaRecovery399$Task;->url:Ljava/lang/String;

    iget-boolean v0, p0, Lcom/kannova/app/MediaRecovery399$Task;->wifiOnly:Z

    # invokes: Lcom/kannova/app/MediaRecovery399;->localEligible(Lcom/kannova/app/MainActivity;Ljava/lang/String;Z)Z
    invoke-static {p1, p2, v0}, Lcom/kannova/app/MediaRecovery399;->access$0(Lcom/kannova/app/MainActivity;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_34

    goto :goto_33

    :cond_23
    iget-object p1, p0, Lcom/kannova/app/MediaRecovery399$Task;->network:Landroid/net/Network;

    iget-object p2, p0, Lcom/kannova/app/MediaRecovery399$Task;->owner:Lcom/kannova/app/Downloads;

    iget-object p2, p2, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    # invokes: Lcom/kannova/app/MediaRecovery399;->eligible(Lcom/kannova/app/MainActivity;)Landroid/net/Network;
    invoke-static {p2}, Lcom/kannova/app/MediaRecovery399;->access$1(Lcom/kannova/app/MainActivity;)Landroid/net/Network;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_34

    .line 229
    :goto_33
    return-void

    .line 228
    :cond_34
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Download interrupted"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method synthetic lambda$0$com-kannova-app-MediaRecovery399$Task(Ljava/lang/String;)V
    .registers 3

    .line 311
    iget-object v0, p0, Lcom/kannova/app/MediaRecovery399$Task;->owner:Lcom/kannova/app/Downloads;

    iget-object v0, v0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/kannova/app/MediaRecovery399$Task;->owner:Lcom/kannova/app/Downloads;

    iget-object v0, v0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    :cond_11
    return-void
.end method

.method notifyUi(Ljava/lang/String;)V
    .registers 4

    .line 311
    iget-object v0, p0, Lcom/kannova/app/MediaRecovery399$Task;->owner:Lcom/kannova/app/Downloads;

    iget-object v0, v0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    new-instance v1, Lcom/kannova/app/MediaRecovery399$Task$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/MediaRecovery399$Task$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/MediaRecovery399$Task;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 312
    return-void
.end method

.method public run()V
    .registers 31

    .line 231
    move-object/from16 v1, p0

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/kannova/app/MediaRecovery399$Task;->running:Z

    .line 232
    nop

    .line 233
    nop

    .line 234
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 236
    const-wide/16 v5, 0x0

    const/4 v10, 0x0

    :try_start_e
    invoke-direct {v1, v3, v4}, Lcom/kannova/app/MediaRecovery399$Task;->check(J)V

    .line 237
    iget-object v0, v1, Lcom/kannova/app/MediaRecovery399$Task;->owner:Lcom/kannova/app/Downloads;

    iget-object v0, v0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    # invokes: Lcom/kannova/app/MediaRecovery399;->directory(Lcom/kannova/app/MainActivity;)Ljava/io/File;
    invoke-static {v0}, Lcom/kannova/app/MediaRecovery399;->access$4(Lcom/kannova/app/MainActivity;)Ljava/io/File;

    move-result-object v0

    .line 238
    new-instance v11, Ljava/net/URL;

    iget-object v12, v1, Lcom/kannova/app/MediaRecovery399$Task;->url:Ljava/lang/String;

    invoke-direct {v11, v12}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 241
    iget-object v12, v1, Lcom/kannova/app/MediaRecovery399$Task;->network:Landroid/net/Network;
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_22} :catch_399
    .catchall {:try_start_e .. :try_end_22} :catchall_38f

    if-nez v12, :cond_34

    :try_start_24
    invoke-virtual {v11}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v11
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_28} :catch_2f
    .catchall {:try_start_24 .. :try_end_28} :catchall_29

    goto :goto_3c

    .line 300
    :catchall_29
    move-exception v0

    move-object v2, v0

    move v6, v10

    const/4 v4, 0x0

    goto/16 :goto_393

    .line 297
    :catch_2f
    move-exception v0

    move v6, v10

    const/4 v4, 0x0

    goto/16 :goto_39c

    .line 241
    :cond_34
    :try_start_34
    iget-object v12, v1, Lcom/kannova/app/MediaRecovery399$Task;->network:Landroid/net/Network;

    sget-object v13, Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;

    invoke-virtual {v12, v11, v13}, Landroid/net/Network;->openConnection(Ljava/net/URL;Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object v11

    :goto_3c
    check-cast v11, Ljavax/net/ssl/HttpsURLConnection;
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_3e} :catch_399
    .catchall {:try_start_34 .. :try_end_3e} :catchall_38f

    .line 242
    const/16 v12, 0x2ee0

    :try_start_40
    invoke-virtual {v11, v12}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v11, v12}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    .line 243
    invoke-virtual {v11, v10}, Ljavax/net/ssl/HttpsURLConnection;->setInstanceFollowRedirects(Z)V

    invoke-virtual {v11, v10}, Ljavax/net/ssl/HttpsURLConnection;->setUseCaches(Z)V

    .line 244
    const-string v12, "GET"

    invoke-virtual {v11, v12}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 245
    const-string v12, "Accept-Encoding"

    const-string v13, "identity"

    invoke-virtual {v11, v12, v13}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    invoke-virtual {v11}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v12

    const/16 v13, 0xc8

    if-ne v12, v13, :cond_370

    .line 247
    invoke-virtual {v11}, Ljavax/net/ssl/HttpsURLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object v12
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_64} :catch_387
    .catchall {:try_start_40 .. :try_end_64} :catchall_37e

    .line 248
    if-eqz v12, :cond_84

    :try_start_66
    const-string v13, "identity"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_6f

    goto :goto_84

    :cond_6f
    new-instance v0, Ljava/io/IOException;

    const-string v3, "Encoded response"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_77
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_77} :catch_7e
    .catchall {:try_start_66 .. :try_end_77} :catchall_77

    .line 300
    :catchall_77
    move-exception v0

    move-object v2, v0

    move v6, v10

    move-object v7, v11

    const/4 v4, 0x0

    goto/16 :goto_394

    .line 297
    :catch_7e
    move-exception v0

    move v6, v10

    move-object v7, v11

    const/4 v4, 0x0

    goto/16 :goto_39d

    .line 249
    :cond_84
    :goto_84
    :try_start_84
    invoke-virtual {v11}, Ljavax/net/ssl/HttpsURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v12

    .line 250
    iget-object v13, v1, Lcom/kannova/app/MediaRecovery399$Task;->url:Ljava/lang/String;

    iget-object v14, v1, Lcom/kannova/app/MediaRecovery399$Task;->requestedMime:Ljava/lang/String;

    invoke-static {v13, v14, v12}, Lcom/kannova/app/MediaFormat399;->responseCompatible(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_366

    .line 251
    invoke-virtual {v11}, Ljavax/net/ssl/HttpsURLConnection;->getContentLengthLong()J

    move-result-wide v13

    iput-wide v13, v1, Lcom/kannova/app/MediaRecovery399$Task;->total:J

    .line 253
    iget-wide v13, v1, Lcom/kannova/app/MediaRecovery399$Task;->total:J

    cmp-long v13, v13, v5

    if-lez v13, :cond_35c

    iget-wide v13, v1, Lcom/kannova/app/MediaRecovery399$Task;->total:J

    const-wide v15, 0x80000000L

    cmp-long v13, v13, v15

    if-gtz v13, :cond_35c

    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v13

    iget-wide v7, v1, Lcom/kannova/app/MediaRecovery399$Task;->total:J

    const-wide/32 v17, 0x4000000

    add-long v7, v7, v17

    cmp-long v7, v13, v7

    if-ltz v7, :cond_35c

    .line 254
    const-string v7, "save-"

    const-string v8, ".k399part"

    invoke-static {v7, v8, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v7
    :try_end_c0
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_c0} :catch_387
    .catchall {:try_start_84 .. :try_end_c0} :catchall_37e

    .line 255
    :try_start_c0
    new-instance v8, Ljava/io/BufferedInputStream;

    invoke-virtual {v11}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_c9
    .catchall {:try_start_c0 .. :try_end_c9} :catchall_336

    .line 256
    :try_start_c9
    new-instance v9, Ljava/io/FileOutputStream;

    invoke-direct {v9, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_ce
    .catchall {:try_start_c9 .. :try_end_ce} :catchall_321

    .line 257
    const/16 v13, 0x40

    :try_start_d0
    new-array v14, v13, [B

    .line 258
    nop

    .line 259
    iget-wide v5, v1, Lcom/kannova/app/MediaRecovery399$Task;->total:J

    move-wide/from16 v19, v3

    int-to-long v2, v13

    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    .line 260
    move v3, v10

    :goto_de
    if-lt v3, v2, :cond_2f0

    .line 264
    invoke-static {v12, v14, v3}, Lcom/kannova/app/MediaFormat399;->signature(Ljava/lang/String;[BI)Z

    move-result v2

    if-eqz v2, :cond_2e4

    .line 265
    invoke-virtual {v9, v14, v10, v3}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v2, v3

    iput-wide v2, v1, Lcom/kannova/app/MediaRecovery399$Task;->bytes:J

    .line 266
    const/high16 v2, 0x10000

    new-array v3, v2, [B

    .line 267
    iget-wide v4, v1, Lcom/kannova/app/MediaRecovery399$Task;->bytes:J

    .line 268
    nop

    :goto_f3
    iget-wide v13, v1, Lcom/kannova/app/MediaRecovery399$Task;->bytes:J

    move-object/from16 v21, v3

    iget-wide v2, v1, Lcom/kannova/app/MediaRecovery399$Task;->total:J
    :try_end_f9
    .catchall {:try_start_d0 .. :try_end_f9} :catchall_315

    cmp-long v2, v13, v2

    if-ltz v2, :cond_286

    .line 278
    :try_start_fd
    invoke-virtual {v8}, Ljava/io/InputStream;->read()I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_276

    .line 279
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/FileDescriptor;->sync()V
    :try_end_10b
    .catchall {:try_start_fd .. :try_end_10b} :catchall_27e

    .line 280
    :try_start_10b
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V
    :try_end_10e
    .catchall {:try_start_10b .. :try_end_10e} :catchall_321

    :try_start_10e
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_111
    .catchall {:try_start_10e .. :try_end_111} :catchall_336

    .line 281
    move-wide/from16 v2, v19

    :try_start_113
    invoke-direct {v1, v2, v3}, Lcom/kannova/app/MediaRecovery399$Task;->check(J)V

    .line 282
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v4

    iget-wide v8, v1, Lcom/kannova/app/MediaRecovery399$Task;->total:J

    cmp-long v4, v4, v8

    if-nez v4, :cond_25f

    .line 283
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v1, Lcom/kannova/app/MediaRecovery399$Task;->title:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_146
    .catch Ljava/lang/Exception; {:try_start_113 .. :try_end_146} :catch_26f
    .catchall {:try_start_113 .. :try_end_146} :catchall_267

    .line 284
    :try_start_146
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_24a

    invoke-virtual {v7, v4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0
    :try_end_150
    .catch Ljava/lang/Exception; {:try_start_146 .. :try_end_150} :catch_259
    .catchall {:try_start_146 .. :try_end_150} :catchall_252

    if-eqz v0, :cond_24a

    .line 285
    nop

    .line 286
    :try_start_153
    invoke-direct {v1, v2, v3}, Lcom/kannova/app/MediaRecovery399$Task;->check(J)V

    .line 287
    iget-object v0, v1, Lcom/kannova/app/MediaRecovery399$Task;->owner:Lcom/kannova/app/Downloads;

    iget-object v0, v0, Lcom/kannova/app/Downloads;->dm:Landroid/app/DownloadManager;

    iget-object v5, v1, Lcom/kannova/app/MediaRecovery399$Task;->title:Ljava/lang/String;

    const-string v21, "Kannova authorized direct media"

    .line 288
    invoke-static {v12}, Lcom/kannova/app/MediaFormat399;->mime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v24

    iget-wide v6, v1, Lcom/kannova/app/MediaRecovery399$Task;->total:J

    .line 287
    const/16 v22, 0x0

    const/16 v27, 0x1

    move-object/from16 v19, v0

    move-object/from16 v20, v5

    move-wide/from16 v25, v6

    invoke-virtual/range {v19 .. v27}, Landroid/app/DownloadManager;->addCompletedDownload(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;JZ)J

    move-result-wide v8
    :try_end_176
    .catch Ljava/lang/Exception; {:try_start_153 .. :try_end_176} :catch_245
    .catchall {:try_start_153 .. :try_end_176} :catchall_23f

    .line 289
    const-wide/16 v5, 0x0

    cmp-long v0, v8, v5

    if-ltz v0, :cond_22c

    .line 290
    :try_start_17c
    iget-object v0, v1, Lcom/kannova/app/MediaRecovery399$Task;->owner:Lcom/kannova/app/Downloads;

    iget-object v0, v0, Lcom/kannova/app/Downloads;->dm:Landroid/app/DownloadManager;

    new-instance v5, Landroid/app/DownloadManager$Query;

    invoke-direct {v5}, Landroid/app/DownloadManager$Query;-><init>()V

    const/4 v6, 0x1

    new-array v7, v6, [J

    aput-wide v8, v7, v10

    invoke-virtual {v5, v7}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v5
    :try_end_192
    .catchall {:try_start_17c .. :try_end_192} :catchall_221

    .line 291
    if-eqz v5, :cond_20f

    :try_start_194
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_20f

    const-string v0, "status"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_1a4
    .catchall {:try_start_194 .. :try_end_1a4} :catchall_217

    const/16 v6, 0x8

    if-ne v0, v6, :cond_20f

    .line 293
    if-eqz v5, :cond_1ad

    :try_start_1aa
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_1ad
    .catchall {:try_start_1aa .. :try_end_1ad} :catchall_221

    .line 294
    :cond_1ad
    :try_start_1ad
    invoke-direct {v1, v2, v3}, Lcom/kannova/app/MediaRecovery399$Task;->check(J)V

    .line 295
    # getter for: Lcom/kannova/app/MediaRecovery399;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lcom/kannova/app/MediaRecovery399;->access$2()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2
    :try_end_1b5
    .catch Ljava/lang/Exception; {:try_start_1ad .. :try_end_1b5} :catch_23a
    .catchall {:try_start_1ad .. :try_end_1b5} :catchall_234

    :try_start_1b5
    iget-boolean v0, v1, Lcom/kannova/app/MediaRecovery399$Task;->cancelled:Z
    :try_end_1b7
    .catchall {:try_start_1b5 .. :try_end_1b7} :catchall_202

    if-nez v0, :cond_1fa

    :try_start_1b9
    # getter for: Lcom/kannova/app/MediaRecovery399;->pending:Ljava/util/Map;
    invoke-static {}, Lcom/kannova/app/MediaRecovery399;->access$3()Ljava/util/Map;

    move-result-object v0

    iget-wide v5, v1, Lcom/kannova/app/MediaRecovery399$Task;->id:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v2
    :try_end_1c7
    .catchall {:try_start_1b9 .. :try_end_1c7} :catchall_1f7

    .line 296
    :try_start_1c7
    const-string v0, "Download complete. Open the Download Library."

    invoke-virtual {v1, v0}, Lcom/kannova/app/MediaRecovery399$Task;->notifyUi(Ljava/lang/String;)V
    :try_end_1cc
    .catch Ljava/lang/Exception; {:try_start_1c7 .. :try_end_1cc} :catch_1f2
    .catchall {:try_start_1c7 .. :try_end_1cc} :catchall_1ec

    .line 297
    nop

    .line 301
    if-eqz v11, :cond_1d2

    invoke-virtual {v11}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 302
    :cond_1d2
    nop

    .line 306
    nop

    .line 307
    # getter for: Lcom/kannova/app/MediaRecovery399;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lcom/kannova/app/MediaRecovery399;->access$2()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    :try_start_1d9
    # getter for: Lcom/kannova/app/MediaRecovery399;->pending:Ljava/util/Map;
    invoke-static {}, Lcom/kannova/app/MediaRecovery399;->access$3()Ljava/util/Map;

    move-result-object v0

    iget-wide v3, v1, Lcom/kannova/app/MediaRecovery399$Task;->id:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v2

    goto/16 :goto_407

    :catchall_1e9
    move-exception v0

    monitor-exit v2
    :try_end_1eb
    .catchall {:try_start_1d9 .. :try_end_1eb} :catchall_1e9

    throw v0

    .line 300
    :catchall_1ec
    move-exception v0

    move-object v2, v0

    move-object v7, v11

    const/4 v6, 0x1

    goto/16 :goto_396

    .line 297
    :catch_1f2
    move-exception v0

    move-object v7, v11

    const/4 v6, 0x1

    goto/16 :goto_39f

    .line 295
    :catchall_1f7
    move-exception v0

    const/4 v3, 0x1

    goto :goto_204

    :cond_1fa
    :try_start_1fa
    new-instance v0, Ljava/io/IOException;

    const-string v3, "Cancelled"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_202
    .catchall {:try_start_1fa .. :try_end_202} :catchall_202

    :catchall_202
    move-exception v0

    move v3, v10

    :goto_204
    :try_start_204
    monitor-exit v2
    :try_end_205
    .catchall {:try_start_204 .. :try_end_205} :catchall_20d

    :try_start_205
    throw v0
    :try_end_206
    .catch Ljava/lang/Exception; {:try_start_205 .. :try_end_206} :catch_20a
    .catchall {:try_start_205 .. :try_end_206} :catchall_206

    .line 300
    :catchall_206
    move-exception v0

    move-object v2, v0

    move v6, v3

    goto :goto_237

    .line 297
    :catch_20a
    move-exception v0

    move v6, v3

    goto :goto_23c

    .line 295
    :catchall_20d
    move-exception v0

    goto :goto_204

    .line 292
    :cond_20f
    :try_start_20f
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Download registration unavailable"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_217
    .catchall {:try_start_20f .. :try_end_217} :catchall_217

    .line 293
    :catchall_217
    move-exception v0

    move-object v2, v0

    if-eqz v5, :cond_21e

    :try_start_21b
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    :cond_21e
    throw v2
    :try_end_21f
    .catchall {:try_start_21b .. :try_end_21f} :catchall_21f

    :catchall_21f
    move-exception v0

    goto :goto_223

    :catchall_221
    move-exception v0

    const/4 v2, 0x0

    :goto_223
    if-eqz v2, :cond_22b

    if-eq v2, v0, :cond_22a

    :try_start_227
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_22a
    move-object v0, v2

    :cond_22b
    throw v0

    .line 289
    :cond_22c
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Download registration failed"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_234
    .catch Ljava/lang/Exception; {:try_start_227 .. :try_end_234} :catch_23a
    .catchall {:try_start_227 .. :try_end_234} :catchall_234

    .line 300
    :catchall_234
    move-exception v0

    move-object v2, v0

    move v6, v10

    :goto_237
    move-object v7, v11

    goto/16 :goto_396

    .line 297
    :catch_23a
    move-exception v0

    move v6, v10

    :goto_23c
    move-object v7, v11

    goto/16 :goto_39f

    .line 300
    :catchall_23f
    move-exception v0

    move-object v2, v0

    move v6, v10

    move-object v7, v11

    goto/16 :goto_394

    .line 297
    :catch_245
    move-exception v0

    move v6, v10

    move-object v7, v11

    goto/16 :goto_39d

    .line 284
    :cond_24a
    :try_start_24a
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Cannot finalize file"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_252
    .catch Ljava/lang/Exception; {:try_start_24a .. :try_end_252} :catch_259
    .catchall {:try_start_24a .. :try_end_252} :catchall_252

    .line 300
    :catchall_252
    move-exception v0

    move-object v2, v0

    move-object v15, v7

    move v6, v10

    move-object v7, v11

    goto/16 :goto_34e

    .line 297
    :catch_259
    move-exception v0

    move-object v15, v7

    move v6, v10

    move-object v7, v11

    goto/16 :goto_359

    .line 282
    :cond_25f
    :try_start_25f
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Unexpected file length"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_267
    .catch Ljava/lang/Exception; {:try_start_25f .. :try_end_267} :catch_26f
    .catchall {:try_start_25f .. :try_end_267} :catchall_267

    .line 300
    :catchall_267
    move-exception v0

    move-object v2, v0

    move-object v15, v7

    move v6, v10

    move-object v7, v11

    const/4 v4, 0x0

    goto/16 :goto_34e

    .line 297
    :catch_26f
    move-exception v0

    move-object v15, v7

    move v6, v10

    move-object v7, v11

    const/4 v4, 0x0

    goto/16 :goto_359

    .line 278
    :cond_276
    :try_start_276
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Response exceeds reported length"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_27e
    .catchall {:try_start_276 .. :try_end_27e} :catchall_27e

    .line 280
    :catchall_27e
    move-exception v0

    move-object v2, v0

    move-object/from16 v19, v7

    move-object/from16 v23, v11

    goto/16 :goto_31b

    .line 269
    :cond_286
    move-wide/from16 v2, v19

    :try_start_288
    invoke-direct {v1, v2, v3}, Lcom/kannova/app/MediaRecovery399$Task;->check(J)V
    :try_end_28b
    .catchall {:try_start_288 .. :try_end_28b} :catchall_315

    .line 270
    const/high16 v6, 0x10000

    int-to-long v13, v6

    move-object/from16 v19, v7

    :try_start_290
    iget-wide v6, v1, Lcom/kannova/app/MediaRecovery399$Task;->total:J
    :try_end_292
    .catchall {:try_start_290 .. :try_end_292} :catchall_2e2

    move-object/from16 v23, v11

    :try_start_294
    iget-wide v10, v1, Lcom/kannova/app/MediaRecovery399$Task;->bytes:J

    sub-long/2addr v6, v10

    invoke-static {v13, v14, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v6, v6

    move-object/from16 v7, v21

    const/4 v10, 0x0

    invoke-virtual {v8, v7, v10, v6}, Ljava/io/InputStream;->read([BII)I

    move-result v6

    .line 271
    if-lez v6, :cond_2da

    .line 272
    iget-wide v10, v1, Lcom/kannova/app/MediaRecovery399$Task;->bytes:J

    cmp-long v10, v10, v4

    if-ltz v10, :cond_2c2

    .line 273
    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v4

    cmp-long v4, v4, v17

    if-ltz v4, :cond_2ba

    .line 274
    iget-wide v4, v1, Lcom/kannova/app/MediaRecovery399$Task;->bytes:J

    const-wide/32 v10, 0x400000

    add-long/2addr v4, v10

    goto :goto_2c2

    .line 273
    :cond_2ba
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Storage reserve"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 276
    :cond_2c2
    :goto_2c2
    const/4 v10, 0x0

    invoke-virtual {v9, v7, v10, v6}, Ljava/io/FileOutputStream;->write([BII)V

    iget-wide v10, v1, Lcom/kannova/app/MediaRecovery399$Task;->bytes:J

    int-to-long v13, v6

    add-long/2addr v10, v13

    iput-wide v10, v1, Lcom/kannova/app/MediaRecovery399$Task;->bytes:J

    move-object/from16 v11, v23

    const/4 v10, 0x0

    move-wide/from16 v28, v2

    move-object v3, v7

    move-object/from16 v7, v19

    const/high16 v2, 0x10000

    move-wide/from16 v19, v28

    goto/16 :goto_f3

    .line 271
    :cond_2da
    new-instance v0, Ljava/io/EOFException;

    const-string v2, "Unexpected end of file"

    invoke-direct {v0, v2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 280
    :catchall_2e2
    move-exception v0

    goto :goto_318

    .line 264
    :cond_2e4
    move-object/from16 v19, v7

    move-object/from16 v23, v11

    new-instance v0, Ljava/io/IOException;

    const-string v2, "Media header mismatch"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 261
    :cond_2f0
    move-object/from16 v23, v11

    move-wide/from16 v4, v19

    move-object/from16 v19, v7

    invoke-direct {v1, v4, v5}, Lcom/kannova/app/MediaRecovery399$Task;->check(J)V

    .line 262
    sub-int v6, v2, v3

    invoke-virtual {v8, v14, v3, v6}, Ljava/io/InputStream;->read([BII)I

    move-result v6

    if-lez v6, :cond_30b

    add-int/2addr v3, v6

    move-object/from16 v7, v19

    move-object/from16 v11, v23

    const/4 v10, 0x0

    move-wide/from16 v19, v4

    goto/16 :goto_de

    :cond_30b
    new-instance v0, Ljava/io/EOFException;

    const-string v2, "Short media header"

    invoke-direct {v0, v2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_313
    .catchall {:try_start_294 .. :try_end_313} :catchall_313

    .line 280
    :catchall_313
    move-exception v0

    goto :goto_31a

    :catchall_315
    move-exception v0

    move-object/from16 v19, v7

    :goto_318
    move-object/from16 v23, v11

    :goto_31a
    move-object v2, v0

    :goto_31b
    :try_start_31b
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V

    throw v2
    :try_end_31f
    .catchall {:try_start_31b .. :try_end_31f} :catchall_31f

    :catchall_31f
    move-exception v0

    goto :goto_327

    :catchall_321
    move-exception v0

    move-object/from16 v19, v7

    move-object/from16 v23, v11

    const/4 v2, 0x0

    :goto_327
    if-eqz v2, :cond_331

    if-eq v2, v0, :cond_332

    :try_start_32b
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_332

    :catchall_32f
    move-exception v0

    goto :goto_33c

    :cond_331
    move-object v2, v0

    :cond_332
    :goto_332
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V

    throw v2
    :try_end_336
    .catchall {:try_start_32b .. :try_end_336} :catchall_32f

    :catchall_336
    move-exception v0

    move-object/from16 v19, v7

    move-object/from16 v23, v11

    const/4 v2, 0x0

    :goto_33c
    if-eqz v2, :cond_344

    if-eq v2, v0, :cond_345

    :try_start_340
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_345

    :cond_344
    move-object v2, v0

    :cond_345
    :goto_345
    throw v2
    :try_end_346
    .catch Ljava/lang/Exception; {:try_start_340 .. :try_end_346} :catch_352
    .catchall {:try_start_340 .. :try_end_346} :catchall_346

    .line 300
    :catchall_346
    move-exception v0

    move-object v2, v0

    move-object/from16 v15, v19

    move-object/from16 v7, v23

    const/4 v4, 0x0

    const/4 v6, 0x0

    :goto_34e
    const-wide/16 v8, -0x1

    goto/16 :goto_40d

    .line 297
    :catch_352
    move-exception v0

    move-object/from16 v15, v19

    move-object/from16 v7, v23

    const/4 v4, 0x0

    const/4 v6, 0x0

    :goto_359
    const-wide/16 v8, -0x1

    goto :goto_3a0

    .line 253
    :cond_35c
    move-object/from16 v23, v11

    :try_start_35e
    new-instance v0, Ljava/io/IOException;

    const-string v2, "File length or storage limit"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 250
    :cond_366
    move-object/from16 v23, v11

    new-instance v0, Ljava/io/IOException;

    const-string v2, "Unsupported media response"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 246
    :cond_370
    move-object/from16 v23, v11

    new-instance v0, Ljava/io/IOException;

    const-string v2, "Unexpected response status"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_37a
    .catch Ljava/lang/Exception; {:try_start_35e .. :try_end_37a} :catch_37c
    .catchall {:try_start_35e .. :try_end_37a} :catchall_37a

    .line 300
    :catchall_37a
    move-exception v0

    goto :goto_381

    .line 297
    :catch_37c
    move-exception v0

    goto :goto_38a

    .line 300
    :catchall_37e
    move-exception v0

    move-object/from16 v23, v11

    :goto_381
    move-object v2, v0

    move-object/from16 v7, v23

    const/4 v4, 0x0

    const/4 v6, 0x0

    goto :goto_394

    .line 297
    :catch_387
    move-exception v0

    move-object/from16 v23, v11

    :goto_38a
    move-object/from16 v7, v23

    const/4 v4, 0x0

    const/4 v6, 0x0

    goto :goto_39d

    .line 300
    :catchall_38f
    move-exception v0

    move-object v2, v0

    const/4 v4, 0x0

    const/4 v6, 0x0

    :goto_393
    const/4 v7, 0x0

    :goto_394
    const-wide/16 v8, -0x1

    :goto_396
    const/4 v15, 0x0

    goto/16 :goto_40d

    .line 297
    :catch_399
    move-exception v0

    const/4 v4, 0x0

    const/4 v6, 0x0

    :goto_39c
    const/4 v7, 0x0

    :goto_39d
    const-wide/16 v8, -0x1

    :goto_39f
    const/4 v15, 0x0

    .line 299
    :goto_3a0
    :try_start_3a0
    iget-boolean v2, v1, Lcom/kannova/app/MediaRecovery399$Task;->cancelled:Z

    if-nez v2, :cond_3ce

    iget-object v2, v1, Lcom/kannova/app/MediaRecovery399$Task;->owner:Lcom/kannova/app/Downloads;

    iget-object v2, v2, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v2}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z

    move-result v2

    if-eqz v2, :cond_3ce

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Direct download failed ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/kannova/app/MediaRecovery399$Task;->notifyUi(Ljava/lang/String;)V
    :try_end_3ce
    .catchall {:try_start_3a0 .. :try_end_3ce} :catchall_40b

    .line 301
    :cond_3ce
    if-eqz v7, :cond_3d3

    invoke-virtual {v7}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 302
    :cond_3d3
    if-nez v6, :cond_3ef

    .line 303
    const-wide/16 v2, 0x0

    cmp-long v0, v8, v2

    if-ltz v0, :cond_3ea

    :try_start_3db
    iget-object v0, v1, Lcom/kannova/app/MediaRecovery399$Task;->owner:Lcom/kannova/app/Downloads;

    iget-object v0, v0, Lcom/kannova/app/Downloads;->dm:Landroid/app/DownloadManager;

    const/4 v2, 0x1

    new-array v2, v2, [J

    const/4 v3, 0x0

    aput-wide v8, v2, v3

    invoke-virtual {v0, v2}, Landroid/app/DownloadManager;->remove([J)I
    :try_end_3e8
    .catch Ljava/lang/RuntimeException; {:try_start_3db .. :try_end_3e8} :catch_3e9

    goto :goto_3ea

    :catch_3e9
    move-exception v0

    .line 304
    :cond_3ea
    :goto_3ea
    if-eqz v4, :cond_3ef

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 306
    :cond_3ef
    if-eqz v15, :cond_3f4

    invoke-virtual {v15}, Ljava/io/File;->delete()Z

    .line 307
    :cond_3f4
    # getter for: Lcom/kannova/app/MediaRecovery399;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lcom/kannova/app/MediaRecovery399;->access$2()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    :try_start_3f9
    # getter for: Lcom/kannova/app/MediaRecovery399;->pending:Ljava/util/Map;
    invoke-static {}, Lcom/kannova/app/MediaRecovery399;->access$3()Ljava/util/Map;

    move-result-object v0

    iget-wide v3, v1, Lcom/kannova/app/MediaRecovery399$Task;->id:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v2

    .line 309
    :goto_407
    return-void

    .line 307
    :catchall_408
    move-exception v0

    monitor-exit v2
    :try_end_40a
    .catchall {:try_start_3f9 .. :try_end_40a} :catchall_408

    throw v0

    .line 300
    :catchall_40b
    move-exception v0

    move-object v2, v0

    .line 301
    :goto_40d
    if-eqz v7, :cond_412

    invoke-virtual {v7}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 302
    :cond_412
    if-nez v6, :cond_42e

    .line 303
    const-wide/16 v5, 0x0

    cmp-long v0, v8, v5

    if-ltz v0, :cond_429

    :try_start_41a
    iget-object v0, v1, Lcom/kannova/app/MediaRecovery399$Task;->owner:Lcom/kannova/app/Downloads;

    iget-object v0, v0, Lcom/kannova/app/Downloads;->dm:Landroid/app/DownloadManager;

    const/4 v3, 0x1

    new-array v3, v3, [J

    const/4 v5, 0x0

    aput-wide v8, v3, v5

    invoke-virtual {v0, v3}, Landroid/app/DownloadManager;->remove([J)I
    :try_end_427
    .catch Ljava/lang/RuntimeException; {:try_start_41a .. :try_end_427} :catch_428

    goto :goto_429

    :catch_428
    move-exception v0

    .line 304
    :cond_429
    :goto_429
    if-eqz v4, :cond_42e

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 306
    :cond_42e
    if-eqz v15, :cond_433

    invoke-virtual {v15}, Ljava/io/File;->delete()Z

    .line 307
    :cond_433
    # getter for: Lcom/kannova/app/MediaRecovery399;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lcom/kannova/app/MediaRecovery399;->access$2()Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    :try_start_438
    # getter for: Lcom/kannova/app/MediaRecovery399;->pending:Ljava/util/Map;
    invoke-static {}, Lcom/kannova/app/MediaRecovery399;->access$3()Ljava/util/Map;

    move-result-object v0

    iget-wide v4, v1, Lcom/kannova/app/MediaRecovery399$Task;->id:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v3
    :try_end_446
    .catchall {:try_start_438 .. :try_end_446} :catchall_447

    .line 308
    throw v2

    .line 307
    :catchall_447
    move-exception v0

    :try_start_448
    monitor-exit v3
    :try_end_449
    .catchall {:try_start_448 .. :try_end_449} :catchall_447

    throw v0
.end method
