.class public final synthetic Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Upstream399;

.field public final synthetic f$1:Lcom/kannova/app/GeckoBrowser;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda12;->f$0:Lcom/kannova/app/Upstream399;

    iput-object p2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda12;->f$1:Lcom/kannova/app/GeckoBrowser;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda12;->f$0:Lcom/kannova/app/Upstream399;

    iget-object v1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda12;->f$1:Lcom/kannova/app/GeckoBrowser;

    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/Upstream399;->lambda$26$com-kannova-app-Upstream399(Lcom/kannova/app/GeckoBrowser;Ljava/lang/Throwable;)V

    return-void
.end method
