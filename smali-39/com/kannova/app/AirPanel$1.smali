.class Lcom/kannova/app/AirPanel$1;
.super Landroid/app/Dialog;
.source "AirPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/AirPanel;->page(Ljava/lang/String;Ljava/lang/Runnable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/AirPanel;


# direct methods
.method constructor <init>(Lcom/kannova/app/AirPanel;Landroid/content/Context;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 124
    iput-object p1, p0, Lcom/kannova/app/AirPanel$1;->this$0:Lcom/kannova/app/AirPanel;

    invoke-direct {p0, p2, p3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .registers 2

    .line 126
    iget-object v0, p0, Lcom/kannova/app/AirPanel$1;->this$0:Lcom/kannova/app/AirPanel;

    # getter for: Lcom/kannova/app/AirPanel;->back:Ljava/lang/Runnable;
    invoke-static {v0}, Lcom/kannova/app/AirPanel;->access$000(Lcom/kannova/app/AirPanel;)Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/kannova/app/AirPanel$1;->this$0:Lcom/kannova/app/AirPanel;

    # getter for: Lcom/kannova/app/AirPanel;->back:Ljava/lang/Runnable;
    invoke-static {v0}, Lcom/kannova/app/AirPanel;->access$000(Lcom/kannova/app/AirPanel;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_12
    iget-object v0, p0, Lcom/kannova/app/AirPanel$1;->this$0:Lcom/kannova/app/AirPanel;

    # getter for: Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;
    invoke-static {v0}, Lcom/kannova/app/AirPanel;->access$100(Lcom/kannova/app/AirPanel;)Lcom/kannova/app/AirControl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->leavePanel()V

    return-void
.end method
