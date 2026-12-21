.class final Lcom/kannova/app/AirEditor39a$Phone;
.super Ljava/lang/Object;
.source "AirEditor39a.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/AirEditor39a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Phone"
.end annotation


# instance fields
.field final expires:J

.field final field:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/EditText;",
            ">;"
        }
    .end annotation
.end field

.field final generation:J

.field pending:Ljava/lang/String;

.field final request:Ljava/lang/String;

.field token:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/widget/EditText;J)V
    .registers 6

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    # invokes: Lcom/kannova/app/AirEditor39a;->id()Ljava/lang/String;
    invoke-static {}, Lcom/kannova/app/AirEditor39a;->access$0()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/kannova/app/AirEditor39a$Phone;->request:Ljava/lang/String;

    .line 32
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/kannova/app/AirEditor39a$Phone;->field:Ljava/lang/ref/WeakReference;

    iput-wide p2, p0, Lcom/kannova/app/AirEditor39a$Phone;->generation:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    const-wide/32 v0, 0xea60

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/kannova/app/AirEditor39a$Phone;->expires:J

    return-void
.end method
