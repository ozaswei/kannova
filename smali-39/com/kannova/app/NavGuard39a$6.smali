.class Lcom/kannova/app/NavGuard39a$6;
.super Ljava/lang/Object;
.source "NavGuard39a.java"

# interfaces
.implements Lcom/kannova/app/MainActivity$Choice;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/NavGuard39a;->showDiagnostics(Lcom/kannova/app/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$c:Lcom/kannova/app/ControlCenter;

.field private final synthetic val$failed:Ljava/lang/String;

.field private final synthetic val$g:Lcom/kannova/app/NavGuard39a;

.field private final synthetic val$token:I


# direct methods
.method constructor <init>(Lcom/kannova/app/NavGuard39a;Lcom/kannova/app/ControlCenter;Ljava/lang/String;I)V
    .registers 5

    .line 452
    iput-object p1, p0, Lcom/kannova/app/NavGuard39a$6;->val$g:Lcom/kannova/app/NavGuard39a;

    iput-object p2, p0, Lcom/kannova/app/NavGuard39a$6;->val$c:Lcom/kannova/app/ControlCenter;

    iput-object p3, p0, Lcom/kannova/app/NavGuard39a$6;->val$failed:Ljava/lang/String;

    iput p4, p0, Lcom/kannova/app/NavGuard39a$6;->val$token:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pick(I)V
    .registers 5

    .line 453
    iget-object p1, p0, Lcom/kannova/app/NavGuard39a$6;->val$g:Lcom/kannova/app/NavGuard39a;

    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$6;->val$c:Lcom/kannova/app/ControlCenter;

    iget-object v1, p0, Lcom/kannova/app/NavGuard39a$6;->val$failed:Ljava/lang/String;

    iget v2, p0, Lcom/kannova/app/NavGuard39a$6;->val$token:I

    # invokes: Lcom/kannova/app/NavGuard39a;->retrySecure(Lcom/kannova/app/ControlCenter;Ljava/lang/String;I)V
    invoke-static {p1, v0, v1, v2}, Lcom/kannova/app/NavGuard39a;->access$19(Lcom/kannova/app/NavGuard39a;Lcom/kannova/app/ControlCenter;Ljava/lang/String;I)V

    .line 454
    return-void
.end method
