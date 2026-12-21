.class public final synthetic Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda44;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirPanel;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirPanel;Landroid/widget/EditText;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda44;->f$0:Lcom/kannova/app/AirPanel;

    iput-object p2, p0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda44;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda44;->f$0:Lcom/kannova/app/AirPanel;

    iget-object v1, p0, Lcom/kannova/app/AirPanel$$ExternalSyntheticLambda44;->f$1:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirPanel;->lambda$keyboard$12$com-kannova-app-AirPanel(Landroid/widget/EditText;)V

    return-void
.end method
