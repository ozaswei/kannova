.class public final synthetic Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic f$2:Lcom/kannova/app/Upstream399$Answer;


# direct methods
.method public synthetic constructor <init>([ZLorg/mozilla/geckoview/GeckoResult;Lcom/kannova/app/Upstream399$Answer;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda0;->f$0:[Z

    iput-object p2, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda0;->f$1:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p3, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda0;->f$2:Lcom/kannova/app/Upstream399$Answer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda0;->f$0:[Z

    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda0;->f$1:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v2, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda0;->f$2:Lcom/kannova/app/Upstream399$Answer;

    invoke-static {v0, v1, v2}, Lcom/kannova/app/Upstream399$Options;->lambda$2([ZLorg/mozilla/geckoview/GeckoResult;Lcom/kannova/app/Upstream399$Answer;)V

    return-void
.end method
