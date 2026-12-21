.class final Lcom/kannova/app/Palettes;
.super Ljava/lang/Object;
.source "Palettes.java"


# static fields
.field static final COLORS:[[Ljava/lang/String;

.field static final NAMES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 3
    const-string v7, "Matte Red"

    const-string v8, "Matte Green"

    const-string v0, "Automatic"

    const-string v1, "Soft Light"

    const-string v2, "Midnight Dark"

    const-string v3, "AMOLED Black"

    const-string v4, "Original website"

    const-string v5, "Matte Purple"

    const-string v6, "Matte Gold"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/kannova/app/Palettes;->NAMES:[Ljava/lang/String;

    .line 5
    const-string v0, "#17141e"

    const-string v1, "#30263d"

    const-string v2, "#e8e0f1"

    const-string v3, "#c9b4ea"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "#39332e"

    const-string v6, "#634a95"

    const-string v7, "#f3f0eb"

    const-string v8, "#e6e1da"

    filled-new-array {v7, v8, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    const-string v6, "#e3e5e8"

    const-string v7, "#a6c8ff"

    const-string v8, "#151719"

    const-string v9, "#24272b"

    filled-new-array {v8, v9, v6, v7}, [Ljava/lang/String;

    move-result-object v6

    const-string v7, "#e9e0f3"

    const-string v8, "#cbb5ed"

    const-string v9, "#000000"

    const-string v10, "#151515"

    filled-new-array {v9, v10, v7, v8}, [Ljava/lang/String;

    move-result-object v7

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v8

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "#ede3cf"

    const-string v1, "#d4b77e"

    const-string v2, "#1c1914"

    const-string v3, "#342d23"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "#f0dce0"

    const-string v1, "#e5b9be"

    const-string v2, "#201517"

    const-string v3, "#382326"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "#e0efe3"

    const-string v1, "#b9d4c0"

    const-string v2, "#141d18"

    const-string v3, "#26382e"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v12

    filled-new-array/range {v4 .. v12}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/kannova/app/Palettes;->COLORS:[[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static valid(I)I
    .registers 2

    if-ltz p0, :cond_8

    .line 16
    sget-object v0, Lcom/kannova/app/Palettes;->NAMES:[Ljava/lang/String;

    array-length v0, v0

    if-ge p0, v0, :cond_8

    return p0

    :cond_8
    const/4 p0, 0x5

    return p0
.end method
