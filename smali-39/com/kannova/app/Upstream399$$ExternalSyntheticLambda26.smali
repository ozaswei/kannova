.class public final synthetic Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/kannova/app/MainActivity$Choice;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Upstream399;

.field public final synthetic f$1:Lcom/kannova/app/GeckoBrowser;

.field public final synthetic f$2:I

.field public final synthetic f$3:Lorg/mozilla/geckoview/WebExtension;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Upstream399;Lcom/kannova/app/GeckoBrowser;ILorg/mozilla/geckoview/WebExtension;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda26;->f$0:Lcom/kannova/app/Upstream399;

    iput-object p2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda26;->f$1:Lcom/kannova/app/GeckoBrowser;

    iput p3, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda26;->f$2:I

    iput-object p4, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda26;->f$3:Lorg/mozilla/geckoview/WebExtension;

    return-void
.end method


# virtual methods
.method public final pick(I)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda26;->f$0:Lcom/kannova/app/Upstream399;

    iget-object v1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda26;->f$1:Lcom/kannova/app/GeckoBrowser;

    iget v2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda26;->f$2:I

    iget-object v3, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda26;->f$3:Lorg/mozilla/geckoview/WebExtension;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/kannova/app/Upstream399;->lambda$9$com-kannova-app-Upstream399(Lcom/kannova/app/GeckoBrowser;ILorg/mozilla/geckoview/WebExtension;I)V

    return-void
.end method
