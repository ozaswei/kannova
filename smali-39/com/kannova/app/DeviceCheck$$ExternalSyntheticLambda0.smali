.class public final synthetic Lcom/kannova/app/DeviceCheck$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MainActivity;

.field public final synthetic f$1:Lcom/kannova/app/GeckoBrowser;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MainActivity;Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/DeviceCheck$$ExternalSyntheticLambda0;->f$0:Lcom/kannova/app/MainActivity;

    iput-object p2, p0, Lcom/kannova/app/DeviceCheck$$ExternalSyntheticLambda0;->f$1:Lcom/kannova/app/GeckoBrowser;

    iput-object p3, p0, Lcom/kannova/app/DeviceCheck$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/kannova/app/DeviceCheck$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/kannova/app/DeviceCheck$$ExternalSyntheticLambda0;->f$0:Lcom/kannova/app/MainActivity;

    iget-object v1, p0, Lcom/kannova/app/DeviceCheck$$ExternalSyntheticLambda0;->f$1:Lcom/kannova/app/GeckoBrowser;

    iget-object v2, p0, Lcom/kannova/app/DeviceCheck$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/kannova/app/DeviceCheck$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/kannova/app/DeviceCheck;->lambda$show$0(Lcom/kannova/app/MainActivity;Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
