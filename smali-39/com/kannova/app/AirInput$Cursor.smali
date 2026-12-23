.class final Lcom/kannova/app/AirInput$Cursor;
.super Landroid/graphics/drawable/Drawable;
.source "AirInput.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/AirInput;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Cursor"
.end annotation


# instance fields
.field border:I

.field color:I

.field halo:Z

.field final paint:Landroid/graphics/Paint;

.field radius:I


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 53
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 54
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/kannova/app/AirInput$Cursor;->paint:Landroid/graphics/Paint;

    .line 53
    return-void
.end method

.method synthetic constructor <init>(Lcom/kannova/app/AirInput$Cursor;)V
    .registers 2

    .line 53
    invoke-direct {p0}, Lcom/kannova/app/AirInput$Cursor;-><init>()V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 6

    .line 57
    invoke-virtual {p0}, Lcom/kannova/app/AirInput$Cursor;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v0

    invoke-virtual {p0}, Lcom/kannova/app/AirInput$Cursor;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v1

    .line 58
    iget-boolean v2, p0, Lcom/kannova/app/AirInput$Cursor;->halo:Z

    if-eqz v2, :cond_29

    iget-object v2, p0, Lcom/kannova/app/AirInput$Cursor;->paint:Landroid/graphics/Paint;

    const v3, -0x663b5a01

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget v2, p0, Lcom/kannova/app/AirInput$Cursor;->radius:I

    iget v3, p0, Lcom/kannova/app/AirInput$Cursor;->border:I

    mul-int/lit8 v3, v3, 0x4

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, p0, Lcom/kannova/app/AirInput$Cursor;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 59
    :cond_29
    iget-object v2, p0, Lcom/kannova/app/AirInput$Cursor;->paint:Landroid/graphics/Paint;

    const/high16 v3, -0x40000000    # -2.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget v2, p0, Lcom/kannova/app/AirInput$Cursor;->radius:I

    iget v3, p0, Lcom/kannova/app/AirInput$Cursor;->border:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, p0, Lcom/kannova/app/AirInput$Cursor;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 60
    iget-object v2, p0, Lcom/kannova/app/AirInput$Cursor;->paint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget v2, p0, Lcom/kannova/app/AirInput$Cursor;->radius:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/kannova/app/AirInput$Cursor;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 61
    iget-object v2, p0, Lcom/kannova/app/AirInput$Cursor;->paint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/kannova/app/AirInput$Cursor;->color:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget v2, p0, Lcom/kannova/app/AirInput$Cursor;->radius:I

    int-to-float v2, v2

    const v3, 0x3f11eb85    # 0.57f

    mul-float/2addr v2, v3

    iget-object v3, p0, Lcom/kannova/app/AirInput$Cursor;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 62
    return-void
.end method

.method public getOpacity()I
    .registers 2

    .line 65
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 3

    .line 63
    iget-object v0, p0, Lcom/kannova/app/AirInput$Cursor;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    .line 64
    iget-object v0, p0, Lcom/kannova/app/AirInput$Cursor;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
