.class public final synthetic Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Upstream399;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Upstream399;J)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda14;->f$0:Lcom/kannova/app/Upstream399;

    iput-wide p2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda14;->f$1:J

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda14;->f$0:Lcom/kannova/app/Upstream399;

    iget-wide v1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda14;->f$1:J

    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {v0, v1, v2, p1}, Lcom/kannova/app/Upstream399;->lambda$3$com-kannova-app-Upstream399(JLjava/lang/Throwable;)V

    return-void
.end method
