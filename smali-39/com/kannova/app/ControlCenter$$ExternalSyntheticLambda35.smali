.class public final synthetic Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/ControlCenter;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/ControlCenter;Ljava/lang/Runnable;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda35;->f$0:Lcom/kannova/app/ControlCenter;

    iput-object p2, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda35;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda35;->f$0:Lcom/kannova/app/ControlCenter;

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda35;->f$1:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/ControlCenter;->lambda$tile$6$com-kannova-app-ControlCenter(Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method
