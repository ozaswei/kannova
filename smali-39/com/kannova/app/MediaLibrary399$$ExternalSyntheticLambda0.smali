.class public final synthetic Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MediaLibrary399;

.field public final synthetic f$1:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MediaLibrary399;Ljava/util/ArrayList;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda0;->f$0:Lcom/kannova/app/MediaLibrary399;

    iput-object p2, p0, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda0;->f$1:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda0;->f$0:Lcom/kannova/app/MediaLibrary399;

    iget-object v1, p0, Lcom/kannova/app/MediaLibrary399$$ExternalSyntheticLambda0;->f$1:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/kannova/app/MediaLibrary399;->lambda$4$com-kannova-app-MediaLibrary399(Ljava/util/ArrayList;)V

    return-void
.end method
