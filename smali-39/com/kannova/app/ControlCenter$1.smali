.class Lcom/kannova/app/ControlCenter$1;
.super Landroid/app/Dialog;
.source "ControlCenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/ControlCenter;->start(Ljava/lang/String;Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/ControlCenter;


# direct methods
.method constructor <init>(Lcom/kannova/app/ControlCenter;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 92
    iput-object p1, p0, Lcom/kannova/app/ControlCenter$1;->this$0:Lcom/kannova/app/ControlCenter;

    invoke-direct {p0, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 13

    .line 95
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x6f

    const/4 v2, 0x1

    if-eq v0, v1, :cond_8c

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x61

    if-ne v0, v1, :cond_13

    goto/16 :goto_8c

    .line 96
    :cond_13
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x60

    if-ne v0, v1, :cond_37

    new-instance v3, Landroid/view/KeyEvent;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDownTime()J

    move-result-wide v4

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v6

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v8

    const/16 v9, 0x17

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v10

    invoke-direct/range {v3 .. v10}, Landroid/view/KeyEvent;-><init>(JJIII)V

    invoke-super {p0, v3}, Landroid/app/Dialog;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 97
    :cond_37
    invoke-super {p0, p1}, Landroid/app/Dialog;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_3e

    return v2

    .line 100
    :cond_3e
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_46

    return v1

    .line 102
    :cond_46
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    packed-switch p1, :pswitch_data_96

    return v1

    :pswitch_4e
    const/16 p1, 0x42

    goto :goto_59

    :pswitch_51
    const/16 p1, 0x11

    goto :goto_59

    :pswitch_54
    const/16 p1, 0x82

    goto :goto_59

    :pswitch_57
    const/16 p1, 0x21

    .line 109
    :goto_59
    iget-object v0, p0, Lcom/kannova/app/ControlCenter$1;->this$0:Lcom/kannova/app/ControlCenter;

    iget-object v0, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz v0, :cond_8b

    .line 110
    iget-object v3, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    if-eq v3, p0, :cond_66

    goto :goto_8b

    .line 111
    :cond_66
    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter$1;->getCurrentFocus()Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_73

    .line 112
    iget-object p1, v0, Lcom/kannova/app/ControlCenter;->outer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->requestFocusFromTouch()Z

    move-result p1

    return p1

    .line 113
    :cond_73
    invoke-virtual {v3, p1}, Landroid/view/View;->focusSearch(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_8b

    if-ne v0, v3, :cond_7c

    goto :goto_8b

    .line 115
    :cond_7c
    invoke-virtual {v0, p1}, Landroid/view/View;->requestFocus(I)Z

    move-result p1

    if-nez p1, :cond_8a

    invoke-virtual {v0}, Landroid/view/View;->requestFocusFromTouch()Z

    move-result p1

    if-eqz p1, :cond_89

    goto :goto_8a

    :cond_89
    return v1

    :cond_8a
    :goto_8a
    return v2

    :cond_8b
    :goto_8b
    return v1

    .line 95
    :cond_8c
    :goto_8c
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v2, :cond_95

    invoke-virtual {p0}, Lcom/kannova/app/ControlCenter$1;->onBackPressed()V

    :cond_95
    return v2

    :pswitch_data_96
    .packed-switch 0x13
        :pswitch_57
        :pswitch_54
        :pswitch_51
        :pswitch_4e
    .end packed-switch
.end method

.method public onBackPressed()V
    .registers 2

    .line 93
    iget-object v0, p0, Lcom/kannova/app/ControlCenter$1;->this$0:Lcom/kannova/app/ControlCenter;

    iget-object v0, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->goBack()V

    return-void

    :cond_c
    invoke-super {p0}, Landroid/app/Dialog;->onBackPressed()V

    return-void
.end method
