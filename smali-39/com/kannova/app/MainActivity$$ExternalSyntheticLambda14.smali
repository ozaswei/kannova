.class public final synthetic Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MainActivity;

.field public final synthetic f$1:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MainActivity;Landroid/app/AlertDialog;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda14;->f$0:Lcom/kannova/app/MainActivity;

    iput-object p2, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda14;->f$1:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda14;->f$0:Lcom/kannova/app/MainActivity;

    iget-object v1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda14;->f$1:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/MainActivity;->lambda$toolsMenu$61$com-kannova-app-MainActivity(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V

    return-void
.end method
