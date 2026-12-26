.class Lcom/scarlata/blind/Ratings$4;
.super Ljava/lang/Object;
.source "Ratings.java"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/Ratings;->choose(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$picked:Ljava/util/Set;


# direct methods
.method constructor <init>(Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 257
    iput-object p1, p0, Lcom/scarlata/blind/Ratings$4;->val$picked:Ljava/util/Set;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;IZ)V
    .locals 0

    if-eqz p3, :cond_0

    .line 259
    iget-object p0, p0, Lcom/scarlata/blind/Ratings$4;->val$picked:Ljava/util/Set;

    invoke-static {}, Lcom/scarlata/blind/Ratings;->access$400()[Lcom/scarlata/blind/Ratings$Source;

    move-result-object p1

    aget-object p1, p1, p2

    iget-object p1, p1, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 260
    :cond_0
    iget-object p0, p0, Lcom/scarlata/blind/Ratings$4;->val$picked:Ljava/util/Set;

    invoke-static {}, Lcom/scarlata/blind/Ratings;->access$400()[Lcom/scarlata/blind/Ratings$Source;

    move-result-object p1

    aget-object p1, p1, p2

    iget-object p1, p1, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method
