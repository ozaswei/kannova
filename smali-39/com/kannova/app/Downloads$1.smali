.class Lcom/kannova/app/Downloads$1;
.super Ljava/lang/Object;
.source "Downloads.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/Downloads;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/Downloads;

.field final synthetic val$adapter:Landroid/widget/ArrayAdapter;

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$live:Ljava/util/ArrayList;

.field final synthetic val$lv:Landroid/widget/ListView;

.field final synthetic val$rows:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/kannova/app/Downloads;Landroid/app/AlertDialog;Landroid/widget/ListView;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 53
    iput-object p1, p0, Lcom/kannova/app/Downloads$1;->this$0:Lcom/kannova/app/Downloads;

    iput-object p2, p0, Lcom/kannova/app/Downloads$1;->val$dialog:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/kannova/app/Downloads$1;->val$lv:Landroid/widget/ListView;

    iput-object p4, p0, Lcom/kannova/app/Downloads$1;->val$live:Ljava/util/ArrayList;

    iput-object p5, p0, Lcom/kannova/app/Downloads$1;->val$rows:Ljava/util/ArrayList;

    iput-object p6, p0, Lcom/kannova/app/Downloads$1;->val$adapter:Landroid/widget/ArrayAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 53
    iget-object v0, p0, Lcom/kannova/app/Downloads$1;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/kannova/app/Downloads$1;->val$lv:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getSelectedItemPosition()I

    move-result v0

    const-wide/16 v1, -0x1

    if-ltz v0, :cond_32

    iget-object v0, p0, Lcom/kannova/app/Downloads$1;->val$lv:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getSelectedItemPosition()I

    move-result v0

    iget-object v3, p0, Lcom/kannova/app/Downloads$1;->val$live:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_32

    iget-object v0, p0, Lcom/kannova/app/Downloads$1;->val$live:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/kannova/app/Downloads$1;->val$lv:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getSelectedItemPosition()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/kannova/app/Downloads$Item;

    iget-wide v3, v0, Lcom/kannova/app/Downloads$Item;->id:J

    goto :goto_33

    :cond_32
    move-wide v3, v1

    :goto_33
    iget-object v0, p0, Lcom/kannova/app/Downloads$1;->val$live:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/kannova/app/Downloads$1;->val$live:Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/kannova/app/Downloads$1;->this$0:Lcom/kannova/app/Downloads;

    invoke-virtual {v5}, Lcom/kannova/app/Downloads;->items()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v5, p0, Lcom/kannova/app/Downloads$1;->val$live:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_62

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/kannova/app/Downloads$Item;

    invoke-virtual {v6}, Lcom/kannova/app/Downloads$Item;->label()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4e

    :cond_62
    iget-object v5, p0, Lcom/kannova/app/Downloads$1;->val$rows:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9d

    iget-object v5, p0, Lcom/kannova/app/Downloads$1;->val$rows:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    iget-object v5, p0, Lcom/kannova/app/Downloads$1;->val$rows:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Lcom/kannova/app/Downloads$1;->val$adapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    cmp-long v0, v3, v1

    if-eqz v0, :cond_9d

    const/4 v0, 0x0

    :goto_7e
    iget-object v1, p0, Lcom/kannova/app/Downloads$1;->val$live:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_9d

    iget-object v1, p0, Lcom/kannova/app/Downloads$1;->val$live:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kannova/app/Downloads$Item;

    iget-wide v1, v1, Lcom/kannova/app/Downloads$Item;->id:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_9a

    iget-object v1, p0, Lcom/kannova/app/Downloads$1;->val$lv:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setSelection(I)V

    goto :goto_9d

    :cond_9a
    add-int/lit8 v0, v0, 0x1

    goto :goto_7e

    :cond_9d
    :goto_9d
    iget-object v0, p0, Lcom/kannova/app/Downloads$1;->this$0:Lcom/kannova/app/Downloads;

    iget-object v0, v0, Lcom/kannova/app/Downloads;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x5dc

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
