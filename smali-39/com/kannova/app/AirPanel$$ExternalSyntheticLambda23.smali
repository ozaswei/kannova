.class public final synthetic Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntConsumer;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirPanel;

.field public final synthetic f$1:[I

.field public final synthetic f$2:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirPanel;[ILandroid/widget/LinearLayout;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda23;->f$0:Lcom/kannova/app/AirPanel;

    iput-object p2, p0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda23;->f$1:[I

    iput-object p3, p0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda23;->f$2:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda23;->f$0:Lcom/kannova/app/AirPanel;

    iget-object v1, p0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda23;->f$1:[I

    iget-object v2, p0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda23;->f$2:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1, v2, p1}, Lcom/kannova/app/AirPanel;->lambda$scrolling$35$com-kannova-app-AirPanel([ILandroid/widget/LinearLayout;I)V

    return-void
.end method
