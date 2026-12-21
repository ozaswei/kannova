.class public final synthetic Lcom/kannova/app/AirUi39a$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirUi39a$$ExternalSyntheticLambda0;->f$0:Lcom/kannova/app/MainActivity;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirUi39a$$ExternalSyntheticLambda0;->f$0:Lcom/kannova/app/MainActivity;

    invoke-static {v0, p1, p2, p3}, Lcom/kannova/app/AirUi39a;->lambda$0(Lcom/kannova/app/MainActivity;Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
