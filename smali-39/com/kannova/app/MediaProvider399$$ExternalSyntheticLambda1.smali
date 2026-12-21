.class public final synthetic Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Downloads;

.field public final synthetic f$1:J

.field public final synthetic f$2:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Downloads;JLandroid/net/Uri;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda1;->f$0:Lcom/kannova/app/Downloads;

    iput-wide p2, p0, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda1;->f$1:J

    iput-object p4, p0, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda1;->f$2:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda1;->f$0:Lcom/kannova/app/Downloads;

    iget-wide v1, p0, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda1;->f$1:J

    iget-object v3, p0, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda1;->f$2:Landroid/net/Uri;

    invoke-static {v0, v1, v2, v3}, Lcom/kannova/app/MediaProvider399;->lambda$4(Lcom/kannova/app/Downloads;JLandroid/net/Uri;)V

    return-void
.end method
