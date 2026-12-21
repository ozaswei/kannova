.class final Lcom/kannova/app/CloseAppAction;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "CloseAppAction.java"

.field private final activity:Lcom/kannova/app/MainActivity;

.method private constructor <init>(Lcom/kannova/app/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/kannova/app/CloseAppAction;->activity:Lcom/kannova/app/MainActivity;
    return-void
.end method

.method static appendFooter(Lcom/kannova/app/ControlCenter;)V
    .locals 6

    move-object v0, p0
    iget-object v1, p0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;
    new-instance v4, Lcom/kannova/app/CloseAppAction;
    invoke-direct {v4, v1}, Lcom/kannova/app/CloseAppAction;-><init>(Lcom/kannova/app/MainActivity;)V
    new-instance v5, Landroid/widget/LinearLayout;
    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x0
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V
    const-string v1, "Close app"
    const-string v2, ""
    const-string v3, "exit"
    invoke-virtual/range {v0 .. v5}, Lcom/kannova/app/ControlCenter;->tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Landroid/widget/LinearLayout;)V
    const/4 v1, -0x2
    invoke-virtual {v0, v5, v1}, Lcom/kannova/app/ControlCenter;->addSetting(Landroid/view/View;I)V
    return-void
.end method

.method public run()V
    .locals 1
    iget-object v0,p0,Lcom/kannova/app/CloseAppAction;->activity:Lcom/kannova/app/MainActivity;
    invoke-static {v0}, Lcom/kannova/app/GracefulClose399;->request(Lcom/kannova/app/MainActivity;)V
    return-void
.end method
