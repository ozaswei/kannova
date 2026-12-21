.class public final synthetic Lcom/kannova/app/AirTrustUi$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirPanel;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirPanel;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirTrustUi$$ExternalSyntheticLambda4;->f$0:Lcom/kannova/app/AirPanel;

    iput-boolean p2, p0, Lcom/kannova/app/AirTrustUi$$ExternalSyntheticLambda4;->f$1:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirTrustUi$$ExternalSyntheticLambda4;->f$0:Lcom/kannova/app/AirPanel;

    iget-boolean v1, p0, Lcom/kannova/app/AirTrustUi$$ExternalSyntheticLambda4;->f$1:Z

    invoke-static {v0, v1, p1, p2}, Lcom/kannova/app/AirTrustUi;->lambda$unpair$1(Lcom/kannova/app/AirPanel;ZLandroid/content/DialogInterface;I)V

    return-void
.end method
