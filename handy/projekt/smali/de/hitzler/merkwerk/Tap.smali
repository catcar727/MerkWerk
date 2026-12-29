.class public Lde/hitzler/merkwerk/Tap;
.super Landroid/app/Activity;
.source "Tap.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 10
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 11
    invoke-virtual {p0}, Lde/hitzler/merkwerk/Tap;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-wide/16 v0, 0x0

    const-string v2, "id"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    .line 12
    invoke-virtual {p0}, Lde/hitzler/merkwerk/Tap;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v3, "what"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 13
    const-string v3, "toggle"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "ack"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 14
    :cond_0
    new-instance p1, Landroid/content/Intent;

    const-class v3, Lde/hitzler/merkwerk/MainActivity;

    invoke-direct {p1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "open"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object p1

    const/high16 v0, 0x34000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/Tap;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 13
    :cond_1
    :goto_0
    invoke-static {p0, v0, v1}, Lde/hitzler/merkwerk/Alarms;->cancel(Landroid/content/Context;J)V

    invoke-static {p0, v0, v1, p1}, Lde/hitzler/merkwerk/Store;->act(Landroid/content/Context;JLjava/lang/String;)V

    .line 15
    :goto_1
    invoke-virtual {p0}, Lde/hitzler/merkwerk/Tap;->finish()V

    return-void
.end method
