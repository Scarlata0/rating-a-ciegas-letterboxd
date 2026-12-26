.class Lcom/scarlata/blind/FilmAffinity$1;
.super Ljava/lang/Object;
.source "FilmAffinity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/FilmAffinity;->waitForFilm(Ljava/lang/Object;Landroid/widget/LinearLayout;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$fragment:Ljava/lang/Object;

.field final synthetic val$tries:I


# direct methods
.method constructor <init>(Ljava/lang/Object;Landroid/widget/LinearLayout;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 99
    iput-object p1, p0, Lcom/scarlata/blind/FilmAffinity$1;->val$fragment:Ljava/lang/Object;

    iput-object p2, p0, Lcom/scarlata/blind/FilmAffinity$1;->val$box:Landroid/widget/LinearLayout;

    iput p3, p0, Lcom/scarlata/blind/FilmAffinity$1;->val$tries:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$1;->val$fragment:Ljava/lang/Object;

    iget-object v1, p0, Lcom/scarlata/blind/FilmAffinity$1;->val$box:Landroid/widget/LinearLayout;

    iget p0, p0, Lcom/scarlata/blind/FilmAffinity$1;->val$tries:I

    add-int/lit8 p0, p0, 0x1

    invoke-static {v0, v1, p0}, Lcom/scarlata/blind/FilmAffinity;->access$000(Ljava/lang/Object;Landroid/widget/LinearLayout;I)V

    return-void
.end method
