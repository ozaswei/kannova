.class public final synthetic Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Upstream399;

.field public final synthetic f$1:Lcom/kannova/app/Upstream399$Lease;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/Upstream399$Lease;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda35;->f$0:Lcom/kannova/app/Upstream399;

    iput-object p2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda35;->f$1:Lcom/kannova/app/Upstream399$Lease;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda35;->f$0:Lcom/kannova/app/Upstream399;

    iget-object v1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda35;->f$1:Lcom/kannova/app/Upstream399$Lease;

    invoke-virtual {v0, v1}, Lcom/kannova/app/Upstream399;->lambda$20$com-kannova-app-Upstream399(Lcom/kannova/app/Upstream399$Lease;)V

    return-void
.end method
