.class public final synthetic Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/ControlCenter;

.field public final synthetic f$1:Landroid/widget/SeekBar;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/ControlCenter;Landroid/widget/SeekBar;Landroid/widget/TextView;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda2;->f$0:Lcom/kannova/app/ControlCenter;

    iput-object p2, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda2;->f$1:Landroid/widget/SeekBar;

    iput-object p3, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda2;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda2;->f$0:Lcom/kannova/app/ControlCenter;

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda2;->f$1:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda2;->f$2:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2}, Lcom/kannova/app/ControlCenter;->lambda$brightnessControls$36$com-kannova-app-ControlCenter(Landroid/widget/SeekBar;Landroid/widget/TextView;)V

    return-void
.end method
