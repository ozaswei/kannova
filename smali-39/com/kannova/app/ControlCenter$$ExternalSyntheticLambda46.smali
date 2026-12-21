.class public final synthetic Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda46;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda46;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda46;->f$0:Ljava/lang/Runnable;

    invoke-static {v0, p1, p2, p3}, Lcom/kannova/app/ControlCenter;->lambda$main$10(Ljava/lang/Runnable;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
