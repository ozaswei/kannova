.class public final synthetic Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/kannova/app/MainActivity$TextAction;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/ControlCenter;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda18;->f$0:Lcom/kannova/app/ControlCenter;

    iput-object p2, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda18;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/String;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda18;->f$0:Lcom/kannova/app/ControlCenter;

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda18;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/ControlCenter;->lambda$bookmarks$17$com-kannova-app-ControlCenter(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
