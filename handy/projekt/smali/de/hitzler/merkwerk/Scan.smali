.class public Lde/hitzler/merkwerk/Scan;
.super Landroid/app/Activity;
.source "Scan.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# instance fields
.field private camera:Landroid/hardware/camera2/CameraDevice;

.field private found:Z

.field private hint:Landroid/widget/TextView;

.field private reader:Landroid/media/ImageReader;

.field private size:Landroid/util/Size;

.field private started:Z

.field private thread:Landroid/os/HandlerThread;

.field private view:Landroid/view/TextureView;

.field private work:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$OOZ3oB5W-swqpkKn9wdClKKBVHg(Lde/hitzler/merkwerk/Scan;Landroid/widget/FrameLayout$LayoutParams;Landroid/widget/TextView;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lde/hitzler/merkwerk/Scan;->lambda$onCreate$1(Landroid/widget/FrameLayout$LayoutParams;Landroid/widget/TextView;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$VaVFCtie1PPqLg2me_v8rF5CKL8(Lde/hitzler/merkwerk/Scan;)V
    .locals 0

    invoke-direct {p0}, Lde/hitzler/merkwerk/Scan;->lambda$look$5()V

    return-void
.end method

.method public static synthetic $r8$lambda$auPNjDxKyx9nM-P_wz1b8iJC5Gs(Lde/hitzler/merkwerk/Scan;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lde/hitzler/merkwerk/Scan;->lambda$fail$2(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jFbMguY-e_u__69er4UNoiRTYy0(Lde/hitzler/merkwerk/Scan;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lde/hitzler/merkwerk/Scan;->lambda$onCreate$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$oN2xzp_6hOHWooyVrwlnVZTyNHA(Lde/hitzler/merkwerk/Scan;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lde/hitzler/merkwerk/Scan;->lambda$look$6(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wNlj-t9mitLnhdjEuqFkxfZcnUw(Lde/hitzler/merkwerk/Scan;Landroid/media/ImageReader;)V
    .locals 0

    invoke-direct {p0, p1}, Lde/hitzler/merkwerk/Scan;->look(Landroid/media/ImageReader;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetstarted(Lde/hitzler/merkwerk/Scan;)Z
    .locals 0

    iget-boolean p0, p0, Lde/hitzler/merkwerk/Scan;->started:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetwork(Lde/hitzler/merkwerk/Scan;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lde/hitzler/merkwerk/Scan;->work:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputcamera(Lde/hitzler/merkwerk/Scan;Landroid/hardware/camera2/CameraDevice;)V
    .locals 0

    iput-object p1, p0, Lde/hitzler/merkwerk/Scan;->camera:Landroid/hardware/camera2/CameraDevice;

    return-void
.end method

.method static bridge synthetic -$$Nest$mfail(Lde/hitzler/merkwerk/Scan;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lde/hitzler/merkwerk/Scan;->fail(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpreview(Lde/hitzler/merkwerk/Scan;)V
    .locals 0

    invoke-direct {p0}, Lde/hitzler/merkwerk/Scan;->preview()V

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 41
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 48
    new-instance v0, Landroid/util/Size;

    const/16 v1, 0x500

    const/16 v2, 0x2d0

    invoke-direct {v0, v1, v2}, Landroid/util/Size;-><init>(II)V

    iput-object v0, p0, Lde/hitzler/merkwerk/Scan;->size:Landroid/util/Size;

    return-void
.end method

.method private dp(F)I
    .locals 0

    .line 51
    invoke-virtual {p0}, Lde/hitzler/merkwerk/Scan;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private fail(Ljava/lang/String;)V
    .locals 1

    .line 103
    new-instance v0, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda0;-><init>(Lde/hitzler/merkwerk/Scan;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lde/hitzler/merkwerk/Scan;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private fit()V
    .locals 6

    .line 180
    iget-object v0, p0, Lde/hitzler/merkwerk/Scan;->view:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lde/hitzler/merkwerk/Scan;->view:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lde/hitzler/merkwerk/Scan;->size:Landroid/util/Size;

    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v2

    iget-object v3, p0, Lde/hitzler/merkwerk/Scan;->size:Landroid/util/Size;

    invoke-virtual {v3}, Landroid/util/Size;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lde/hitzler/merkwerk/Scan;->size:Landroid/util/Size;

    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result v3

    iget-object v4, p0, Lde/hitzler/merkwerk/Scan;->size:Landroid/util/Size;

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    cmpl-float v5, v0, v4

    if-eqz v5, :cond_1

    cmpl-float v4, v1, v4

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    div-float v4, v0, v2

    div-float v5, v1, v3

    .line 182
    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 183
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    mul-float/2addr v2, v4

    div-float/2addr v2, v0

    mul-float/2addr v3, v4

    div-float/2addr v3, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v0, v4

    div-float/2addr v1, v4

    .line 184
    invoke-virtual {v5, v2, v3, v0, v1}, Landroid/graphics/Matrix;->setScale(FFFF)V

    .line 185
    iget-object p0, p0, Lde/hitzler/merkwerk/Scan;->view:Landroid/view/TextureView;

    invoke-virtual {p0, v5}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private label(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 86
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 87
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    .line 88
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41800000    # 16.0f

    .line 89
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 90
    const-string p1, "sans-serif"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x11

    .line 91
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p1, 0x41a00000    # 20.0f

    .line 92
    invoke-direct {p0, p1}, Lde/hitzler/merkwerk/Scan;->dp(F)I

    move-result v1

    const/high16 v2, 0x41500000    # 13.0f

    invoke-direct {p0, v2}, Lde/hitzler/merkwerk/Scan;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lde/hitzler/merkwerk/Scan;->dp(F)I

    move-result p1

    invoke-direct {p0, v2}, Lde/hitzler/merkwerk/Scan;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 93
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v1, 0x41c00000    # 24.0f

    .line 94
    invoke-direct {p0, v1}, Lde/hitzler/merkwerk/Scan;->dp(F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 p0, -0x34000000    # -3.3554432E7f

    .line 95
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 96
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private synthetic lambda$fail$2(Ljava/lang/String;)V
    .locals 2

    .line 103
    invoke-virtual {p0}, Lde/hitzler/merkwerk/Scan;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "error"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lde/hitzler/merkwerk/Scan;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Lde/hitzler/merkwerk/Scan;->finish()V

    return-void
.end method

.method private synthetic lambda$look$5()V
    .locals 1

    .line 160
    iget-object p0, p0, Lde/hitzler/merkwerk/Scan;->hint:Landroid/widget/TextView;

    const-string v0, "Das ist kein Code von MerkWerk"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private synthetic lambda$look$6(Ljava/lang/String;)V
    .locals 2

    .line 163
    iget-object v0, p0, Lde/hitzler/merkwerk/Scan;->view:Landroid/view/TextureView;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->performHapticFeedback(I)Z

    .line 164
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "code"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p0, v0, p1}, Lde/hitzler/merkwerk/Scan;->setResult(ILandroid/content/Intent;)V

    .line 165
    invoke-virtual {p0}, Lde/hitzler/merkwerk/Scan;->finish()V

    return-void
.end method

.method private synthetic lambda$onCreate$0(Landroid/view/View;)V
    .locals 0

    .line 72
    invoke-virtual {p0}, Lde/hitzler/merkwerk/Scan;->finish()V

    return-void
.end method

.method private synthetic lambda$onCreate$1(Landroid/widget/FrameLayout$LayoutParams;Landroid/widget/TextView;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 1

    .line 77
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p3

    invoke-virtual {p4, p3}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p3

    .line 78
    iget p3, p3, Landroid/graphics/Insets;->bottom:I

    const/high16 v0, 0x41e00000    # 28.0f

    invoke-direct {p0, v0}, Lde/hitzler/merkwerk/Scan;->dp(F)I

    move-result p0

    add-int/2addr p3, p0

    iput p3, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 79
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object p4
.end method

.method static synthetic lambda$start$3(Landroid/util/Size;)Z
    .locals 2

    .line 124
    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result v0

    const/16 v1, 0x780

    if-gt v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/util/Size;->getHeight()I

    move-result p0

    const/16 v0, 0x5a0

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$start$4(Landroid/util/Size;Landroid/util/Size;)I
    .locals 2

    .line 124
    invoke-static {p0}, Lde/hitzler/merkwerk/Scan;->off(Landroid/util/Size;)J

    move-result-wide v0

    invoke-static {p1}, Lde/hitzler/merkwerk/Scan;->off(Landroid/util/Size;)J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method private look(Landroid/media/ImageReader;)V
    .locals 6

    .line 152
    :try_start_0
    invoke-virtual {p1}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_4

    .line 153
    :try_start_1
    iget-boolean v0, p0, Lde/hitzler/merkwerk/Scan;->found:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 154
    :cond_0
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 155
    invoke-virtual {v0}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 156
    invoke-virtual {v0}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v3

    invoke-virtual {p1}, Landroid/media/Image;->getHeight()I

    move-result v4

    mul-int/2addr v3, v4

    new-array v4, v3, [B

    .line 157
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {v2, v4, v1, v3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 158
    invoke-virtual {v0}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v0

    invoke-virtual {p1}, Landroid/media/Image;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/media/Image;->getHeight()I

    move-result v2

    invoke-static {v4, v0, v1, v2}, Lde/hitzler/merkwerk/Qr;->read([BIII)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/hitzler/merkwerk/Qr;->code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v0, :cond_1

    if-eqz p1, :cond_5

    goto :goto_2

    :cond_1
    if-nez v1, :cond_2

    .line 160
    new-instance v0, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda7;-><init>(Lde/hitzler/merkwerk/Scan;)V

    invoke-virtual {p0, v0}, Lde/hitzler/merkwerk/Scan;->runOnUiThread(Ljava/lang/Runnable;)V

    if-eqz p1, :cond_5

    goto :goto_2

    :cond_2
    const/4 v0, 0x1

    .line 161
    iput-boolean v0, p0, Lde/hitzler/merkwerk/Scan;->found:Z

    .line 162
    new-instance v0, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, v1}, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda8;-><init>(Lde/hitzler/merkwerk/Scan;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lde/hitzler/merkwerk/Scan;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_5

    goto :goto_2

    :catchall_0
    move-exception p0

    if-eqz p1, :cond_3

    .line 152
    :try_start_2
    invoke-virtual {p1}, Landroid/media/Image;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_3
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    throw p0

    :cond_4
    :goto_1
    if-eqz p1, :cond_5

    .line 167
    :goto_2
    invoke-virtual {p1}, Landroid/media/Image;->close()V
    :try_end_3
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    :cond_5
    return-void
.end method

.method private static off(Landroid/util/Size;)J
    .locals 4

    .line 136
    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0}, Landroid/util/Size;->getHeight()I

    move-result v2

    int-to-long v2, v2

    mul-long/2addr v0, v2

    const-wide/32 v2, 0xe1000

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result v2

    mul-int/lit8 v2, v2, 0x9

    invoke-virtual {p0}, Landroid/util/Size;->getHeight()I

    move-result p0

    mul-int/lit8 p0, p0, 0x10

    if-ne v2, p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const p0, 0x30d40

    :goto_0
    int-to-long v2, p0

    add-long/2addr v0, v2

    return-wide v0
.end method

.method private preview()V
    .locals 8

    .line 140
    :try_start_0
    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, Lde/hitzler/merkwerk/Scan;->view:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iget-object v1, p0, Lde/hitzler/merkwerk/Scan;->reader:Landroid/media/ImageReader;

    invoke-virtual {v1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v1

    .line 141
    iget-object v2, p0, Lde/hitzler/merkwerk/Scan;->camera:Landroid/hardware/camera2/CameraDevice;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v2

    .line 142
    invoke-virtual {v2, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    .line 143
    invoke-virtual {v2, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    .line 144
    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v5, 0x4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 145
    iget-object v4, p0, Lde/hitzler/merkwerk/Scan;->camera:Landroid/hardware/camera2/CameraDevice;

    new-instance v5, Landroid/hardware/camera2/params/SessionConfiguration;

    const/4 v6, 0x2

    new-array v6, v6, [Landroid/hardware/camera2/params/OutputConfiguration;

    new-instance v7, Landroid/hardware/camera2/params/OutputConfiguration;

    invoke-direct {v7, v0}, Landroid/hardware/camera2/params/OutputConfiguration;-><init>(Landroid/view/Surface;)V

    const/4 v0, 0x0

    aput-object v7, v6, v0

    new-instance v7, Landroid/hardware/camera2/params/OutputConfiguration;

    invoke-direct {v7, v1}, Landroid/hardware/camera2/params/OutputConfiguration;-><init>(Landroid/view/Surface;)V

    aput-object v7, v6, v3

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iget-object v3, p0, Lde/hitzler/merkwerk/Scan;->work:Landroid/os/Handler;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v6, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda1;

    invoke-direct {v6, v3}, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda1;-><init>(Landroid/os/Handler;)V

    new-instance v3, Lde/hitzler/merkwerk/Scan$2;

    invoke-direct {v3, p0, v2}, Lde/hitzler/merkwerk/Scan$2;-><init>(Lde/hitzler/merkwerk/Scan;Landroid/hardware/camera2/CaptureRequest$Builder;)V

    invoke-direct {v5, v0, v1, v6, v3}, Landroid/hardware/camera2/params/SessionConfiguration;-><init>(ILjava/util/List;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;)V

    invoke-virtual {v4, v5}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Landroid/hardware/camera2/params/SessionConfiguration;)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 149
    :catch_0
    iget-boolean v0, p0, Lde/hitzler/merkwerk/Scan;->started:Z

    if-eqz v0, :cond_0

    const-string v0, "camera"

    invoke-direct {p0, v0}, Lde/hitzler/merkwerk/Scan;->fail(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private start()V
    .locals 11

    .line 109
    const-string v0, "camera"

    iget-boolean v1, p0, Lde/hitzler/merkwerk/Scan;->started:Z

    if-nez v1, :cond_6

    iget-object v1, p0, Lde/hitzler/merkwerk/Scan;->view:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "android.permission.CAMERA"

    invoke-virtual {p0, v1}, Lde/hitzler/merkwerk/Scan;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v1, 0x1

    .line 110
    iput-boolean v1, p0, Lde/hitzler/merkwerk/Scan;->started:Z

    .line 111
    new-instance v2, Landroid/os/HandlerThread;

    const-string v3, "scan"

    invoke-direct {v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lde/hitzler/merkwerk/Scan;->thread:Landroid/os/HandlerThread;

    .line 112
    invoke-virtual {v2}, Landroid/os/HandlerThread;->start()V

    .line 113
    new-instance v2, Landroid/os/Handler;

    iget-object v3, p0, Lde/hitzler/merkwerk/Scan;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lde/hitzler/merkwerk/Scan;->work:Landroid/os/Handler;

    .line 114
    const-class v2, Landroid/hardware/camera2/CameraManager;

    invoke-virtual {p0, v2}, Lde/hitzler/merkwerk/Scan;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/camera2/CameraManager;

    .line 117
    :try_start_0
    invoke-virtual {v2}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    move v7, v5

    :goto_0
    if-ge v7, v4, :cond_4

    aget-object v8, v3, v7

    .line 118
    invoke-virtual {v2, v8}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v9

    sget-object v10, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v9, v10}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    if-eqz v6, :cond_1

    if-eqz v9, :cond_2

    .line 119
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-ne v10, v1, :cond_2

    :cond_1
    move-object v6, v8

    :cond_2
    if-eqz v9, :cond_3

    .line 120
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-ne v8, v1, :cond_3

    goto :goto_1

    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    if-nez v6, :cond_5

    .line 122
    invoke-direct {p0, v0}, Lde/hitzler/merkwerk/Scan;->fail(Ljava/lang/String;)V

    return-void

    .line 123
    :cond_5
    invoke-virtual {v2, v6}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v1

    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v1, v3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/params/StreamConfigurationMap;

    const/16 v3, 0x23

    invoke-virtual {v1, v3}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object v1

    .line 124
    invoke-static {v1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v7, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda2;

    invoke-direct {v7}, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v4, v7}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v7, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda3;

    invoke-direct {v7}, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v4, v7}, Ljava/util/stream/Stream;->min(Ljava/util/Comparator;)Ljava/util/Optional;

    move-result-object v4

    aget-object v1, v1, v5

    invoke-virtual {v4, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Size;

    iput-object v1, p0, Lde/hitzler/merkwerk/Scan;->size:Landroid/util/Size;

    .line 125
    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    iget-object v4, p0, Lde/hitzler/merkwerk/Scan;->size:Landroid/util/Size;

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v4

    const/4 v5, 0x2

    invoke-static {v1, v4, v3, v5}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v1

    iput-object v1, p0, Lde/hitzler/merkwerk/Scan;->reader:Landroid/media/ImageReader;

    .line 126
    new-instance v3, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0}, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda4;-><init>(Lde/hitzler/merkwerk/Scan;)V

    iget-object v4, p0, Lde/hitzler/merkwerk/Scan;->work:Landroid/os/Handler;

    invoke-virtual {v1, v3, v4}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    .line 127
    iget-object v1, p0, Lde/hitzler/merkwerk/Scan;->view:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    iget-object v3, p0, Lde/hitzler/merkwerk/Scan;->size:Landroid/util/Size;

    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result v3

    iget-object v4, p0, Lde/hitzler/merkwerk/Scan;->size:Landroid/util/Size;

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 128
    invoke-direct {p0}, Lde/hitzler/merkwerk/Scan;->fit()V

    .line 129
    new-instance v1, Lde/hitzler/merkwerk/Scan$1;

    invoke-direct {v1, p0}, Lde/hitzler/merkwerk/Scan$1;-><init>(Lde/hitzler/merkwerk/Scan;)V

    iget-object v3, p0, Lde/hitzler/merkwerk/Scan;->work:Landroid/os/Handler;

    invoke-virtual {v2, v6, v1, v3}, Landroid/hardware/camera2/CameraManager;->openCamera(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;Landroid/os/Handler;)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 134
    :catch_0
    invoke-direct {p0, v0}, Lde/hitzler/merkwerk/Scan;->fail(Ljava/lang/String;)V

    :cond_6
    :goto_2
    return-void
.end method

.method private stop()V
    .locals 2

    .line 170
    iget-boolean v0, p0, Lde/hitzler/merkwerk/Scan;->started:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 171
    iput-boolean v0, p0, Lde/hitzler/merkwerk/Scan;->started:Z

    .line 172
    iget-object v0, p0, Lde/hitzler/merkwerk/Scan;->camera:Landroid/hardware/camera2/CameraDevice;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraDevice;->close()V

    :cond_1
    const/4 v0, 0x0

    .line 173
    iput-object v0, p0, Lde/hitzler/merkwerk/Scan;->camera:Landroid/hardware/camera2/CameraDevice;

    .line 174
    iget-object v1, p0, Lde/hitzler/merkwerk/Scan;->reader:Landroid/media/ImageReader;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/media/ImageReader;->close()V

    .line 175
    :cond_2
    iput-object v0, p0, Lde/hitzler/merkwerk/Scan;->reader:Landroid/media/ImageReader;

    .line 176
    iget-object p0, p0, Lde/hitzler/merkwerk/Scan;->thread:Landroid/os/HandlerThread;

    invoke-virtual {p0}, Landroid/os/HandlerThread;->quitSafely()Z

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 54
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 55
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v0, -0x1000000

    .line 56
    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 57
    new-instance v0, Landroid/view/TextureView;

    invoke-direct {v0, p0}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/hitzler/merkwerk/Scan;->view:Landroid/view/TextureView;

    .line 58
    invoke-virtual {v0, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 59
    iget-object v0, p0, Lde/hitzler/merkwerk/Scan;->view:Landroid/view/TextureView;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 60
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 61
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v2, 0x41c00000    # 24.0f

    .line 62
    invoke-direct {p0, v2}, Lde/hitzler/merkwerk/Scan;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v3, 0x40000000    # 2.0f

    .line 63
    invoke-direct {p0, v3}, Lde/hitzler/merkwerk/Scan;->dp(F)I

    move-result v3

    const/4 v4, -0x1

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 64
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 65
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x437a0000    # 250.0f

    invoke-direct {p0, v3}, Lde/hitzler/merkwerk/Scan;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lde/hitzler/merkwerk/Scan;->dp(F)I

    move-result v3

    const/16 v5, 0x11

    invoke-direct {v1, v4, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    const-string v0, "QR-Code am PC ins Feld halten"

    invoke-direct {p0, v0}, Lde/hitzler/merkwerk/Scan;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lde/hitzler/merkwerk/Scan;->hint:Landroid/widget/TextView;

    .line 67
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v3, 0x43a00000    # 320.0f

    .line 68
    invoke-direct {p0, v3}, Lde/hitzler/merkwerk/Scan;->dp(F)I

    move-result v3

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 69
    invoke-direct {p0, v2}, Lde/hitzler/merkwerk/Scan;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 70
    iget-object v2, p0, Lde/hitzler/merkwerk/Scan;->hint:Landroid/widget/TextView;

    invoke-virtual {p1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    const-string v0, "Abbrechen"

    invoke-direct {p0, v0}, Lde/hitzler/merkwerk/Scan;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 72
    new-instance v2, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda5;-><init>(Lde/hitzler/merkwerk/Scan;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x51

    invoke-direct {v2, v1, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v1, 0x41e00000    # 28.0f

    .line 74
    invoke-direct {p0, v1}, Lde/hitzler/merkwerk/Scan;->dp(F)I

    move-result v1

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 75
    invoke-virtual {p1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    new-instance v1, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, v2, v0}, Lde/hitzler/merkwerk/Scan$$ExternalSyntheticLambda6;-><init>(Lde/hitzler/merkwerk/Scan;Landroid/widget/FrameLayout$LayoutParams;Landroid/widget/TextView;)V

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 82
    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/Scan;->setContentView(Landroid/view/View;)V

    .line 83
    const-string p1, "android.permission.CAMERA"

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/Scan;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lde/hitzler/merkwerk/Scan;->requestPermissions([Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 0

    .line 106
    invoke-direct {p0}, Lde/hitzler/merkwerk/Scan;->stop()V

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 100
    array-length p1, p3

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 101
    aget p1, p3, p1

    if-nez p1, :cond_1

    invoke-direct {p0}, Lde/hitzler/merkwerk/Scan;->start()V

    return-void

    :cond_1
    const-string p1, "denied"

    invoke-direct {p0, p1}, Lde/hitzler/merkwerk/Scan;->fail(Ljava/lang/String;)V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 105
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-direct {p0}, Lde/hitzler/merkwerk/Scan;->start()V

    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 187
    invoke-direct {p0}, Lde/hitzler/merkwerk/Scan;->start()V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    .line 189
    invoke-direct {p0}, Lde/hitzler/merkwerk/Scan;->stop()V

    const/4 p0, 0x1

    return p0
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 188
    invoke-direct {p0}, Lde/hitzler/merkwerk/Scan;->fit()V

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    return-void
.end method
