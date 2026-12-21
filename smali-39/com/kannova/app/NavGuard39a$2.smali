.class Lcom/kannova/app/NavGuard39a$2;
.super Ljava/lang/Object;
.source "NavGuard39a.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/NavGuard39a;->ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/NavGuard39a;

.field private final synthetic val$host:Ljava/lang/String;

.field private final synthetic val$page:Ljava/lang/String;

.field private final synthetic val$token:I


# direct methods
.method constructor <init>(Lcom/kannova/app/NavGuard39a;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 168
    iput-object p1, p0, Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;

    iput p2, p0, Lcom/kannova/app/NavGuard39a$2;->val$token:I

    iput-object p3, p0, Lcom/kannova/app/NavGuard39a$2;->val$host:Ljava/lang/String;

    iput-object p4, p0, Lcom/kannova/app/NavGuard39a$2;->val$page:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/kannova/app/NavGuard39a$2;)Lcom/kannova/app/NavGuard39a;
    .registers 1

    .line 168
    iget-object p0, p0, Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;

    return-object p0
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 169
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;

    # invokes: Lcom/kannova/app/NavGuard39a;->validSession()Z
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$1(Lcom/kannova/app/NavGuard39a;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8f

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;

    # getter for: Lcom/kannova/app/NavGuard39a;->generation:I
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$3(Lcom/kannova/app/NavGuard39a;)I

    move-result v0

    iget v2, p0, Lcom/kannova/app/NavGuard39a$2;->val$token:I

    if-ne v0, v2, :cond_8f

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    # invokes: Lcom/kannova/app/NavGuard39a;->pending(J)Z
    invoke-static {v0, v2, v3}, Lcom/kannova/app/NavGuard39a;->access$4(Lcom/kannova/app/NavGuard39a;J)Z

    move-result v0

    if-eqz v0, :cond_8f

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;

    # getter for: Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$2(Lcom/kannova/app/NavGuard39a;)Lcom/kannova/app/GeckoBrowser;

    move-result-object v0

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->inMenu:Z

    if-nez v0, :cond_8f

    .line 170
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;

    # getter for: Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$2(Lcom/kannova/app/NavGuard39a;)Lcom/kannova/app/GeckoBrowser;

    move-result-object v0

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->hasWindowFocus()Z

    move-result v0

    if-nez v0, :cond_3a

    goto :goto_8f

    .line 171
    :cond_3a
    new-instance v0, Lcom/kannova/app/ControlCenter;

    iget-object v2, p0, Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;

    # getter for: Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v2}, Lcom/kannova/app/NavGuard39a;->access$2(Lcom/kannova/app/NavGuard39a;)Lcom/kannova/app/GeckoBrowser;

    move-result-object v2

    iget-object v2, v2, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    invoke-direct {v0, v2}, Lcom/kannova/app/ControlCenter;-><init>(Lcom/kannova/app/MainActivity;)V

    .line 172
    iget-object v2, p0, Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;

    invoke-static {v2, v0}, Lcom/kannova/app/NavGuard39a;->access$6(Lcom/kannova/app/NavGuard39a;Lcom/kannova/app/ControlCenter;)V

    .line 173
    const-string v2, "Open linked website?"

    iget-object v3, p0, Lcom/kannova/app/NavGuard39a$2;->val$host:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lcom/kannova/app/ControlCenter;->start(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5c

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;

    # invokes: Lcom/kannova/app/NavGuard39a;->rejectPrompt(Z)V
    invoke-static {v0, v1}, Lcom/kannova/app/NavGuard39a;->access$5(Lcom/kannova/app/NavGuard39a;Z)V

    return-void

    .line 174
    :cond_5c
    const-string v2, "This page requested a new window. Continue only if you expected this destination."

    # invokes: Lcom/kannova/app/NavGuard39a;->addText(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V
    invoke-static {v0, v2}, Lcom/kannova/app/NavGuard39a;->access$7(Lcom/kannova/app/ControlCenter;Ljava/lang/String;)V

    .line 175
    iget-object v2, p0, Lcom/kannova/app/NavGuard39a$2;->val$page:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x2

    const-string v4, "Open link"

    const/4 v5, 0x1

    const-string v6, "Stay on this page"

    if-eqz v2, :cond_76

    new-array v2, v3, [Ljava/lang/String;

    aput-object v6, v2, v1

    aput-object v4, v2, v5

    goto :goto_81

    .line 176
    :cond_76
    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    aput-object v6, v2, v1

    aput-object v4, v2, v5

    const-string v1, "Block external popups here this session"

    aput-object v1, v2, v3

    :goto_81
    new-instance v1, Lcom/kannova/app/NavGuard39a$2$1;

    iget v3, p0, Lcom/kannova/app/NavGuard39a$2;->val$token:I

    iget-object v4, p0, Lcom/kannova/app/NavGuard39a$2;->val$page:Ljava/lang/String;

    invoke-direct {v1, p0, v3, v4}, Lcom/kannova/app/NavGuard39a$2$1;-><init>(Lcom/kannova/app/NavGuard39a$2;ILjava/lang/String;)V

    .line 175
    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v3, v1}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V

    .line 187
    return-void

    .line 170
    :cond_8f
    :goto_8f
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;

    # getter for: Lcom/kannova/app/NavGuard39a;->generation:I
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$3(Lcom/kannova/app/NavGuard39a;)I

    move-result v0

    iget v2, p0, Lcom/kannova/app/NavGuard39a$2;->val$token:I

    if-ne v0, v2, :cond_9e

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$2;->this$0:Lcom/kannova/app/NavGuard39a;

    # invokes: Lcom/kannova/app/NavGuard39a;->rejectPrompt(Z)V
    invoke-static {v0, v1}, Lcom/kannova/app/NavGuard39a;->access$5(Lcom/kannova/app/NavGuard39a;Z)V

    :cond_9e
    return-void
.end method
