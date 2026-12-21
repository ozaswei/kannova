.class final Lcom/kannova/app/AirScannerFrame;
.super Ljava/lang/Object;
.source "AirScannerFrame.java"


# instance fields
.field private final decoder:Lcom/google/zxing/qrcode/QRCodeReader;

.field private pixels:[B


# direct methods
.method constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Lcom/google/zxing/qrcode/QRCodeReader;

    invoke-direct {v0}, Lcom/google/zxing/qrcode/QRCodeReader;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/AirScannerFrame;->decoder:Lcom/google/zxing/qrcode/QRCodeReader;

    return-void
.end method


# virtual methods
.method clear()V
    .registers 3

    .line 47
    iget-object v0, p0, Lcom/kannova/app/AirScannerFrame;->pixels:[B

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    :cond_8
    const/4 v0, 0x0

    .line 48
    iput-object v0, p0, Lcom/kannova/app/AirScannerFrame;->pixels:[B

    return-void
.end method

.method decode(Ljava/nio/ByteBuffer;IIII)Ljava/lang/String;
    .registers 22

    move-object/from16 v1, p0

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v0, p4

    move/from16 v2, p5

    const/4 v11, 0x0

    const/16 v3, 0x20

    if-lt v4, v3, :cond_be

    if-lt v5, v3, :cond_be

    const/16 v3, 0x780

    if-gt v4, v3, :cond_be

    if-gt v5, v3, :cond_be

    const/4 v3, 0x1

    if-lt v2, v3, :cond_be

    if-ge v0, v3, :cond_1e

    goto/16 :goto_be

    :cond_1e
    add-int/lit8 v6, v4, -0x1

    int-to-long v6, v6

    int-to-long v8, v2

    mul-long/2addr v6, v8

    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    int-to-long v8, v0

    cmp-long v10, v6, v8

    if-gtz v10, :cond_be

    add-int/lit8 v10, v5, -0x1

    int-to-long v12, v10

    mul-long/2addr v12, v8

    add-long/2addr v12, v6

    .line 19
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    int-to-long v6, v6

    cmp-long v6, v12, v6

    if-lez v6, :cond_3b

    goto/16 :goto_be

    .line 21
    :cond_3b
    iget-object v6, v1, Lcom/kannova/app/AirScannerFrame;->pixels:[B

    if-eqz v6, :cond_44

    array-length v6, v6

    mul-int v7, v4, v5

    if-eq v6, v7, :cond_4a

    :cond_44
    mul-int v6, v4, v5

    new-array v6, v6, [B

    iput-object v6, v1, Lcom/kannova/app/AirScannerFrame;->pixels:[B

    .line 22
    :cond_4a
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 23
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->position()I

    move-result v7

    if-ne v2, v3, :cond_5c

    if-ne v0, v4, :cond_5c

    .line 24
    iget-object v0, v1, Lcom/kannova/app/AirScannerFrame;->pixels:[B

    invoke-virtual {v6, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto :goto_8a

    :cond_5c
    const/4 v8, 0x0

    move v9, v8

    :goto_5e
    if-ge v9, v5, :cond_8a

    mul-int v10, v9, v0

    add-int/2addr v10, v7

    if-ne v2, v3, :cond_73

    .line 28
    invoke-virtual {v6, v10}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v10

    check-cast v10, Ljava/nio/ByteBuffer;

    .line 29
    iget-object v10, v1, Lcom/kannova/app/AirScannerFrame;->pixels:[B

    mul-int v12, v9, v4

    invoke-virtual {v6, v10, v12, v4}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    goto :goto_87

    :cond_73
    move v12, v8

    :goto_74
    if-ge v12, v4, :cond_87

    .line 32
    iget-object v13, v1, Lcom/kannova/app/AirScannerFrame;->pixels:[B

    mul-int v14, v9, v4

    add-int/2addr v14, v12

    mul-int v15, v12, v2

    add-int/2addr v15, v10

    invoke-virtual {v6, v15}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v15

    aput-byte v15, v13, v14

    add-int/lit8 v12, v12, 0x1

    goto :goto_74

    :cond_87
    :goto_87
    add-int/lit8 v9, v9, 0x1

    goto :goto_5e

    .line 35
    :cond_8a
    :goto_8a
    new-instance v2, Lcom/google/zxing/PlanarYUVLuminanceSource;

    iget-object v3, v1, Lcom/kannova/app/AirScannerFrame;->pixels:[B

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v6, 0x0

    move/from16 v8, p2

    move/from16 v9, p3

    invoke-direct/range {v2 .. v10}, Lcom/google/zxing/PlanarYUVLuminanceSource;-><init>([BIIIIIIZ)V

    .line 38
    :try_start_98
    iget-object v0, v1, Lcom/kannova/app/AirScannerFrame;->decoder:Lcom/google/zxing/qrcode/QRCodeReader;

    new-instance v3, Lcom/google/zxing/BinaryBitmap;

    new-instance v4, Lcom/google/zxing/common/HybridBinarizer;

    invoke-direct {v4, v2}, Lcom/google/zxing/common/HybridBinarizer;-><init>(Lcom/google/zxing/LuminanceSource;)V

    invoke-direct {v3, v4}, Lcom/google/zxing/BinaryBitmap;-><init>(Lcom/google/zxing/Binarizer;)V

    invoke-virtual {v0, v3}, Lcom/google/zxing/qrcode/QRCodeReader;->decode(Lcom/google/zxing/BinaryBitmap;)Lcom/google/zxing/Result;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/zxing/Result;->getText()Ljava/lang/String;

    move-result-object v0
    :try_end_ac
    .catch Lcom/google/zxing/ReaderException; {:try_start_98 .. :try_end_ac} :catch_b9
    .catchall {:try_start_98 .. :try_end_ac} :catchall_b2

    .line 42
    iget-object v2, v1, Lcom/kannova/app/AirScannerFrame;->decoder:Lcom/google/zxing/qrcode/QRCodeReader;

    invoke-virtual {v2}, Lcom/google/zxing/qrcode/QRCodeReader;->reset()V

    return-object v0

    :catchall_b2
    move-exception v0

    iget-object v2, v1, Lcom/kannova/app/AirScannerFrame;->decoder:Lcom/google/zxing/qrcode/QRCodeReader;

    invoke-virtual {v2}, Lcom/google/zxing/qrcode/QRCodeReader;->reset()V

    .line 43
    throw v0

    .line 42
    :catch_b9
    iget-object v0, v1, Lcom/kannova/app/AirScannerFrame;->decoder:Lcom/google/zxing/qrcode/QRCodeReader;

    invoke-virtual {v0}, Lcom/google/zxing/qrcode/QRCodeReader;->reset()V

    :cond_be
    :goto_be
    return-object v11
.end method
