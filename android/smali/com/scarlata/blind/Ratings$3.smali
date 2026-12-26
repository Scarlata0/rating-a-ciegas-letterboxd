.class Lcom/scarlata/blind/Ratings$3;
.super Ljava/lang/Object;
.source "Ratings.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/Ratings;->choose(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$all:Landroid/widget/LinearLayout;

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$film:Lcom/scarlata/blind/Ratings$Film;

.field final synthetic val$picked:Ljava/util/Set;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/util/Set;Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 259
    iput-object p1, p0, Lcom/scarlata/blind/Ratings$3;->val$c:Landroid/content/Context;

    iput-object p2, p0, Lcom/scarlata/blind/Ratings$3;->val$picked:Ljava/util/Set;

    iput-object p3, p0, Lcom/scarlata/blind/Ratings$3;->val$all:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lcom/scarlata/blind/Ratings$3;->val$film:Lcom/scarlata/blind/Ratings$Film;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 261
    iget-object p1, p0, Lcom/scarlata/blind/Ratings$3;->val$c:Landroid/content/Context;

    const-string p2, "lbxr_options"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "sources"

    iget-object v0, p0, Lcom/scarlata/blind/Ratings$3;->val$picked:Ljava/util/Set;

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 262
    iget-object p1, p0, Lcom/scarlata/blind/Ratings$3;->val$all:Landroid/widget/LinearLayout;

    iget-object p0, p0, Lcom/scarlata/blind/Ratings$3;->val$film:Lcom/scarlata/blind/Ratings$Film;

    invoke-static {p1, p0}, Lcom/scarlata/blind/Ratings;->access$300(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V

    return-void
.end method
