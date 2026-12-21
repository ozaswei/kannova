.class public final synthetic Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirPanel;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirPanel;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda20;->f$0:Lcom/kannova/app/AirPanel;

    iput p2, p0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda20;->f$1:I

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda20;->f$0:Lcom/kannova/app/AirPanel;

    iget v1, p0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda20;->f$1:I

    invoke-virtual {v0, v1, p1, p2}, Lcom/kannova/app/AirPanel;->lambda$scrollButton$28$com-kannova-app-AirPanel(ILandroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
