.class Lcom/kannova/app/ControlCenter$2;
.super Ljava/lang/Object;
.source "ControlCenter.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/ControlCenter;->main()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/ControlCenter;

.field final synthetic val$setStart:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/kannova/app/ControlCenter;Landroid/widget/TextView;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 227
    iput-object p1, p0, Lcom/kannova/app/ControlCenter$2;->this$0:Lcom/kannova/app/ControlCenter;

    iput-object p2, p0, Lcom/kannova/app/ControlCenter$2;->val$setStart:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 229
    iget-object p1, p0, Lcom/kannova/app/ControlCenter$2;->this$0:Lcom/kannova/app/ControlCenter;

    iget-object p2, p0, Lcom/kannova/app/ControlCenter$2;->val$setStart:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Lcom/kannova/app/ControlCenter;->updateStartPageButton(Landroid/widget/TextView;)V

    return-void
.end method
