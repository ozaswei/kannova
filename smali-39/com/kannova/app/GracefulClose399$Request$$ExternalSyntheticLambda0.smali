.class public final synthetic Lcom/kannova/app/GracefulClose399$Request$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/GracefulClose399$Request;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/GracefulClose399$Request;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/GracefulClose399$Request$$ExternalSyntheticLambda0;->f$0:Lcom/kannova/app/GracefulClose399$Request;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/kannova/app/GracefulClose399$Request$$ExternalSyntheticLambda0;->f$0:Lcom/kannova/app/GracefulClose399$Request;

    invoke-virtual {v0}, Lcom/kannova/app/GracefulClose399$Request;->poll()V

    return-void
.end method
