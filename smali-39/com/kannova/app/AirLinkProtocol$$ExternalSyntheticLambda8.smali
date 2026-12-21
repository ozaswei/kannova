.class public final synthetic Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirLinkProtocol$Listener;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirLinkProtocol$Listener;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda8;->f$0:Lcom/kannova/app/AirLinkProtocol$Listener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda8;->f$0:Lcom/kannova/app/AirLinkProtocol$Listener;

    invoke-interface {v0}, Lcom/kannova/app/AirLinkProtocol$Listener;->onConnected()V

    return-void
.end method
