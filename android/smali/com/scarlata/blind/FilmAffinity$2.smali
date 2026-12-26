.class Lcom/scarlata/blind/FilmAffinity$2;
.super Ljava/lang/Object;
.source "FilmAffinity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/FilmAffinity;->start(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$cache:Landroid/content/SharedPreferences;

.field final synthetic val$film:Lcom/scarlata/blind/FilmAffinity$Film;


# direct methods
.method constructor <init>(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 140
    iput-object p1, p0, Lcom/scarlata/blind/FilmAffinity$2;->val$film:Lcom/scarlata/blind/FilmAffinity$Film;

    iput-object p2, p0, Lcom/scarlata/blind/FilmAffinity$2;->val$box:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/scarlata/blind/FilmAffinity$2;->val$cache:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 143
    :try_start_0
    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$2;->val$film:Lcom/scarlata/blind/FilmAffinity$Film;

    invoke-static {v0}, Lcom/scarlata/blind/FilmAffinity;->resolve(Lcom/scarlata/blind/FilmAffinity$Film;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 145
    :goto_0
    invoke-static {}, Lcom/scarlata/blind/FilmAffinity;->access$400()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/scarlata/blind/FilmAffinity$2$1;

    invoke-direct {v2, p0, v0}, Lcom/scarlata/blind/FilmAffinity$2$1;-><init>(Lcom/scarlata/blind/FilmAffinity$2;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
