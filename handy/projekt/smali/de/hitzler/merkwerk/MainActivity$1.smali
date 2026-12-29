.class Lde/hitzler/merkwerk/MainActivity$1;
.super Landroid/webkit/WebViewClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/hitzler/merkwerk/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/hitzler/merkwerk/MainActivity;


# direct methods
.method public static synthetic $r8$lambda$Dp3kK5ruWFm0KluWXn5dulLiOBU(Lde/hitzler/merkwerk/MainActivity$1;Landroid/webkit/WebView;)V
    .locals 0

    invoke-direct {p0, p1}, Lde/hitzler/merkwerk/MainActivity$1;->lambda$onPageFinished$0(Landroid/webkit/WebView;)V

    return-void
.end method

.method constructor <init>(Lde/hitzler/merkwerk/MainActivity;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lde/hitzler/merkwerk/MainActivity$1;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method private synthetic lambda$onPageFinished$0(Landroid/webkit/WebView;)V
    .locals 1

    .line 73
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$1;->this$0:Lde/hitzler/merkwerk/MainActivity;

    const-class v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0, v0}, Lde/hitzler/merkwerk/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    .line 71
    iget-object p2, p0, Lde/hitzler/merkwerk/MainActivity$1;->this$0:Lde/hitzler/merkwerk/MainActivity;

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lde/hitzler/merkwerk/MainActivity;->-$$Nest$fputready(Lde/hitzler/merkwerk/MainActivity;Z)V

    .line 72
    iget-object p2, p0, Lde/hitzler/merkwerk/MainActivity$1;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    invoke-static {p2, v0}, Lde/hitzler/merkwerk/MainActivity;->-$$Nest$minsets(Lde/hitzler/merkwerk/MainActivity;Landroid/view/WindowInsets;)V

    .line 73
    iget-object p2, p0, Lde/hitzler/merkwerk/MainActivity$1;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-virtual {p2}, Lde/hitzler/merkwerk/MainActivity;->quick()Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lde/hitzler/merkwerk/MainActivity$1;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-virtual {p2}, Lde/hitzler/merkwerk/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lde/hitzler/merkwerk/MainActivity$1;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-virtual {p2}, Lde/hitzler/merkwerk/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v0, "plus"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Landroid/webkit/WebView;->requestFocus()Z

    new-instance p2, Lde/hitzler/merkwerk/MainActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p1}, Lde/hitzler/merkwerk/MainActivity$1$$ExternalSyntheticLambda0;-><init>(Lde/hitzler/merkwerk/MainActivity$1;Landroid/webkit/WebView;)V

    const-wide/16 v0, 0x15e

    invoke-virtual {p1, p2, v0, v1}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 74
    :cond_0
    iget-object p1, p0, Lde/hitzler/merkwerk/MainActivity$1;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-virtual {p1}, Lde/hitzler/merkwerk/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p2

    invoke-static {p1, p2}, Lde/hitzler/merkwerk/MainActivity;->-$$Nest$mhand(Lde/hitzler/merkwerk/MainActivity;Landroid/content/Intent;)V

    .line 75
    iget-object p1, p0, Lde/hitzler/merkwerk/MainActivity$1;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-static {p1}, Lde/hitzler/merkwerk/MainActivity;->-$$Nest$fgetlater(Lde/hitzler/merkwerk/MainActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iget-object v0, p0, Lde/hitzler/merkwerk/MainActivity$1;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-virtual {v0, p2}, Lde/hitzler/merkwerk/MainActivity;->js(Ljava/lang/String;)V

    goto :goto_0

    .line 76
    :cond_1
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$1;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-static {p0}, Lde/hitzler/merkwerk/MainActivity;->-$$Nest$fgetlater(Lde/hitzler/merkwerk/MainActivity;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 0

    .line 69
    iget-object p0, p0, Lde/hitzler/merkwerk/MainActivity$1;->this$0:Lde/hitzler/merkwerk/MainActivity;

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/hitzler/merkwerk/MainActivity;->open(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method
