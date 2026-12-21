.class Lcom/kannova/app/NavGuard39a$1;
.super Ljava/lang/Object;
.source "NavGuard39a.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/NavGuard39a;->notice(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/NavGuard39a;

.field private final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/kannova/app/NavGuard39a;Ljava/lang/String;)V
    .registers 3

    .line 161
    iput-object p1, p0, Lcom/kannova/app/NavGuard39a$1;->this$0:Lcom/kannova/app/NavGuard39a;

    iput-object p2, p0, Lcom/kannova/app/NavGuard39a$1;->val$s:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 161
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$1;->this$0:Lcom/kannova/app/NavGuard39a;

    # invokes: Lcom/kannova/app/NavGuard39a;->validSession()Z
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$1(Lcom/kannova/app/NavGuard39a;)Z

    move-result v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$1;->this$0:Lcom/kannova/app/NavGuard39a;

    # getter for: Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$2(Lcom/kannova/app/NavGuard39a;)Lcom/kannova/app/GeckoBrowser;

    move-result-object v0

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->inMenu:Z

    if-nez v0, :cond_21

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$1;->this$0:Lcom/kannova/app/NavGuard39a;

    # getter for: Lcom/kannova/app/NavGuard39a;->b:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$2(Lcom/kannova/app/NavGuard39a;)Lcom/kannova/app/GeckoBrowser;

    move-result-object v0

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->a:Lcom/kannova/app/MainActivity;

    iget-object v1, p0, Lcom/kannova/app/NavGuard39a$1;->val$s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    :cond_21
    return-void
.end method
