.class final enum Lcom/kannova/app/VoicePolicy399$RouteLease$Status;
.super Ljava/lang/Enum;
.source "VoicePolicy399.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/VoicePolicy399$RouteLease;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "Status"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/kannova/app/VoicePolicy399$RouteLease$Status;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ACTIVE:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

.field public static final enum CLEAR_PENDING:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

.field public static final enum CLOSED:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

.field private static final synthetic ENUM$VALUES:[Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

.field public static final enum PREPARED:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

.field public static final enum WAIT_CONFIRM:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 65
    new-instance v0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    const-string v1, "WAIT_CONFIRM"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->WAIT_CONFIRM:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    new-instance v0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    const-string v1, "PREPARED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->PREPARED:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    new-instance v0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    const-string v1, "ACTIVE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->ACTIVE:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    new-instance v0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    const-string v1, "CLEAR_PENDING"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->CLEAR_PENDING:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    new-instance v0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    const-string v1, "CLOSED"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->CLOSED:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    sget-object v0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->WAIT_CONFIRM:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    sget-object v1, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->PREPARED:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    sget-object v2, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->ACTIVE:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    sget-object v3, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->CLEAR_PENDING:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    sget-object v4, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->CLOSED:Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    move-result-object v0

    sput-object v0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->ENUM$VALUES:[Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 65
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/kannova/app/VoicePolicy399$RouteLease$Status;
    .registers 2

    .line 1
    const-class v0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    return-object p0
.end method

.method public static values()[Lcom/kannova/app/VoicePolicy399$RouteLease$Status;
    .registers 4

    .line 1
    sget-object v0, Lcom/kannova/app/VoicePolicy399$RouteLease$Status;->ENUM$VALUES:[Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    array-length v1, v0

    new-array v2, v1, [Lcom/kannova/app/VoicePolicy399$RouteLease$Status;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
