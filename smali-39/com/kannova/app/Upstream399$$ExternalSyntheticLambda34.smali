.class public final synthetic Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Upstream399;

.field public final synthetic f$1:Lcom/kannova/app/Upstream399$Lease;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Lcom/kannova/app/GeckoBrowser;

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/Upstream399$Lease;Ljava/io/File;Lcom/kannova/app/GeckoBrowser;I)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda34;->f$0:Lcom/kannova/app/Upstream399;

    iput-object p2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda34;->f$1:Lcom/kannova/app/Upstream399$Lease;

    iput-object p3, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda34;->f$2:Ljava/io/File;

    iput-object p4, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda34;->f$3:Lcom/kannova/app/GeckoBrowser;

    iput p5, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda34;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda34;->f$0:Lcom/kannova/app/Upstream399;

    iget-object v1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda34;->f$1:Lcom/kannova/app/Upstream399$Lease;

    iget-object v2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda34;->f$2:Ljava/io/File;

    iget-object v3, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda34;->f$3:Lcom/kannova/app/GeckoBrowser;

    iget v4, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda34;->f$4:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/kannova/app/Upstream399;->lambda$18$com-kannova-app-Upstream399(Lcom/kannova/app/Upstream399$Lease;Ljava/io/File;Lcom/kannova/app/GeckoBrowser;I)V

    return-void
.end method
