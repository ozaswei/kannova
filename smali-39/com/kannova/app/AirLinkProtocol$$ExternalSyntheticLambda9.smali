.class public final synthetic Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirLinkProtocol;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirLinkProtocol;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda9;->f$0:Lcom/kannova/app/AirLinkProtocol;

    iput-object p2, p0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda9;->f$0:Lcom/kannova/app/AirLinkProtocol;

    iget-object v1, p0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirLinkProtocol;->lambda$8$com-kannova-app-AirLinkProtocol(Ljava/lang/String;)V

    return-void
.end method
