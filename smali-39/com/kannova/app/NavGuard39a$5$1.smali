.class Lcom/kannova/app/NavGuard39a$5$1;
.super Ljava/lang/Object;
.source "NavGuard39a.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/NavGuard39a$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kannova/app/NavGuard39a$5;

.field private final synthetic val$a:Lcom/kannova/app/MainActivity;

.field private final synthetic val$c:Lcom/kannova/app/ControlCenter;

.field private final synthetic val$checked:I

.field private final synthetic val$token:I

.field private final synthetic val$uri:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/kannova/app/NavGuard39a$5;Lcom/kannova/app/MainActivity;Lcom/kannova/app/ControlCenter;ILjava/lang/String;I)V
    .registers 7

    .line 349
    iput-object p1, p0, Lcom/kannova/app/NavGuard39a$5$1;->this$1:Lcom/kannova/app/NavGuard39a$5;

    iput-object p2, p0, Lcom/kannova/app/NavGuard39a$5$1;->val$a:Lcom/kannova/app/MainActivity;

    iput-object p3, p0, Lcom/kannova/app/NavGuard39a$5$1;->val$c:Lcom/kannova/app/ControlCenter;

    iput p4, p0, Lcom/kannova/app/NavGuard39a$5$1;->val$token:I

    iput-object p5, p0, Lcom/kannova/app/NavGuard39a$5$1;->val$uri:Ljava/lang/String;

    iput p6, p0, Lcom/kannova/app/NavGuard39a$5$1;->val$checked:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 350
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$5$1;->this$1:Lcom/kannova/app/NavGuard39a$5;

    # getter for: Lcom/kannova/app/NavGuard39a$5;->this$0:Lcom/kannova/app/NavGuard39a;
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a$5;->access$0(Lcom/kannova/app/NavGuard39a$5;)Lcom/kannova/app/NavGuard39a;

    move-result-object v0

    # invokes: Lcom/kannova/app/NavGuard39a;->validSession()Z
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$1(Lcom/kannova/app/NavGuard39a;)Z

    move-result v0

    if-eqz v0, :cond_5a

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$5$1;->val$a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    iget-object v1, p0, Lcom/kannova/app/NavGuard39a$5$1;->val$c:Lcom/kannova/app/ControlCenter;

    if-ne v0, v1, :cond_5a

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$5$1;->val$c:Lcom/kannova/app/ControlCenter;

    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->focusedRetryPanel(Lcom/kannova/app/ControlCenter;)Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 351
    iget v0, p0, Lcom/kannova/app/NavGuard39a$5$1;->val$token:I

    iget-object v1, p0, Lcom/kannova/app/NavGuard39a$5$1;->this$1:Lcom/kannova/app/NavGuard39a$5;

    # getter for: Lcom/kannova/app/NavGuard39a$5;->this$0:Lcom/kannova/app/NavGuard39a;
    invoke-static {v1}, Lcom/kannova/app/NavGuard39a$5;->access$0(Lcom/kannova/app/NavGuard39a$5;)Lcom/kannova/app/NavGuard39a;

    move-result-object v1

    # getter for: Lcom/kannova/app/NavGuard39a;->documentGeneration:I
    invoke-static {v1}, Lcom/kannova/app/NavGuard39a;->access$11(Lcom/kannova/app/NavGuard39a;)I

    move-result v1

    if-ne v0, v1, :cond_5a

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$5$1;->val$uri:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/NavGuard39a$5$1;->this$1:Lcom/kannova/app/NavGuard39a$5;

    # getter for: Lcom/kannova/app/NavGuard39a$5;->this$0:Lcom/kannova/app/NavGuard39a;
    invoke-static {v1}, Lcom/kannova/app/NavGuard39a$5;->access$0(Lcom/kannova/app/NavGuard39a$5;)Lcom/kannova/app/NavGuard39a;

    move-result-object v1

    # getter for: Lcom/kannova/app/NavGuard39a;->failedSecureUrl:Ljava/lang/String;
    invoke-static {v1}, Lcom/kannova/app/NavGuard39a;->access$18(Lcom/kannova/app/NavGuard39a;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d

    goto :goto_5a

    .line 352
    :cond_3d
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$5$1;->val$a:Lcom/kannova/app/MainActivity;

    iget v1, p0, Lcom/kannova/app/NavGuard39a$5$1;->val$checked:I

    invoke-static {v1}, Lcom/kannova/app/SecureRetry410;->resultMessage(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 353
    iget v0, p0, Lcom/kannova/app/NavGuard39a$5$1;->val$checked:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_59

    .line 355
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$5$1;->val$c:Lcom/kannova/app/ControlCenter;

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->closeAll()V

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$5$1;->val$a:Lcom/kannova/app/MainActivity;

    iget-object v1, p0, Lcom/kannova/app/NavGuard39a$5$1;->val$uri:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    .line 357
    :cond_59
    return-void

    .line 351
    :cond_5a
    :goto_5a
    return-void
.end method
