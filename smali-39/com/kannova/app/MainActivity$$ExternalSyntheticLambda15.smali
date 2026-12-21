.class public final synthetic Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda15;->f$0:Lcom/kannova/app/MainActivity;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda15;->f$0:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->lambda$toolsMenu$62$com-kannova-app-MainActivity(Landroid/content/DialogInterface;)V

    return-void
.end method
