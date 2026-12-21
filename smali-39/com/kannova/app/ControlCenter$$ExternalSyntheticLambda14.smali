.class public final synthetic Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/kannova/app/MainActivity$IntAction;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/ControlCenter;

.field public final synthetic f$1:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/ControlCenter;Ljava/util/ArrayList;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda14;->f$0:Lcom/kannova/app/ControlCenter;

    iput-object p2, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda14;->f$1:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda14;->f$0:Lcom/kannova/app/ControlCenter;

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda14;->f$1:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/ControlCenter;->lambda$appearance$39$com-kannova-app-ControlCenter(Ljava/util/ArrayList;I)V

    return-void
.end method
