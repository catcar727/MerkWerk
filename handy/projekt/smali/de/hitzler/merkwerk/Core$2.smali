.class Lde/hitzler/merkwerk/Core$2;
.super Ljava/lang/Object;
.source "Core.java"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/hitzler/merkwerk/Core;->tasks(Lorg/json/JSONObject;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 323
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 326
    check-cast p1, Lorg/json/JSONObject;

    invoke-static {p1}, Lde/hitzler/merkwerk/Core;->lambda$tasks$0(Lorg/json/JSONObject;)Z

    move-result p0

    return p0
.end method
