.class public final synthetic Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Downloads;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Downloads;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda2;->f$0:Lcom/kannova/app/Downloads;

    iput-object p2, p0, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda2;->f$0:Lcom/kannova/app/Downloads;

    iget-object v1, p0, Lcom/kannova/app/MediaProvider399$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/kannova/app/MediaProvider399;->lambda$1(Lcom/kannova/app/Downloads;Ljava/lang/String;)V

    return-void
.end method
