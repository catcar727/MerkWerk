.class Lde/hitzler/merkwerk/Scan$1;
.super Landroid/hardware/camera2/CameraDevice$StateCallback;
.source "Scan.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/hitzler/merkwerk/Scan;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/hitzler/merkwerk/Scan;


# direct methods
.method constructor <init>(Lde/hitzler/merkwerk/Scan;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lde/hitzler/merkwerk/Scan$1;->this$0:Lde/hitzler/merkwerk/Scan;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraDevice$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisconnected(Landroid/hardware/camera2/CameraDevice;)V
    .locals 0

    .line 131
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    return-void
.end method

.method public onError(Landroid/hardware/camera2/CameraDevice;I)V
    .locals 0

    .line 132
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    iget-object p0, p0, Lde/hitzler/merkwerk/Scan$1;->this$0:Lde/hitzler/merkwerk/Scan;

    const-string p1, "camera"

    invoke-static {p0, p1}, Lde/hitzler/merkwerk/Scan;->-$$Nest$mfail(Lde/hitzler/merkwerk/Scan;Ljava/lang/String;)V

    return-void
.end method

.method public onOpened(Landroid/hardware/camera2/CameraDevice;)V
    .locals 1

    .line 130
    iget-object v0, p0, Lde/hitzler/merkwerk/Scan$1;->this$0:Lde/hitzler/merkwerk/Scan;

    invoke-static {v0}, Lde/hitzler/merkwerk/Scan;->-$$Nest$fgetstarted(Lde/hitzler/merkwerk/Scan;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    return-void

    :cond_0
    iget-object v0, p0, Lde/hitzler/merkwerk/Scan$1;->this$0:Lde/hitzler/merkwerk/Scan;

    invoke-static {v0, p1}, Lde/hitzler/merkwerk/Scan;->-$$Nest$fputcamera(Lde/hitzler/merkwerk/Scan;Landroid/hardware/camera2/CameraDevice;)V

    iget-object p0, p0, Lde/hitzler/merkwerk/Scan$1;->this$0:Lde/hitzler/merkwerk/Scan;

    invoke-static {p0}, Lde/hitzler/merkwerk/Scan;->-$$Nest$mpreview(Lde/hitzler/merkwerk/Scan;)V

    return-void
.end method
