.class public Lde/hitzler/merkwerk/Receiver;
.super Landroid/content/BroadcastReceiver;
.source "Receiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private alarm(Landroid/content/Context;)V
    .locals 3

    .line 57
    invoke-static {p1}, Lde/hitzler/merkwerk/Store;->linked(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 58
    invoke-static {p1}, Lde/hitzler/merkwerk/Receiver;->ring(Landroid/content/Context;)V

    return-void

    .line 61
    :cond_0
    invoke-virtual {p0}, Lde/hitzler/merkwerk/Receiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object p0

    .line 62
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 63
    new-instance v1, Lde/hitzler/merkwerk/Receiver$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, v0}, Lde/hitzler/merkwerk/Receiver$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/util/concurrent/CountDownLatch;)V

    invoke-static {v1}, Lde/hitzler/merkwerk/Store;->work(Ljava/lang/Runnable;)V

    .line 70
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lde/hitzler/merkwerk/Receiver$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0, p1, p0}, Lde/hitzler/merkwerk/Receiver$$ExternalSyntheticLambda1;-><init>(Ljava/util/concurrent/CountDownLatch;Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 81
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static synthetic lambda$alarm$0(Landroid/content/Context;Ljava/util/concurrent/CountDownLatch;)V
    .locals 1

    const/4 v0, 0x0

    .line 65
    :try_start_0
    invoke-static {p0, v0}, Lde/hitzler/merkwerk/Store;->sync(Landroid/content/Context;Z)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 68
    throw p0
.end method

.method static synthetic lambda$alarm$1(Ljava/util/concurrent/CountDownLatch;Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V
    .locals 3

    .line 72
    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x6

    invoke-virtual {p0, v1, v2, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 74
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 77
    :goto_0
    :try_start_1
    invoke-static {p1}, Lde/hitzler/merkwerk/Receiver;->ring(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 79
    invoke-virtual {p2}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {p2}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 80
    throw p0
.end method

.method private static ring(Landroid/content/Context;)V
    .locals 0

    .line 85
    invoke-static {p0}, Lde/hitzler/merkwerk/Alarms;->fire(Landroid/content/Context;)V

    .line 86
    invoke-static {p0}, Lde/hitzler/merkwerk/MerkWidget;->refresh(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6

    .line 13
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 14
    const-string v1, "id"

    const-wide/16 v2, 0x0

    invoke-virtual {p2, v1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v1

    .line 15
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result p2

    const-string v3, "android.intent.action.MY_PACKAGE_REPLACED"

    const/4 v4, 0x0

    const/4 v5, -0x1

    sparse-switch p2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v5, 0x6

    goto :goto_0

    :sswitch_1
    const-string p2, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v5, 0x5

    goto :goto_0

    :sswitch_2
    const-string p2, "android.intent.action.TIME_SET"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v5, 0x4

    goto :goto_0

    :sswitch_3
    const-string p2, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    goto :goto_0

    :cond_3
    const/4 v5, 0x3

    goto :goto_0

    :sswitch_4
    const-string p2, "ALARM"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    goto :goto_0

    :cond_4
    const/4 v5, 0x2

    goto :goto_0

    :sswitch_5
    const-string p2, "DONE"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    goto :goto_0

    :cond_5
    const/4 v5, 0x1

    goto :goto_0

    :sswitch_6
    const-string p2, "SNOOZE"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    goto :goto_0

    :cond_6
    move v5, v4

    :goto_0
    packed-switch v5, :pswitch_data_0

    goto :goto_1

    .line 31
    :pswitch_0
    invoke-static {p1}, Lde/hitzler/merkwerk/Alarms;->plan(Landroid/content/Context;)V

    .line 32
    invoke-static {p1}, Lde/hitzler/merkwerk/Alarms;->fire(Landroid/content/Context;)V

    .line 33
    invoke-static {p1}, Lde/hitzler/merkwerk/MerkWidget;->refresh(Landroid/content/Context;)V

    .line 34
    invoke-static {p1}, Lde/hitzler/merkwerk/SyncJob;->schedule(Landroid/content/Context;)V

    .line 35
    :goto_1
    return-void

    .line 25
    :pswitch_1
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/hitzler/merkwerk/Receiver;->alarm(Landroid/content/Context;)V

    return-void

    .line 21
    :pswitch_2
    invoke-static {p1, v1, v2}, Lde/hitzler/merkwerk/Alarms;->cancel(Landroid/content/Context;J)V

    .line 22
    const-string p0, "done"

    invoke-static {p1, v1, v2, p0}, Lde/hitzler/merkwerk/Store;->act(Landroid/content/Context;JLjava/lang/String;)V

    return-void

    .line 17
    :pswitch_3
    invoke-static {p1, v1, v2}, Lde/hitzler/merkwerk/Alarms;->cancel(Landroid/content/Context;J)V

    .line 18
    const-string p0, "snooze"

    invoke-static {p1, v1, v2, p0}, Lde/hitzler/merkwerk/Store;->act(Landroid/content/Context;JLjava/lang/String;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x6ded7e1a -> :sswitch_6
        0x201b82 -> :sswitch_5
        0x3b78231 -> :sswitch_4
        0x1df32313 -> :sswitch_3
        0x1e1f7f95 -> :sswitch_2
        0x2f94f923 -> :sswitch_1
        0x6789a577 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
