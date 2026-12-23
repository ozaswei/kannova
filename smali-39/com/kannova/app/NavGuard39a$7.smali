.class Lcom/kannova/app/NavGuard39a$7;
.super Ljava/lang/Object;
.source "NavGuard39a.java"

# interfaces
.implements Lcom/kannova/app/MainActivity$Choice;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/NavGuard39a;->showDiagnostics(Lcom/kannova/app/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Lcom/kannova/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/kannova/app/MainActivity;)V
    .registers 2

    .line 463
    iput-object p1, p0, Lcom/kannova/app/NavGuard39a$7;->val$a:Lcom/kannova/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pick(I)V
    .registers 4

    .line 464
    iget-object p1, p0, Lcom/kannova/app/NavGuard39a$7;->val$a:Lcom/kannova/app/MainActivity;

    invoke-virtual {p1}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result p1

    if-eqz p1, :cond_9

    return-void

    .line 465
    :cond_9
    :try_start_9
    iget-object p1, p0, Lcom/kannova/app/NavGuard39a$7;->val$a:Lcom/kannova/app/MainActivity;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.DATE_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_15
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_15} :catch_16

    goto :goto_1e

    .line 466
    :catch_16
    move-exception p1

    iget-object p1, p0, Lcom/kannova/app/NavGuard39a$7;->val$a:Lcom/kannova/app/MainActivity;

    const-string v0, "Open date & time in your device settings."

    invoke-virtual {p1, v0}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 467
    :goto_1e
    return-void
.end method
