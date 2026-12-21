.class public final synthetic Lcom/kannova/app/MediaRecovery399$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Downloads;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Downloads;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MediaRecovery399$$ExternalSyntheticLambda2;->f$0:Lcom/kannova/app/Downloads;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MediaRecovery399$$ExternalSyntheticLambda2;->f$0:Lcom/kannova/app/Downloads;

    invoke-static {v0}, Lcom/kannova/app/MediaRecovery399;->lambda$2(Lcom/kannova/app/Downloads;)V

    return-void
.end method
