.class public final synthetic Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Upstream399;

.field public final synthetic f$1:Lcom/kannova/app/Upstream399$Lease;

.field public final synthetic f$2:Lcom/kannova/app/GeckoBrowser;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/Upstream399$Lease;Lcom/kannova/app/GeckoBrowser;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda11;->f$0:Lcom/kannova/app/Upstream399;

    iput-object p2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda11;->f$1:Lcom/kannova/app/Upstream399$Lease;

    iput-object p3, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda11;->f$2:Lcom/kannova/app/GeckoBrowser;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda11;->f$0:Lcom/kannova/app/Upstream399;

    iget-object v1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda11;->f$1:Lcom/kannova/app/Upstream399$Lease;

    iget-object v2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda11;->f$2:Lcom/kannova/app/GeckoBrowser;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {v0, v1, v2, p1}, Lcom/kannova/app/Upstream399;->lambda$25$com-kannova-app-Upstream399(Lcom/kannova/app/Upstream399$Lease;Lcom/kannova/app/GeckoBrowser;Ljava/lang/Boolean;)V

    return-void
.end method
