.class final Lcom/kannova/app/AirControl$Ambient;
.super Ljava/lang/Object;
.source "AirControl.java"
.implements Ljava/lang/Runnable;
.field private final control:Lcom/kannova/app/AirControl;
.method constructor <init>(Lcom/kannova/app/AirControl;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/kannova/app/AirControl$Ambient;->control:Lcom/kannova/app/AirControl;
    return-void
.end method
.method public run()V
    .registers 2
    iget-object v0, p0, Lcom/kannova/app/AirControl$Ambient;->control:Lcom/kannova/app/AirControl;
    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->startTrusted()V
    return-void
.end method
