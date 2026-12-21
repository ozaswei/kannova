.class public final synthetic Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirControl;

.field public final synthetic f$1:Lcom/kannova/app/AirEditor39a$Target;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Target;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda2;->f$0:Lcom/kannova/app/AirControl;

    iput-object p2, p0, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda2;->f$1:Lcom/kannova/app/AirEditor39a$Target;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda2;->f$0:Lcom/kannova/app/AirControl;

    iget-object v1, p0, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda2;->f$1:Lcom/kannova/app/AirEditor39a$Target;

    invoke-static {v0, v1}, Lcom/kannova/app/AirEditor39a;->lambda$5(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Target;)V

    return-void
.end method
