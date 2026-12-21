.class public final synthetic Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda45;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/kannova/app/MainActivity$Choice;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MainActivity;

.field public final synthetic f$1:Ljava/util/ArrayList;

.field public final synthetic f$2:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MainActivity;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda45;->f$0:Lcom/kannova/app/MainActivity;

    iput-object p2, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda45;->f$1:Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda45;->f$2:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final pick(I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda45;->f$0:Lcom/kannova/app/MainActivity;

    iget-object v1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda45;->f$1:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda45;->f$2:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2, p1}, Lcom/kannova/app/MainActivity;->lambda$downloadCurrentMedia$46$com-kannova-app-MainActivity(Ljava/util/ArrayList;Ljava/util/ArrayList;I)V

    return-void
.end method
