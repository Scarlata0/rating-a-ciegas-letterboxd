.class Lcom/scarlata/blind/FilmAffinity$2$1;
.super Ljava/lang/Object;
.source "FilmAffinity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/FilmAffinity$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/scarlata/blind/FilmAffinity$2;

.field final synthetic val$found:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/scarlata/blind/FilmAffinity$2;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 142
    iput-object p1, p0, Lcom/scarlata/blind/FilmAffinity$2$1;->this$0:Lcom/scarlata/blind/FilmAffinity$2;

    iput-object p2, p0, Lcom/scarlata/blind/FilmAffinity$2$1;->val$found:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 144
    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$2$1;->val$found:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$2$1;->this$0:Lcom/scarlata/blind/FilmAffinity$2;

    iget-object v0, v0, Lcom/scarlata/blind/FilmAffinity$2;->val$film:Lcom/scarlata/blind/FilmAffinity$Film;

    iget-object v1, p0, Lcom/scarlata/blind/FilmAffinity$2$1;->this$0:Lcom/scarlata/blind/FilmAffinity$2;

    iget-object v1, v1, Lcom/scarlata/blind/FilmAffinity$2;->val$box:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/scarlata/blind/FilmAffinity$2$1;->this$0:Lcom/scarlata/blind/FilmAffinity$2;

    iget-object v2, v2, Lcom/scarlata/blind/FilmAffinity$2;->val$cache:Landroid/content/SharedPreferences;

    iget-object p0, p0, Lcom/scarlata/blind/FilmAffinity$2$1;->val$found:Ljava/lang/String;

    invoke-static {v0, v1, v2, p0}, Lcom/scarlata/blind/FilmAffinity;->access$200(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    goto :goto_0

    .line 145
    :cond_0
    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$2$1;->this$0:Lcom/scarlata/blind/FilmAffinity$2;

    iget-object v0, v0, Lcom/scarlata/blind/FilmAffinity$2;->val$film:Lcom/scarlata/blind/FilmAffinity$Film;

    iget-object v1, p0, Lcom/scarlata/blind/FilmAffinity$2$1;->this$0:Lcom/scarlata/blind/FilmAffinity$2;

    iget-object v1, v1, Lcom/scarlata/blind/FilmAffinity$2;->val$box:Landroid/widget/LinearLayout;

    iget-object p0, p0, Lcom/scarlata/blind/FilmAffinity$2$1;->this$0:Lcom/scarlata/blind/FilmAffinity$2;

    iget-object p0, p0, Lcom/scarlata/blind/FilmAffinity$2;->val$cache:Landroid/content/SharedPreferences;

    invoke-static {v0, v1, p0}, Lcom/scarlata/blind/FilmAffinity;->access$300(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;)V

    :goto_0
    return-void
.end method
