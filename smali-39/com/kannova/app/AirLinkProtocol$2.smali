.class Lcom/kannova/app/AirLinkProtocol$2;
.super Ljava/util/TimerTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/AirLinkProtocol;->receive(Lcom/kannova/app/AirLinkProtocol$Lan;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/AirLinkProtocol;

.field private final synthetic val$waiting:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method constructor <init>(Lcom/kannova/app/AirLinkProtocol;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .registers 3

    iput-object p1, p0, Lcom/kannova/app/AirLinkProtocol$2;->this$0:Lcom/kannova/app/AirLinkProtocol;

    iput-object p2, p0, Lcom/kannova/app/AirLinkProtocol$2;->val$waiting:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol$2;->val$waiting:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/kannova/app/AirLinkProtocol$2;->this$0:Lcom/kannova/app/AirLinkProtocol;

    const-string v1, "Pairing expired. Open Air Remote on the receiver again."

    # invokes: Lcom/kannova/app/AirLinkProtocol;->disconnect(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/kannova/app/AirLinkProtocol;->access$1(Lcom/kannova/app/AirLinkProtocol;Ljava/lang/String;)V

    :cond_11
    return-void
.end method
