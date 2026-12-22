.class final Lcom/kannova/app/AirMotion;
.super Ljava/lang/Object;
.source "AirMotion.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/AirMotion$Listener;
    }
.end annotation


# static fields
.field private static final MARKS:[Ljava/lang/String;

.field private static final X:[I

.field private static final Y:[I


# instance fields
.field private active:Z

.field private final activity:Landroid/app/Activity;

.field private dialog:Landroid/app/AlertDialog;

.field private final display:Landroid/view/Display;

.field private final frame:Ljava/lang/Runnable;

.field private framePending:Z

.field private final idle:Ljava/lang/Runnable;

.field private ignoreUntilNanos:J

.field private final input:[F

.field private intentX:F

.field private intentY:F

.field private lastIntent:J

.field private final listener:Lcom/kannova/app/AirMotion$Listener;

.field private final manager:Landroid/hardware/SensorManager;

.field private final math:Lcom/kannova/app/AirMotionMath;

.field private final measurements:[[F

.field private pendingX:F

.field private pendingY:F

.field private final pose:[F

.field private final prefs:Landroid/content/SharedPreferences;

.field private previousFrame:J

.field private rotation:I

.field private samples:Lcom/kannova/app/AirMotionMath$Capture;

.field private final screen:[F

.field private final sensor:Landroid/hardware/Sensor;

.field private target:I

.field private timeout:J

.field private final ui:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$TziC_73BGsfPvWxTUgvwOZnoPYw(Lcom/kannova/app/AirMotion;)V
    .registers 1

    invoke-direct {p0}, Lcom/kannova/app/AirMotion;->flush()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 33
    const/4 v0, 0x1

    const/4 v1, 0x2

    const/16 v2, 0x81

    const/16 v3, 0x82

    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v4

    sput-object v4, Lcom/kannova/app/AirMotion;->X:[I

    .line 35
    filled-new-array {v1, v2, v3, v0}, [I

    move-result-object v0

    sput-object v0, Lcom/kannova/app/AirMotion;->Y:[I

    .line 46
    const-string v0, "bottom right"

    const-string v1, "bottom left"

    const-string v2, "center"

    const-string v3, "top left"

    const-string v4, "top right"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/kannova/app/AirMotion;->MARKS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;Lcom/kannova/app/AirMotion$Listener;)V
    .registers 6

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/kannova/app/AirMotion;->ui:Landroid/os/Handler;

    .line 31
    new-instance v0, Lcom/kannova/app/AirMotionMath;

    invoke-direct {v0}, Lcom/kannova/app/AirMotionMath;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/AirMotion;->math:Lcom/kannova/app/AirMotionMath;

    .line 32
    const/16 v0, 0x9

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/kannova/app/AirMotion;->input:[F

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/kannova/app/AirMotion;->screen:[F

    const/4 v0, 0x2

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/kannova/app/AirMotion;->pose:[F

    .line 38
    const/4 v1, -0x1

    iput v1, p0, Lcom/kannova/app/AirMotion;->rotation:I

    .line 39
    const-wide/16 v1, 0x7530

    iput-wide v1, p0, Lcom/kannova/app/AirMotion;->timeout:J

    .line 45
    new-array v1, v0, [I

    const/4 v2, 0x1

    aput v0, v1, v2

    const/4 v0, 0x0

    const/4 v2, 0x5

    aput v2, v1, v0

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[F

    iput-object v1, p0, Lcom/kannova/app/AirMotion;->measurements:[[F

    .line 79
    new-instance v1, Lcom/kannova/app/AirMotion$1;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirMotion$1;-><init>(Lcom/kannova/app/AirMotion;)V

    iput-object v1, p0, Lcom/kannova/app/AirMotion;->idle:Ljava/lang/Runnable;

    .line 144
    new-instance v1, Lcom/kannova/app/AirMotion$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirMotion$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/AirMotion;)V

    iput-object v1, p0, Lcom/kannova/app/AirMotion;->frame:Ljava/lang/Runnable;

    .line 49
    iput-object p1, p0, Lcom/kannova/app/AirMotion;->activity:Landroid/app/Activity;

    .line 50
    iput-object p2, p0, Lcom/kannova/app/AirMotion;->listener:Lcom/kannova/app/AirMotion$Listener;

    .line 51
    const-string p2, "sensor"

    invoke-virtual {p1, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/hardware/SensorManager;

    iput-object p2, p0, Lcom/kannova/app/AirMotion;->manager:Landroid/hardware/SensorManager;

    .line 52
    iget-object p2, p0, Lcom/kannova/app/AirMotion;->manager:Landroid/hardware/SensorManager;

    if-nez p2, :cond_60

    const/4 p2, 0x0

    goto :goto_68

    :cond_60
    iget-object p2, p0, Lcom/kannova/app/AirMotion;->manager:Landroid/hardware/SensorManager;

    const/16 v1, 0xf

    invoke-virtual {p2, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p2

    .line 53
    :goto_68
    if-nez p2, :cond_76

    iget-object v1, p0, Lcom/kannova/app/AirMotion;->manager:Landroid/hardware/SensorManager;

    if-eqz v1, :cond_76

    iget-object p2, p0, Lcom/kannova/app/AirMotion;->manager:Landroid/hardware/SensorManager;

    const/16 v1, 0xb

    invoke-virtual {p2, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p2

    .line 54
    :cond_76
    iput-object p2, p0, Lcom/kannova/app/AirMotion;->sensor:Landroid/hardware/Sensor;

    .line 55
    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p2

    invoke-interface {p2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p2

    iput-object p2, p0, Lcom/kannova/app/AirMotion;->display:Landroid/view/Display;

    .line 56
    invoke-static {p1}, Lcom/kannova/app/Remote415;->calibrationStore(Landroid/app/Activity;)Ljava/lang/String;
    move-result-object p2

    invoke-virtual {p1, p2, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/kannova/app/AirMotion;->prefs:Landroid/content/SharedPreferences;

    .line 57
    iget-object p1, p0, Lcom/kannova/app/AirMotion;->prefs:Landroid/content/SharedPreferences;

    const-string p2, "gainX"

    const v0, 0x3fb2dfe8

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    .line 58
    iget-object p2, p0, Lcom/kannova/app/AirMotion;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "gainY"

    const v1, 0x400d0928

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p2

    .line 59
    const v0, 0x3f0ccccd    # 0.55f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_c1

    const/high16 v0, 0x40a00000    # 5.0f

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_c1

    const/high16 v0, 0x3f400000    # 0.75f

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_c1

    const/high16 v0, 0x41000000    # 8.0f

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_c1

    .line 60
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->math:Lcom/kannova/app/AirMotionMath;

    iput p1, v0, Lcom/kannova/app/AirMotionMath;->gainX:F

    .line 61
    iget-object p1, p0, Lcom/kannova/app/AirMotion;->math:Lcom/kannova/app/AirMotionMath;

    iput p2, p1, Lcom/kannova/app/AirMotionMath;->gainY:F

    .line 63
    :cond_c1
    return-void
.end method

.method static synthetic access$000(Lcom/kannova/app/AirMotion;)Z
    .registers 1

    .line 19
    iget-boolean p0, p0, Lcom/kannova/app/AirMotion;->active:Z

    return p0
.end method

.method static synthetic access$100(Lcom/kannova/app/AirMotion;)J
    .registers 3

    .line 19
    iget-wide v0, p0, Lcom/kannova/app/AirMotion;->lastIntent:J

    return-wide v0
.end method

.method static synthetic access$200(Lcom/kannova/app/AirMotion;)Landroid/app/AlertDialog;
    .registers 1

    .line 19
    iget-object p0, p0, Lcom/kannova/app/AirMotion;->dialog:Landroid/app/AlertDialog;

    return-object p0
.end method

.method static synthetic access$300(Lcom/kannova/app/AirMotion;)J
    .registers 3

    .line 19
    iget-wide v0, p0, Lcom/kannova/app/AirMotion;->timeout:J

    return-wide v0
.end method

.method static synthetic access$400(Lcom/kannova/app/AirMotion;)Landroid/os/Handler;
    .registers 1

    .line 19
    iget-object p0, p0, Lcom/kannova/app/AirMotion;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method private capture()V
    .registers 6

    .line 226
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->dialog:Landroid/app/AlertDialog;

    if-nez v0, :cond_5

    return-void

    .line 227
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/kannova/app/AirMotion;->lastIntent:J

    .line 228
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->samples:Lcom/kannova/app/AirMotionMath$Capture;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v1

    iget-object v3, p0, Lcom/kannova/app/AirMotion;->measurements:[[F

    iget v4, p0, Lcom/kannova/app/AirMotion;->target:I

    aget-object v3, v3, v4

    invoke-virtual {v0, v1, v2, v3}, Lcom/kannova/app/AirMotionMath$Capture;->read(J[F)Z

    move-result v0

    if-nez v0, :cond_23

    .line 229
    const-string v0, "Hold the phone steady for half a second and try again."

    invoke-direct {p0, v0}, Lcom/kannova/app/AirMotion;->message(Ljava/lang/String;)V

    .line 230
    return-void

    .line 232
    :cond_23
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->samples:Lcom/kannova/app/AirMotionMath$Capture;

    invoke-virtual {v0}, Lcom/kannova/app/AirMotionMath$Capture;->clear()V

    .line 233
    iget v0, p0, Lcom/kannova/app/AirMotion;->target:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/kannova/app/AirMotion;->target:I

    const/4 v2, 0x5

    if-ge v0, v2, :cond_35

    invoke-direct {p0}, Lcom/kannova/app/AirMotion;->showTarget()V

    return-void

    .line 234
    :cond_35
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->measurements:[[F

    invoke-static {v0}, Lcom/kannova/app/AirMotionMath;->calibration([[F)[F

    move-result-object v0

    .line 235
    const/4 v2, 0x0

    if-nez v0, :cond_49

    .line 236
    iput v2, p0, Lcom/kannova/app/AirMotion;->target:I

    .line 237
    invoke-direct {p0}, Lcom/kannova/app/AirMotion;->showTarget()V

    .line 238
    const-string v0, "Corners did not line up. Start again at the center."

    invoke-direct {p0, v0}, Lcom/kannova/app/AirMotion;->message(Ljava/lang/String;)V

    .line 239
    return-void

    .line 241
    :cond_49
    iget-object v3, p0, Lcom/kannova/app/AirMotion;->math:Lcom/kannova/app/AirMotionMath;

    aget v4, v0, v2

    iput v4, v3, Lcom/kannova/app/AirMotionMath;->gainX:F

    iget-object v3, p0, Lcom/kannova/app/AirMotion;->math:Lcom/kannova/app/AirMotionMath;

    aget v4, v0, v1

    iput v4, v3, Lcom/kannova/app/AirMotionMath;->gainY:F

    .line 242
    iget-object v3, p0, Lcom/kannova/app/AirMotion;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "gainX"

    aget v2, v0, v2

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "gainY"

    aget v0, v0, v1

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 243
    invoke-virtual {p0}, Lcom/kannova/app/AirMotion;->disable()V

    .line 244
    const-string v0, "Calibration saved. Turn motion on when ready."

    invoke-direct {p0, v0}, Lcom/kannova/app/AirMotion;->message(Ljava/lang/String;)V

    .line 245
    return-void
.end method

.method private clearMotion()V
    .registers 3

    .line 122
    iget-boolean v0, p0, Lcom/kannova/app/AirMotion;->framePending:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/kannova/app/AirMotion;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/AirMotion;->frame:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 123
    :cond_b
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/AirMotion;->framePending:Z

    .line 124
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/kannova/app/AirMotion;->previousFrame:J

    .line 125
    const/4 v0, 0x0

    iput v0, p0, Lcom/kannova/app/AirMotion;->intentY:F

    iput v0, p0, Lcom/kannova/app/AirMotion;->intentX:F

    iput v0, p0, Lcom/kannova/app/AirMotion;->pendingY:F

    iput v0, p0, Lcom/kannova/app/AirMotion;->pendingX:F

    .line 126
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->math:Lcom/kannova/app/AirMotionMath;

    invoke-virtual {v0}, Lcom/kannova/app/AirMotionMath;->reset()V

    .line 127
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->samples:Lcom/kannova/app/AirMotionMath$Capture;

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/kannova/app/AirMotion;->samples:Lcom/kannova/app/AirMotionMath$Capture;

    invoke-virtual {v0}, Lcom/kannova/app/AirMotionMath$Capture;->clear()V

    .line 128
    :cond_29
    return-void
.end method

.method private flush()V
    .registers 5

    .line 146
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kannova/app/AirMotion;->framePending:Z

    .line 147
    invoke-virtual {p0}, Lcom/kannova/app/AirMotion;->enabled()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 148
    :cond_a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/kannova/app/AirMotion;->previousFrame:J

    .line 149
    iget v0, p0, Lcom/kannova/app/AirMotion;->pendingX:F

    const v1, -0x4170a3d7    # -0.28f

    const v2, 0x3e8f5c29    # 0.28f

    invoke-static {v0, v1, v2}, Lcom/kannova/app/AirMotionMath;->clamp(FFF)F

    move-result v0

    .line 150
    iget v3, p0, Lcom/kannova/app/AirMotion;->pendingY:F

    invoke-static {v3, v1, v2}, Lcom/kannova/app/AirMotionMath;->clamp(FFF)F

    move-result v1

    .line 151
    const/4 v2, 0x0

    iput v2, p0, Lcom/kannova/app/AirMotion;->pendingY:F

    iput v2, p0, Lcom/kannova/app/AirMotion;->pendingX:F

    .line 152
    cmpl-float v3, v0, v2

    if-nez v3, :cond_2f

    cmpl-float v2, v1, v2

    if-eqz v2, :cond_34

    :cond_2f
    iget-object v2, p0, Lcom/kannova/app/AirMotion;->listener:Lcom/kannova/app/AirMotion$Listener;

    invoke-interface {v2, v0, v1}, Lcom/kannova/app/AirMotion$Listener;->onMove(FF)V

    .line 153
    :cond_34
    return-void
.end method

.method private message(Ljava/lang/String;)V
    .registers 4

    .line 247
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->activity:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private showTarget()V
    .registers 5

    .line 221
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->dialog:Landroid/app/AlertDialog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Aim at the "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/kannova/app/AirMotion;->MARKS:[Ljava/lang/String;

    iget v3, p0, Lcom/kannova/app/AirMotion;->target:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " of your screen ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/kannova/app/AirMotion;->target:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " of 5).\n\nHold steady for a moment, then tap Capture."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 223
    return-void
.end method

.method private start()Z
    .registers 9

    .line 89
    invoke-virtual {p0}, Lcom/kannova/app/AirMotion;->available()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lcom/kannova/app/AirMotion;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3f

    iget-object v0, p0, Lcom/kannova/app/AirMotion;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_3f

    .line 90
    :cond_18
    invoke-virtual {p0}, Lcom/kannova/app/AirMotion;->recenter()V

    .line 92
    :try_start_1b
    iget-object v2, p0, Lcom/kannova/app/AirMotion;->manager:Landroid/hardware/SensorManager;

    iget-object v4, p0, Lcom/kannova/app/AirMotion;->sensor:Landroid/hardware/Sensor;

    iget-object v7, p0, Lcom/kannova/app/AirMotion;->ui:Landroid/os/Handler;

    const/16 v5, 0x411a

    const/4 v6, 0x0

    move-object v3, p0

    invoke-virtual/range {v2 .. v7}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;IILandroid/os/Handler;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/kannova/app/AirMotion;->active:Z
    :try_end_2b
    .catch Ljava/lang/RuntimeException; {:try_start_1b .. :try_end_2b} :catch_2c

    .line 93
    goto :goto_2f

    :catch_2c
    move-exception v0

    iput-boolean v1, p0, Lcom/kannova/app/AirMotion;->active:Z

    .line 94
    :goto_2f
    iget-boolean v0, p0, Lcom/kannova/app/AirMotion;->active:Z

    if-eqz v0, :cond_3c

    iget-object v0, p0, Lcom/kannova/app/AirMotion;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/kannova/app/AirMotion;->idle:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/kannova/app/AirMotion;->timeout:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 95
    :cond_3c
    iget-boolean v0, p0, Lcom/kannova/app/AirMotion;->active:Z

    return v0

    .line 89
    :cond_3f
    :goto_3f
    return v1
.end method


# virtual methods
.method available()Z
    .registers 2

    .line 65
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->sensor:Landroid/hardware/Sensor;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method calibrate()V
    .registers 4

    .line 203
    invoke-virtual {p0}, Lcom/kannova/app/AirMotion;->disable()V

    .line 204
    invoke-direct {p0}, Lcom/kannova/app/AirMotion;->start()Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "Motion sensor unavailable. Use the touchpad."

    invoke-direct {p0, v0}, Lcom/kannova/app/AirMotion;->message(Ljava/lang/String;)V

    return-void

    .line 205
    :cond_f
    const/4 v0, 0x0

    iput v0, p0, Lcom/kannova/app/AirMotion;->target:I

    .line 206
    new-instance v0, Lcom/kannova/app/AirMotionMath$Capture;

    invoke-direct {v0}, Lcom/kannova/app/AirMotionMath$Capture;-><init>()V

    iput-object v0, p0, Lcom/kannova/app/AirMotion;->samples:Lcom/kannova/app/AirMotionMath$Capture;

    .line 207
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/kannova/app/AirMotion;->activity:Landroid/app/Activity;

    const v2, 0x1030226

    invoke-direct {v0, v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 208
    const-string v1, "Calibrate Air Remote"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 209
    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 210
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 211
    const-string v1, "Capture"

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 212
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/kannova/app/AirMotion;->dialog:Landroid/app/AlertDialog;

    .line 213
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->dialog:Landroid/app/AlertDialog;

    .line 214
    iget-object v1, p0, Lcom/kannova/app/AirMotion;->dialog:Landroid/app/AlertDialog;

    new-instance v2, Lcom/kannova/app/AirMotion$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/kannova/app/AirMotion$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/AirMotion;Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 215
    invoke-direct {p0}, Lcom/kannova/app/AirMotion;->showTarget()V

    .line 216
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 217
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->dialog:Landroid/app/AlertDialog;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/AirMotion$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/kannova/app/AirMotion$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/AirMotion;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 218
    return-void
.end method

.method configure(FIZ)V
    .registers 7

    .line 69
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->math:Lcom/kannova/app/AirMotionMath;

    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_12

    const v1, 0x3ecccccd    # 0.4f

    const/high16 v2, 0x40200000    # 2.5f

    invoke-static {p1, v1, v2}, Lcom/kannova/app/AirMotionMath;->clamp(FFF)F

    move-result p1

    goto :goto_14

    :cond_12
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_14
    iput p1, v0, Lcom/kannova/app/AirMotionMath;->sensitivity:F

    .line 70
    iget-object p1, p0, Lcom/kannova/app/AirMotion;->math:Lcom/kannova/app/AirMotionMath;

    iput-boolean p3, p1, Lcom/kannova/app/AirMotionMath;->stabilize:Z

    .line 71
    const/16 p1, 0x12c

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 p2, 0x5

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-long p1, p1

    const-wide/16 v0, 0x3e8

    mul-long/2addr p1, v0

    iput-wide p1, p0, Lcom/kannova/app/AirMotion;->timeout:J

    .line 72
    iget-boolean p1, p0, Lcom/kannova/app/AirMotion;->active:Z

    if-eqz p1, :cond_42

    .line 73
    iget-object p1, p0, Lcom/kannova/app/AirMotion;->ui:Landroid/os/Handler;

    iget-object p2, p0, Lcom/kannova/app/AirMotion;->idle:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 74
    iget-object p1, p0, Lcom/kannova/app/AirMotion;->ui:Landroid/os/Handler;

    iget-object p2, p0, Lcom/kannova/app/AirMotion;->idle:Ljava/lang/Runnable;

    iget-wide v0, p0, Lcom/kannova/app/AirMotion;->timeout:J

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 75
    invoke-virtual {p0}, Lcom/kannova/app/AirMotion;->recenter()V

    .line 77
    :cond_42
    return-void
.end method

.method disable()V
    .registers 5

    .line 106
    iget-boolean v0, p0, Lcom/kannova/app/AirMotion;->active:Z

    if-nez v0, :cond_5

    return-void

    .line 107
    :cond_5
    invoke-virtual {p0}, Lcom/kannova/app/AirMotion;->enabled()Z

    move-result v0

    .line 108
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/kannova/app/AirMotion;->active:Z

    .line 109
    iget-object v2, p0, Lcom/kannova/app/AirMotion;->manager:Landroid/hardware/SensorManager;

    invoke-virtual {v2, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 110
    iget-object v2, p0, Lcom/kannova/app/AirMotion;->ui:Landroid/os/Handler;

    iget-object v3, p0, Lcom/kannova/app/AirMotion;->idle:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 111
    invoke-virtual {p0}, Lcom/kannova/app/AirMotion;->recenter()V

    .line 112
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/kannova/app/AirMotion;->samples:Lcom/kannova/app/AirMotionMath$Capture;

    .line 113
    iget-object v3, p0, Lcom/kannova/app/AirMotion;->dialog:Landroid/app/AlertDialog;

    if-eqz v3, :cond_29

    .line 114
    iget-object v3, p0, Lcom/kannova/app/AirMotion;->dialog:Landroid/app/AlertDialog;

    .line 115
    iput-object v2, p0, Lcom/kannova/app/AirMotion;->dialog:Landroid/app/AlertDialog;

    .line 116
    invoke-virtual {v3}, Landroid/app/AlertDialog;->dismiss()V

    .line 118
    :cond_29
    if-eqz v0, :cond_30

    iget-object v0, p0, Lcom/kannova/app/AirMotion;->listener:Lcom/kannova/app/AirMotion$Listener;

    invoke-interface {v0, v1}, Lcom/kannova/app/AirMotion$Listener;->onMotion(Z)V

    .line 119
    :cond_30
    return-void
.end method

.method enable()Z
    .registers 3

    .line 99
    iget-boolean v0, p0, Lcom/kannova/app/AirMotion;->active:Z

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lcom/kannova/app/AirMotion;->enabled()Z

    move-result v0

    return v0

    .line 100
    :cond_9
    invoke-direct {p0}, Lcom/kannova/app/AirMotion;->start()Z

    move-result v0

    if-nez v0, :cond_11

    const/4 v0, 0x0

    return v0

    .line 101
    :cond_11
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->listener:Lcom/kannova/app/AirMotion$Listener;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/kannova/app/AirMotion$Listener;->onMotion(Z)V

    .line 102
    return v1
.end method

.method enabled()Z
    .registers 2

    .line 66
    iget-boolean v0, p0, Lcom/kannova/app/AirMotion;->active:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/kannova/app/AirMotion;->dialog:Landroid/app/AlertDialog;

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method synthetic lambda$calibrate$0$com-kannova-app-AirMotion(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .registers 3

    .line 214
    iget-object p2, p0, Lcom/kannova/app/AirMotion;->dialog:Landroid/app/AlertDialog;

    if-ne p2, p1, :cond_7

    invoke-virtual {p0}, Lcom/kannova/app/AirMotion;->disable()V

    :cond_7
    return-void
.end method

.method synthetic lambda$calibrate$1$com-kannova-app-AirMotion(Landroid/view/View;)V
    .registers 2

    .line 217
    invoke-direct {p0}, Lcom/kannova/app/AirMotion;->capture()V

    return-void
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3

    .line 193
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 10

    .line 156
    iget-boolean v0, p0, Lcom/kannova/app/AirMotion;->active:Z

    if-eqz v0, :cond_114

    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    iget-object v1, p0, Lcom/kannova/app/AirMotion;->sensor:Landroid/hardware/Sensor;

    if-ne v0, v1, :cond_114

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    array-length v0, v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_12

    goto/16 :goto_114

    .line 157
    :cond_12
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 158
    iget-object v2, p0, Lcom/kannova/app/AirMotion;->dialog:Landroid/app/AlertDialog;

    if-nez v2, :cond_28

    iget-wide v2, p0, Lcom/kannova/app/AirMotion;->lastIntent:J

    sub-long v2, v0, v2

    iget-wide v4, p0, Lcom/kannova/app/AirMotion;->timeout:J

    cmp-long v2, v2, v4

    if-ltz v2, :cond_28

    invoke-virtual {p0}, Lcom/kannova/app/AirMotion;->disable()V

    return-void

    .line 159
    :cond_28
    iget-wide v2, p1, Landroid/hardware/SensorEvent;->timestamp:J

    iget-wide v4, p0, Lcom/kannova/app/AirMotion;->ignoreUntilNanos:J

    cmp-long v2, v2, v4

    if-ltz v2, :cond_113

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v2

    iget-wide v4, p1, Landroid/hardware/SensorEvent;->timestamp:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x8f0d180

    cmp-long v2, v2, v4

    if-lez v2, :cond_40

    goto/16 :goto_113

    .line 160
    :cond_40
    iget-object v2, p0, Lcom/kannova/app/AirMotion;->display:Landroid/view/Display;

    invoke-virtual {v2}, Landroid/view/Display;->getRotation()I

    move-result v2

    .line 161
    iget v3, p0, Lcom/kannova/app/AirMotion;->rotation:I

    const/4 v4, 0x0

    if-eq v2, v3, :cond_59

    .line 162
    iput v2, p0, Lcom/kannova/app/AirMotion;->rotation:I

    .line 163
    invoke-direct {p0}, Lcom/kannova/app/AirMotion;->clearMotion()V

    .line 164
    iget-object v3, p0, Lcom/kannova/app/AirMotion;->dialog:Landroid/app/AlertDialog;

    if-eqz v3, :cond_59

    iput v4, p0, Lcom/kannova/app/AirMotion;->target:I

    invoke-direct {p0}, Lcom/kannova/app/AirMotion;->showTarget()V

    .line 166
    :cond_59
    iget-object v3, p0, Lcom/kannova/app/AirMotion;->input:[F

    iget-object v5, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-static {v3, v5}, Landroid/hardware/SensorManager;->getRotationMatrixFromVector([F[F)V

    .line 167
    if-eqz v2, :cond_75

    iget-object v3, p0, Lcom/kannova/app/AirMotion;->input:[F

    sget-object v5, Lcom/kannova/app/AirMotion;->X:[I

    aget v5, v5, v2

    sget-object v6, Lcom/kannova/app/AirMotion;->Y:[I

    aget v6, v6, v2

    iget-object v7, p0, Lcom/kannova/app/AirMotion;->screen:[F

    invoke-static {v3, v5, v6, v7}, Landroid/hardware/SensorManager;->remapCoordinateSystem([FII[F)Z

    move-result v3

    if-nez v3, :cond_75

    return-void

    .line 168
    :cond_75
    if-nez v2, :cond_7a

    iget-object v2, p0, Lcom/kannova/app/AirMotion;->input:[F

    goto :goto_7c

    :cond_7a
    iget-object v2, p0, Lcom/kannova/app/AirMotion;->screen:[F

    :goto_7c
    iget-object v3, p0, Lcom/kannova/app/AirMotion;->pose:[F

    invoke-static {v2, v3}, Lcom/kannova/app/AirMotionMath;->pose([F[F)Z

    move-result v2

    if-nez v2, :cond_88

    .line 169
    invoke-direct {p0}, Lcom/kannova/app/AirMotion;->clearMotion()V

    .line 170
    return-void

    .line 172
    :cond_88
    iget-object v2, p0, Lcom/kannova/app/AirMotion;->dialog:Landroid/app/AlertDialog;

    const/4 v3, 0x1

    if-eqz v2, :cond_9d

    .line 173
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->samples:Lcom/kannova/app/AirMotionMath$Capture;

    iget-wide v1, p1, Landroid/hardware/SensorEvent;->timestamp:J

    iget-object p1, p0, Lcom/kannova/app/AirMotion;->pose:[F

    aget p1, p1, v4

    iget-object v4, p0, Lcom/kannova/app/AirMotion;->pose:[F

    aget v3, v4, v3

    invoke-virtual {v0, v1, v2, p1, v3}, Lcom/kannova/app/AirMotionMath$Capture;->add(JFF)V

    .line 174
    return-void

    .line 176
    :cond_9d
    iget-object v2, p0, Lcom/kannova/app/AirMotion;->math:Lcom/kannova/app/AirMotionMath;

    iget-wide v5, p1, Landroid/hardware/SensorEvent;->timestamp:J

    iget-object p1, p0, Lcom/kannova/app/AirMotion;->pose:[F

    aget p1, p1, v4

    iget-object v4, p0, Lcom/kannova/app/AirMotion;->pose:[F

    aget v4, v4, v3

    invoke-virtual {v2, v5, v6, p1, v4}, Lcom/kannova/app/AirMotionMath;->sample(JFF)Z

    move-result p1

    if-nez p1, :cond_b0

    return-void

    .line 178
    :cond_b0
    iget p1, p0, Lcom/kannova/app/AirMotion;->intentX:F

    iget-object v2, p0, Lcom/kannova/app/AirMotion;->math:Lcom/kannova/app/AirMotionMath;

    iget v2, v2, Lcom/kannova/app/AirMotionMath;->dx:F

    add-float/2addr p1, v2

    iput p1, p0, Lcom/kannova/app/AirMotion;->intentX:F

    .line 179
    iget p1, p0, Lcom/kannova/app/AirMotion;->intentY:F

    iget-object v2, p0, Lcom/kannova/app/AirMotion;->math:Lcom/kannova/app/AirMotionMath;

    iget v2, v2, Lcom/kannova/app/AirMotionMath;->dy:F

    add-float/2addr p1, v2

    iput p1, p0, Lcom/kannova/app/AirMotion;->intentY:F

    .line 180
    iget p1, p0, Lcom/kannova/app/AirMotion;->intentX:F

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v2, p0, Lcom/kannova/app/AirMotion;->intentY:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    add-float/2addr p1, v2

    const v2, 0x3bc49ba6    # 0.006f

    cmpl-float p1, p1, v2

    if-lez p1, :cond_dd

    .line 181
    iput-wide v0, p0, Lcom/kannova/app/AirMotion;->lastIntent:J

    .line 182
    const/4 p1, 0x0

    iput p1, p0, Lcom/kannova/app/AirMotion;->intentY:F

    iput p1, p0, Lcom/kannova/app/AirMotion;->intentX:F

    .line 184
    :cond_dd
    iget p1, p0, Lcom/kannova/app/AirMotion;->pendingX:F

    iget-object v0, p0, Lcom/kannova/app/AirMotion;->math:Lcom/kannova/app/AirMotionMath;

    iget v0, v0, Lcom/kannova/app/AirMotionMath;->dx:F

    add-float/2addr p1, v0

    iput p1, p0, Lcom/kannova/app/AirMotion;->pendingX:F

    .line 185
    iget p1, p0, Lcom/kannova/app/AirMotion;->pendingY:F

    iget-object v0, p0, Lcom/kannova/app/AirMotion;->math:Lcom/kannova/app/AirMotionMath;

    iget v0, v0, Lcom/kannova/app/AirMotionMath;->dy:F

    add-float/2addr p1, v0

    iput p1, p0, Lcom/kannova/app/AirMotion;->pendingY:F

    .line 186
    iget-boolean p1, p0, Lcom/kannova/app/AirMotion;->framePending:Z

    if-nez p1, :cond_112

    .line 187
    iget-wide v0, p0, Lcom/kannova/app/AirMotion;->previousFrame:J

    const-wide/16 v4, 0x10

    add-long/2addr v0, v4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v0, v4

    .line 188
    const-wide/16 v4, 0x0

    cmp-long p1, v0, v4

    if-gtz p1, :cond_109

    iget-object p1, p0, Lcom/kannova/app/AirMotion;->frame:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_112

    .line 189
    :cond_109
    iput-boolean v3, p0, Lcom/kannova/app/AirMotion;->framePending:Z

    iget-object p1, p0, Lcom/kannova/app/AirMotion;->ui:Landroid/os/Handler;

    iget-object v2, p0, Lcom/kannova/app/AirMotion;->frame:Ljava/lang/Runnable;

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 191
    :cond_112
    :goto_112
    return-void

    .line 159
    :cond_113
    :goto_113
    return-void

    .line 156
    :cond_114
    :goto_114
    return-void
.end method

.method recenter()V
    .registers 3

    .line 131
    invoke-direct {p0}, Lcom/kannova/app/AirMotion;->clearMotion()V

    .line 132
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/kannova/app/AirMotion;->ignoreUntilNanos:J

    .line 133
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/kannova/app/AirMotion;->lastIntent:J

    .line 134
    return-void
.end method

.method resetCalibration()V
    .registers 3

    .line 196
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->math:Lcom/kannova/app/AirMotionMath;

    const v1, 0x3fb2dfe8

    iput v1, v0, Lcom/kannova/app/AirMotionMath;->gainX:F

    .line 197
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->math:Lcom/kannova/app/AirMotionMath;

    const v1, 0x400d0928

    iput v1, v0, Lcom/kannova/app/AirMotionMath;->gainY:F

    .line 198
    iget-object v0, p0, Lcom/kannova/app/AirMotion;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "gainX"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "gainY"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 199
    invoke-virtual {p0}, Lcom/kannova/app/AirMotion;->recenter()V

    .line 200
    return-void
.end method

.method steadyClick()V
    .registers 5

    .line 139
    invoke-virtual {p0}, Lcom/kannova/app/AirMotion;->enabled()Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/kannova/app/AirMotion;->math:Lcom/kannova/app/AirMotionMath;

    iget-boolean v0, v0, Lcom/kannova/app/AirMotionMath;->stabilize:Z

    if-nez v0, :cond_d

    goto :goto_19

    .line 140
    :cond_d
    invoke-virtual {p0}, Lcom/kannova/app/AirMotion;->recenter()V

    .line 141
    iget-wide v0, p0, Lcom/kannova/app/AirMotion;->ignoreUntilNanos:J

    const-wide/32 v2, 0x80befc0

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/kannova/app/AirMotion;->ignoreUntilNanos:J

    .line 142
    return-void

    .line 139
    :cond_19
    :goto_19
    return-void
.end method
