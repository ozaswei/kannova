.class Lcom/kannova/app/MainActivity$Pointer;
.super Landroid/view/View;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Pointer"
.end annotation


# instance fields
.field final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/kannova/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/kannova/app/MainActivity;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 422
    iput-object p1, p0, Lcom/kannova/app/MainActivity$Pointer;->this$0:Lcom/kannova/app/MainActivity;

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 421
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/kannova/app/MainActivity$Pointer;->p:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 422
    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity$Pointer;->setFocusable(Z)V

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity$Pointer;->setClickable(Z)V

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity$Pointer;->setImportantForAccessibility(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 423
    iget-object v0, p0, Lcom/kannova/app/MainActivity$Pointer;->this$0:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->usePointer()Z

    move-result v0

    if-eqz v0, :cond_6d

    iget-object v0, p0, Lcom/kannova/app/MainActivity$Pointer;->this$0:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->visiblePointer:Z

    if-eqz v0, :cond_6d

    iget-object v0, p0, Lcom/kannova/app/MainActivity$Pointer;->this$0:Lcom/kannova/app/MainActivity;

    iget v0, v0, Lcom/kannova/app/MainActivity;->x:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_18

    goto :goto_6d

    :cond_18
    iget-object v0, p0, Lcom/kannova/app/MainActivity$Pointer;->this$0:Lcom/kannova/app/MainActivity;

    iget v1, v0, Lcom/kannova/app/MainActivity;->cursorSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/kannova/app/MainActivity$Pointer;->p:Landroid/graphics/Paint;

    const/high16 v2, -0x40000000    # -2.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/kannova/app/MainActivity$Pointer;->this$0:Lcom/kannova/app/MainActivity;

    iget v1, v1, Lcom/kannova/app/MainActivity;->x:F

    iget-object v2, p0, Lcom/kannova/app/MainActivity$Pointer;->this$0:Lcom/kannova/app/MainActivity;

    iget v2, v2, Lcom/kannova/app/MainActivity;->y:F

    iget-object v3, p0, Lcom/kannova/app/MainActivity$Pointer;->this$0:Lcom/kannova/app/MainActivity;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v3, v4}, Lcom/kannova/app/MainActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v0

    iget-object v4, p0, Lcom/kannova/app/MainActivity$Pointer;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lcom/kannova/app/MainActivity$Pointer;->p:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/kannova/app/MainActivity$Pointer;->this$0:Lcom/kannova/app/MainActivity;

    iget v1, v1, Lcom/kannova/app/MainActivity;->x:F

    iget-object v2, p0, Lcom/kannova/app/MainActivity$Pointer;->this$0:Lcom/kannova/app/MainActivity;

    iget v2, v2, Lcom/kannova/app/MainActivity;->y:F

    iget-object v3, p0, Lcom/kannova/app/MainActivity$Pointer;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lcom/kannova/app/MainActivity$Pointer;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/kannova/app/MainActivity$Pointer;->this$0:Lcom/kannova/app/MainActivity;

    iget v2, v2, Lcom/kannova/app/MainActivity;->cursorColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/kannova/app/MainActivity$Pointer;->this$0:Lcom/kannova/app/MainActivity;

    iget v1, v1, Lcom/kannova/app/MainActivity;->x:F

    iget-object v2, p0, Lcom/kannova/app/MainActivity$Pointer;->this$0:Lcom/kannova/app/MainActivity;

    iget v2, v2, Lcom/kannova/app/MainActivity;->y:F

    const v3, 0x3f11eb85    # 0.57f

    mul-float/2addr v0, v3

    iget-object v3, p0, Lcom/kannova/app/MainActivity$Pointer;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_6d
    :goto_6d
    return-void
.end method
