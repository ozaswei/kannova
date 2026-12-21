.class public final synthetic Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Upstream399;

.field public final synthetic f$1:[Z

.field public final synthetic f$2:Lcom/kannova/app/Upstream399$Lease;

.field public final synthetic f$3:Ljava/lang/Runnable;

.field public final synthetic f$4:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Upstream399;[ZLcom/kannova/app/Upstream399$Lease;Ljava/lang/Runnable;Lorg/mozilla/geckoview/GeckoResult;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda7;->f$0:Lcom/kannova/app/Upstream399;

    iput-object p2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda7;->f$1:[Z

    iput-object p3, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda7;->f$2:Lcom/kannova/app/Upstream399$Lease;

    iput-object p4, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda7;->f$3:Ljava/lang/Runnable;

    iput-object p5, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda7;->f$4:Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 10

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda7;->f$0:Lcom/kannova/app/Upstream399;

    iget-object v1, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda7;->f$1:[Z

    iget-object v2, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda7;->f$2:Lcom/kannova/app/Upstream399$Lease;

    iget-object v3, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda7;->f$3:Ljava/lang/Runnable;

    iget-object v4, p0, Lcom/kannova/app/Upstream399$$ExternalSyntheticLambda7;->f$4:Lorg/mozilla/geckoview/GeckoResult;

    move-object v5, p1

    move v6, p2

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/Upstream399;->lambda$34$com-kannova-app-Upstream399([ZLcom/kannova/app/Upstream399$Lease;Ljava/lang/Runnable;Lorg/mozilla/geckoview/GeckoResult;Landroid/content/DialogInterface;I)V

    return-void
.end method
