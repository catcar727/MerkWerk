.class Lde/hitzler/merkwerk/Scan$2;
.super Landroid/hardware/camera2/CameraCaptureSession$StateCallback;
.source "Scan.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/hitzler/merkwerk/Scan;->preview()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/hitzler/merkwerk/Scan;

.field final synthetic val$q:Landroid/hardware/camera2/CaptureRequest$Builder;


# direct methods
.method constructor <init>(Lde/hitzler/merkwerk/Scan;Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lde/hitzler/merkwerk/Scan$2;->this$0:Lde/hitzler/merkwerk/Scan;

    iput-object p2, p0, Lde/hitzler/merkwerk/Scan$2;->val$q:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 0

    .line 147
    iget-object p0, p0, Lde/hitzler/merkwerk/Scan$2;->this$0:Lde/hitzler/merkwerk/Scan;

    const-string p1, "camera"

    invoke-static {p0, p1}, Lde/hitzler/merkwerk/Scan;->-$$Nest$mfail(Lde/hitzler/merkwerk/Scan;Ljava/lang/String;)V

    return-void
.end method

.method public onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 2

    .line 146
    :try_start_0
    iget-object v0, p0, Lde/hitzler/merkwerk/Scan$2;->val$q:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    iget-object p0, p0, Lde/hitzler/merkwerk/Scan$2;->this$0:Lde/hitzler/merkwerk/Scan;

    invoke-static {p0}, Lde/hitzler/merkwerk/Scan;->-$$Nest$fgetwork(Lde/hitzler/merkwerk/Scan;)Landroid/os/Handler;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, p0}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
