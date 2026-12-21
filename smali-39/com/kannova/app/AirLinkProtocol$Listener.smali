.class interface abstract Lcom/kannova/app/AirLinkProtocol$Listener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/AirLinkProtocol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Listener"
.end annotation


# virtual methods
.method public abstract onClosed(Ljava/lang/String;)V
.end method

.method public abstract onCode(Ljava/lang/String;)V
.end method

.method public abstract onConnected()V
.end method

.method public abstract onMessage(Ljava/lang/String;)V
.end method

.method public abstract onRequest(Ljava/lang/String;)V
.end method

.method public onVerify(Ljava/lang/String;)V
    .registers 2

    return-void
.end method
