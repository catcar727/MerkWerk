.class public final synthetic Lde/hitzler/merkwerk/MainActivity$Bridge$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lde/hitzler/merkwerk/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lde/hitzler/merkwerk/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/hitzler/merkwerk/MainActivity$Bridge$$ExternalSyntheticLambda7;->f$0:Lde/hitzler/merkwerk/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    .line 0
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$Bridge$$ExternalSyntheticLambda7;->f$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-virtual {p0}, Lde/hitzler/merkwerk/MainActivity;->listen()V

    return-void
.end method
