.class public Lcom/kannova/app/PrivateActivity;
.super Lcom/kannova/app/MainActivity;
.source "PrivateActivity.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 2
    invoke-direct {p0}, Lcom/kannova/app/MainActivity;-><init>()V

    return-void
.end method


# virtual methods
.method privateMode()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
