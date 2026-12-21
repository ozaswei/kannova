.class public final synthetic Lcom/kannova/app/SecureRetryAndroid410$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Landroid/net/Network;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/net/Network;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/SecureRetryAndroid410$$ExternalSyntheticLambda1;->f$0:Landroid/net/Network;

    iput-object p2, p0, Lcom/kannova/app/SecureRetryAndroid410$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/SecureRetryAndroid410$$ExternalSyntheticLambda1;->f$0:Landroid/net/Network;

    iget-object v1, p0, Lcom/kannova/app/SecureRetryAndroid410$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/kannova/app/SecureRetryAndroid410;->lambda$1(Landroid/net/Network;Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v0

    return-object v0
.end method
