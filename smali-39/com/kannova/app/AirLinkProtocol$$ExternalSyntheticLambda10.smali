.class public final synthetic Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirLinkProtocol;

.field public final synthetic f$1:Lcom/kannova/app/AirLinkProtocol$Ticket;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Z

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirLinkProtocol;Lcom/kannova/app/AirLinkProtocol$Ticket;ZZZ)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda10;->f$0:Lcom/kannova/app/AirLinkProtocol;

    iput-object p2, p0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda10;->f$1:Lcom/kannova/app/AirLinkProtocol$Ticket;

    iput-boolean p3, p0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda10;->f$2:Z

    iput-boolean p4, p0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda10;->f$3:Z

    iput-boolean p5, p0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda10;->f$4:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda10;->f$0:Lcom/kannova/app/AirLinkProtocol;

    iget-object v1, p0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda10;->f$1:Lcom/kannova/app/AirLinkProtocol$Ticket;

    iget-boolean v2, p0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda10;->f$2:Z

    iget-boolean v3, p0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda10;->f$3:Z

    iget-boolean v4, p0, Lcom/kannova/app/AirLinkProtocol$$ExternalSyntheticLambda10;->f$4:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/kannova/app/AirLinkProtocol;->lambda$1$com-kannova-app-AirLinkProtocol(Lcom/kannova/app/AirLinkProtocol$Ticket;ZZZ)V

    return-void
.end method
