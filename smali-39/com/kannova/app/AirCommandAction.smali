
.class final Lcom/kannova/app/AirCommandAction;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.field private final control:Lcom/kannova/app/AirControl;
.field private final op:Ljava/lang/String;
.method constructor <init>(Lcom/kannova/app/AirControl;Ljava/lang/String;)V
    .registers 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/kannova/app/AirCommandAction;->control:Lcom/kannova/app/AirControl;
    iput-object p2, p0, Lcom/kannova/app/AirCommandAction;->op:Ljava/lang/String;
    return-void
.end method
.method public run()V
    .registers 3
    iget-object v0, p0, Lcom/kannova/app/AirCommandAction;->control:Lcom/kannova/app/AirControl;
    iget-object v1, p0, Lcom/kannova/app/AirCommandAction;->op:Ljava/lang/String;
    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl;->op(Ljava/lang/String;)V
    return-void
.end method
