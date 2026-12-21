.class public final synthetic Lcom/kannova/app/LaunchNova$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/LaunchNova;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/LaunchNova;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/LaunchNova$$ExternalSyntheticLambda1;->f$0:Lcom/kannova/app/LaunchNova;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/kannova/app/LaunchNova$$ExternalSyntheticLambda1;->f$0:Lcom/kannova/app/LaunchNova;

    invoke-static {v0}, Lcom/kannova/app/LaunchNova;->lambda$show$0(Lcom/kannova/app/LaunchNova;)V

    return-void
.end method
