.class Lcom/kannova/app/NavGuard39a$9;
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


# direct methods
.method constructor <init>(Lcom/kannova/app/ControlCenter;)V
    .registers 2

    .line 484
    iput-object p1, p0, Lcom/kannova/app/NavGuard39a$9;->val$c:Lcom/kannova/app/ControlCenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pick(I)V
    .registers 2

    .line 484
    iget-object p1, p0, Lcom/kannova/app/NavGuard39a$9;->val$c:Lcom/kannova/app/ControlCenter;

    invoke-virtual {p1}, Lcom/kannova/app/ControlCenter;->goBack()V

    return-void
.end method
