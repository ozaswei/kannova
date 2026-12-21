.class final Lcom/kannova/app/Downloads;
.super Ljava/lang/Object;
.source "Downloads.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/Downloads$Item;
    }
.end annotation


# instance fields
.field final a:Lcom/kannova/app/MainActivity;

.field final dm:Landroid/app/DownloadManager;

.field exportId:J


# direct methods
.method constructor <init>(Lcom/kannova/app/MainActivity;)V
    .registers 4

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 14
    iput-wide v0, p0, Lcom/kannova/app/Downloads;->exportId:J

    .line 15
    iput-object p1, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    const-class v0, Landroid/app/DownloadManager;

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/DownloadManager;

    iput-object p1, p0, Lcom/kannova/app/Downloads;->dm:Landroid/app/DownloadManager;

    return-void
.end method

.method static synthetic lambda$items$1(Lcom/kannova/app/Downloads$Item;Lcom/kannova/app/Downloads$Item;)I
    .registers 4

    .line 44
    iget-wide v0, p1, Lcom/kannova/app/Downloads$Item;->id:J

    iget-wide p0, p0, Lcom/kannova/app/Downloads$Item;->id:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static size(J)Ljava/lang/String;
    .registers 5

    const-wide/32 v0, 0x40000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_1c

    .line 23
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f GB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1c
    const-wide/32 v0, 0x100000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_38

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f MB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_38
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4090000000000000L    # 1024.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.0f KB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method actions(Lcom/kannova/app/Downloads$Item;)V
    .registers 9

    .line 59
    iget v0, p1, Lcom/kannova/app/Downloads$Item;->status:I

    const/16 v1, 0x8

    if-eq v0, v1, :cond_35

    iget-object v1, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v1}, Lcom/kannova/app/LegacyDialogs;->downloadBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p1, Lcom/kannova/app/Downloads$Item;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/kannova/app/Downloads$Item;->label()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/Downloads;)V

    const-string v2, "Back"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/Downloads;Lcom/kannova/app/Downloads$Item;)V

    const-string p1, "Cancel / delete"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-static {p1}, Lcom/kannova/app/LegacyDialogs;->showDownload(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    return-void

    .line 60
    :cond_35
    iget-object v0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, p1, Lcom/kannova/app/Downloads$Item;->title:Ljava/lang/String;

    const-string v2, "Delete saved file"

    const-string v3, "Back to downloads"

    const-string v4, "Play offline"

    const-string v5, "Open with another app"

    const-string v6, "Export copy to Downloads / USB"

    filled-new-array {v4, v5, v6, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, p1}, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda4;-><init>(Lcom/kannova/app/Downloads;Lcom/kannova/app/Downloads$Item;)V

    invoke-virtual {v0, v1, v2, v3}, Lcom/kannova/app/MainActivity;->menu(Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    return-void
.end method

.method confirm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 11

    .line 25
    iget-object v0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-eqz v0, :cond_e

    iget-object p1, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    const-string p2, "Downloads disabled in private sessions."

    invoke-virtual {p1, p2}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 26
    :cond_e
    invoke-static {p1}, Lcom/kannova/app/MediaPolicy;->https(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a6

    invoke-static {p1}, Lcom/kannova/app/MediaPolicy;->restricted(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a6

    if-eqz p4, :cond_24

    invoke-static {p1, p3}, Lcom/kannova/app/MediaPolicy;->directMedia(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_24

    goto/16 :goto_a6

    .line 27
    :cond_24
    invoke-static {p1, p2, p3}, Landroid/webkit/URLUtil;->guessFileName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/kannova/app/MediaPolicy;->filename(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 28
    new-instance v2, Landroid/widget/CheckBox;

    iget-object p2, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v2, p2}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const-string p2, "Wi-Fi only"

    invoke-virtual {v2, p2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    iget-object p2, p2, Lcom/kannova/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string p4, "downloadsWifiOnly"

    const/4 v0, 0x0

    invoke-interface {p2, p4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    invoke-virtual {v2, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    iget-object p2, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    const/high16 p4, 0x41a00000    # 20.0f

    invoke-virtual {p2, p4}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result p2

    iget-object v0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v0

    iget-object v1, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1, p4}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result p4

    iget-object v1, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {v1, v3}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v1

    invoke-virtual {v2, p2, v0, p4, v1}, Landroid/widget/CheckBox;->setPadding(IIII)V

    .line 29
    iget-object p4, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {p4}, Lcom/kannova/app/LegacyDialogs;->downloadBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string p4, "Save file"

    invoke-virtual {p2, p4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\nOnly save files you own or have permission to download. No website cookies or credentials are sent. Saved in Kannova storage; export completed files to Downloads or USB using the file picker."

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string p4, "Cancel"

    const/4 v0, 0x0

    invoke-virtual {p2, p4, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda12;

    move-object v1, p0

    move-object v3, p1

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda12;-><init>(Lcom/kannova/app/Downloads;Landroid/widget/CheckBox;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "Save"

    invoke-virtual {p2, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 37
    invoke-static {p1}, Lcom/kannova/app/LegacyDialogs;->showDownload(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    return-void

    :cond_a6
    :goto_a6
    move-object v1, p0

    .line 26
    iget-object p1, v1, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    const-string p2, "Download unavailable"

    const-string p3, "Only authorized directly downloadable HTTPS files are supported. Protected streams, segmented playlists and YouTube downloads must use the provider\'s own options."

    invoke-virtual {p1, p2, p3}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method direct()V
    .registers 7

    .line 57
    iget-object v0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    new-instance v5, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda5;

    invoke-direct {v5, p0}, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda5;-><init>(Lcom/kannova/app/Downloads;)V

    const-string v1, "Direct downloadable media URL"

    const-string v2, ""

    const-string v3, "https://\u2026"

    const/4 v4, 0x1

    invoke-virtual/range {v0 .. v5}, Lcom/kannova/app/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/kannova/app/MainActivity$TextAction;)V

    return-void
.end method

.method export(Lcom/kannova/app/Downloads$Item;)V
    .registers 4

    .line 67
    :try_start_0
    iget-wide v0, p1, Lcom/kannova/app/Downloads$Item;->id:J

    iput-wide v0, p0, Lcom/kannova/app/Downloads;->exportId:J

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/kannova/app/Downloads$Item;->mime:Ljava/lang/String;

    if-nez v1, :cond_12

    const-string v1, "application/octet-stream"

    goto :goto_14

    :cond_12
    iget-object v1, p1, Lcom/kannova/app/Downloads$Item;->mime:Ljava/lang/String;

    :goto_14
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.extra.TITLE"

    iget-object p1, p1, Lcom/kannova/app/Downloads$Item;->title:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iget-object v0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    const/16 v1, 0x48

    invoke-virtual {v0, p1, v1}, Lcom/kannova/app/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2d} :catch_2e

    return-void

    :catch_2e
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/kannova/app/Downloads;->exportId:J

    iget-object p1, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "File picker unavailable on this device."

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method finishExport(Landroid/net/Uri;)V
    .registers 6
    iget-wide v0,p0,Lcom/kannova/app/Downloads;->exportId:J
    const-wide/16 v2,-0x1
    iput-wide v2,p0,Lcom/kannova/app/Downloads;->exportId:J
    invoke-static {p0,v0,v1,p1},Lcom/kannova/app/MediaProvider399;->export(Lcom/kannova/app/Downloads;JLandroid/net/Uri;)V
    return-void
.end method

.method items()Ljava/util/ArrayList;
    .registers 2
    invoke-static {p0},Lcom/kannova/app/MediaProvider399;->items(Lcom/kannova/app/Downloads;)Ljava/util/ArrayList;
    move-result-object v0
    return-object v0
.end method

.method synthetic lambda$actions$7$com-kannova-app-Downloads(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 59
    invoke-virtual {p0}, Lcom/kannova/app/Downloads;->show()V

    return-void
.end method

.method synthetic lambda$actions$8$com-kannova-app-Downloads(Lcom/kannova/app/Downloads$Item;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 59
    invoke-virtual {p0, p1}, Lcom/kannova/app/Downloads;->remove(Lcom/kannova/app/Downloads$Item;)V

    return-void
.end method

.method synthetic lambda$actions$9$com-kannova-app-Downloads(Lcom/kannova/app/Downloads$Item;I)V
    .registers 6

    .line 61
    iget-object v0, p0, Lcom/kannova/app/Downloads;->dm:Landroid/app/DownloadManager;

    iget-wide v1, p1, Lcom/kannova/app/Downloads$Item;->id:J

    invoke-virtual {v0, v1, v2}, Landroid/app/DownloadManager;->getUriForDownloadedFile(J)Landroid/net/Uri;

    move-result-object v0

    if-nez p2, :cond_40

    if-nez v0, :cond_14

    iget-object p1, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    const-string p2, "File unavailable."

    invoke-virtual {p1, p2}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_14
    iget-object p2, p1, Lcom/kannova/app/Downloads$Item;->mime:Ljava/lang/String;

    if-eqz p2, :cond_2c

    iget-object p2, p1, Lcom/kannova/app/Downloads$Item;->mime:Ljava/lang/String;

    const-string v1, "video/"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_36

    iget-object p2, p1, Lcom/kannova/app/Downloads$Item;->mime:Ljava/lang/String;

    const-string v1, "audio/"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_36

    :cond_2c
    iget-object p2, p1, Lcom/kannova/app/Downloads$Item;->title:Ljava/lang/String;

    const-string v1, "(?i).*[.](mp4|m4v|webm|mov|ogv|mp3|m4a|aac|ogg|oga|wav|flac|mkv|3gp)$"

    invoke-virtual {p2, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3c

    :cond_36
    iget-object p1, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->nativePlayUri(Landroid/net/Uri;)V

    return-void

    :cond_3c
    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/Downloads;->open(Lcom/kannova/app/Downloads$Item;Landroid/net/Uri;)V

    return-void

    :cond_40
    const/4 v1, 0x1

    if-ne p2, v1, :cond_47

    .line 62
    invoke-virtual {p0, p1, v0}, Lcom/kannova/app/Downloads;->open(Lcom/kannova/app/Downloads$Item;Landroid/net/Uri;)V

    return-void

    :cond_47
    const/4 v0, 0x2

    if-ne p2, v0, :cond_4e

    invoke-virtual {p0, p1}, Lcom/kannova/app/Downloads;->export(Lcom/kannova/app/Downloads$Item;)V

    return-void

    :cond_4e
    const/4 v0, 0x3

    if-ne p2, v0, :cond_55

    invoke-virtual {p0, p1}, Lcom/kannova/app/Downloads;->remove(Lcom/kannova/app/Downloads$Item;)V

    return-void

    :cond_55
    invoke-virtual {p0}, Lcom/kannova/app/Downloads;->show()V

    return-void
.end method

.method synthetic lambda$confirm$0$com-kannova-app-Downloads(Landroid/widget/CheckBox;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 9
    iget-object v0,p0,Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0}, Lcom/kannova/app/MediaRecovery399;->allowed(Lcom/kannova/app/MainActivity;)Z
    move-result v1
    if-nez v1,:k399_confirm_ok
    const-string v1,"Downloads unavailable in this session."
    invoke-virtual {v0,v1},Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V
    return-void
    :k399_confirm_ok
    invoke-virtual {p1},Landroid/widget/CheckBox;->isChecked()Z
    move-result p5
    const-string v1,"downloadsWifiOnly"
    invoke-virtual {v0,v1,p5},Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;Z)V
    invoke-static {p0,p2,p3,p4,p5},Lcom/kannova/app/MediaProvider399;->save(Lcom/kannova/app/Downloads;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    return-void
.end method

.method synthetic lambda$direct$6$com-kannova-app-Downloads(Ljava/lang/String;)V
    .registers 4

    .line 57
    invoke-static {p1}, Lcom/kannova/app/MainActivity;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v0, v1}, Lcom/kannova/app/Downloads;->confirm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$finishExport$12$com-kannova-app-Downloads()V
    .registers 3

    .line 68
    iget-object v0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "File exported."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$finishExport$13$com-kannova-app-Downloads()V
    .registers 3

    .line 68
    iget-object v0, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    const-string v1, "Export failed; destination may contain a partial file."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$finishExport$14$com-kannova-app-Downloads(JLandroid/net/Uri;)V
    .registers 4
    invoke-static/range {p0 .. p3}, Lcom/kannova/app/MediaRecovery399;->export(Lcom/kannova/app/Downloads;JLandroid/net/Uri;)V
    return-void
.end method

.method synthetic lambda$remove$10$com-kannova-app-Downloads(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 66
    invoke-virtual {p0}, Lcom/kannova/app/Downloads;->show()V

    return-void
.end method

.method synthetic lambda$remove$11$com-kannova-app-Downloads(Lcom/kannova/app/Downloads$Item;Landroid/content/DialogInterface;I)V
    .registers 6

    .line 66
    :try_start_0
    invoke-static {p0,p1}, Lcom/kannova/app/MediaRecovery399;->cancel(Lcom/kannova/app/Downloads;Lcom/kannova/app/Downloads$Item;)Z
    move-result p2
    if-eqz p2,:k399_provider
    goto :goto_15
    :k399_provider
    iget-object p2, p0, Lcom/kannova/app/Downloads;->dm:Landroid/app/DownloadManager;

    iget-wide v0, p1, Lcom/kannova/app/Downloads$Item;->id:J

    const/4 p1, 0x1

    new-array p1, p1, [J

    const/4 p3, 0x0

    aput-wide v0, p1, p3

    invoke-virtual {p2, p1}, Landroid/app/DownloadManager;->remove([J)I
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    goto :goto_15

    :catch_e
    iget-object p1, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    const-string p2, "Unable to delete file."

    invoke-virtual {p1, p2}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    :goto_15
    invoke-virtual {p0}, Lcom/kannova/app/Downloads;->show()V

    return-void
.end method

.method synthetic lambda$show$2$com-kannova-app-Downloads(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 49
    invoke-virtual {p0}, Lcom/kannova/app/Downloads;->direct()V

    return-void
.end method

.method synthetic lambda$show$3$com-kannova-app-Downloads(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 51
    invoke-virtual {p0}, Lcom/kannova/app/Downloads;->direct()V

    return-void
.end method

.method synthetic lambda$show$4$com-kannova-app-Downloads(Ljava/util/ArrayList;Landroid/app/AlertDialog;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 8

    .line 54
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-ge p5, p3, :cond_12

    invoke-virtual {p1, p5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/kannova/app/Downloads$Item;

    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    invoke-virtual {p0, p1}, Lcom/kannova/app/Downloads;->actions(Lcom/kannova/app/Downloads$Item;)V

    :cond_12
    return-void
.end method

.method synthetic lambda$show$5$com-kannova-app-Downloads(Ljava/lang/Runnable;Landroid/content/DialogInterface;)V
    .registers 3

    .line 55
    iget-object p2, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    iget-object p2, p2, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method open(Lcom/kannova/app/Downloads$Item;Landroid/net/Uri;)V
    .registers 5

    if-eqz p2, :cond_27

    .line 65
    :try_start_2
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/kannova/app/Downloads$Item;->mime:Ljava/lang/String;

    if-nez v1, :cond_10

    const-string p1, "application/octet-stream"

    goto :goto_12

    :cond_10
    iget-object p1, p1, Lcom/kannova/app/Downloads$Item;->mime:Ljava/lang/String;

    :goto_12
    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    iget-object p2, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    const-string v0, "Open downloaded file"

    invoke-static {p1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/kannova/app/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_27
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2d} :catch_2d

    :catch_2d
    iget-object p1, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    const-string p2, "No compatible file viewer installed."

    invoke-virtual {p1, p2}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method remove(Lcom/kannova/app/Downloads$Item;)V
    .registers 5

    .line 66
    iget-object v1, p0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    invoke-static {v1}, Lcom/kannova/app/LegacyDialogs;->downloadBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Delete "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lcom/kannova/app/Downloads$Item;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "This cancels any active download and removes the saved file. Exported copies are not affected."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/Downloads;)V

    const-string v2, "Keep"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/Downloads$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/Downloads;Lcom/kannova/app/Downloads$Item;)V

    const-string p1, "Delete"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-static {p1}, Lcom/kannova/app/LegacyDialogs;->showDownload(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    return-void
.end method

.method show()V
    .registers 1
    invoke-static {p0},Lcom/kannova/app/MediaLibrary399;->show(Lcom/kannova/app/Downloads;)V
    return-void
.end method
