.class public final synthetic Lcom/kannova/app/GeckoBrowser$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/GeckoBrowser;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/GeckoBrowser;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser$$ExternalSyntheticLambda1;->f$0:Lcom/kannova/app/GeckoBrowser;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$$ExternalSyntheticLambda1;->f$0:Lcom/kannova/app/GeckoBrowser;

    check-cast p1, Lorg/mozilla/geckoview/WebExtension;

    invoke-virtual {v0, p1}, Lcom/kannova/app/GeckoBrowser;->lambda$new$0$com-kannova-app-GeckoBrowser(Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method
