.class public final synthetic Lcom/kannova/app/GracefulClose399$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoRuntime$Delegate;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime$Delegate;J)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/GracefulClose399$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

    iput-wide p2, p0, Lcom/kannova/app/GracefulClose399$$ExternalSyntheticLambda0;->f$1:J

    return-void
.end method


# virtual methods
.method public final onShutdown()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/GracefulClose399$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

    iget-wide v1, p0, Lcom/kannova/app/GracefulClose399$$ExternalSyntheticLambda0;->f$1:J

    invoke-static {v0, v1, v2}, Lcom/kannova/app/GracefulClose399;->lambda$1(Lorg/mozilla/geckoview/GeckoRuntime$Delegate;J)V

    return-void
.end method
