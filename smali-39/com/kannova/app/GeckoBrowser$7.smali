.class Lcom/kannova/app/GeckoBrowser$7;
.super Ljava/lang/Object;
.source "GeckoBrowser.java"

# interfaces
.implements Lorg/mozilla/geckoview/ContentBlocking$Delegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/GeckoBrowser;-><init>(Lcom/kannova/app/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/GeckoBrowser;


# direct methods
.method constructor <init>(Lcom/kannova/app/GeckoBrowser;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 115
    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser$7;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onContentBlocked(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;)V
    .registers 3

    .line 115
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$7;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean p1, p1, Lcom/kannova/app/MainActivity;->stats:Z

    if-eqz p1, :cond_17

    invoke-virtual {p2}, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->isBlocking()Z

    move-result p1

    if-eqz p1, :cond_17

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$7;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object p1, p1, Lcom/kannova/app/MainActivity;->trackers:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :cond_17
    return-void
.end method
