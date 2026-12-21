.class final Lcom/kannova/app/AirPanelIcon;
.super Landroid/view/View;
.source "AirPanelIcon.java"


# instance fields
.field private final name:Ljava/lang/String;

.field private final path:Landroid/graphics/Path;

.field private final pen:Landroid/graphics/Paint;

.field private final span:F


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 16
    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 11
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Lcom/kannova/app/AirPanelIcon;->pen:Landroid/graphics/Paint;

    .line 12
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    iput-object v4, v0, Lcom/kannova/app/AirPanelIcon;->path:Landroid/graphics/Path;

    .line 17
    iput-object v1, v0, Lcom/kannova/app/AirPanelIcon;->name:Ljava/lang/String;

    .line 18
    invoke-virtual {v0}, Lcom/kannova/app/AirPanelIcon;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41d80000    # 27.0f

    mul-float/2addr v4, v5

    iput v4, v0, Lcom/kannova/app/AirPanelIcon;->span:F

    move/from16 v4, p3

    .line 19
    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 20
    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v4, 0x3ff33333    # 1.9f

    .line 21
    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 22
    sget-object v4, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 23
    sget-object v4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const-string v4, "fullscreen"
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :not_fullscreen_icon
    iget-object v3, v0, Lcom/kannova/app/AirPanelIcon;->path:Landroid/graphics/Path;
    const v4, 0x40800000
    const v5, 0x41200000
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V
    const v4, 0x40800000
    const v5, 0x40800000
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V
    const v4, 0x41200000
    const v5, 0x40800000
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V
    const v4, 0x41600000
    const v5, 0x40800000
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V
    const v4, 0x41a00000
    const v5, 0x40800000
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V
    const v4, 0x41a00000
    const v5, 0x41200000
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V
    const v4, 0x41a00000
    const v5, 0x41600000
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V
    const v4, 0x41a00000
    const v5, 0x41a00000
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V
    const v4, 0x41600000
    const v5, 0x41a00000
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V
    const v4, 0x41200000
    const v5, 0x41a00000
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V
    const v4, 0x40800000
    const v5, 0x41a00000
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V
    const v4, 0x40800000
    const v5, 0x41600000
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V
    return-void
    :not_fullscreen_icon
    .line 24
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/16 v4, 0x9

    const/4 v5, 0x7

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x6

    const/4 v10, 0x4

    const/4 v11, -0x1

    sparse-switch v2, :sswitch_data_22a

    :goto_54
    move v3, v11

    goto/16 :goto_fd

    :sswitch_57
    const-string v2, "settings"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_60

    goto :goto_54

    :cond_60
    const/16 v3, 0xd

    goto/16 :goto_fd

    :sswitch_64
    const-string v2, "volume-"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6d

    goto :goto_54

    :cond_6d
    const/16 v3, 0xc

    goto/16 :goto_fd

    :sswitch_71
    const-string v2, "volume+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7a

    goto :goto_54

    :cond_7a
    const/16 v3, 0xb

    goto/16 :goto_fd

    :sswitch_7e
    const-string v2, "right"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_87

    goto :goto_54

    :cond_87
    const/16 v3, 0xa

    goto/16 :goto_fd

    :sswitch_8b
    const-string v2, "media"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_94

    goto :goto_54

    :cond_94
    move v3, v4

    goto/16 :goto_fd

    :sswitch_97
    const-string v2, "close"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a0

    goto :goto_54

    :cond_a0
    const/16 v3, 0x8

    goto/16 :goto_fd

    :sswitch_a4
    const-string v2, "scrollDown"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_ad

    goto :goto_54

    :cond_ad
    move v3, v5

    goto :goto_fd

    :sswitch_af
    const-string v2, "menu"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b8

    goto :goto_54

    :cond_b8
    move v3, v9

    goto :goto_fd

    :sswitch_ba
    const-string v2, "left"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c3

    goto :goto_54

    :cond_c3
    const/4 v3, 0x5

    goto :goto_fd

    :sswitch_c5
    const-string v2, "home"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_ce

    goto :goto_54

    :cond_ce
    move v3, v10

    goto :goto_fd

    :sswitch_d0
    const-string v2, "down"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_da

    goto/16 :goto_54

    :cond_da
    move v3, v6

    goto :goto_fd

    :sswitch_dc
    const-string v2, "back"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e6

    goto/16 :goto_54

    :cond_e6
    move v3, v7

    goto :goto_fd

    :sswitch_e8
    const-string v2, "up"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_fd

    goto/16 :goto_54

    :sswitch_f2
    const-string v2, "scrollUp"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_fc

    goto/16 :goto_54

    :cond_fc
    move v3, v8

    :cond_fd
    :goto_fd
    packed-switch v3, :pswitch_data_264

    goto/16 :goto_1d9

    .line 27
    :pswitch_102
    new-array v1, v10, [F

    fill-array-data v1, :array_284

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    new-array v1, v10, [F

    fill-array-data v1, :array_290

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    invoke-direct {v0, v4, v9}, Lcom/kannova/app/AirPanelIcon;->ring(II)V

    .line 28
    new-array v1, v10, [F

    fill-array-data v1, :array_29c

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    new-array v1, v10, [F

    fill-array-data v1, :array_2a8

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    const/16 v1, 0x10

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lcom/kannova/app/AirPanelIcon;->ring(II)V

    .line 29
    new-array v1, v10, [F

    fill-array-data v1, :array_2b4

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    new-array v1, v10, [F

    fill-array-data v1, :array_2c0

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    const/16 v1, 0x12

    invoke-direct {v0, v4, v1}, Lcom/kannova/app/AirPanelIcon;->ring(II)V

    return-void

    :pswitch_142
    const/16 v2, 0xe

    .line 36
    new-array v2, v2, [F

    fill-array-data v2, :array_2cc

    invoke-direct {v0, v2}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    new-array v2, v10, [F

    fill-array-data v2, :array_2ec

    invoke-direct {v0, v2}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    .line 37
    const-string v2, "volume+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d9

    new-array v1, v10, [F

    fill-array-data v1, :array_2f8

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    return-void

    .line 42
    :pswitch_165
    new-array v1, v9, [F

    fill-array-data v1, :array_304

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    return-void

    :pswitch_16e
    const/16 v1, 0x8

    .line 34
    new-array v1, v1, [F

    fill-array-data v1, :array_314

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    new-array v1, v10, [F

    fill-array-data v1, :array_328

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    new-array v1, v10, [F

    fill-array-data v1, :array_334

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    return-void

    .line 25
    :pswitch_189
    new-array v1, v10, [F

    fill-array-data v1, :array_340

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    new-array v1, v10, [F

    fill-array-data v1, :array_34c

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    return-void

    .line 44
    :pswitch_19a
    new-array v1, v9, [F

    fill-array-data v1, :array_358

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    new-array v1, v9, [F

    fill-array-data v1, :array_368

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    return-void

    :pswitch_1ab
    const/16 v1, 0xe

    .line 32
    filled-new-array {v6, v1}, [I

    move-result-object v1

    move v2, v8

    :goto_1b2
    if-ge v2, v7, :cond_1d9

    aget v3, v1, v2

    const/16 v4, 0xe

    filled-new-array {v6, v4}, [I

    move-result-object v4

    move v9, v8

    :goto_1bd
    if-ge v9, v7, :cond_1d6

    aget v10, v4, v9

    iget-object v11, v0, Lcom/kannova/app/AirPanelIcon;->path:Landroid/graphics/Path;

    int-to-float v12, v3

    int-to-float v13, v10

    add-int/lit8 v14, v3, 0x7

    int-to-float v14, v14

    add-int/2addr v10, v5

    int-to-float v15, v10

    const/high16 v17, 0x40000000    # 2.0f

    sget-object v18, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v16, 0x40000000    # 2.0f

    invoke-virtual/range {v11 .. v18}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_1bd

    :cond_1d6
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b2

    :cond_1d9
    :goto_1d9
    return-void

    .line 41
    :pswitch_1da
    new-array v1, v9, [F

    fill-array-data v1, :array_378

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    return-void

    .line 30
    :pswitch_1e3
    new-array v1, v9, [F

    fill-array-data v1, :array_388

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    const/16 v1, 0x10

    new-array v1, v1, [F

    fill-array-data v1, :array_398

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    return-void

    .line 40
    :pswitch_1f6
    new-array v1, v9, [F

    fill-array-data v1, :array_3bc

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    return-void

    .line 38
    :pswitch_1ff
    new-array v1, v9, [F

    fill-array-data v1, :array_3cc

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    new-array v1, v10, [F

    fill-array-data v1, :array_3dc

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    return-void

    .line 39
    :pswitch_210
    new-array v1, v9, [F

    fill-array-data v1, :array_3e8

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    return-void

    .line 43
    :pswitch_219
    new-array v1, v9, [F

    fill-array-data v1, :array_3f8

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    new-array v1, v9, [F

    fill-array-data v1, :array_408

    invoke-direct {v0, v1}, Lcom/kannova/app/AirPanelIcon;->line([F)V

    return-void

    :sswitch_data_22a
    .sparse-switch
        -0x17f88db8 -> :sswitch_f2
        0xe9b -> :sswitch_e8
        0x2e04e7 -> :sswitch_dc
        0x2f24a2 -> :sswitch_d0
        0x30f4df -> :sswitch_c5
        0x32a007 -> :sswitch_ba
        0x33155f -> :sswitch_af
        0x3ec510f -> :sswitch_a4
        0x5a5ddf8 -> :sswitch_97
        0x62f6fe4 -> :sswitch_8b
        0x677c21c -> :sswitch_7e
        0x25b1fc51 -> :sswitch_71
        0x25b1fc53 -> :sswitch_64
        0x5582bc23 -> :sswitch_57
    .end sparse-switch

    :pswitch_data_264
    .packed-switch 0x0
        :pswitch_219
        :pswitch_210
        :pswitch_1ff
        :pswitch_1f6
        :pswitch_1e3
        :pswitch_1da
        :pswitch_1ab
        :pswitch_19a
        :pswitch_189
        :pswitch_16e
        :pswitch_165
        :pswitch_142
        :pswitch_142
        :pswitch_102
    .end packed-switch

    :array_284
    .array-data 4
        0x40400000    # 3.0f
        0x40c00000    # 6.0f
        0x40e00000    # 7.0f
        0x40c00000    # 6.0f
    .end array-data

    :array_290
    .array-data 4
        0x41300000    # 11.0f
        0x40c00000    # 6.0f
        0x41a80000    # 21.0f
        0x40c00000    # 6.0f
    .end array-data

    :array_29c
    .array-data 4
        0x40400000    # 3.0f
        0x41400000    # 12.0f
        0x41600000    # 14.0f
        0x41400000    # 12.0f
    .end array-data

    :array_2a8
    .array-data 4
        0x41900000    # 18.0f
        0x41400000    # 12.0f
        0x41a80000    # 21.0f
        0x41400000    # 12.0f
    .end array-data

    :array_2b4
    .array-data 4
        0x40400000    # 3.0f
        0x41900000    # 18.0f
        0x40e00000    # 7.0f
        0x41900000    # 18.0f
    .end array-data

    :array_2c0
    .array-data 4
        0x41300000    # 11.0f
        0x41900000    # 18.0f
        0x41a80000    # 21.0f
        0x41900000    # 18.0f
    .end array-data

    :array_2cc
    .array-data 4
        0x40400000    # 3.0f
        0x41100000    # 9.0f
        0x40e00000    # 7.0f
        0x41100000    # 9.0f
        0x41400000    # 12.0f
        0x40800000    # 4.0f
        0x41400000    # 12.0f
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41700000    # 15.0f
        0x40400000    # 3.0f
        0x41700000    # 15.0f
        0x40400000    # 3.0f
        0x41100000    # 9.0f
    .end array-data

    :array_2ec
    .array-data 4
        0x41800000    # 16.0f
        0x41400000    # 12.0f
        0x41b00000    # 22.0f
        0x41400000    # 12.0f
    .end array-data

    :array_2f8
    .array-data 4
        0x41980000    # 19.0f
        0x41100000    # 9.0f
        0x41980000    # 19.0f
        0x41700000    # 15.0f
    .end array-data

    :array_304
    .array-data 4
        0x41100000    # 9.0f
        0x40a00000    # 5.0f
        0x41800000    # 16.0f
        0x41400000    # 12.0f
        0x41100000    # 9.0f
        0x41980000    # 19.0f
    .end array-data

    :array_314
    .array-data 4
        0x40400000    # 3.0f
        0x40a00000    # 5.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x40400000    # 3.0f
        0x41980000    # 19.0f
        0x40400000    # 3.0f
        0x40a00000    # 5.0f
    .end array-data

    :array_328
    .array-data 4
        0x41800000    # 16.0f
        0x40a00000    # 5.0f
        0x41800000    # 16.0f
        0x41980000    # 19.0f
    .end array-data

    :array_334
    .array-data 4
        0x41a80000    # 21.0f
        0x40a00000    # 5.0f
        0x41a80000    # 21.0f
        0x41980000    # 19.0f
    .end array-data

    :array_340
    .array-data 4
        0x40a00000    # 5.0f
        0x40a00000    # 5.0f
        0x41980000    # 19.0f
        0x41980000    # 19.0f
    .end array-data

    :array_34c
    .array-data 4
        0x40a00000    # 5.0f
        0x41980000    # 19.0f
        0x41980000    # 19.0f
        0x40a00000    # 5.0f
    .end array-data

    :array_358
    .array-data 4
        0x40a00000    # 5.0f
        0x40a00000    # 5.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x41980000    # 19.0f
        0x40a00000    # 5.0f
    .end array-data

    :array_368
    .array-data 4
        0x40a00000    # 5.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x41980000    # 19.0f
        0x41980000    # 19.0f
        0x41400000    # 12.0f
    .end array-data

    :array_378
    .array-data 4
        0x41700000    # 15.0f
        0x40a00000    # 5.0f
        0x41000000    # 8.0f
        0x41400000    # 12.0f
        0x41700000    # 15.0f
        0x41980000    # 19.0f
    .end array-data

    :array_388
    .array-data 4
        0x40400000    # 3.0f
        0x41300000    # 11.0f
        0x41400000    # 12.0f
        0x40400000    # 3.0f
        0x41a80000    # 21.0f
        0x41300000    # 11.0f
    .end array-data

    :array_398
    .array-data 4
        0x40a00000    # 5.0f
        0x41200000    # 10.0f
        0x40a00000    # 5.0f
        0x41a80000    # 21.0f
        0x41200000    # 10.0f
        0x41a80000    # 21.0f
        0x41200000    # 10.0f
        0x41700000    # 15.0f
        0x41600000    # 14.0f
        0x41700000    # 15.0f
        0x41600000    # 14.0f
        0x41a80000    # 21.0f
        0x41980000    # 19.0f
        0x41a80000    # 21.0f
        0x41980000    # 19.0f
        0x41200000    # 10.0f
    .end array-data

    :array_3bc
    .array-data 4
        0x40a00000    # 5.0f
        0x41100000    # 9.0f
        0x41400000    # 12.0f
        0x41800000    # 16.0f
        0x41980000    # 19.0f
        0x41100000    # 9.0f
    .end array-data

    :array_3cc
    .array-data 4
        0x41300000    # 11.0f
        0x40a00000    # 5.0f
        0x40800000    # 4.0f
        0x41400000    # 12.0f
        0x41300000    # 11.0f
        0x41980000    # 19.0f
    .end array-data

    :array_3dc
    .array-data 4
        0x40800000    # 4.0f
        0x41400000    # 12.0f
        0x41a80000    # 21.0f
        0x41400000    # 12.0f
    .end array-data

    :array_3e8
    .array-data 4
        0x40a00000    # 5.0f
        0x41700000    # 15.0f
        0x41400000    # 12.0f
        0x41000000    # 8.0f
        0x41980000    # 19.0f
        0x41700000    # 15.0f
    .end array-data

    :array_3f8
    .array-data 4
        0x40a00000    # 5.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x40a00000    # 5.0f
        0x41980000    # 19.0f
        0x41400000    # 12.0f
    .end array-data

    :array_408
    .array-data 4
        0x40a00000    # 5.0f
        0x41980000    # 19.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x41980000    # 19.0f
        0x41980000    # 19.0f
    .end array-data
.end method

.method private varargs line([F)V
    .registers 6

    .line 48
    iget-object v0, p0, Lcom/kannova/app/AirPanelIcon;->path:Landroid/graphics/Path;

    const/4 v1, 0x0

    aget v1, p1, v1

    const/4 v2, 0x1

    aget v2, p1, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v0, 0x2

    .line 49
    :goto_c
    array-length v1, p1

    if-ge v0, v1, :cond_1d

    iget-object v1, p0, Lcom/kannova/app/AirPanelIcon;->path:Landroid/graphics/Path;

    aget v2, p1, v0

    add-int/lit8 v3, v0, 0x1

    aget v3, p1, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v0, v0, 0x2

    goto :goto_c

    :cond_1d
    return-void
.end method

.method private ring(II)V
    .registers 6

    .line 51
    iget-object v0, p0, Lcom/kannova/app/AirPanelIcon;->path:Landroid/graphics/Path;

    int-to-float p1, p1

    int-to-float p2, p2

    const/high16 v1, 0x40000000    # 2.0f

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, p1, p2, v1, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    .line 53
    iget v0, p0, Lcom/kannova/app/AirPanelIcon;->span:F

    invoke-virtual {p0}, Lcom/kannova/app/AirPanelIcon;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/kannova/app/AirPanelIcon;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f266666    # 0.65f

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 54
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, Lcom/kannova/app/AirPanelIcon;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/kannova/app/AirPanelIcon;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v0

    div-float/2addr v3, v2

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    const/high16 v1, 0x41c00000    # 24.0f

    div-float/2addr v0, v1

    .line 55
    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v0, p0, Lcom/kannova/app/AirPanelIcon;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/kannova/app/AirPanelIcon;->pen:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method
