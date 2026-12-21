.class Lcom/kannova/app/AirPanel$2;
.super Ljava/lang/Object;
.source "AirPanel.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/AirPanel;->slider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Ljava/util/function/IntConsumer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/AirPanel;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$label:Ljava/lang/String;

.field final synthetic val$low:I

.field final synthetic val$setter:Ljava/util/function/IntConsumer;

.field final synthetic val$suffix:Ljava/lang/String;

.field final synthetic val$value:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/kannova/app/AirPanel;Landroid/widget/TextView;Ljava/lang/String;ILjava/lang/String;Ljava/util/function/IntConsumer;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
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
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 372
    iput-object p1, p0, Lcom/kannova/app/AirPanel$2;->this$0:Lcom/kannova/app/AirPanel;

    iput-object p2, p0, Lcom/kannova/app/AirPanel$2;->val$value:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/kannova/app/AirPanel$2;->val$label:Ljava/lang/String;

    iput p4, p0, Lcom/kannova/app/AirPanel$2;->val$low:I

    iput-object p5, p0, Lcom/kannova/app/AirPanel$2;->val$suffix:Ljava/lang/String;

    iput-object p6, p0, Lcom/kannova/app/AirPanel$2;->val$setter:Ljava/util/function/IntConsumer;

    iput-object p7, p0, Lcom/kannova/app/AirPanel$2;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 7

    .line 374
    iget-object v0, p0, Lcom/kannova/app/AirPanel$2;->val$value:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/kannova/app/AirPanel$2;->val$label:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "   "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/kannova/app/AirPanel$2;->val$low:I

    add-int/2addr v2, p2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/kannova/app/AirPanel$2;->val$suffix:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 375
    iget-object v0, p0, Lcom/kannova/app/AirPanel$2;->val$setter:Ljava/util/function/IntConsumer;

    iget v1, p0, Lcom/kannova/app/AirPanel$2;->val$low:I

    add-int/2addr v1, p2

    invoke-interface {v0, v1}, Ljava/util/function/IntConsumer;->accept(I)V

    .line 376
    invoke-virtual {p1}, Landroid/widget/SeekBar;->isPressed()Z

    move-result p1

    if-nez p1, :cond_4a

    if-eqz p3, :cond_4a

    iget-object p1, p0, Lcom/kannova/app/AirPanel$2;->this$0:Lcom/kannova/app/AirPanel;

    # getter for: Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;
    invoke-static {p1}, Lcom/kannova/app/AirPanel;->access$200(Lcom/kannova/app/AirPanel;)Lcom/kannova/app/MainActivity;

    move-result-object p1

    iget-object p3, p0, Lcom/kannova/app/AirPanel$2;->val$key:Ljava/lang/String;

    iget v0, p0, Lcom/kannova/app/AirPanel$2;->val$low:I

    add-int/2addr p2, v0

    invoke-virtual {p1, p3, p2}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/kannova/app/AirPanel$2;->this$0:Lcom/kannova/app/AirPanel;

    # getter for: Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;
    invoke-static {p1}, Lcom/kannova/app/AirPanel;->access$100(Lcom/kannova/app/AirPanel;)Lcom/kannova/app/AirControl;

    move-result-object p1

    invoke-virtual {p1}, Lcom/kannova/app/AirControl;->configure()V

    :cond_4a
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 5

    .line 380
    iget-object v0, p0, Lcom/kannova/app/AirPanel$2;->this$0:Lcom/kannova/app/AirPanel;

    # getter for: Lcom/kannova/app/AirPanel;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0}, Lcom/kannova/app/AirPanel;->access$200(Lcom/kannova/app/AirPanel;)Lcom/kannova/app/MainActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/AirPanel$2;->val$key:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    iget v2, p0, Lcom/kannova/app/AirPanel$2;->val$low:I

    add-int/2addr p1, v2

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/MainActivity;->put(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/kannova/app/AirPanel$2;->this$0:Lcom/kannova/app/AirPanel;

    # getter for: Lcom/kannova/app/AirPanel;->c:Lcom/kannova/app/AirControl;
    invoke-static {p1}, Lcom/kannova/app/AirPanel;->access$100(Lcom/kannova/app/AirPanel;)Lcom/kannova/app/AirControl;

    move-result-object p1

    invoke-virtual {p1}, Lcom/kannova/app/AirControl;->configure()V

    return-void
.end method
