.class public final synthetic Lde/hitzler/merkwerk/SyncJob$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lde/hitzler/merkwerk/SyncJob;

.field public final synthetic f$1:Landroid/app/job/JobParameters;


# direct methods
.method public synthetic constructor <init>(Lde/hitzler/merkwerk/SyncJob;Landroid/app/job/JobParameters;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/hitzler/merkwerk/SyncJob$$ExternalSyntheticLambda0;->f$0:Lde/hitzler/merkwerk/SyncJob;

    iput-object p2, p0, Lde/hitzler/merkwerk/SyncJob$$ExternalSyntheticLambda0;->f$1:Landroid/app/job/JobParameters;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lde/hitzler/merkwerk/SyncJob$$ExternalSyntheticLambda0;->f$0:Lde/hitzler/merkwerk/SyncJob;

    iget-object p0, p0, Lde/hitzler/merkwerk/SyncJob$$ExternalSyntheticLambda0;->f$1:Landroid/app/job/JobParameters;

    invoke-static {v0, p0}, Lde/hitzler/merkwerk/SyncJob;->$r8$lambda$YwxoUL5lInUuYDyn28o1goSv6dE(Lde/hitzler/merkwerk/SyncJob;Landroid/app/job/JobParameters;)V

    return-void
.end method
