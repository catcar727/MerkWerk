.class public final synthetic Lde/hitzler/merkwerk/Receiver$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/CountDownLatch;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Landroid/content/BroadcastReceiver$PendingResult;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/CountDownLatch;Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/hitzler/merkwerk/Receiver$$ExternalSyntheticLambda1;->f$0:Ljava/util/concurrent/CountDownLatch;

    iput-object p2, p0, Lde/hitzler/merkwerk/Receiver$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lde/hitzler/merkwerk/Receiver$$ExternalSyntheticLambda1;->f$2:Landroid/content/BroadcastReceiver$PendingResult;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lde/hitzler/merkwerk/Receiver$$ExternalSyntheticLambda1;->f$0:Ljava/util/concurrent/CountDownLatch;

    iget-object v1, p0, Lde/hitzler/merkwerk/Receiver$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    iget-object p0, p0, Lde/hitzler/merkwerk/Receiver$$ExternalSyntheticLambda1;->f$2:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-static {v0, v1, p0}, Lde/hitzler/merkwerk/Receiver;->lambda$alarm$1(Ljava/util/concurrent/CountDownLatch;Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V

    return-void
.end method
