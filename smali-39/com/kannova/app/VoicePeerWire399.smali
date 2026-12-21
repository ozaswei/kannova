.class final Lcom/kannova/app/VoicePeerWire399;
.super Ljava/lang/Object;
.source "VoicePeerWire399.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/VoicePeerWire399$Frames;
    }
.end annotation


# static fields
.field static final BYTES:I = 0x500

.field static final LIVE_MS:J = 0x927c0L

.field static final MAX_FRAME:I = 0x800

.field static final OFFER_MS:J = 0xea60L

.field static final OP:Ljava/lang/String; = "voice399"

.field static final RATE:I = 0x3e80

.field static final SAMPLES:I = 0x280

.field static final STALE_MS:J = 0x9c4L

.field static final TEXT:I = 0x6ac


# direct methods
.method constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static encode([S[B)V
    .registers 5

    .line 14
    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x280

    if-lt v0, v1, :cond_6

    return-void

    :cond_6
    mul-int/lit8 v1, v0, 0x2

    aget-short v2, p0, v0

    int-to-byte v2, v2

    aput-byte v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    aget-short v2, p0, v0

    ushr-int/lit8 v2, v2, 0x8

    int-to-byte v2, v2

    aput-byte v2, p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method static frame([B)Ljava/lang/String;
    .registers 3

    .line 15
    array-length v0, p0

    const/16 v1, 0x500

    if-ne v0, v1, :cond_e

    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object p0

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return-object p0
.end method

.method static lease()Ljava/lang/String;
    .registers 2

    .line 12
    const/16 v0, 0x10

    new-array v0, v0, [B

    new-instance v1, Ljava/security/SecureRandom;

    invoke-direct {v1}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v1, v0}, Ljava/security/SecureRandom;->nextBytes([B)V

    invoke-static {}, Ljava/util/Base64;->getUrlEncoder()Ljava/util/Base64$Encoder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Base64$Encoder;->withoutPadding()Ljava/util/Base64$Encoder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static leaseOk(Ljava/lang/String;)Z
    .registers 5

    .line 13
    const/4 v0, 0x0

    if-eqz p0, :cond_2f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x16

    if-eq v1, v2, :cond_c

    goto :goto_2f

    :cond_c
    :try_start_c
    invoke-static {}, Ljava/util/Base64;->getUrlDecoder()Ljava/util/Base64$Decoder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object v1

    array-length v2, v1

    const/16 v3, 0x10

    if-ne v2, v3, :cond_2d

    invoke-static {}, Ljava/util/Base64;->getUrlEncoder()Ljava/util/Base64$Encoder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Base64$Encoder;->withoutPadding()Ljava/util/Base64$Encoder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_29
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c .. :try_end_29} :catch_2e

    if-eqz p0, :cond_2d

    const/4 p0, 0x1

    return p0

    :cond_2d
    return v0

    :catch_2e
    move-exception p0

    :cond_2f
    :goto_2f
    return v0
.end method

.method static validFrame(Ljava/lang/String;)Z
    .registers 5

    .line 17
    const/4 v0, 0x0

    if-eqz p0, :cond_30

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x6ac

    if-eq v1, v2, :cond_c

    goto :goto_30

    .line 18
    :cond_c
    :try_start_c
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object v1

    array-length v2, v1

    const/16 v3, 0x500

    if-ne v2, v3, :cond_29

    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    const/4 p0, 0x1

    goto :goto_2a

    :cond_29
    move p0, v0

    :goto_2a
    invoke-static {v1, v0}, Ljava/util/Arrays;->fill([BB)V
    :try_end_2d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c .. :try_end_2d} :catch_2e

    return p0

    .line 19
    :catch_2e
    move-exception p0

    return v0

    .line 17
    :cond_30
    :goto_30
    return v0
.end method
