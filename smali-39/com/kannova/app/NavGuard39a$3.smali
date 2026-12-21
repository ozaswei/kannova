.class Lcom/kannova/app/NavGuard39a$3;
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

.field private final synthetic val$token:I


# direct methods
.method constructor <init>(Lcom/kannova/app/NavGuard39a;I)V
    .registers 3

    .line 189
    iput-object p1, p0, Lcom/kannova/app/NavGuard39a$3;->this$0:Lcom/kannova/app/NavGuard39a;

    iput p2, p0, Lcom/kannova/app/NavGuard39a$3;->val$token:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 189
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$3;->this$0:Lcom/kannova/app/NavGuard39a;

    # getter for: Lcom/kannova/app/NavGuard39a;->generation:I
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$3(Lcom/kannova/app/NavGuard39a;)I

    move-result v0

    iget v1, p0, Lcom/kannova/app/NavGuard39a$3;->val$token:I

    if-ne v0, v1, :cond_18

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$3;->this$0:Lcom/kannova/app/NavGuard39a;

    # getter for: Lcom/kannova/app/NavGuard39a;->pendingUrl:Ljava/lang/String;
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$9(Lcom/kannova/app/NavGuard39a;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$3;->this$0:Lcom/kannova/app/NavGuard39a;

    const/4 v1, 0x1

    # invokes: Lcom/kannova/app/NavGuard39a;->rejectPrompt(Z)V
    invoke-static {v0, v1}, Lcom/kannova/app/NavGuard39a;->access$5(Lcom/kannova/app/NavGuard39a;Z)V

    :cond_18
    return-void
.end method
