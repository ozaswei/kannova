.class final Lcom/kannova/app/ControlCenter$Glyph;
.super Landroid/view/View;
.source "ControlCenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/ControlCenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Glyph"
.end annotation


# instance fields
.field final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/kannova/app/ControlCenter;

.field final type:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V
    .registers 4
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

    .line 369
    iput-object p1, p0, Lcom/kannova/app/ControlCenter$Glyph;->this$0:Lcom/kannova/app/ControlCenter;

    iget-object p1, p1, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 368
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    .line 369
    iput-object p2, p0, Lcom/kannova/app/ControlCenter$Glyph;->type:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/kannova/app/ControlCenter$Glyph;->setImportantForAccessibility(I)V

    return-void
.end method


# virtual methods
.method varargs line(Landroid/graphics/Canvas;[F)V
    .registers 7

    .line 370
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    const/4 v1, 0x0

    aget v1, p2, v1

    const/4 v2, 0x1

    aget v2, p2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v1, 0x2

    :goto_f
    array-length v2, p2

    if-ge v1, v2, :cond_1e

    aget v2, p2, v1

    add-int/lit8 v3, v1, 0x1

    aget v3, p2, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v1, v1, 0x2

    goto :goto_f

    :cond_1e
    iget-object p2, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 16

    move-object v0, p1

    .line 371
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter$Glyph;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42000000    # 32.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter$Glyph;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x42000000    # 32.0f

    div-float/2addr v2, v3

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/kannova/app/ControlCenter$Glyph;->this$0:Lcom/kannova/app/ControlCenter;

    iget v2, v2, Lcom/kannova/app/ControlCenter;->accent:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 372
    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->type:Ljava/lang/String;

    const-string v2, "swatch:"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v8, 0x2

    const/high16 v9, 0x40400000    # 3.0f

    const/4 v2, 0x0

    const/high16 v10, 0x41800000    # 16.0f

    if-eqz v1, :cond_be

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->type:Ljava/lang/String;

    const/4 v3, 0x7

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    sget-object v3, Lcom/kannova/app/Palettes;->COLORS:[[Ljava/lang/String;

    aget-object v11, v3, v1

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    aget-object v2, v11, v2

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v6, 0x40e00000    # 7.0f

    iget-object v7, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x40400000    # 3.0f

    const/high16 v3, 0x41e80000    # 29.0f

    const/high16 v4, 0x41e80000    # 29.0f

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    const/4 v2, 0x3

    aget-object v2, v11, v2

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p1, v10, v10, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    aget-object v2, v11, v8

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v10, v10, v9, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/kannova/app/ControlCenter$Glyph;->this$0:Lcom/kannova/app/ControlCenter;

    iget v2, v2, Lcom/kannova/app/ControlCenter;->accent:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v7, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x40400000    # 3.0f

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    .line 373
    :cond_be
    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->type:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/16 v11, 0x8

    const/4 v4, 0x1

    const/4 v12, 0x6

    const/4 v13, 0x4

    const/4 v5, -0x1

    sparse-switch v3, :sswitch_data_3bc

    goto/16 :goto_198

    :sswitch_d2
    const-string v3, "download"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_dc

    goto/16 :goto_198

    :cond_dc
    const/16 v5, 0xf

    goto/16 :goto_198

    :sswitch_e0
    const-string v3, "refresh"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_ea

    goto/16 :goto_198

    :cond_ea
    const/16 v5, 0xe

    goto/16 :goto_198

    :sswitch_ee
    const-string v3, "tools"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f8

    goto/16 :goto_198

    :cond_f8
    const/16 v5, 0xd

    goto/16 :goto_198

    :sswitch_fc
    const-string v3, "globe"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_106

    goto/16 :goto_198

    :cond_106
    const/16 v5, 0xc

    goto/16 :goto_198

    :sswitch_10a
    const-string v3, "close"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_114

    goto/16 :goto_198

    :cond_114
    const/16 v5, 0xb

    goto/16 :goto_198

    :sswitch_118
    const-string v3, "clock"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_122

    goto/16 :goto_198

    :cond_122
    const/16 v5, 0xa

    goto/16 :goto_198

    :sswitch_126
    const-string v3, "star"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_130

    goto/16 :goto_198

    :cond_130
    const/16 v5, 0x9

    goto/16 :goto_198

    :sswitch_134
    const-string v3, "play"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13e

    goto/16 :goto_198

    :cond_13e
    move v5, v11

    goto/16 :goto_198

    :sswitch_141
    const-string v3, "home"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14a

    goto :goto_198

    :cond_14a
    const/4 v5, 0x7

    goto :goto_198

    :sswitch_14c
    const-string v3, "help"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_155

    goto :goto_198

    :cond_155
    move v5, v12

    goto :goto_198

    :sswitch_157
    const-string v3, "exit"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_160

    goto :goto_198

    :cond_160
    const/4 v5, 0x5

    goto :goto_198

    :sswitch_162
    const-string v3, "back"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16b

    goto :goto_198

    :cond_16b
    move v5, v13

    goto :goto_198

    :sswitch_16d
    const-string v3, "air"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_176

    goto :goto_198

    :cond_176
    const/4 v5, 0x3

    goto :goto_198

    :sswitch_178
    const-string v3, "palette"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_181

    goto :goto_198

    :cond_181
    move v5, v8

    goto :goto_198

    :sswitch_183
    const-string v3, "shield"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18c

    goto :goto_198

    :cond_18c
    move v5, v4

    goto :goto_198

    :sswitch_18e
    const-string v3, "cursor"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_197

    goto :goto_198

    :cond_197
    move v5, v2

    :goto_198
    const/high16 v1, 0x41400000    # 12.0f

    packed-switch v5, :pswitch_data_3fe

    move v1, v2

    :goto_19e
    const/4 v3, 0x3

    if-ge v1, v3, :cond_3b7

    mul-int/lit8 v3, v1, 0x9

    add-int/lit8 v3, v3, 0x7

    int-to-float v3, v3

    .line 390
    new-array v5, v13, [F

    const/high16 v6, 0x40800000    # 4.0f

    aput v6, v5, v2

    aput v3, v5, v4

    const/high16 v6, 0x41e00000    # 28.0f

    aput v6, v5, v8

    const/4 v6, 0x3

    aput v3, v5, v6

    invoke-virtual {p0, p1, v5}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    rem-int/lit8 v5, v1, 0x2

    if-nez v5, :cond_1bf

    const/high16 v5, 0x41300000    # 11.0f

    goto :goto_1c1

    :cond_1bf
    const/high16 v5, 0x41a80000    # 21.0f

    :goto_1c1
    iget-object v6, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v3, v9, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_19e

    .line 386
    :pswitch_1c9
    new-array v1, v12, [F

    fill-array-data v1, :array_422

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    new-array v1, v13, [F

    fill-array-data v1, :array_432

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    new-array v1, v11, [F

    fill-array-data v1, :array_43e

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_3b7

    :pswitch_1e3
    const/4 v7, 0x0

    .line 378
    iget-object v8, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41d80000    # 27.0f

    const/high16 v4, 0x41d80000    # 27.0f

    const/high16 v5, 0x41c80000    # 25.0f

    const/high16 v6, 0x43960000    # 300.0f

    invoke-virtual/range {v0 .. v8}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    new-array v1, v12, [F

    fill-array-data v1, :array_452

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_3b7

    :pswitch_1ff
    const/high16 v6, 0x40800000    # 4.0f

    .line 382
    iget-object v7, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x41200000    # 10.0f

    const/high16 v3, 0x41e80000    # 29.0f

    const/high16 v4, 0x41d80000    # 27.0f

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    new-array v1, v11, [F

    fill-array-data v1, :array_462

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    new-array v1, v13, [F

    fill-array-data v1, :array_476

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    new-array v1, v13, [F

    fill-array-data v1, :array_482

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    new-array v1, v13, [F

    fill-array-data v1, :array_48e

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_3b7

    .line 377
    :pswitch_232
    iget-object v2, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v10, v10, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 v4, 0x41e00000    # 28.0f

    iget-object v5, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41200000    # 10.0f

    const/high16 v2, 0x40800000    # 4.0f

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawOval(FFFFLandroid/graphics/Paint;)V

    new-array v1, v13, [F

    fill-array-data v1, :array_49a

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_3b7

    .line 374
    :pswitch_24e
    new-array v1, v13, [F

    fill-array-data v1, :array_4a6

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    new-array v1, v13, [F

    fill-array-data v1, :array_4b2

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_3b7

    .line 385
    :pswitch_260
    iget-object v2, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v10, v10, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    new-array v1, v12, [F

    fill-array-data v1, :array_4be

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_3b7

    .line 387
    :pswitch_26f
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    :goto_274
    const/16 v3, 0xa

    if-ge v2, v3, :cond_2ab

    int-to-double v3, v2

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v3, v5

    const-wide/high16 v5, 0x4014000000000000L    # 5.0

    div-double/2addr v3, v5

    const-wide v5, -0x4006de04abbbd2e8L    # -1.5707963267948966

    add-double/2addr v3, v5

    rem-int/lit8 v5, v2, 0x2

    if-nez v5, :cond_28f

    const/high16 v5, 0x41500000    # 13.0f

    goto :goto_291

    :cond_28f
    const/high16 v5, 0x40c00000    # 6.0f

    :goto_291
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v6, v5

    add-float/2addr v6, v10

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v3, v5

    add-float/2addr v3, v10

    if-nez v2, :cond_2a5

    invoke-virtual {v1, v6, v3}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_2a8

    :cond_2a5
    invoke-virtual {v1, v6, v3}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_2a8
    add-int/lit8 v2, v2, 0x1

    goto :goto_274

    :cond_2ab
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    iget-object v2, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_3b7

    :pswitch_2b5
    const/high16 v6, 0x40800000    # 4.0f

    .line 379
    iget-object v7, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41e80000    # 29.0f

    const/high16 v4, 0x41d80000    # 27.0f

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    new-array v1, v11, [F

    fill-array-data v1, :array_4ce

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_3b7

    .line 376
    :pswitch_2d0
    new-array v1, v12, [F

    fill-array-data v1, :array_4e2

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    const/16 v1, 0x10

    new-array v1, v1, [F

    fill-array-data v1, :array_4f2

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_3b7

    .line 389
    :pswitch_2e4
    iget-object v2, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v10, v10, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x41980000    # 19.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 v1, 0x41b80000    # 23.0f

    iget-object v2, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    const-string v3, "?"

    invoke-virtual {p1, v3, v10, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_3b7

    .line 388
    :pswitch_309
    new-array v1, v11, [F

    fill-array-data v1, :array_516

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    new-array v1, v12, [F

    fill-array-data v1, :array_52a

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    new-array v1, v13, [F

    fill-array-data v1, :array_53a

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_3b7

    .line 375
    :pswitch_323
    new-array v1, v12, [F

    fill-array-data v1, :array_546

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    new-array v1, v13, [F

    fill-array-data v1, :array_556

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_3b7

    :pswitch_335
    const/high16 v6, 0x40400000    # 3.0f

    .line 381
    iget-object v7, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40800000    # 4.0f

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41880000    # 17.0f

    const/high16 v4, 0x41e00000    # 28.0f

    const/high16 v5, 0x40400000    # 3.0f

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    new-array v1, v13, [F

    fill-array-data v1, :array_562

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    const/4 v7, 0x0

    iget-object v8, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41700000    # 15.0f

    const/high16 v2, 0x41000000    # 8.0f

    const/high16 v3, 0x41c00000    # 24.0f

    const/high16 v4, 0x41900000    # 18.0f

    const/high16 v5, -0x3d980000    # -58.0f

    const/high16 v6, 0x42e80000    # 116.0f

    invoke-virtual/range {v0 .. v8}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    iget-object v8, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41200000    # 10.0f

    const/high16 v2, 0x40800000    # 4.0f

    const/high16 v3, 0x41e80000    # 29.0f

    const/high16 v4, 0x41b00000    # 22.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v8}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    goto :goto_3b7

    .line 380
    :pswitch_36f
    iget-object v3, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v10, v10, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_374
    if-ge v2, v13, :cond_3b7

    int-to-double v3, v2

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v3, v5

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v1, v5

    const/high16 v5, 0x40e00000    # 7.0f

    mul-float/2addr v1, v5

    add-float/2addr v1, v10

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v3, v5

    add-float/2addr v3, v10

    const/high16 v4, 0x3fc00000    # 1.5f

    iget-object v5, p0, Lcom/kannova/app/ControlCenter$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_374

    :pswitch_39a
    const/16 v1, 0xe

    .line 384
    new-array v1, v1, [F

    fill-array-data v1, :array_56e

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    new-array v1, v12, [F

    fill-array-data v1, :array_58e

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto :goto_3b7

    :pswitch_3ad
    const/16 v1, 0xa

    .line 383
    new-array v1, v1, [F

    fill-array-data v1, :array_59e

    invoke-virtual {p0, p1, v1}, Lcom/kannova/app/ControlCenter$Glyph;->line(Landroid/graphics/Canvas;[F)V

    .line 391
    :cond_3b7
    :goto_3b7
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    nop

    :sswitch_data_3bc
    .sparse-switch
        -0x5069ecaa -> :sswitch_18e
        -0x35d7e097 -> :sswitch_183
        -0x2f9e6985 -> :sswitch_178
        0x1794a -> :sswitch_16d
        0x2e04e7 -> :sswitch_162
        0x2fb91e -> :sswitch_157
        0x30cf41 -> :sswitch_14c
        0x30f4df -> :sswitch_141
        0x348b34 -> :sswitch_134
        0x360652 -> :sswitch_126
        0x5a5dc0e -> :sswitch_118
        0x5a5ddf8 -> :sswitch_10a
        0x5de39ed -> :sswitch_fc
        0x696c9db -> :sswitch_ee
        0x40b292db -> :sswitch_e0
        0x551ac888 -> :sswitch_d2
    .end sparse-switch

    :pswitch_data_3fe
    .packed-switch 0x0
        :pswitch_3ad
        :pswitch_39a
        :pswitch_36f
        :pswitch_335
        :pswitch_323
        :pswitch_309
        :pswitch_2e4
        :pswitch_2d0
        :pswitch_2b5
        :pswitch_26f
        :pswitch_260
        :pswitch_24e
        :pswitch_232
        :pswitch_1ff
        :pswitch_1e3
        :pswitch_1c9
    .end packed-switch

    :array_422
    .array-data 4
        0x41800000    # 16.0f
        0x40800000    # 4.0f
        0x41800000    # 16.0f
        0x41a80000    # 21.0f
        0x41100000    # 9.0f
        0x41600000    # 14.0f
    .end array-data

    :array_432
    .array-data 4
        0x41800000    # 16.0f
        0x41a80000    # 21.0f
        0x41b80000    # 23.0f
        0x41600000    # 14.0f
    .end array-data

    :array_43e
    .array-data 4
        0x40a00000    # 5.0f
        0x41b80000    # 23.0f
        0x40a00000    # 5.0f
        0x41e00000    # 28.0f
        0x41d80000    # 27.0f
        0x41e00000    # 28.0f
        0x41d80000    # 27.0f
        0x41b80000    # 23.0f
    .end array-data

    :array_452
    .array-data 4
        0x41d80000    # 27.0f
        0x40800000    # 4.0f
        0x41d80000    # 27.0f
        0x41400000    # 12.0f
        0x41980000    # 19.0f
        0x41400000    # 12.0f
    .end array-data

    :array_462
    .array-data 4
        0x41300000    # 11.0f
        0x41200000    # 10.0f
        0x41300000    # 11.0f
        0x40a00000    # 5.0f
        0x41a80000    # 21.0f
        0x40a00000    # 5.0f
        0x41a80000    # 21.0f
        0x41200000    # 10.0f
    .end array-data

    :array_476
    .array-data 4
        0x40400000    # 3.0f
        0x41880000    # 17.0f
        0x41e80000    # 29.0f
        0x41880000    # 17.0f
    .end array-data

    :array_482
    .array-data 4
        0x41200000    # 10.0f
        0x41700000    # 15.0f
        0x41200000    # 10.0f
        0x41a00000    # 20.0f
    .end array-data

    :array_48e
    .array-data 4
        0x41b00000    # 22.0f
        0x41700000    # 15.0f
        0x41b00000    # 22.0f
        0x41a00000    # 20.0f
    .end array-data

    :array_49a
    .array-data 4
        0x40800000    # 4.0f
        0x41800000    # 16.0f
        0x41e00000    # 28.0f
        0x41800000    # 16.0f
    .end array-data

    :array_4a6
    .array-data 4
        0x40e00000    # 7.0f
        0x40e00000    # 7.0f
        0x41c80000    # 25.0f
        0x41c80000    # 25.0f
    .end array-data

    :array_4b2
    .array-data 4
        0x41c80000    # 25.0f
        0x40e00000    # 7.0f
        0x40e00000    # 7.0f
        0x41c80000    # 25.0f
    .end array-data

    :array_4be
    .array-data 4
        0x41800000    # 16.0f
        0x41100000    # 9.0f
        0x41800000    # 16.0f
        0x41800000    # 16.0f
        0x41b00000    # 22.0f
        0x41980000    # 19.0f
    .end array-data

    :array_4ce
    .array-data 4
        0x41500000    # 13.0f
        0x41300000    # 11.0f
        0x41b00000    # 22.0f
        0x41800000    # 16.0f
        0x41500000    # 13.0f
        0x41a80000    # 21.0f
        0x41500000    # 13.0f
        0x41300000    # 11.0f
    .end array-data

    :array_4e2
    .array-data 4
        0x40400000    # 3.0f
        0x41700000    # 15.0f
        0x41800000    # 16.0f
        0x40800000    # 4.0f
        0x41e80000    # 29.0f
        0x41700000    # 15.0f
    .end array-data

    :array_4f2
    .array-data 4
        0x40e00000    # 7.0f
        0x41500000    # 13.0f
        0x40e00000    # 7.0f
        0x41e00000    # 28.0f
        0x41500000    # 13.0f
        0x41e00000    # 28.0f
        0x41500000    # 13.0f
        0x41a00000    # 20.0f
        0x41980000    # 19.0f
        0x41a00000    # 20.0f
        0x41980000    # 19.0f
        0x41e00000    # 28.0f
        0x41c80000    # 25.0f
        0x41e00000    # 28.0f
        0x41c80000    # 25.0f
        0x41500000    # 13.0f
    .end array-data

    :array_516
    .array-data 4
        0x41800000    # 16.0f
        0x40800000    # 4.0f
        0x40a00000    # 5.0f
        0x40800000    # 4.0f
        0x40a00000    # 5.0f
        0x41e00000    # 28.0f
        0x41800000    # 16.0f
        0x41e00000    # 28.0f
    .end array-data

    :array_52a
    .array-data 4
        0x41400000    # 12.0f
        0x41800000    # 16.0f
        0x41e00000    # 28.0f
        0x41800000    # 16.0f
        0x41b00000    # 22.0f
        0x41200000    # 10.0f
    .end array-data

    :array_53a
    .array-data 4
        0x41e00000    # 28.0f
        0x41800000    # 16.0f
        0x41b00000    # 22.0f
        0x41b00000    # 22.0f
    .end array-data

    :array_546
    .array-data 4
        0x41980000    # 19.0f
        0x40a00000    # 5.0f
        0x41000000    # 8.0f
        0x41800000    # 16.0f
        0x41980000    # 19.0f
        0x41d80000    # 27.0f
    .end array-data

    :array_556
    .array-data 4
        0x41000000    # 8.0f
        0x41800000    # 16.0f
        0x41e00000    # 28.0f
        0x41800000    # 16.0f
    .end array-data

    :array_562
    .array-data 4
        0x41100000    # 9.0f
        0x41c00000    # 24.0f
        0x41400000    # 12.0f
        0x41c00000    # 24.0f
    .end array-data

    :array_56e
    .array-data 4
        0x41800000    # 16.0f
        0x40400000    # 3.0f
        0x41d80000    # 27.0f
        0x41000000    # 8.0f
        0x41c80000    # 25.0f
        0x41a80000    # 21.0f
        0x41800000    # 16.0f
        0x41e80000    # 29.0f
        0x40e00000    # 7.0f
        0x41a80000    # 21.0f
        0x40a00000    # 5.0f
        0x41000000    # 8.0f
        0x41800000    # 16.0f
        0x40400000    # 3.0f
    .end array-data

    :array_58e
    .array-data 4
        0x41200000    # 10.0f
        0x41800000    # 16.0f
        0x41600000    # 14.0f
        0x41a00000    # 20.0f
        0x41b00000    # 22.0f
        0x41400000    # 12.0f
    .end array-data

    :array_59e
    .array-data 4
        0x40c00000    # 6.0f
        0x40800000    # 4.0f
        0x41d00000    # 26.0f
        0x41900000    # 18.0f
        0x41880000    # 17.0f
        0x41980000    # 19.0f
        0x41500000    # 13.0f
        0x41e00000    # 28.0f
        0x40c00000    # 6.0f
        0x40800000    # 4.0f
    .end array-data
.end method
