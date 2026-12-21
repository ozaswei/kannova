.class public final synthetic Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda47;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/ControlCenter;

.field public final synthetic f$1:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/ControlCenter;Landroid/widget/LinearLayout;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda47;->f$0:Lcom/kannova/app/ControlCenter;

    iput-object p2, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda47;->f$1:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda47;->f$0:Lcom/kannova/app/ControlCenter;

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda47;->f$1:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Lcom/kannova/app/ControlCenter;->lambda$main$11$com-kannova-app-ControlCenter(Landroid/widget/LinearLayout;)V

    return-void
.end method
