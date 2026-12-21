.class public final synthetic Lcom/kannova/app/AirHid$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirHid;

.field public final synthetic f$1:[B


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirHid;[B)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda10;->f$0:Lcom/kannova/app/AirHid;

    iput-object p2, p0, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda10;->f$1:[B

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda10;->f$0:Lcom/kannova/app/AirHid;

    iget-object v1, p0, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda10;->f$1:[B

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirHid;->lambda$send$8$com-kannova-app-AirHid([B)V

    return-void
.end method
