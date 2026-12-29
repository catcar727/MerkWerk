.class public Lde/hitzler/merkwerk/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/hitzler/merkwerk/MainActivity$Bridge;
    }
.end annotation


# static fields
.field private static final OPEN:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/hitzler/merkwerk/MainActivity;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private export:Ljava/lang/String;

.field private final later:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ready:Z

.field private web:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$EJ0mUb7_J2R4SJDqOP30lSSOgEc(Lde/hitzler/merkwerk/MainActivity;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 0

    invoke-direct {p0, p1, p2}, Lde/hitzler/merkwerk/MainActivity;->lambda$onCreate$1(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$FmEXCMPVzUrXr5_1eKGmAtnGhPI(Lde/hitzler/merkwerk/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->lambda$js$0(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RiMkqtFSkar7Ysjgsthtl-q_cVA(Lde/hitzler/merkwerk/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->lambda$onCreate$2(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fK09jtS2-oLy2h5CMXhHlS5_Na8(Lde/hitzler/merkwerk/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lde/hitzler/merkwerk/MainActivity;->lambda$onCreate$3()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetlater(Lde/hitzler/merkwerk/MainActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity;->later:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputexport(Lde/hitzler/merkwerk/MainActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lde/hitzler/merkwerk/MainActivity;->export:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputready(Lde/hitzler/merkwerk/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lde/hitzler/merkwerk/MainActivity;->ready:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mhand(Lde/hitzler/merkwerk/MainActivity;Landroid/content/Intent;)V
    .locals 0

    invoke-direct {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->hand(Landroid/content/Intent;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minsets(Lde/hitzler/merkwerk/MainActivity;Landroid/view/WindowInsets;)V
    .locals 0

    invoke-direct {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->insets(Landroid/view/WindowInsets;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msettings(Lde/hitzler/merkwerk/MainActivity;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lde/hitzler/merkwerk/MainActivity;->settings(Ljava/lang/String;Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lde/hitzler/merkwerk/MainActivity;->OPEN:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 48
    const-string v0, ""

    iput-object v0, p0, Lde/hitzler/merkwerk/MainActivity;->export:Ljava/lang/String;

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/hitzler/merkwerk/MainActivity;->later:Ljava/util/List;

    return-void
.end method

.method static all(Ljava/io/InputStream;I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x4000

    .line 138
    new-array v1, v1, [B

    .line 139
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    if-gt v2, p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "zu gro\u00df"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 140
    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private hand(Landroid/content/Intent;)V
    .locals 8

    if-eqz p1, :cond_4

    .line 88
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 89
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "open"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, ")"

    if-eqz v0, :cond_1

    const-string v0, "id"

    const-wide/16 v2, 0x0

    invoke-virtual {p1, v0, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v4

    const-wide/16 v6, 0x1

    cmp-long v4, v4, v6

    if-lez v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "openItem("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v2

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V

    goto :goto_0

    .line 90
    :cond_1
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v2, "mic"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lde/hitzler/merkwerk/MainActivity;->quick()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lde/hitzler/merkwerk/MainActivity;->listen()V

    goto :goto_0

    .line 91
    :cond_2
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v2, "android.intent.action.SEND"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "android.intent.extra.TEXT"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onSpoken("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/hitzler/merkwerk/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V

    :cond_3
    :goto_0
    const/4 p0, 0x0

    .line 92
    invoke-virtual {p1, p0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    :cond_4
    :goto_1
    return-void
.end method

.method private insets(Landroid/view/WindowInsets;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 103
    :cond_0
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p1

    .line 104
    invoke-virtual {p0}, Lde/hitzler/merkwerk/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 105
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setInsets("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v0, Landroid/graphics/Insets;->top:I

    int-to-float v3, v3

    div-float/2addr v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Landroid/graphics/Insets;->bottom:I

    iget v5, p1, Landroid/graphics/Insets;->bottom:I

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v1

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/graphics/Insets;->bottom:I

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    if-le p1, v0, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$js$0(Ljava/lang/String;)V
    .locals 2

    .line 56
    iget-object v0, p0, Lde/hitzler/merkwerk/MainActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v1, p0, Lde/hitzler/merkwerk/MainActivity;->ready:Z

    if-eqz v1, :cond_1

    const/4 p0, 0x0

    invoke-virtual {v0, p1, p0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void

    :cond_1
    const-string v0, "onSc"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity;->later:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method private synthetic lambda$onCreate$1(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 0

    .line 80
    invoke-direct {p0, p2}, Lde/hitzler/merkwerk/MainActivity;->insets(Landroid/view/WindowInsets;)V

    sget-object p0, Landroid/view/WindowInsets;->CONSUMED:Landroid/view/WindowInsets;

    return-object p0
.end method

.method private synthetic lambda$onCreate$2(Ljava/lang/String;)V
    .locals 1

    .line 83
    const-string v0, "true"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lde/hitzler/merkwerk/MainActivity;->quick()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lde/hitzler/merkwerk/MainActivity;->finish()V

    return-void

    :cond_0
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->moveTaskToBack(Z)Z

    :cond_1
    return-void
.end method

.method private synthetic lambda$onCreate$3()V
    .locals 2

    .line 83
    iget-object v0, p0, Lde/hitzler/merkwerk/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lde/hitzler/merkwerk/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lde/hitzler/merkwerk/MainActivity$$ExternalSyntheticLambda2;-><init>(Lde/hitzler/merkwerk/MainActivity;)V

    const-string p0, "window.onBack?onBack():false"

    invoke-virtual {v0, p0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method static q(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    .line 57
    const-string p0, ""

    :cond_0
    invoke-static {p0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private settings(Ljava/lang/String;Z)V
    .locals 2

    if-eqz p2, :cond_0

    .line 142
    new-instance p2, Landroid/content/Intent;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "package:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lde/hitzler/merkwerk/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p2, p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    goto :goto_0

    :cond_0
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p1, "android.provider.extra.APP_PACKAGE"

    invoke-virtual {p0}, Lde/hitzler/merkwerk/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    :goto_0
    invoke-virtual {p0, p2}, Lde/hitzler/merkwerk/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static tell(Ljava/lang/String;)V
    .locals 3

    .line 54
    sget-object v0, Lde/hitzler/merkwerk/MainActivity;->OPEN:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/hitzler/merkwerk/MainActivity;

    invoke-virtual {v2, p0}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method static version(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 51
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const-string p0, ""

    return-object p0
.end method


# virtual methods
.method js(Ljava/lang/String;)V
    .locals 1

    .line 56
    new-instance v0, Lde/hitzler/merkwerk/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lde/hitzler/merkwerk/MainActivity$$ExternalSyntheticLambda3;-><init>(Lde/hitzler/merkwerk/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lde/hitzler/merkwerk/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method listen()V
    .locals 3

    .line 112
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.speech.extra.LANGUAGE_MODEL"

    const-string v2, "free_form"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.speech.extra.LANGUAGE"

    const-string v2, "de-DE"

    .line 113
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.speech.extra.PROMPT"

    const-string v2, "Woran soll ich dich erinnern?"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x1

    .line 114
    :try_start_0
    invoke-virtual {p0, v0, v1}, Lde/hitzler/merkwerk/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const-string v0, "toast(\'Auf diesem Handy fehlt eine Spracherkennung. Das Mikrofon der Tastatur geht auch.\')"

    invoke-virtual {p0, v0}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 6

    const-string v0, "onImport("

    const-string v1, "onSpoken("

    .line 117
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v2, 0x4

    const/4 v3, 0x1

    const/4 v4, -0x1

    .line 118
    const-string v5, ")"

    if-ne p1, v2, :cond_1

    if-ne p2, v4, :cond_0

    if-eqz p3, :cond_0

    .line 119
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onScanned("

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, "code"

    invoke-virtual {p3, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lde/hitzler/merkwerk/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V

    return-void

    :cond_0
    if-ne p2, v3, :cond_8

    if-eqz p3, :cond_8

    .line 120
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onScanError("

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, "error"

    invoke-virtual {p3, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "denied"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V

    return-void

    :cond_1
    if-ne p2, v4, :cond_8

    if-nez p3, :cond_2

    goto/16 :goto_2

    :cond_2
    if-ne p1, v3, :cond_3

    .line 126
    :try_start_0
    const-string p1, "android.speech.extra.RESULTS"

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 127
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_8

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 p3, 0x0

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lde/hitzler/merkwerk/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V

    return-void

    :cond_3
    const/4 p2, 0x2

    if-ne p1, p2, :cond_6

    .line 129
    invoke-virtual {p0}, Lde/hitzler/merkwerk/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-object p2, p0, Lde/hitzler/merkwerk/MainActivity;->export:Ljava/lang/String;

    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_4

    :try_start_2
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 130
    :cond_4
    const-string p1, "toast(\'Sicherung gespeichert\')"

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catchall_0
    move-exception p2

    if-eqz p1, :cond_5

    .line 129
    :try_start_3
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_0
    throw p2

    :cond_6
    const/4 p2, 0x3

    if-ne p1, p2, :cond_8

    .line 132
    invoke-virtual {p0}, Lde/hitzler/merkwerk/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :try_start_5
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance p3, Ljava/lang/String;

    const v0, 0x4c4b40

    invoke-static {p1, v0}, Lde/hitzler/merkwerk/MainActivity;->all(Ljava/io/InputStream;I)[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p3, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {p3}, Lde/hitzler/merkwerk/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-eqz p1, :cond_8

    :try_start_6
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    return-void

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_7

    :try_start_7
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception p1

    :try_start_8
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_1
    throw p2
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 134
    :catch_0
    const-string p1, "toast(\'Die Datei lie\u00df sich nicht \u00f6ffnen.\')"

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V

    :cond_8
    :goto_2
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 60
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 61
    new-instance p1, Landroid/webkit/WebView;

    invoke-direct {p1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/hitzler/merkwerk/MainActivity;->web:Landroid/webkit/WebView;

    .line 62
    invoke-virtual {p0}, Lde/hitzler/merkwerk/MainActivity;->quick()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/high16 v0, -0x1000000

    :goto_0
    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 63
    iget-object p1, p0, Lde/hitzler/merkwerk/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const/4 v0, 0x1

    .line 64
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 65
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 66
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    const/16 v0, 0x64

    .line 67
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 68
    iget-object p1, p0, Lde/hitzler/merkwerk/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lde/hitzler/merkwerk/MainActivity$1;

    invoke-direct {v0, p0}, Lde/hitzler/merkwerk/MainActivity$1;-><init>(Lde/hitzler/merkwerk/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 79
    iget-object p1, p0, Lde/hitzler/merkwerk/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lde/hitzler/merkwerk/MainActivity$Bridge;

    invoke-direct {v0, p0}, Lde/hitzler/merkwerk/MainActivity$Bridge;-><init>(Lde/hitzler/merkwerk/MainActivity;)V

    const-string v2, "N"

    invoke-virtual {p1, v0, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    iget-object p1, p0, Lde/hitzler/merkwerk/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lde/hitzler/merkwerk/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lde/hitzler/merkwerk/MainActivity$$ExternalSyntheticLambda0;-><init>(Lde/hitzler/merkwerk/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 81
    iget-object p1, p0, Lde/hitzler/merkwerk/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->setContentView(Landroid/view/View;)V

    .line 82
    iget-object p1, p0, Lde/hitzler/merkwerk/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p0}, Lde/hitzler/merkwerk/MainActivity;->quick()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "#quick"

    goto :goto_1

    :cond_1
    const-string v0, ""

    :goto_1
    const-string v2, "file:///android_asset/index.html"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 83
    invoke-virtual {p0}, Lde/hitzler/merkwerk/MainActivity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object p1

    new-instance v0, Lde/hitzler/merkwerk/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lde/hitzler/merkwerk/MainActivity$$ExternalSyntheticLambda1;-><init>(Lde/hitzler/merkwerk/MainActivity;)V

    invoke-interface {p1, v1, v0}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    .line 84
    invoke-static {p0}, Lde/hitzler/merkwerk/SyncJob;->schedule(Landroid/content/Context;)V

    .line 85
    invoke-static {p0}, Lde/hitzler/merkwerk/Alarms;->plan(Landroid/content/Context;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 97
    iget-object v0, p0, Lde/hitzler/merkwerk/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    iput-object v0, p0, Lde/hitzler/merkwerk/MainActivity;->web:Landroid/webkit/WebView;

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 1

    .line 94
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->setIntent(Landroid/content/Intent;)V

    iget-boolean v0, p0, Lde/hitzler/merkwerk/MainActivity;->ready:Z

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->hand(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 99
    const-string p1, "window.onRemote&&onRemote()"

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V

    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 95
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    sget-object v0, Lde/hitzler/merkwerk/MainActivity;->OPEN:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "onRemote()"

    invoke-virtual {p0, v0}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V

    const-wide/16 v0, 0x32

    invoke-static {p0, v0, v1}, Lde/hitzler/merkwerk/Store;->syncSoon(Landroid/content/Context;J)V

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method protected onStop()V
    .locals 1

    .line 96
    sget-object v0, Lde/hitzler/merkwerk/MainActivity;->OPEN:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method open(Ljava/lang/String;)V
    .locals 2

    .line 108
    const-string v0, "(?i)(https?|mailto):.*"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 109
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const-string p1, "toast(\'Daf\u00fcr ist keine App da.\')"

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V

    return-void
.end method

.method quick()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
