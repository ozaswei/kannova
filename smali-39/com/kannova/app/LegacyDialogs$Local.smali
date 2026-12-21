.class final Lcom/kannova/app/LegacyDialogs$Local;
.super Ljava/lang/Object;
.source "LegacyDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/LegacyDialogs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Local"
.end annotation


# instance fields
.field final dialog:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Dialog;",
            ">;"
        }
    .end annotation
.end field

.field showing:Z

.field final until:J


# direct methods
.method constructor <init>(Landroid/app/Dialog;)V
    .registers 6

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x7d0

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/kannova/app/LegacyDialogs$Local;->until:J

    .line 32
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/kannova/app/LegacyDialogs$Local;->dialog:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    iput-boolean p1, p0, Lcom/kannova/app/LegacyDialogs$Local;->showing:Z

    return-void
.end method
