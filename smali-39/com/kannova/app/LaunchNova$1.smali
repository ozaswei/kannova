.class Lcom/kannova/app/LaunchNova$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "LaunchNova.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/LaunchNova;->begin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/LaunchNova;


# direct methods
.method constructor <init>(Lcom/kannova/app/LaunchNova;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 50
    iput-object p1, p0, Lcom/kannova/app/LaunchNova$1;->this$0:Lcom/kannova/app/LaunchNova;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 2

    .line 50
    iget-object p1, p0, Lcom/kannova/app/LaunchNova$1;->this$0:Lcom/kannova/app/LaunchNova;

    # invokes: Lcom/kannova/app/LaunchNova;->finish()V
    invoke-static {p1}, Lcom/kannova/app/LaunchNova;->access$000(Lcom/kannova/app/LaunchNova;)V

    return-void
.end method
