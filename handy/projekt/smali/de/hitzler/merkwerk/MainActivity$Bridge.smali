.class final Lde/hitzler/merkwerk/MainActivity$Bridge;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/hitzler/merkwerk/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Bridge"
.end annotation


# instance fields
.field final synthetic this$0:Lde/hitzler/merkwerk/MainActivity;


# direct methods
.method public static synthetic $r8$lambda$3qPXLsBmTWYwbbZq_rosVtfH5CQ(Lde/hitzler/merkwerk/MainActivity$Bridge;)V
    .locals 0

    invoke-direct {p0}, Lde/hitzler/merkwerk/MainActivity$Bridge;->lambda$askNotif$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$Lb4d6O_KwiHP_Aih0sGelV_PEm0(Lde/hitzler/merkwerk/MainActivity$Bridge;)V
    .locals 0

    invoke-direct {p0}, Lde/hitzler/merkwerk/MainActivity$Bridge;->lambda$scan$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$R9Jo3H5PAptxm99g5Kl9AyE00Vk(Lde/hitzler/merkwerk/MainActivity$Bridge;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lde/hitzler/merkwerk/MainActivity$Bridge;->lambda$disconnect$4(ZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XKPUspdpuyNpeXH88Iq9hIzSuNU(Lde/hitzler/merkwerk/MainActivity$Bridge;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lde/hitzler/merkwerk/MainActivity$Bridge;->lambda$connect$3(Ljava/lang/String;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$oQWNktM1hmmJlp74q7HPq0LLOzM(Lde/hitzler/merkwerk/MainActivity$Bridge;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lde/hitzler/merkwerk/MainActivity$Bridge;->lambda$openUrl$0(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lde/hitzler/merkwerk/MainActivity;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$askNotif$1()V
    .locals 2

    .line 160
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {p0, v0, v1}, Lde/hitzler/merkwerk/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$connect$3(Ljava/lang/String;Z)V
    .locals 3

    .line 189
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-static {v1}, Lde/hitzler/merkwerk/Store;->link(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v1

    .line 190
    const-string v2, "code"

    invoke-static {v0, v2, p1}, Lde/hitzler/merkwerk/Core;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 191
    iget-object p1, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-static {p1, v0}, Lde/hitzler/merkwerk/Store;->setLink(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 192
    iget-object p1, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-static {p1, p2}, Lde/hitzler/merkwerk/Store;->sync(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 193
    iget-object p2, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-static {p2, v1}, Lde/hitzler/merkwerk/Store;->setLink(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 194
    :cond_0
    iget-object p2, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-static {p2}, Lde/hitzler/merkwerk/SyncJob;->schedule(Landroid/content/Context;)V

    .line 195
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onLinked("

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lde/hitzler/merkwerk/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$disconnect$4(ZLjava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 204
    :try_start_0
    const-string p1, "merkwerk_forget"

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "p_space"

    invoke-static {p2}, Lde/hitzler/merkwerk/SyncCore;->space(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p1, p2}, Lde/hitzler/merkwerk/SyncCore;->call(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "Getrennt, aber die Daten im Speicher lie\u00dfen sich nicht l\u00f6schen."

    goto :goto_1

    .line 205
    :cond_0
    :goto_0
    const-string p1, ""

    :goto_1
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onLinked("

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lde/hitzler/merkwerk/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$openUrl$0(Ljava/lang/String;)V
    .locals 0

    .line 151
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$scan$2()V
    .locals 3

    .line 181
    iget-object v0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    const-class v2, Lde/hitzler/merkwerk/Scan;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 p0, 0x4

    invoke-virtual {v0, v1, p0}, Lde/hitzler/merkwerk/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method


# virtual methods
.method public appSettings()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 182
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    const-string v0, "android.settings.APPLICATION_DETAILS_SETTINGS"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lde/hitzler/merkwerk/MainActivity;->-$$Nest$msettings(Lde/hitzler/merkwerk/MainActivity;Ljava/lang/String;Z)V

    return-void
.end method

.method public askNotif()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 158
    iget-object v0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {v0, v1}, Lde/hitzler/merkwerk/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-static {v0}, Lde/hitzler/merkwerk/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "asked"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 159
    iget-object v0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-static {v0}, Lde/hitzler/merkwerk/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 160
    iget-object v0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    new-instance v1, Lde/hitzler/merkwerk/MainActivity$Bridge$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lde/hitzler/merkwerk/MainActivity$Bridge$$ExternalSyntheticLambda1;-><init>(Lde/hitzler/merkwerk/MainActivity$Bridge;)V

    invoke-virtual {v0, v1}, Lde/hitzler/merkwerk/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 161
    :cond_0
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    const-string v0, "android.settings.APP_NOTIFICATION_SETTINGS"

    invoke-static {p0, v0, v1}, Lde/hitzler/merkwerk/MainActivity;->-$$Nest$msettings(Lde/hitzler/merkwerk/MainActivity;Ljava/lang/String;Z)V

    return-void
.end method

.method public close()V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 150
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    new-instance v0, Lde/hitzler/merkwerk/MainActivity$Bridge$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lde/hitzler/merkwerk/MainActivity$Bridge$$ExternalSyntheticLambda2;-><init>(Lde/hitzler/merkwerk/MainActivity;)V

    invoke-virtual {p0, v0}, Lde/hitzler/merkwerk/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public connect(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 185
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 186
    invoke-static {}, Lde/hitzler/merkwerk/SyncCore;->newCode()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lde/hitzler/merkwerk/SyncCore;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 187
    :goto_0
    invoke-static {p1}, Lde/hitzler/merkwerk/SyncCore;->valid(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    const-string p1, "onLinked(\'Der Code hat 20 Zeichen, ohne 0, O, 1, I und L.\')"

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V

    return-void

    .line 188
    :cond_1
    new-instance v1, Lde/hitzler/merkwerk/MainActivity$Bridge$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, v0}, Lde/hitzler/merkwerk/MainActivity$Bridge$$ExternalSyntheticLambda4;-><init>(Lde/hitzler/merkwerk/MainActivity$Bridge;Ljava/lang/String;Z)V

    invoke-static {v1}, Lde/hitzler/merkwerk/Store;->work(Ljava/lang/Runnable;)V

    return-void
.end method

.method public device()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 148
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", Android "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public disconnect(Z)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 199
    iget-object v0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-static {v0}, Lde/hitzler/merkwerk/Store;->link(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "code"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 200
    iget-object v1, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v1, v2}, Lde/hitzler/merkwerk/Store;->setLink(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 201
    iget-object v1, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-static {v1}, Lde/hitzler/merkwerk/SyncJob;->schedule(Landroid/content/Context;)V

    .line 202
    new-instance v1, Lde/hitzler/merkwerk/MainActivity$Bridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, v0}, Lde/hitzler/merkwerk/MainActivity$Bridge$$ExternalSyntheticLambda0;-><init>(Lde/hitzler/merkwerk/MainActivity$Bridge;ZLjava/lang/String;)V

    invoke-static {v1}, Lde/hitzler/merkwerk/Store;->work(Ljava/lang/Runnable;)V

    return-void
.end method

.method public exportFile(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 153
    iget-object v0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-static {v0, p1}, Lde/hitzler/merkwerk/MainActivity;->-$$Nest$fputexport(Lde/hitzler/merkwerk/MainActivity;Ljava/lang/String;)V

    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "application/json"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "android.intent.extra.TITLE"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 p2, 0x2

    invoke-virtual {p0, p1, p2}, Lde/hitzler/merkwerk/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public importFile()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 154
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lde/hitzler/merkwerk/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public link()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 180
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-static {p0}, Lde/hitzler/merkwerk/Store;->link(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "sent"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public load()Ljava/lang/String;
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 145
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-static {p0}, Lde/hitzler/merkwerk/Store;->state(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public notifOk()Z
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 156
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lde/hitzler/merkwerk/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    invoke-virtual {p0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result p0

    return p0
.end method

.method public openUrl(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 151
    iget-object v0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    new-instance v1, Lde/hitzler/merkwerk/MainActivity$Bridge$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lde/hitzler/merkwerk/MainActivity$Bridge$$ExternalSyntheticLambda6;-><init>(Lde/hitzler/merkwerk/MainActivity$Bridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lde/hitzler/merkwerk/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public pinWidget()Z
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 175
    iget-object v0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    const-class v1, Landroid/appwidget/AppWidgetManager;

    invoke-virtual {v0, v1}, Lde/hitzler/merkwerk/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/appwidget/AppWidgetManager;

    .line 176
    invoke-virtual {v0}, Landroid/appwidget/AppWidgetManager;->isRequestPinAppWidgetSupported()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Landroid/content/ComponentName;

    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    const-class v2, Lde/hitzler/merkwerk/MerkWidget;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 p0, 0x0

    invoke-virtual {v0, v1, p0, p0}, Landroid/appwidget/AppWidgetManager;->requestPinAppWidget(Landroid/content/ComponentName;Landroid/os/Bundle;Landroid/app/PendingIntent;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public save(Ljava/lang/String;)Z
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 146
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-static {p0, p1}, Lde/hitzler/merkwerk/Store;->save(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public scan()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 181
    iget-object v0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    new-instance v1, Lde/hitzler/merkwerk/MainActivity$Bridge$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lde/hitzler/merkwerk/MainActivity$Bridge$$ExternalSyntheticLambda5;-><init>(Lde/hitzler/merkwerk/MainActivity$Bridge;)V

    invoke-virtual {v0, v1}, Lde/hitzler/merkwerk/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public share(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 152
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "text/plain"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.extra.TEXT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "Teilen \u00fcber"

    invoke-static {p1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public syncNow()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 183
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    const-wide/16 v0, 0x0

    invoke-static {p0, v0, v1}, Lde/hitzler/merkwerk/Store;->syncSoon(Landroid/content/Context;J)V

    return-void
.end method

.method public tryNotif()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 164
    new-instance v0, Lde/hitzler/merkwerk/Core$Alarm;

    invoke-direct {v0}, Lde/hitzler/merkwerk/Core$Alarm;-><init>()V

    .line 165
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lde/hitzler/merkwerk/Core$Alarm;->at:J

    const-string v1, "So meldet sich MerkWerk"

    iput-object v1, v0, Lde/hitzler/merkwerk/Core$Alarm;->title:Ljava/lang/String;

    const-string v1, "Erinnerungen erscheinen hier"

    iput-object v1, v0, Lde/hitzler/merkwerk/Core$Alarm;->body:Ljava/lang/String;

    const-wide/16 v1, 0x1

    .line 166
    iput-wide v1, v0, Lde/hitzler/merkwerk/Core$Alarm;->id:J

    .line 167
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lde/hitzler/merkwerk/Alarms;->show(Landroid/content/Context;Lde/hitzler/merkwerk/Core$Alarm;Z)V

    return-void
.end method

.method public version()Ljava/lang/String;
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 147
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-static {p0}, Lde/hitzler/merkwerk/MainActivity;->version(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public voice()V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 149
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    new-instance v0, Lde/hitzler/merkwerk/MainActivity$Bridge$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lde/hitzler/merkwerk/MainActivity$Bridge$$ExternalSyntheticLambda7;-><init>(Lde/hitzler/merkwerk/MainActivity;)V

    invoke-virtual {p0, v0}, Lde/hitzler/merkwerk/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public widgets()I
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 173
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-static {p0}, Lde/hitzler/merkwerk/MerkWidget;->ids(Landroid/content/Context;)[I

    move-result-object p0

    array-length p0, p0

    return p0
.end method
