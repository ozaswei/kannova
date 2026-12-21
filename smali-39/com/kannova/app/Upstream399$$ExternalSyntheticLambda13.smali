.class public final synthetic Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Upstream399;

.field public final synthetic f$1:J

.field public final synthetic f$2:J

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Upstream399;JJI)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda13;->f$0:Lcom/kannova/app/Upstream399;

    iput-wide p2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda13;->f$1:J

    iput-wide p4, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda13;->f$2:J

    iput p6, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda13;->f$3:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 9

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda13;->f$0:Lcom/kannova/app/Upstream399;

    iget-wide v1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda13;->f$1:J

    iget-wide v3, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda13;->f$2:J

    iget v5, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda13;->f$3:I

    move-object v6, p1

    check-cast v6, Ljava/util/List;

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/Upstream399;->lambda$2$com-kannova-app-Upstream399(JJILjava/util/List;)V

    return-void
.end method
