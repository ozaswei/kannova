.class final Lcom/kannova/app/AirHid$Callbacks;
.super Landroid/bluetooth/BluetoothHidDevice$Callback;
.source "AirHid.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/AirHid;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Callbacks"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/AirHid;


# direct methods
.method private constructor <init>(Lcom/kannova/app/AirHid;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 89
    iput-object p1, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    invoke-direct {p0}, Landroid/bluetooth/BluetoothHidDevice$Callback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/kannova/app/AirHid;Lcom/kannova/app/AirHid$1;)V
    .registers 3

    .line 89
    invoke-direct {p0, p1}, Lcom/kannova/app/AirHid$Callbacks;-><init>(Lcom/kannova/app/AirHid;)V

    return-void
.end method


# virtual methods
.method public onAppStatusChanged(Landroid/bluetooth/BluetoothDevice;Z)V
    .registers 4

    .line 91
    iget-object p1, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->closed:Z
    invoke-static {p1}, Lcom/kannova/app/AirHid;->access$100(Lcom/kannova/app/AirHid;)Z

    move-result p1

    if-eqz p1, :cond_9

    goto :goto_78

    :cond_9
    if-nez p2, :cond_13

    .line 92
    iget-object p1, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    const-string p2, "Bluetooth mouse mode ended."

    # invokes: Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/kannova/app/AirHid;->access$200(Lcom/kannova/app/AirHid;Ljava/lang/String;)V

    return-void

    .line 94
    :cond_13
    :try_start_13
    iget-object p1, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;
    invoke-static {p1}, Lcom/kannova/app/AirHid;->access$300(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothHidDevice;

    move-result-object p1

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothHidDevice;->getConnectedDevices()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_21
    :goto_21
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_43

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/bluetooth/BluetoothDevice;

    .line 95
    iget-object v0, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->host:Landroid/bluetooth/BluetoothDevice;
    invoke-static {v0}, Lcom/kannova/app/AirHid;->access$400(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;
    invoke-static {v0}, Lcom/kannova/app/AirHid;->access$300(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothHidDevice;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/bluetooth/BluetoothHidDevice;->disconnect(Landroid/bluetooth/BluetoothDevice;)Z

    goto :goto_21

    .line 96
    :cond_43
    iget-object p1, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;
    invoke-static {p1}, Lcom/kannova/app/AirHid;->access$300(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothHidDevice;

    move-result-object p1

    iget-object p2, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->host:Landroid/bluetooth/BluetoothDevice;
    invoke-static {p2}, Lcom/kannova/app/AirHid;->access$400(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothHidDevice;->getConnectionState(Landroid/bluetooth/BluetoothDevice;)I

    move-result p1

    const/4 p2, 0x2

    if-ne p1, p2, :cond_5c

    .line 97
    iget-object p1, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # invokes: Lcom/kannova/app/AirHid;->ready()V
    invoke-static {p1}, Lcom/kannova/app/AirHid;->access$500(Lcom/kannova/app/AirHid;)V

    return-void

    :cond_5c
    const/4 p2, 0x1

    if-eq p1, p2, :cond_78

    .line 98
    iget-object p1, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;
    invoke-static {p1}, Lcom/kannova/app/AirHid;->access$300(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothHidDevice;

    move-result-object p1

    iget-object p2, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->host:Landroid/bluetooth/BluetoothDevice;
    invoke-static {p2}, Lcom/kannova/app/AirHid;->access$400(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothHidDevice;->connect(Landroid/bluetooth/BluetoothDevice;)Z

    move-result p1

    if-nez p1, :cond_78

    .line 99
    iget-object p1, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    const-string p2, "The computer did not accept the Bluetooth mouse."

    # invokes: Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/kannova/app/AirHid;->access$200(Lcom/kannova/app/AirHid;Ljava/lang/String;)V
    :try_end_78
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_78} :catch_79

    :cond_78
    :goto_78
    return-void

    .line 100
    :catch_79
    iget-object p1, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    const-string p2, "Could not connect to this computer."

    # invokes: Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/kannova/app/AirHid;->access$200(Lcom/kannova/app/AirHid;Ljava/lang/String;)V

    return-void
.end method

.method public onConnectionStateChanged(Landroid/bluetooth/BluetoothDevice;I)V
    .registers 5

    .line 103
    iget-object v0, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->closed:Z
    invoke-static {v0}, Lcom/kannova/app/AirHid;->access$100(Lcom/kannova/app/AirHid;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_33

    .line 104
    :cond_9
    iget-object v0, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->host:Landroid/bluetooth/BluetoothDevice;
    invoke-static {v0}, Lcom/kannova/app/AirHid;->access$400(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_22

    if-ne p2, v1, :cond_33

    .line 106
    :try_start_18
    iget-object p2, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;
    invoke-static {p2}, Lcom/kannova/app/AirHid;->access$300(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothHidDevice;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/bluetooth/BluetoothHidDevice;->disconnect(Landroid/bluetooth/BluetoothDevice;)Z
    :try_end_21
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_21} :catch_33

    return-void

    :cond_22
    if-ne p2, v1, :cond_2a

    .line 109
    iget-object p1, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # invokes: Lcom/kannova/app/AirHid;->ready()V
    invoke-static {p1}, Lcom/kannova/app/AirHid;->access$500(Lcom/kannova/app/AirHid;)V

    return-void

    :cond_2a
    if-nez p2, :cond_33

    .line 110
    iget-object p1, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    const-string p2, "Bluetooth mouse disconnected."

    # invokes: Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/kannova/app/AirHid;->access$200(Lcom/kannova/app/AirHid;Ljava/lang/String;)V

    :catch_33
    :cond_33
    :goto_33
    return-void
.end method

.method public onGetReport(Landroid/bluetooth/BluetoothDevice;BBI)V
    .registers 6

    .line 116
    iget-object p4, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->closed:Z
    invoke-static {p4}, Lcom/kannova/app/AirHid;->access$100(Lcom/kannova/app/AirHid;)Z

    move-result p4

    if-nez p4, :cond_4c

    iget-object p4, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->host:Landroid/bluetooth/BluetoothDevice;
    invoke-static {p4}, Lcom/kannova/app/AirHid;->access$400(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p4

    invoke-virtual {p4, p1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_15

    goto :goto_4c

    :cond_15
    if-nez p3, :cond_34

    const/4 p1, 0x1

    if-ne p2, p1, :cond_34

    .line 119
    :try_start_1a
    iget-object p1, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;
    invoke-static {p1}, Lcom/kannova/app/AirHid;->access$300(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothHidDevice;

    move-result-object p1

    iget-object p4, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->host:Landroid/bluetooth/BluetoothDevice;
    invoke-static {p4}, Lcom/kannova/app/AirHid;->access$400(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p4

    iget-object v0, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->reports:Lcom/kannova/app/AirHidReport;
    invoke-static {v0}, Lcom/kannova/app/AirHid;->access$600(Lcom/kannova/app/AirHid;)Lcom/kannova/app/AirHidReport;

    move-result-object v0

    invoke-virtual {v0}, Lcom/kannova/app/AirHidReport;->current()[B

    move-result-object v0

    invoke-virtual {p1, p4, p2, p3, v0}, Landroid/bluetooth/BluetoothHidDevice;->replyReport(Landroid/bluetooth/BluetoothDevice;BB[B)Z

    return-void

    .line 120
    :cond_34
    iget-object p1, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;
    invoke-static {p1}, Lcom/kannova/app/AirHid;->access$300(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothHidDevice;

    move-result-object p1

    iget-object p2, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->host:Landroid/bluetooth/BluetoothDevice;
    invoke-static {p2}, Lcom/kannova/app/AirHid;->access$400(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p2

    const/4 p3, 0x2

    invoke-virtual {p1, p2, p3}, Landroid/bluetooth/BluetoothHidDevice;->reportError(Landroid/bluetooth/BluetoothDevice;B)Z
    :try_end_44
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_44} :catch_45

    return-void

    .line 121
    :catch_45
    iget-object p1, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    const-string p2, "Bluetooth mouse connection lost."

    # invokes: Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/kannova/app/AirHid;->access$200(Lcom/kannova/app/AirHid;Ljava/lang/String;)V

    :cond_4c
    :goto_4c
    return-void
.end method

.method public onSetProtocol(Landroid/bluetooth/BluetoothDevice;B)V
    .registers 4

    .line 113
    iget-object v0, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->closed:Z
    invoke-static {v0}, Lcom/kannova/app/AirHid;->access$100(Lcom/kannova/app/AirHid;)Z

    move-result v0

    if-nez v0, :cond_22

    iget-object v0, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->host:Landroid/bluetooth/BluetoothDevice;
    invoke-static {v0}, Lcom/kannova/app/AirHid;->access$400(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_22

    iget-object p1, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->reports:Lcom/kannova/app/AirHidReport;
    invoke-static {p1}, Lcom/kannova/app/AirHid;->access$600(Lcom/kannova/app/AirHid;)Lcom/kannova/app/AirHidReport;

    move-result-object p1

    if-nez p2, :cond_1e

    const/4 p2, 0x1

    goto :goto_1f

    :cond_1e
    const/4 p2, 0x0

    :goto_1f
    invoke-virtual {p1, p2}, Lcom/kannova/app/AirHidReport;->protocol(Z)V

    :cond_22
    return-void
.end method

.method public onSetReport(Landroid/bluetooth/BluetoothDevice;BB[B)V
    .registers 5

    .line 124
    iget-object p2, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->closed:Z
    invoke-static {p2}, Lcom/kannova/app/AirHid;->access$100(Lcom/kannova/app/AirHid;)Z

    move-result p2

    if-nez p2, :cond_2d

    iget-object p2, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->host:Landroid/bluetooth/BluetoothDevice;
    invoke-static {p2}, Lcom/kannova/app/AirHid;->access$400(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_15

    goto :goto_2d

    .line 125
    :cond_15
    :try_start_15
    iget-object p1, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->profile:Landroid/bluetooth/BluetoothHidDevice;
    invoke-static {p1}, Lcom/kannova/app/AirHid;->access$300(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothHidDevice;

    move-result-object p1

    iget-object p2, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    # getter for: Lcom/kannova/app/AirHid;->host:Landroid/bluetooth/BluetoothDevice;
    invoke-static {p2}, Lcom/kannova/app/AirHid;->access$400(Lcom/kannova/app/AirHid;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p2

    const/4 p3, 0x3

    invoke-virtual {p1, p2, p3}, Landroid/bluetooth/BluetoothHidDevice;->reportError(Landroid/bluetooth/BluetoothDevice;B)Z
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_25} :catch_26

    return-void

    .line 126
    :catch_26
    iget-object p1, p0, Lcom/kannova/app/AirHid$Callbacks;->this$0:Lcom/kannova/app/AirHid;

    const-string p2, "Bluetooth mouse connection lost."

    # invokes: Lcom/kannova/app/AirHid;->fail(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/kannova/app/AirHid;->access$200(Lcom/kannova/app/AirHid;Ljava/lang/String;)V

    :cond_2d
    :goto_2d
    return-void
.end method
