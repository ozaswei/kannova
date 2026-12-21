.class Lcom/kannova/app/VoiceControl399$1;
.super Ljava/lang/Object;
.source "VoiceControl399.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/VoiceControl399;->attach(Lcom/kannova/app/GeckoBrowser;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$v:Lcom/kannova/app/VoiceControl399;


# direct methods
.method constructor <init>(Lcom/kannova/app/VoiceControl399;)V
    .registers 2

    .line 54
    iput-object p1, p0, Lcom/kannova/app/VoiceControl399$1;->val$v:Lcom/kannova/app/VoiceControl399;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRecordingStatusChanged(Lorg/mozilla/geckoview/GeckoSession;[Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;)V
    .registers 4

    .line 55
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$1;->val$v:Lcom/kannova/app/VoiceControl399;

    # invokes: Lcom/kannova/app/VoiceControl399;->captureStatus(Lorg/mozilla/geckoview/GeckoSession;[Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;)V
    invoke-static {v0, p1, p2}, Lcom/kannova/app/VoiceControl399;->access$12(Lcom/kannova/app/VoiceControl399;Lorg/mozilla/geckoview/GeckoSession;[Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;)V

    return-void
.end method
