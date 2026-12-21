.class final Lcom/kannova/app/NavGuard39a$ContextLoader;
.super Ljava/lang/Object;
.source "NavGuard39a.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/NavGuard39a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ContextLoader"
.end annotation


# instance fields
.field private final ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/NavGuard39a$ContextLoader;->ctx:Landroid/content/Context;

    return-void
.end method

.method static schedule(Lcom/kannova/app/MainActivity;)V
    .registers 3

    .line 52
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/kannova/app/NavGuard39a$ContextLoader;

    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/kannova/app/NavGuard39a$ContextLoader;-><init>(Landroid/content/Context;)V

    const-string p0, "Kannova popup rules"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 53
    iget-object v0, p0, Lcom/kannova/app/NavGuard39a$ContextLoader;->ctx:Landroid/content/Context;

    # invokes: Lcom/kannova/app/NavGuard39a;->loadHosts(Landroid/content/Context;)V
    invoke-static {v0}, Lcom/kannova/app/NavGuard39a;->access$0(Landroid/content/Context;)V

    return-void
.end method
