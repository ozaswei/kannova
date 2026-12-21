.class Lcom/kannova/app/NavGuard39a$5;
.super Ljava/lang/Object;
.source "NavGuard39a.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/NavGuard39a;->retrySecure(Lcom/kannova/app/ControlCenter;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/NavGuard39a;

.field private final synthetic val$a:Lcom/kannova/app/MainActivity;

.field private final synthetic val$c:Lcom/kannova/app/ControlCenter;

.field private final synthetic val$token:I

.field private final synthetic val$uri:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/kannova/app/NavGuard39a;Lcom/kannova/app/MainActivity;Ljava/lang/String;Lcom/kannova/app/ControlCenter;I)V
    .registers 6

    .line 344
    iput-object p1, p0, Lcom/kannova/app/NavGuard39a$5;->this$0:Lcom/kannova/app/NavGuard39a;

    iput-object p2, p0, Lcom/kannova/app/NavGuard39a$5;->val$a:Lcom/kannova/app/MainActivity;

    iput-object p3, p0, Lcom/kannova/app/NavGuard39a$5;->val$uri:Ljava/lang/String;

    iput-object p4, p0, Lcom/kannova/app/NavGuard39a$5;->val$c:Lcom/kannova/app/ControlCenter;

    iput p5, p0, Lcom/kannova/app/NavGuard39a$5;->val$token:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kannova/app/NavGuard39a$5;)Lcom/kannova/app/NavGuard39a;
    .registers 1

    .line 344
    iget-object p0, p0, Lcom/kannova/app/NavGuard39a$5;->this$0:Lcom/kannova/app/NavGuard39a;

    return-object p0
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 345
    nop

    .line 346
    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lcom/kannova/app/NavGuard39a$5;->val$a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v1}, Lcom/kannova/app/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/kannova/app/NavGuard39a$5;->val$uri:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/kannova/app/SecureRetryAndroid410;->probe(Landroid/content/Context;Ljava/lang/String;)I

    move-result v9
    :try_end_e
    .catchall {:try_start_2 .. :try_end_e} :catchall_31

    .line 347
    # getter for: Lcom/kannova/app/NavGuard39a;->secureRetryActive:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {}, Lcom/kannova/app/NavGuard39a;->access$17()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 348
    nop

    .line 349
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$5;->this$0:Lcom/kannova/app/NavGuard39a;

    # getter for: Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$2(Lcom/kannova/app/NavGuard39a;)Lcom/kannova/app/GeckoBrowser;

    move-result-object v0

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/kannova/app/NavGuard39a$5$1;

    iget-object v5, p0, Lcom/kannova/app/NavGuard39a$5;->val$a:Lcom/kannova/app/MainActivity;

    iget-object v6, p0, Lcom/kannova/app/NavGuard39a$5;->val$c:Lcom/kannova/app/ControlCenter;

    iget v7, p0, Lcom/kannova/app/NavGuard39a$5;->val$token:I

    iget-object v8, p0, Lcom/kannova/app/NavGuard39a$5;->val$uri:Ljava/lang/String;

    move-object v3, v1

    move-object v4, p0

    invoke-direct/range {v3 .. v9}, Lcom/kannova/app/NavGuard39a$5$1;-><init>(Lcom/kannova/app/NavGuard39a$5;Lcom/kannova/app/MainActivity;Lcom/kannova/app/ControlCenter;ILjava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 358
    return-void

    .line 347
    :catchall_31
    move-exception v1

    # getter for: Lcom/kannova/app/NavGuard39a;->secureRetryActive:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {}, Lcom/kannova/app/NavGuard39a;->access$17()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw v1
.end method
