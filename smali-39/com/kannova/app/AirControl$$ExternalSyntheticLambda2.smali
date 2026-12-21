.class public final synthetic Lcom/kannova/app/AirControl$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirControl;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirControl;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirControl$$ExternalSyntheticLambda2;->f$0:Lcom/kannova/app/AirControl;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirControl$$ExternalSyntheticLambda2;->f$0:Lcom/kannova/app/AirControl;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/kannova/app/AirControl;->lambda$scan$0$com-kannova-app-AirControl(Ljava/lang/String;)V

    return-void
.end method
