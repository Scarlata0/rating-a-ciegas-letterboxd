.class final Lcom/scarlata/blind/Ratings$Source;
.super Ljava/lang/Object;
.source "Ratings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/scarlata/blind/Ratings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Source"
.end annotation


# instance fields
.field final badge:I

.field final badgeText:I

.field final idPattern:Ljava/lang/String;

.field final key:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final page:Ljava/lang/String;

.field final property:Ljava/lang/String;

.field final reader:Ljava/lang/String;

.field final search:Ljava/lang/String;

.field final star:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V
    .locals 0

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 130
    iput-object p1, p0, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    .line 131
    iput-object p2, p0, Lcom/scarlata/blind/Ratings$Source;->name:Ljava/lang/String;

    .line 132
    iput-object p3, p0, Lcom/scarlata/blind/Ratings$Source;->property:Ljava/lang/String;

    .line 133
    iput-object p4, p0, Lcom/scarlata/blind/Ratings$Source;->idPattern:Ljava/lang/String;

    .line 134
    iput-object p5, p0, Lcom/scarlata/blind/Ratings$Source;->page:Ljava/lang/String;

    .line 135
    iput-object p6, p0, Lcom/scarlata/blind/Ratings$Source;->reader:Ljava/lang/String;

    .line 136
    iput-object p7, p0, Lcom/scarlata/blind/Ratings$Source;->search:Ljava/lang/String;

    .line 137
    iput p8, p0, Lcom/scarlata/blind/Ratings$Source;->badge:I

    .line 138
    iput p9, p0, Lcom/scarlata/blind/Ratings$Source;->badgeText:I

    .line 139
    iput p10, p0, Lcom/scarlata/blind/Ratings$Source;->star:I

    return-void
.end method


# virtual methods
.method link(Lcom/scarlata/blind/Ratings$Film;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p2, :cond_1

    .line 143
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/scarlata/blind/Ratings$Source;->page:Ljava/lang/String;

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/scarlata/blind/Ratings$Source;->search:Ljava/lang/String;

    iget-object p1, p1, Lcom/scarlata/blind/Ratings$Film;->title:Ljava/lang/String;

    invoke-static {p1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_1
    return-object p0
.end method
