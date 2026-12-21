.class final Lcom/kannova/app/AirEditor39a$Target;
.super Ljava/lang/Object;
.source "AirEditor39a.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/AirEditor39a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Target"
.end annotation


# instance fields
.field address:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/EditText;",
            ">;"
        }
    .end annotation
.end field

.field end:I

.field final expires:J

.field final generation:J

.field original:Ljava/lang/String;

.field final request:Ljava/lang/String;

.field start:I

.field final token:Ljava/lang/String;

.field url:Ljava/lang/String;

.field webToken:Ljava/lang/String;


# direct methods
.method constructor <init>(JLjava/lang/String;)V
    .registers 6

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    # invokes: Lcom/kannova/app/AirEditor39a;->id()Ljava/lang/String;
    invoke-static {}, Lcom/kannova/app/AirEditor39a;->access$0()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/kannova/app/AirEditor39a$Target;->token:Ljava/lang/String;

    .line 41
    iput-wide p1, p0, Lcom/kannova/app/AirEditor39a$Target;->generation:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    const-wide/32 v0, 0xea60

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/kannova/app/AirEditor39a$Target;->expires:J

    iput-object p3, p0, Lcom/kannova/app/AirEditor39a$Target;->request:Ljava/lang/String;

    return-void
.end method
