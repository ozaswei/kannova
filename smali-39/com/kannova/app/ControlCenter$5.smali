.class Lcom/kannova/app/ControlCenter$5;
.super Ljava/lang/Object;
.source "ControlCenter.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/ControlCenter;->seek(Ljava/lang/String;IIIILcom/kannova/app/MainActivity$IntAction;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/ControlCenter;

.field final synthetic val$cb:Lcom/kannova/app/MainActivity$IntAction;

.field final synthetic val$label:Ljava/lang/String;

.field final synthetic val$min:I

.field final synthetic val$number:Landroid/widget/TextView;

.field final synthetic val$step:I


# direct methods
.method constructor <init>(Lcom/kannova/app/ControlCenter;Landroid/widget/TextView;Ljava/lang/String;IILcom/kannova/app/MainActivity$IntAction;)V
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

    .line 304
    iput-object p1, p0, Lcom/kannova/app/ControlCenter$5;->this$0:Lcom/kannova/app/ControlCenter;

    iput-object p2, p0, Lcom/kannova/app/ControlCenter$5;->val$number:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/kannova/app/ControlCenter$5;->val$label:Ljava/lang/String;

    iput p4, p0, Lcom/kannova/app/ControlCenter$5;->val$min:I

    iput p5, p0, Lcom/kannova/app/ControlCenter$5;->val$step:I

    iput-object p6, p0, Lcom/kannova/app/ControlCenter$5;->val$cb:Lcom/kannova/app/MainActivity$IntAction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 7

    .line 304
    iget-object p1, p0, Lcom/kannova/app/ControlCenter$5;->val$number:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$5;->val$label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  \u00b7  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/kannova/app/ControlCenter$5;->val$min:I

    iget v2, p0, Lcom/kannova/app/ControlCenter$5;->val$step:I

    mul-int/2addr v2, p2

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_2e

    iget-object p1, p0, Lcom/kannova/app/ControlCenter$5;->val$cb:Lcom/kannova/app/MainActivity$IntAction;

    iget p3, p0, Lcom/kannova/app/ControlCenter$5;->val$min:I

    iget v0, p0, Lcom/kannova/app/ControlCenter$5;->val$step:I

    mul-int/2addr p2, v0

    add-int/2addr p3, p2

    invoke-interface {p1, p3}, Lcom/kannova/app/MainActivity$IntAction;->accept(I)V

    :cond_2e
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    return-void
.end method
