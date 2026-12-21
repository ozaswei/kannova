.class Lcom/kannova/app/NavGuard39a$2$1;
.super Ljava/lang/Object;
.source "NavGuard39a.java"

# interfaces
.implements Lcom/kannova/app/MainActivity$Choice;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/NavGuard39a$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kannova/app/NavGuard39a$2;

.field private final synthetic val$page:Ljava/lang/String;

.field private final synthetic val$token:I


# direct methods
.method constructor <init>(Lcom/kannova/app/NavGuard39a$2;ILjava/lang/String;)V
    .registers 4

    .line 176
    iput-object p1, p0, Lcom/kannova/app/NavGuard39a$2$1;->this$1:Lcom/kannova/app/NavGuard39a$2;

    iput p2, p0, Lcom/kannova/app/NavGuard39a$2$1;->val$token:I

    iput-object p3, p0, Lcom/kannova/app/NavGuard39a$2$1;->val$page:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pick(I)V
    .registers 5

    .line 178
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$2$1;->this$1:Lcom/kannova/app/NavGuard39a$2;

    # getter for: Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a$2;->access$0(Lcom/kannova/app/NavGuard39a$2;)Lcom/kannova/app/NavGuard39a;

    move-result-object v0

    # getter for: Lcom/kannova/app/NavGuard39a;->generation:I
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$3(Lcom/kannova/app/NavGuard39a;)I

    move-result v0

    iget v1, p0, Lcom/kannova/app/NavGuard39a$2$1;->val$token:I

    if-eq v0, v1, :cond_f

    return-void

    .line 179
    :cond_f
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$2$1;->this$1:Lcom/kannova/app/NavGuard39a$2;

    # getter for: Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a$2;->access$0(Lcom/kannova/app/NavGuard39a$2;)Lcom/kannova/app/NavGuard39a;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    # invokes: Lcom/kannova/app/NavGuard39a;->pending(J)Z
    invoke-static {v0, v1, v2}, Lcom/kannova/app/NavGuard39a;->access$4(Lcom/kannova/app/NavGuard39a;J)Z

    move-result v0

    if-nez v0, :cond_20

    return-void

    .line 180
    :cond_20
    const/4 v0, 0x2

    if-ne p1, v0, :cond_52

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$2$1;->val$page:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_52

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$2$1;->val$page:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/NavGuard39a$2$1;->this$1:Lcom/kannova/app/NavGuard39a$2;

    # getter for: Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;
    invoke-static {v1}, Lcom/kannova/app/NavGuard39a$2;->access$0(Lcom/kannova/app/NavGuard39a$2;)Lcom/kannova/app/NavGuard39a;

    move-result-object v1

    # getter for: Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v1}, Lcom/kannova/app/NavGuard39a;->access$2(Lcom/kannova/app/NavGuard39a;)Lcom/kannova/app/GeckoBrowser;

    move-result-object v1

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-static {v1}, Lcom/kannova/app/NavigationPolicy39a;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/kannova/app/NavigationPolicy39a;->same(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_52

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$2$1;->this$1:Lcom/kannova/app/NavGuard39a$2;

    # getter for: Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a$2;->access$0(Lcom/kannova/app/NavGuard39a$2;)Lcom/kannova/app/NavGuard39a;

    move-result-object v0

    # getter for: Lcom/kannova/app/NavGuard39a;->policy:Lcom/kannova/app/NavigationPolicy39a;
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$8(Lcom/kannova/app/NavGuard39a;)Lcom/kannova/app/NavigationPolicy39a;

    move-result-object v0

    iget-object v1, p0, Lcom/kannova/app/NavGuard39a$2$1;->val$page:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/kannova/app/NavigationPolicy39a;->quiet(Ljava/lang/String;)V

    .line 181
    :cond_52
    const/4 v0, 0x1

    if-ne p1, v0, :cond_60

    iget-object p1, p0, Lcom/kannova/app/NavGuard39a$2$1;->this$1:Lcom/kannova/app/NavGuard39a$2;

    # getter for: Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;
    invoke-static {p1}, Lcom/kannova/app/NavGuard39a$2;->access$0(Lcom/kannova/app/NavGuard39a$2;)Lcom/kannova/app/NavGuard39a;

    move-result-object p1

    # getter for: Lcom/kannova/app/NavGuard39a;->pendingUrl:Ljava/lang/String;
    invoke-static {p1}, Lcom/kannova/app/NavGuard39a;->access$9(Lcom/kannova/app/NavGuard39a;)Ljava/lang/String;

    move-result-object p1

    goto :goto_61

    :cond_60
    const/4 p1, 0x0

    .line 182
    :goto_61
    iget-object v1, p0, Lcom/kannova/app/NavGuard39a$2$1;->this$1:Lcom/kannova/app/NavGuard39a$2;

    # getter for: Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;
    invoke-static {v1}, Lcom/kannova/app/NavGuard39a$2;->access$0(Lcom/kannova/app/NavGuard39a$2;)Lcom/kannova/app/NavGuard39a;

    move-result-object v1

    if-eqz p1, :cond_6d

    # invokes: Lcom/kannova/app/NavGuard39a;->cancelPrompt(Z)V
    invoke-static {v1, v0}, Lcom/kannova/app/NavGuard39a;->access$10(Lcom/kannova/app/NavGuard39a;Z)V

    goto :goto_70

    :cond_6d
    # invokes: Lcom/kannova/app/NavGuard39a;->rejectPrompt(Z)V
    invoke-static {v1, v0}, Lcom/kannova/app/NavGuard39a;->access$5(Lcom/kannova/app/NavGuard39a;Z)V

    .line 183
    :goto_70
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$2$1;->this$1:Lcom/kannova/app/NavGuard39a$2;

    # getter for: Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a$2;->access$0(Lcom/kannova/app/NavGuard39a$2;)Lcom/kannova/app/NavGuard39a;

    move-result-object v0

    # getter for: Lcom/kannova/app/NavGuard39a;->policy:Lcom/kannova/app/NavigationPolicy39a;
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$8(Lcom/kannova/app/NavGuard39a;)Lcom/kannova/app/NavigationPolicy39a;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/kannova/app/NavigationPolicy39a;->suppress(J)V

    .line 184
    if-eqz p1, :cond_9e

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$2$1;->this$1:Lcom/kannova/app/NavGuard39a$2;

    # getter for: Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a$2;->access$0(Lcom/kannova/app/NavGuard39a$2;)Lcom/kannova/app/NavGuard39a;

    move-result-object v0

    # invokes: Lcom/kannova/app/NavGuard39a;->validSession()Z
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$1(Lcom/kannova/app/NavGuard39a;)Z

    move-result v0

    if-eqz v0, :cond_9e

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$2$1;->this$1:Lcom/kannova/app/NavGuard39a$2;

    # getter for: Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a$2;->access$0(Lcom/kannova/app/NavGuard39a$2;)Lcom/kannova/app/NavGuard39a;

    move-result-object v0

    # getter for: Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$2(Lcom/kannova/app/NavGuard39a;)Lcom/kannova/app/GeckoBrowser;

    move-result-object v0

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->open(Ljava/lang/String;)V

    .line 185
    :cond_9e
    return-void
.end method
