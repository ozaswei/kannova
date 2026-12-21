.class public final synthetic Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/kannova/app/MainActivity$Choice;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Upstream399;

.field public final synthetic f$1:Lcom/kannova/app/GeckoBrowser;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda27;->f$0:Lcom/kannova/app/Upstream399;

    iput-object p2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda27;->f$1:Lcom/kannova/app/GeckoBrowser;

    iput-boolean p3, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda27;->f$2:Z

    return-void
.end method


# virtual methods
.method public final pick(I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda27;->f$0:Lcom/kannova/app/Upstream399;

    iget-object v1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda27;->f$1:Lcom/kannova/app/GeckoBrowser;

    iget-boolean v2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda27;->f$2:Z

    invoke-virtual {v0, v1, v2, p1}, Lcom/kannova/app/Upstream399;->lambda$10$com-kannova-app-Upstream399(Lcom/kannova/app/GeckoBrowser;ZI)V

    return-void
.end method
