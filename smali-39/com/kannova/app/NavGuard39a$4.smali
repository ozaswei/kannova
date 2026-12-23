.class Lcom/kannova/app/NavGuard39a$4;
.super Ljava/lang/Object;
.source "NavGuard39a.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/NavGuard39a;->pageStop(Lcom/kannova/app/GeckoBrowser;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$g:Lcom/kannova/app/NavGuard39a;

.field private final synthetic val$token:I


# direct methods
.method constructor <init>(Lcom/kannova/app/NavGuard39a;I)V
    .registers 3

    .line 235
    iput-object p1, p0, Lcom/kannova/app/NavGuard39a$4;->val$g:Lcom/kannova/app/NavGuard39a;

    iput p2, p0, Lcom/kannova/app/NavGuard39a$4;->val$token:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 236
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$4;->val$g:Lcom/kannova/app/NavGuard39a;

    # invokes: Lcom/kannova/app/NavGuard39a;->validSession()Z
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$1(Lcom/kannova/app/NavGuard39a;)Z

    move-result v0

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$4;->val$g:Lcom/kannova/app/NavGuard39a;

    # getter for: Lcom/kannova/app/NavGuard39a;->documentGeneration:I
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$11(Lcom/kannova/app/NavGuard39a;)I

    move-result v0

    iget v1, p0, Lcom/kannova/app/NavGuard39a$4;->val$token:I

    if-ne v0, v1, :cond_35

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$4;->val$g:Lcom/kannova/app/NavGuard39a;

    # getter for: Lcom/kannova/app/NavGuard39a;->errorCode:I
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$12(Lcom/kannova/app/NavGuard39a;)I

    move-result v0

    if-nez v0, :cond_35

    .line 237
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$4;->val$g:Lcom/kannova/app/NavGuard39a;

    const-string v1, "Page loading ended before completion"

    invoke-static {v0, v1}, Lcom/kannova/app/NavGuard39a;->access$13(Lcom/kannova/app/NavGuard39a;Ljava/lang/String;)V

    .line 238
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$4;->val$g:Lcom/kannova/app/NavGuard39a;

    # invokes: Lcom/kannova/app/NavGuard39a;->clearFailedPage()V
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$14(Lcom/kannova/app/NavGuard39a;)V

    .line 239
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$4;->val$g:Lcom/kannova/app/NavGuard39a;

    # getter for: Lcom/kannova/app/NavGuard39a;->blockedLoop:I
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$15(Lcom/kannova/app/NavGuard39a;)I

    move-result v0

    if-nez v0, :cond_35

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$4;->val$g:Lcom/kannova/app/NavGuard39a;

    const-string v1, "Page did not finish loading. See Main Control > Diagnostics."

    # invokes: Lcom/kannova/app/NavGuard39a;->notice(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/kannova/app/NavGuard39a;->access$16(Lcom/kannova/app/NavGuard39a;Ljava/lang/String;)V

    .line 241
    :cond_35
    return-void
.end method
