.class public final synthetic Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda41;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/kannova/app/MainActivity$Choice;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/ControlCenter;

.field public final synthetic f$1:Lcom/kannova/app/MainActivity$IntAction;

.field public final synthetic f$2:[I


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/ControlCenter;Lcom/kannova/app/MainActivity$IntAction;[I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda41;->f$0:Lcom/kannova/app/ControlCenter;

    iput-object p2, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda41;->f$1:Lcom/kannova/app/MainActivity$IntAction;

    iput-object p3, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda41;->f$2:[I

    return-void
.end method


# virtual methods
.method public final pick(I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda41;->f$0:Lcom/kannova/app/ControlCenter;

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda41;->f$1:Lcom/kannova/app/MainActivity$IntAction;

    iget-object v2, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda41;->f$2:[I

    invoke-virtual {v0, v1, v2, p1}, Lcom/kannova/app/ControlCenter;->lambda$slider$27$com-kannova-app-ControlCenter(Lcom/kannova/app/MainActivity$IntAction;[II)V

    return-void
.end method
