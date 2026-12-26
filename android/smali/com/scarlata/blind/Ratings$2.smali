.class Lcom/scarlata/blind/Ratings$2;
.super Ljava/lang/Object;
.source "Ratings.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/Ratings;->fill(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$all:Landroid/widget/LinearLayout;

.field final synthetic val$film:Lcom/scarlata/blind/Ratings$Film;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 293
    iput-object p1, p0, Lcom/scarlata/blind/Ratings$2;->val$all:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/scarlata/blind/Ratings$2;->val$film:Lcom/scarlata/blind/Ratings$Film;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 294
    iget-object p1, p0, Lcom/scarlata/blind/Ratings$2;->val$all:Landroid/widget/LinearLayout;

    iget-object p0, p0, Lcom/scarlata/blind/Ratings$2;->val$film:Lcom/scarlata/blind/Ratings$Film;

    invoke-static {p1, p0}, Lcom/scarlata/blind/Ratings;->access$200(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V

    return-void
.end method
