.class public final synthetic Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/Upstream399$Options;

.field public final synthetic f$1:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/Upstream399$Options;Landroid/app/AlertDialog;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda4;->f$0:Lcom/kannova/app/Upstream399$Options;

    iput-object p2, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda4;->f$1:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda4;->f$0:Lcom/kannova/app/Upstream399$Options;

    iget-object v1, p0, Lcom/kannova/app/Upstream399$Options$$ExternalSyntheticLambda4;->f$1:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1}, Lcom/kannova/app/Upstream399$Options;->lambda$6$com-kannova-app-Upstream399$Options(Landroid/app/AlertDialog;)V

    return-void
.end method
