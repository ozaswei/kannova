.class Lcom/kannova/app/MainActivity$GuideArt;
.super Landroid/view/View;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "GuideArt"
.end annotation


# instance fields
.field final p:Landroid/graphics/Paint;

.field final step:I

.field final synthetic this$0:Lcom/kannova/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/kannova/app/MainActivity;I)V
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 535
    iput-object p1, p0, Lcom/kannova/app/MainActivity$GuideArt;->this$0:Lcom/kannova/app/MainActivity;

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 534
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/kannova/app/MainActivity$GuideArt;->p:Landroid/graphics/Paint;

    .line 535
    iput p2, p0, Lcom/kannova/app/MainActivity$GuideArt;->step:I

    const-string v5, "Theme palette illustration"

    const-string v6, "Media player illustration"

    const-string v1, "Illustration of website tiles"

    const-string v2, "Floating edge menu illustration"

    const-string v3, "Remote and gamepad illustration"

    const-string v4, "Protection shield illustration"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, p2

    invoke-virtual {p0, p1}, Lcom/kannova/app/MainActivity$GuideArt;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V
    .registers 8

    .line 537
    iget-object v0, p0, Lcom/kannova/app/MainActivity$GuideArt;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/kannova/app/MainActivity$GuideArt;->p:Landroid/graphics/Paint;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p5, p0, Lcom/kannova/app/MainActivity$GuideArt;->p:Landroid/graphics/Paint;

    sget-object p6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p5, p0, Lcom/kannova/app/MainActivity$GuideArt;->p:Landroid/graphics/Paint;

    const-string p6, "sans-serif-medium"

    const/4 v0, 0x0

    invoke-static {p6, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p6

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p5, p0, Lcom/kannova/app/MainActivity$GuideArt;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 16

    .line 538
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity$GuideArt;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x43b40000    # 360.0f

    div-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity$GuideArt;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v8, 0x43160000    # 150.0f

    div-float/2addr v3, v8

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity$GuideArt;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v2, v0

    sub-float/2addr v3, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v3, v2

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity$GuideArt;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float v5, v0, v8

    sub-float/2addr v4, v5

    div-float/2addr v4, v2

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    const v6, -0xcfdcbe

    const/high16 v7, 0x41900000    # 18.0f

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/high16 v4, 0x43b40000    # 360.0f

    const/high16 v5, 0x43160000    # 150.0f

    move-object v0, p0

    move-object v1, p1

    .line 539
    invoke-virtual/range {v0 .. v7}, Lcom/kannova/app/MainActivity$GuideArt;->rect(Landroid/graphics/Canvas;FFFFIF)V

    const v6, -0xdfe7d4

    const/high16 v7, 0x41400000    # 12.0f

    const/high16 v2, 0x41700000    # 15.0f

    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v4, 0x43a50000    # 330.0f

    const/high16 v5, 0x42fc0000    # 126.0f

    invoke-virtual/range {v0 .. v7}, Lcom/kannova/app/MainActivity$GuideArt;->rect(Landroid/graphics/Canvas;FFFFIF)V

    .line 540
    iget v1, p0, Lcom/kannova/app/MainActivity$GuideArt;->step:I

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v11, 0x1

    const v12, -0x26380c

    const v13, -0x62852c

    if-eqz v1, :cond_18f

    if-ne v1, v11, :cond_61

    goto/16 :goto_18f

    :cond_61
    const/4 v2, 0x2

    if-ne v1, v2, :cond_c4

    const v6, -0x96ae73

    const/high16 v7, 0x41200000    # 10.0f

    const/high16 v2, 0x42ae0000    # 87.0f

    const/high16 v3, 0x42280000    # 42.0f

    const/high16 v4, 0x42280000    # 42.0f

    const/high16 v5, 0x42ae0000    # 87.0f

    move-object v0, p0

    move-object v1, p1

    .line 541
    invoke-virtual/range {v0 .. v7}, Lcom/kannova/app/MainActivity$GuideArt;->rect(Landroid/graphics/Canvas;FFFFIF)V

    const/high16 v4, 0x42960000    # 75.0f

    const/high16 v6, 0x41b80000    # 23.0f

    const-string v2, "\u2725"

    const/high16 v3, 0x42d80000    # 108.0f

    move v5, v12

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/MainActivity$GuideArt;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    const/high16 v4, 0x42c60000    # 99.0f

    const/high16 v6, 0x41400000    # 12.0f

    const-string v2, "OK"

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/MainActivity$GuideArt;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    move v8, v5

    const v6, -0x8ca65c

    const/high16 v7, 0x41f00000    # 30.0f

    const/high16 v2, 0x431f0000    # 159.0f

    const/high16 v3, 0x42400000    # 48.0f

    const/high16 v4, 0x42fc0000    # 126.0f

    const/high16 v5, 0x42860000    # 67.0f

    invoke-virtual/range {v0 .. v7}, Lcom/kannova/app/MainActivity$GuideArt;->rect(Landroid/graphics/Canvas;FFFFIF)V

    const/4 v5, -0x1

    const/high16 v6, 0x41e80000    # 29.0f

    const-string v2, "+"

    const/high16 v3, 0x433d0000    # 189.0f

    const/high16 v4, 0x42b60000    # 91.0f

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/MainActivity$GuideArt;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    const/high16 v4, 0x42b00000    # 88.0f

    const/high16 v6, 0x41500000    # 13.0f

    const-string v2, "\u25cf  \u25cf"

    const/high16 v3, 0x437e0000    # 254.0f

    move v5, v8

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/MainActivity$GuideArt;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    const v5, -0xdfe7d4

    const/high16 v6, 0x41900000    # 18.0f

    const-string v2, "\u25cf"

    const/high16 v3, 0x435c0000    # 220.0f

    const/high16 v4, 0x42ce0000    # 103.0f

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/MainActivity$GuideArt;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    goto/16 :goto_21f

    :cond_c4
    move v11, v12

    if-ne v1, v9, :cond_116

    .line 542
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const/high16 v3, 0x41a00000    # 20.0f

    const/high16 v4, 0x43340000    # 180.0f

    invoke-virtual {v1, v4, v3}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v3, 0x43650000    # 229.0f

    const/high16 v5, 0x42180000    # 38.0f

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v3, 0x435d0000    # 221.0f

    const/high16 v6, 0x42b20000    # 89.0f

    invoke-virtual {v1, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v3, 0x43520000    # 210.0f

    const/high16 v7, 0x43000000    # 128.0f

    const/high16 v9, 0x42e80000    # 116.0f

    invoke-virtual {v1, v3, v9, v4, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    const/high16 v3, 0x430b0000    # 139.0f

    invoke-virtual {v1, v8, v9, v3, v6}, Landroid/graphics/Path;->quadTo(FFFF)V

    const/high16 v3, 0x43030000    # 131.0f

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    iget-object v3, p0, Lcom/kannova/app/MainActivity$GuideArt;->p:Landroid/graphics/Paint;

    const v4, -0xaa8190

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, p0, Lcom/kannova/app/MainActivity$GuideArt;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v5, -0x1f0711

    const/high16 v6, 0x42400000    # 48.0f

    const-string v2, "\u2713"

    const/high16 v3, 0x43340000    # 180.0f

    const/high16 v4, 0x42b00000    # 88.0f

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/MainActivity$GuideArt;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    goto/16 :goto_21f

    :cond_116
    const/4 v0, 0x4

    if-ne v1, v0, :cond_159

    const/4 v8, 0x6

    .line 543
    new-array v9, v8, [I

    fill-array-data v9, :array_224

    :goto_11f
    if-ge v10, v8, :cond_21f

    mul-int/lit8 v11, v10, 0x2f

    add-int/lit8 v0, v11, 0x2c

    int-to-float v2, v0

    aget v6, v9, v10

    const/high16 v7, 0x41100000    # 9.0f

    const/high16 v3, 0x42200000    # 40.0f

    const/high16 v4, 0x421c0000    # 39.0f

    const/high16 v5, 0x42840000    # 66.0f

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v7}, Lcom/kannova/app/MainActivity$GuideArt;->rect(Landroid/graphics/Canvas;FFFFIF)V

    const-string v4, "D"

    const-string v5, "B"

    const-string v0, "P"

    const-string v1, "G"

    const-string v2, "R"

    const-string v3, "S"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    aget-object v2, v0, v10

    add-int/lit8 v11, v11, 0x3f

    int-to-float v3, v11

    const v5, -0xf160c

    const/high16 v6, 0x41800000    # 16.0f

    const/high16 v4, 0x42a40000    # 82.0f

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/MainActivity$GuideArt;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_11f

    :cond_159
    const v6, -0xbbc9ad

    const/high16 v7, 0x41200000    # 10.0f

    const/high16 v2, 0x42a20000    # 81.0f

    const/high16 v3, 0x41d00000    # 26.0f

    const/high16 v4, 0x43460000    # 198.0f

    const/high16 v5, 0x42c40000    # 98.0f

    move-object v0, p0

    move-object v1, p1

    .line 544
    invoke-virtual/range {v0 .. v7}, Lcom/kannova/app/MainActivity$GuideArt;->rect(Landroid/graphics/Canvas;FFFFIF)V

    const/high16 v4, 0x42a00000    # 80.0f

    const/high16 v6, 0x41f00000    # 30.0f

    const-string v2, "\u25b6"

    const/high16 v3, 0x43340000    # 180.0f

    move v5, v11

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/MainActivity$GuideArt;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    const v6, -0x99a986

    const/high16 v7, 0x40000000    # 2.0f

    const/high16 v2, 0x42cc0000    # 102.0f

    const/high16 v3, 0x42cc0000    # 102.0f

    const/high16 v4, 0x431c0000    # 156.0f

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual/range {v0 .. v7}, Lcom/kannova/app/MainActivity$GuideArt;->rect(Landroid/graphics/Canvas;FFFFIF)V

    const/high16 v4, 0x42b20000    # 89.0f

    move v6, v13

    invoke-virtual/range {v0 .. v7}, Lcom/kannova/app/MainActivity$GuideArt;->rect(Landroid/graphics/Canvas;FFFFIF)V

    goto/16 :goto_21f

    :cond_18f
    :goto_18f
    move v8, v12

    move v12, v13

    const v6, -0xb5ca97

    const/high16 v7, 0x41100000    # 9.0f

    const/high16 v2, 0x42400000    # 48.0f

    const/high16 v3, 0x41b00000    # 22.0f

    const/high16 v4, 0x43840000    # 264.0f

    const/high16 v5, 0x42d20000    # 105.0f

    move-object v0, p0

    move-object v1, p1

    .line 540
    invoke-virtual/range {v0 .. v7}, Lcom/kannova/app/MainActivity$GuideArt;->rect(Landroid/graphics/Canvas;FFFFIF)V

    const v6, -0xdbe4c9

    const/high16 v7, 0x40a00000    # 5.0f

    const/high16 v2, 0x42740000    # 61.0f

    const/high16 v3, 0x42000000    # 32.0f

    const/high16 v4, 0x436e0000    # 238.0f

    const/high16 v5, 0x41880000    # 17.0f

    invoke-virtual/range {v0 .. v7}, Lcom/kannova/app/MainActivity$GuideArt;->rect(Landroid/graphics/Canvas;FFFFIF)V

    const/high16 v4, 0x42300000    # 44.0f

    const/high16 v6, 0x41200000    # 10.0f

    const-string v2, "Kannova"

    const/high16 v3, 0x43340000    # 180.0f

    move v5, v8

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/MainActivity$GuideArt;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    :goto_1bf
    if-ge v10, v9, :cond_1fe

    mul-int/lit8 v8, v10, 0x4e

    add-int/lit8 v0, v8, 0x42

    int-to-float v2, v0

    const v0, -0xad808a

    const v1, -0x659398

    const v3, -0x8ca65c

    filled-new-array {v3, v0, v1}, [I

    move-result-object v0

    aget v6, v0, v10

    const/high16 v7, 0x40e00000    # 7.0f

    const/high16 v3, 0x42680000    # 58.0f

    const/high16 v4, 0x42860000    # 67.0f

    const/high16 v5, 0x42340000    # 45.0f

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v7}, Lcom/kannova/app/MainActivity$GuideArt;->rect(Landroid/graphics/Canvas;FFFFIF)V

    const-string v0, "Explore"

    const-string v1, "Chat"

    const-string v2, "Play"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    aget-object v2, v0, v10

    add-int/lit8 v8, v8, 0x63

    int-to-float v3, v8

    const/4 v5, -0x1

    const/high16 v6, 0x41300000    # 11.0f

    const/high16 v4, 0x42aa0000    # 85.0f

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/MainActivity$GuideArt;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_1bf

    :cond_1fe
    iget v1, p0, Lcom/kannova/app/MainActivity$GuideArt;->step:I

    if-ne v1, v11, :cond_21f

    const/high16 v5, 0x42340000    # 45.0f

    const/high16 v7, 0x41000000    # 8.0f

    const v2, 0x43968000    # 301.0f

    const/high16 v3, 0x42500000    # 52.0f

    const/high16 v4, 0x41900000    # 18.0f

    move-object v0, p0

    move-object v1, p1

    move v6, v12

    invoke-virtual/range {v0 .. v7}, Lcom/kannova/app/MainActivity$GuideArt;->rect(Landroid/graphics/Canvas;FFFFIF)V

    const/4 v5, -0x1

    const/high16 v6, 0x41a00000    # 20.0f

    const-string v2, "\u22ee"

    const/high16 v3, 0x439b0000    # 310.0f

    const/high16 v4, 0x42a00000    # 80.0f

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/MainActivity$GuideArt;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    .line 545
    :cond_21f
    :goto_21f
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    nop

    :array_224
    .array-data 4
        -0x869d6c
        -0x536fa3
        -0x69aca3
        -0x9f7c94
        -0x9a948d
        -0x1000000
    .end array-data
.end method

.method rect(Landroid/graphics/Canvas;FFFFIF)V
    .registers 18

    .line 536
    iget-object v0, p0, Lcom/kannova/app/MainActivity$GuideArt;->p:Landroid/graphics/Paint;

    move/from16 v1, p6

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/kannova/app/MainActivity$GuideArt;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    add-float v5, p2, p4

    add-float v6, p3, p5

    iget-object v9, p0, Lcom/kannova/app/MainActivity$GuideArt;->p:Landroid/graphics/Paint;

    move/from16 v8, p7

    move-object v2, p1

    move v3, p2

    move v4, p3

    move/from16 v7, p7

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    return-void
.end method
