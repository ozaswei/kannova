.class public final synthetic Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Upstream399$Options;

.field public final synthetic f$1:[Z

.field public final synthetic f$2:Lorg/mozilla/geckoview/GeckoSession;

.field public final synthetic f$3:Ljava/lang/Runnable;

.field public final synthetic f$4:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic f$5:Lcom/kannova/app/Upstream399$Answer;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Upstream399$Options;[ZLorg/mozilla/geckoview/GeckoSession;Ljava/lang/Runnable;Lorg/mozilla/geckoview/GeckoResult;Lcom/kannova/app/Upstream399$Answer;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda2;->f$0:Lcom/kannova/app/Upstream399$Options;

    iput-object p2, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda2;->f$1:[Z

    iput-object p3, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda2;->f$2:Lorg/mozilla/geckoview/GeckoSession;

    iput-object p4, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda2;->f$3:Ljava/lang/Runnable;

    iput-object p5, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda2;->f$4:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p6, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda2;->f$5:Lcom/kannova/app/Upstream399$Answer;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 11

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda2;->f$0:Lcom/kannova/app/Upstream399$Options;

    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda2;->f$1:[Z

    iget-object v2, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda2;->f$2:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v3, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda2;->f$3:Ljava/lang/Runnable;

    iget-object v4, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda2;->f$4:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v5, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda2;->f$5:Lcom/kannova/app/Upstream399$Answer;

    move-object v6, p1

    move v7, p2

    invoke-virtual/range {v0 .. v7}, Lcom/kannova/app/Upstream399$Options;->lambda$4$com-kannova-app-Upstream399$Options([ZLorg/mozilla/geckoview/GeckoSession;Ljava/lang/Runnable;Lorg/mozilla/geckoview/GeckoResult;Lcom/kannova/app/Upstream399$Answer;Landroid/content/DialogInterface;I)V

    return-void
.end method
