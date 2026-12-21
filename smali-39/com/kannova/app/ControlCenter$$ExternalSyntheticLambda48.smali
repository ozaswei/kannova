.class public final synthetic Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda48;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/ControlCenter;

.field public final synthetic f$1:[Z

.field public final synthetic f$2:[Z

.field public final synthetic f$3:Landroid/widget/TextView;

.field public final synthetic f$4:Landroid/widget/LinearLayout;

.field public final synthetic f$5:I

.field public final synthetic f$6:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/ControlCenter;[Z[ZLandroid/widget/TextView;Landroid/widget/LinearLayout;ILandroid/widget/LinearLayout;)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda48;->f$0:Lcom/kannova/app/ControlCenter;

    iput-object p2, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda48;->f$1:[Z

    iput-object p3, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda48;->f$2:[Z

    iput-object p4, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda48;->f$3:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda48;->f$4:Landroid/widget/LinearLayout;

    iput p6, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda48;->f$5:I

    iput-object p7, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda48;->f$6:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda48;->f$0:Lcom/kannova/app/ControlCenter;

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda48;->f$1:[Z

    iget-object v2, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda48;->f$2:[Z

    iget-object v3, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda48;->f$3:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda48;->f$4:Landroid/widget/LinearLayout;

    iget v5, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda48;->f$5:I

    iget-object v6, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda48;->f$6:Landroid/widget/LinearLayout;

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/ControlCenter;->lambda$main$12$com-kannova-app-ControlCenter([Z[ZLandroid/widget/TextView;Landroid/widget/LinearLayout;ILandroid/widget/LinearLayout;)V

    return-void
.end method
