.class Lcom/kannova/app/GeckoBrowser$9;
.super Ljava/lang/Object;
.source "GeckoBrowser.java"

# interfaces
.implements Lorg/mozilla/geckoview/WebExtension$MessageDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/GeckoBrowser;-><init>(Lcom/kannova/app/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/GeckoBrowser;


# direct methods
.method constructor <init>(Lcom/kannova/app/GeckoBrowser;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 146
    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnect(Lorg/mozilla/geckoview/WebExtension$Port;)V
    .registers 3

    .line 147
    new-instance v0, Lcom/kannova/app/GeckoBrowser$9$1;

    invoke-direct {v0, p0}, Lcom/kannova/app/GeckoBrowser$9$1;-><init>(Lcom/kannova/app/GeckoBrowser$9;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/WebExtension$Port;->setDelegate(Lorg/mozilla/geckoview/WebExtension$PortDelegate;)V

    return-void
.end method
