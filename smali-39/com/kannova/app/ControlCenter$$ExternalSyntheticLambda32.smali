.class public final synthetic Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/ControlCenter;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/ControlCenter;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda32;->f$0:Lcom/kannova/app/ControlCenter;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda32;->f$0:Lcom/kannova/app/ControlCenter;

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->lambda$restorePosition$0$com-kannova-app-ControlCenter()V

    return-void
.end method
