.class final Lcom/kannova/app/AirFullscreenAction;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private final c:Lcom/kannova/app/AirControl;

.method constructor <init>(Lcom/kannova/app/AirControl;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/kannova/app/AirFullscreenAction;->c:Lcom/kannova/app/AirControl;
    return-void
.end method

.method public run()V
    .registers 3
    iget-object v0, p0, Lcom/kannova/app/AirFullscreenAction;->c:Lcom/kannova/app/AirControl;
    const-string v1, "fullscreen"
    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->op(Ljava/lang/String;)V
    return-void
.end method
