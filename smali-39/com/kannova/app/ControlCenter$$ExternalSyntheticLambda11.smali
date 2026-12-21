.class public final synthetic Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MainActivity$Choice;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MainActivity$Choice;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda11;->f$0:Lcom/kannova/app/MainActivity$Choice;

    iput p2, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda11;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda11;->f$0:Lcom/kannova/app/MainActivity$Choice;

    iget v1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda11;->f$1:I

    invoke-static {v0, v1}, Lcom/kannova/app/ControlCenter;->lambda$grid$7(Lcom/kannova/app/MainActivity$Choice;I)V

    return-void
.end method
