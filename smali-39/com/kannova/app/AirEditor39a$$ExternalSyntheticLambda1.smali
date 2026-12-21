.class public final synthetic Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirControl;

.field public final synthetic f$1:Lcom/kannova/app/AirEditor39a$Target;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Target;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda1;->f$0:Lcom/kannova/app/AirControl;

    iput-object p2, p0, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda1;->f$1:Lcom/kannova/app/AirEditor39a$Target;

    iput-object p3, p0, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda1;->f$0:Lcom/kannova/app/AirControl;

    iget-object v1, p0, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda1;->f$1:Lcom/kannova/app/AirEditor39a$Target;

    iget-object v2, p0, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lcom/kannova/app/AirEditor39a;->lambda$7(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Target;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
