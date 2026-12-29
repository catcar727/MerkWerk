.class final Lde/hitzler/merkwerk/Store;
.super Ljava/lang/Object;
.source "Store.java"


# static fields
.field private static final LOCK:Ljava/lang/Object;

.field private static final NET:Ljava/lang/Object;

.field private static final WORK:Ljava/util/concurrent/ScheduledExecutorService;

.field private static soon:Ljava/util/concurrent/ScheduledFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lde/hitzler/merkwerk/Store;->LOCK:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lde/hitzler/merkwerk/Store;->NET:Ljava/lang/Object;

    .line 22
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    sput-object v0, Lde/hitzler/merkwerk/Store;->WORK:Ljava/util/concurrent/ScheduledExecutorService;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static act(Landroid/content/Context;JLjava/lang/String;)V
    .locals 8

    .line 58
    sget-object v1, Lde/hitzler/merkwerk/Store;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 59
    :try_start_0
    invoke-static {p0}, Lde/hitzler/merkwerk/Store;->state(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v2

    .line 60
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    move-wide v3, p1

    move-object v5, p3

    invoke-static/range {v2 .. v7}, Lde/hitzler/merkwerk/Core;->act(Lorg/json/JSONObject;JLjava/lang/String;J)Z

    move-result p1

    if-nez p1, :cond_0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 61
    :cond_0
    :try_start_1
    invoke-static {p0, v2}, Lde/hitzler/merkwerk/Store;->write(Landroid/content/Context;Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 62
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 p1, 0x1

    .line 63
    invoke-static {p0, p1}, Lde/hitzler/merkwerk/Store;->changed(Landroid/content/Context;Z)V

    return-void

    .line 61
    :catch_0
    :try_start_3
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 62
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method static changed(Landroid/content/Context;Z)V
    .locals 2

    .line 66
    invoke-static {p0}, Lde/hitzler/merkwerk/Alarms;->plan(Landroid/content/Context;)V

    .line 67
    invoke-static {p0}, Lde/hitzler/merkwerk/MerkWidget;->refresh(Landroid/content/Context;)V

    if-eqz p1, :cond_0

    .line 68
    const-string p1, "onRemote()"

    invoke-static {p1}, Lde/hitzler/merkwerk/MainActivity;->tell(Ljava/lang/String;)V

    invoke-static {p0}, Lde/hitzler/merkwerk/SyncJob;->retry(Landroid/content/Context;)V

    :cond_0
    const-wide/16 v0, 0x2bc

    .line 69
    invoke-static {p0, v0, v1}, Lde/hitzler/merkwerk/Store;->syncSoon(Landroid/content/Context;J)V

    return-void
.end method

.method private static file(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 1

    .line 26
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic lambda$syncSoon$0(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 84
    invoke-static {p0, v0}, Lde/hitzler/merkwerk/Store;->sync(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lde/hitzler/merkwerk/SyncJob;->retry(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method static link(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 3

    .line 74
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-static {p0}, Lde/hitzler/merkwerk/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "link"

    const-string v2, "{}"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method static linked(Landroid/content/Context;)Z
    .locals 1

    .line 76
    invoke-static {p0}, Lde/hitzler/merkwerk/Store;->link(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "code"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 25
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "merkwerk"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static save(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    .line 52
    :try_start_0
    sget-object v1, Lde/hitzler/merkwerk/Store;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lde/hitzler/merkwerk/Store;->state(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {v2, p1}, Lde/hitzler/merkwerk/Core;->merge(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p0, p1}, Lde/hitzler/merkwerk/Store;->write(Landroid/content/Context;Lorg/json/JSONObject;)V

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
    invoke-static {p0, v0}, Lde/hitzler/merkwerk/Store;->changed(Landroid/content/Context;Z)V

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    .line 52
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    return v0
.end method

.method static setLink(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 1

    .line 77
    invoke-static {p0}, Lde/hitzler/merkwerk/Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "link"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static state(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 7

    .line 29
    sget-object v0, Lde/hitzler/merkwerk/Store;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 30
    :try_start_0
    const-string v1, "aufgaben.json"

    const-string v2, "aufgaben.sicher.json"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_0

    aget-object v3, v1, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    :try_start_1
    new-instance v4, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    invoke-static {p0, v3}, Lde/hitzler/merkwerk/Store;->file(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    invoke-static {v3}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v3

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v3, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v0

    return-object v4

    :catch_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 33
    :cond_0
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 34
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method static sync(Landroid/content/Context;Z)Ljava/lang/String;
    .locals 9

    .line 89
    sget-object v0, Lde/hitzler/merkwerk/Store;->NET:Ljava/lang/Object;

    monitor-enter v0

    .line 90
    :try_start_0
    invoke-static {p0}, Lde/hitzler/merkwerk/Store;->link(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v1

    .line 91
    const-string v2, "code"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    return-object v3

    :cond_0
    const/4 v2, 0x0

    .line 95
    :try_start_1
    invoke-static {p0}, Lde/hitzler/merkwerk/Store;->state(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {v1, v4, p1}, Lde/hitzler/merkwerk/SyncCore;->round(Lorg/json/JSONObject;Lorg/json/JSONObject;Z)Lorg/json/JSONObject;

    move-result-object p1

    .line 96
    invoke-static {p0}, Lde/hitzler/merkwerk/Store;->link(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "code"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "code"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_1
    .catch Lde/hitzler/merkwerk/SyncCore$Trouble; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-nez v4, :cond_1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object v3

    .line 97
    :cond_1
    :try_start_3
    sget-object v4, Lde/hitzler/merkwerk/Store;->LOCK:Ljava/lang/Object;

    monitor-enter v4
    :try_end_3
    .catch Lde/hitzler/merkwerk/SyncCore$Trouble; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 98
    :try_start_4
    invoke-static {p0}, Lde/hitzler/merkwerk/Store;->state(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {v5, p1}, Lde/hitzler/merkwerk/Core;->merge(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v6

    .line 99
    const-string v7, "items"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v7}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "items"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    xor-int/lit8 v5, v2, 0x1

    if-eqz v2, :cond_2

    .line 100
    :try_start_5
    const-string v2, "gone"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result p1

    if-lez p1, :cond_3

    :cond_2
    invoke-static {p0, v6}, Lde/hitzler/merkwerk/Store;->write(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 101
    :cond_3
    monitor-exit v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 102
    :try_start_6
    const-string p1, "last"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v1, p1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 103
    const-string p1, "error"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_6
    .catch Lde/hitzler/merkwerk/SyncCore$Trouble; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_5

    :catch_0
    move-exception p1

    move v2, v5

    goto :goto_1

    :catch_1
    move v2, v5

    goto :goto_2

    :catch_2
    move-exception p1

    move v2, v5

    goto :goto_3

    :catchall_0
    move-exception p1

    move v2, v5

    goto :goto_0

    :catchall_1
    move-exception p1

    .line 101
    :goto_0
    :try_start_7
    monitor-exit v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    throw p1
    :try_end_8
    .catch Lde/hitzler/merkwerk/SyncCore$Trouble; {:try_start_8 .. :try_end_8} :catch_5
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_4
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_3
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catch_3
    move-exception p1

    .line 106
    :goto_1
    :try_start_9
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Der Abgleich hat nicht geklappt: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    .line 105
    :catch_4
    :goto_2
    const-string v3, "Gerade keine Verbindung. MerkWerk versucht es wieder."

    goto :goto_4

    :catch_5
    move-exception p1

    .line 104
    :goto_3
    invoke-virtual {p1}, Lde/hitzler/merkwerk/SyncCore$Trouble;->getMessage()Ljava/lang/String;

    move-result-object v3

    :goto_4
    move v5, v2

    :goto_5
    if-eqz v3, :cond_4

    .line 108
    invoke-static {p0}, Lde/hitzler/merkwerk/Store;->link(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p1

    .line 109
    const-string v1, "error"

    invoke-static {p1, v1, v3}, Lde/hitzler/merkwerk/Core;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 110
    invoke-static {p0, p1}, Lde/hitzler/merkwerk/Store;->setLink(Landroid/content/Context;Lorg/json/JSONObject;)V

    goto :goto_6

    .line 111
    :cond_4
    invoke-static {p0, v1}, Lde/hitzler/merkwerk/Store;->setLink(Landroid/content/Context;Lorg/json/JSONObject;)V

    :goto_6
    if-eqz v5, :cond_5

    .line 113
    invoke-static {p0}, Lde/hitzler/merkwerk/Alarms;->plan(Landroid/content/Context;)V

    .line 114
    invoke-static {p0}, Lde/hitzler/merkwerk/MerkWidget;->refresh(Landroid/content/Context;)V

    .line 115
    const-string p0, "onRemote()"

    invoke-static {p0}, Lde/hitzler/merkwerk/MainActivity;->tell(Ljava/lang/String;)V

    .line 117
    :cond_5
    const-string p0, "window.onSync&&onSync()"

    invoke-static {p0}, Lde/hitzler/merkwerk/MainActivity;->tell(Ljava/lang/String;)V

    .line 118
    monitor-exit v0

    return-object v3

    :catchall_2
    move-exception p0

    .line 119
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    throw p0
.end method

.method static syncSoon(Landroid/content/Context;J)V
    .locals 3

    .line 80
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 81
    invoke-static {p0}, Lde/hitzler/merkwerk/Store;->linked(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 82
    :cond_0
    sget-object v0, Lde/hitzler/merkwerk/Store;->WORK:Ljava/util/concurrent/ScheduledExecutorService;

    monitor-enter v0

    .line 83
    :try_start_0
    sget-object v1, Lde/hitzler/merkwerk/Store;->soon:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 84
    :cond_1
    new-instance v1, Lde/hitzler/merkwerk/Store$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lde/hitzler/merkwerk/Store$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v1, p1, p2, p0}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p0

    sput-object p0, Lde/hitzler/merkwerk/Store;->soon:Ljava/util/concurrent/ScheduledFuture;

    .line 85
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method static work(Ljava/lang/Runnable;)V
    .locals 1

    .line 121
    sget-object v0, Lde/hitzler/merkwerk/Store;->WORK:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0, p0}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static write(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    const-string v0, "aufgaben.json"

    invoke-static {p0, v0}, Lde/hitzler/merkwerk/Store;->file(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const-string v1, "aufgaben.neu"

    invoke-static {p0, v1}, Lde/hitzler/merkwerk/Store;->file(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 38
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 39
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v2

    .line 40
    new-instance v3, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v2, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 41
    const-string v3, "aufgaben.sicher.json"

    invoke-static {p0, v3}, Lde/hitzler/merkwerk/Store;->file(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/nio/file/OpenOption;

    invoke-static {p0, v2, v3}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    :catch_0
    :cond_0
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 44
    :try_start_1
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 45
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 46
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 47
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_1

    return-void

    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "umbenennen"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    move-exception p1

    .line 43
    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
.end method
