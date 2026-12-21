.class public final synthetic Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirScanner;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirScanner;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda11;->f$0:Lcom/kannova/app/AirScanner;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda11;->f$0:Lcom/kannova/app/AirScanner;

    invoke-virtual {v0, p1}, Lcom/kannova/app/AirScanner;->lambda$show$2$com-kannova-app-AirScanner(Landroid/content/DialogInterface;)V

    return-void
.end method
