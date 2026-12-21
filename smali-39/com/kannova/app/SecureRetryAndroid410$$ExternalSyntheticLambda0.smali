.class public final synthetic Lcom/kannova/app/SecureRetryAndroid410$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/kannova/app/SecureRetry410$Route;


# instance fields
.field public final synthetic f$0:Landroid/net/ConnectivityManager;

.field public final synthetic f$1:Landroid/net/Network;


# direct methods
.method public synthetic constructor <init>(Landroid/net/ConnectivityManager;Landroid/net/Network;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/SecureRetryAndroid410$$ExternalSyntheticLambda0;->f$0:Landroid/net/ConnectivityManager;

    iput-object p2, p0, Lcom/kannova/app/SecureRetryAndroid410$$ExternalSyntheticLambda0;->f$1:Landroid/net/Network;

    return-void
.end method


# virtual methods
.method public final current()Z
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/SecureRetryAndroid410$$ExternalSyntheticLambda0;->f$0:Landroid/net/ConnectivityManager;

    iget-object v1, p0, Lcom/kannova/app/SecureRetryAndroid410$$ExternalSyntheticLambda0;->f$1:Landroid/net/Network;

    invoke-static {v0, v1}, Lcom/kannova/app/SecureRetryAndroid410;->lambda$0(Landroid/net/ConnectivityManager;Landroid/net/Network;)Z

    move-result v0

    return v0
.end method
