.class Lcom/scarlata/blind/Ratings$5$1;
.super Ljava/lang/Object;
.source "Ratings.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/Ratings$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/scarlata/blind/Ratings$5;

.field final synthetic val$failed:Z

.field final synthetic val$found:Ljava/lang/String;

.field final synthetic val$rating:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/scarlata/blind/Ratings$5;Ljava/lang/String;ZLorg/json/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 298
    iput-object p1, p0, Lcom/scarlata/blind/Ratings$5$1;->this$0:Lcom/scarlata/blind/Ratings$5;

    iput-object p2, p0, Lcom/scarlata/blind/Ratings$5$1;->val$found:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/scarlata/blind/Ratings$5$1;->val$failed:Z

    iput-object p4, p0, Lcom/scarlata/blind/Ratings$5$1;->val$rating:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 300
    iget-object v0, p0, Lcom/scarlata/blind/Ratings$5$1;->this$0:Lcom/scarlata/blind/Ratings$5;

    iget-object v0, v0, Lcom/scarlata/blind/Ratings$5;->val$source:Lcom/scarlata/blind/Ratings$Source;

    iget-object v0, v0, Lcom/scarlata/blind/Ratings$Source;->reader:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/scarlata/blind/Ratings$5$1;->val$found:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/scarlata/blind/Ratings$5$1;->this$0:Lcom/scarlata/blind/Ratings$5;

    iget-object v0, v0, Lcom/scarlata/blind/Ratings$5;->val$film:Lcom/scarlata/blind/Ratings$Film;

    iget-object v1, p0, Lcom/scarlata/blind/Ratings$5$1;->this$0:Lcom/scarlata/blind/Ratings$5;

    iget-object v1, v1, Lcom/scarlata/blind/Ratings$5;->val$source:Lcom/scarlata/blind/Ratings$Source;

    iget-object v2, p0, Lcom/scarlata/blind/Ratings$5$1;->this$0:Lcom/scarlata/blind/Ratings$5;

    iget-object v2, v2, Lcom/scarlata/blind/Ratings$5;->val$box:Landroid/widget/LinearLayout;

    iget-object p0, p0, Lcom/scarlata/blind/Ratings$5$1;->val$found:Ljava/lang/String;

    invoke-static {v0, v1, v2, p0}, Lcom/scarlata/blind/Ratings;->access$600(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    goto :goto_0

    .line 302
    :cond_0
    iget-object v0, p0, Lcom/scarlata/blind/Ratings$5$1;->this$0:Lcom/scarlata/blind/Ratings$5;

    iget-object v0, v0, Lcom/scarlata/blind/Ratings$5;->val$source:Lcom/scarlata/blind/Ratings$Source;

    iget-object v0, v0, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    const-string v1, "filmaffinity"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/scarlata/blind/Ratings$5$1;->this$0:Lcom/scarlata/blind/Ratings$5;

    iget-object v0, v0, Lcom/scarlata/blind/Ratings$5;->val$film:Lcom/scarlata/blind/Ratings$Film;

    iget-object v1, p0, Lcom/scarlata/blind/Ratings$5$1;->this$0:Lcom/scarlata/blind/Ratings$5;

    iget-object v1, v1, Lcom/scarlata/blind/Ratings$5;->val$source:Lcom/scarlata/blind/Ratings$Source;

    iget-object p0, p0, Lcom/scarlata/blind/Ratings$5$1;->this$0:Lcom/scarlata/blind/Ratings$5;

    iget-object p0, p0, Lcom/scarlata/blind/Ratings$5;->val$box:Landroid/widget/LinearLayout;

    invoke-static {v0, v1, p0}, Lcom/scarlata/blind/Ratings;->access$700(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;)V

    goto :goto_0

    .line 303
    :cond_1
    iget-boolean v0, p0, Lcom/scarlata/blind/Ratings$5$1;->val$failed:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/scarlata/blind/Ratings$5$1;->this$0:Lcom/scarlata/blind/Ratings$5;

    iget-object v0, v0, Lcom/scarlata/blind/Ratings$5;->val$film:Lcom/scarlata/blind/Ratings$Film;

    iget-object v1, p0, Lcom/scarlata/blind/Ratings$5$1;->this$0:Lcom/scarlata/blind/Ratings$5;

    iget-object v1, v1, Lcom/scarlata/blind/Ratings$5;->val$source:Lcom/scarlata/blind/Ratings$Source;

    iget-object v2, p0, Lcom/scarlata/blind/Ratings$5$1;->this$0:Lcom/scarlata/blind/Ratings$5;

    iget-object v2, v2, Lcom/scarlata/blind/Ratings$5;->val$box:Landroid/widget/LinearLayout;

    iget-object p0, p0, Lcom/scarlata/blind/Ratings$5$1;->val$found:Ljava/lang/String;

    invoke-static {v0, v1, v2, p0}, Lcom/scarlata/blind/Ratings;->access$800(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    goto :goto_0

    .line 304
    :cond_2
    iget-object v0, p0, Lcom/scarlata/blind/Ratings$5$1;->this$0:Lcom/scarlata/blind/Ratings$5;

    iget-object v0, v0, Lcom/scarlata/blind/Ratings$5;->val$film:Lcom/scarlata/blind/Ratings$Film;

    iget-object v1, p0, Lcom/scarlata/blind/Ratings$5$1;->this$0:Lcom/scarlata/blind/Ratings$5;

    iget-object v1, v1, Lcom/scarlata/blind/Ratings$5;->val$source:Lcom/scarlata/blind/Ratings$Source;

    iget-object v2, p0, Lcom/scarlata/blind/Ratings$5$1;->this$0:Lcom/scarlata/blind/Ratings$5;

    iget-object v2, v2, Lcom/scarlata/blind/Ratings$5;->val$box:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/scarlata/blind/Ratings$5$1;->val$found:Ljava/lang/String;

    iget-object p0, p0, Lcom/scarlata/blind/Ratings$5$1;->val$rating:Lorg/json/JSONObject;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/scarlata/blind/Ratings;->access$900(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;Lorg/json/JSONObject;)V

    :goto_0
    return-void
.end method
