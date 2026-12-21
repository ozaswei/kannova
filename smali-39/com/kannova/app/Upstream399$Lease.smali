.class final Lcom/kannova/app/Upstream399$Lease;
.super Ljava/lang/Object;
.source "Upstream399.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/Upstream399;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Lease"
.end annotation


# instance fields
.field final action:Ljava/lang/String;

.field final browser:Lcom/kannova/app/GeckoBrowser;

.field cancelled:Z

.field file:Ljava/io/File;

.field final index:I

.field prompt:Landroid/app/AlertDialog;

.field final resource:Z

.field result:Lorg/mozilla/geckoview/GeckoResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoResult<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(ILcom/kannova/app/GeckoBrowser;Ljava/lang/String;Z)V
    .registers 5

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput p1, p0, Lcom/kannova/app/Upstream399$Lease;->index:I

    iput-object p2, p0, Lcom/kannova/app/Upstream399$Lease;->browser:Lcom/kannova/app/GeckoBrowser;

    iput-object p3, p0, Lcom/kannova/app/Upstream399$Lease;->action:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/kannova/app/Upstream399$Lease;->resource:Z

    .line 54
    return-void
.end method
