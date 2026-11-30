.class public final LEd;
.super Ljava/lang/Object;
.source "chromium-ChromePublic.apk-stable-720418400"

# interfaces
.implements LVO1;
.implements LxK;


# instance fields
.field public final A:LCd;

.field public B:Lzd;

.field public C:Ljava/lang/Integer;

.field public m:Lrd;

.field public n:Lyd;

.field public final o:Ljava/util/ArrayList;

.field public final p:Ljava/util/ArrayList;

.field public final q:Landroid/view/View;

.field public final r:Landroid/content/Context;

.field public final s:LPd;

.field public final t:Lwd;

.field public final u:Landroid/view/View;

.field public final v:Lt4;

.field public final w:Lcx1;

.field public final x:Lorg/chromium/ui/base/WindowAndroid;

.field public final y:LTw;

.field public z:LCI0;


# direct methods
.method public constructor <init>(Landroid/content/Context;LPd;Lwd;Landroid/view/View;Lt4;Landroid/view/View;Lcx1;Lorg/chromium/ui/base/WindowAndroid;LTw;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LEd;->r:Landroid/content/Context;

    .line 5
    .line 6
    iput-object p3, p0, LEd;->t:Lwd;

    .line 7
    .line 8
    iput-object p2, p0, LEd;->s:LPd;

    .line 9
    .line 10
    iput-object p4, p0, LEd;->u:Landroid/view/View;

    .line 11
    .line 12
    new-instance p1, Ljava/util/ArrayList;

    .line 13
    .line 14
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 15
    .line 16
    .line 17
    iput-object p1, p0, LEd;->o:Ljava/util/ArrayList;

    .line 18
    .line 19
    new-instance p1, Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 22
    .line 23
    .line 24
    iput-object p1, p0, LEd;->p:Ljava/util/ArrayList;

    .line 25
    .line 26
    iput-object p6, p0, LEd;->q:Landroid/view/View;

    .line 27
    .line 28
    iput-object p7, p0, LEd;->w:Lcx1;

    .line 29
    .line 30
    iput-object p8, p0, LEd;->x:Lorg/chromium/ui/base/WindowAndroid;

    .line 31
    .line 32
    iput-object p9, p0, LEd;->y:LTw;

    .line 33
    .line 34
    iput-object p5, p0, LEd;->v:Lt4;

    .line 35
    .line 36
    invoke-virtual {p5, p0}, Lt4;->c(LeE0;)V

    .line 37
    .line 38
    .line 39
    new-instance p1, LCd;

    .line 40
    .line 41
    invoke-direct {p1, p0}, LCd;-><init>(LEd;)V

    .line 42
    .line 43
    .line 44
    iput-object p1, p0, LEd;->A:LCd;

    .line 45
    .line 46
    return-void
.end method

.method public static m(LCI0;Ljava/lang/Integer;Lrd;I)V
    .locals 10

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    goto/16 :goto_4

    .line 4
    .line 5
    :cond_0
    iget-object p0, p0, LDF0;->n:Ljava/util/ArrayList;

    .line 6
    .line 7
    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-ge p3, v0, :cond_4

    .line 12
    .line 13
    invoke-virtual {p0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, LBI0;

    .line 18
    .line 19
    iget-object v0, v0, LBI0;->b:Lorg/chromium/ui/modelutil/PropertyModel;

    .line 20
    .line 21
    sget-object v1, LFd;->n:LGo1;

    .line 22
    .line 23
    invoke-virtual {v0, v1, p2}, Lorg/chromium/ui/modelutil/PropertyModel;->p(LGo1;Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    sget-object v2, LFd;->l:LEo1;

    .line 27
    .line 28
    invoke-virtual {v0, v2, p3}, Lorg/chromium/ui/modelutil/PropertyModel;->n(LEo1;I)V

    .line 29
    .line 30
    .line 31
    if-eqz p1, :cond_3

    .line 32
    .line 33
    sget-object v2, LFd;->a:LEo1;

    .line 34
    .line 35
    invoke-virtual {v0, v2}, Lorg/chromium/ui/modelutil/PropertyModel;->e(LBo1;)I

    .line 36
    .line 37
    .line 38
    move-result v3

    .line 39
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 40
    .line 41
    .line 42
    move-result v4

    .line 43
    const/4 v5, 0x0

    .line 44
    const/4 v6, 0x1

    .line 45
    if-ne v3, v4, :cond_1

    .line 46
    .line 47
    move v3, v6

    .line 48
    goto :goto_1

    .line 49
    :cond_1
    move v3, v5

    .line 50
    :goto_1
    sget-object v4, LFd;->e:LDo1;

    .line 51
    .line 52
    invoke-virtual {v0, v4, v3}, Lorg/chromium/ui/modelutil/PropertyModel;->m(LDo1;Z)V

    .line 53
    .line 54
    .line 55
    sget-object v3, LFd;->p:LGo1;

    .line 56
    .line 57
    invoke-virtual {v0, v3}, Lorg/chromium/ui/modelutil/PropertyModel;->g(LAo1;)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v7

    .line 61
    if-eqz v7, :cond_3

    .line 62
    .line 63
    invoke-virtual {v0, v3}, Lorg/chromium/ui/modelutil/PropertyModel;->g(LAo1;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    check-cast v0, LCI0;

    .line 68
    .line 69
    move v3, v5

    .line 70
    :goto_2
    iget-object v7, v0, LDF0;->n:Ljava/util/ArrayList;

    .line 71
    .line 72
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 73
    .line 74
    .line 75
    move-result v7

    .line 76
    if-ge v3, v7, :cond_3

    .line 77
    .line 78
    iget-object v7, v0, LDF0;->n:Ljava/util/ArrayList;

    .line 79
    .line 80
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v7

    .line 84
    check-cast v7, LBI0;

    .line 85
    .line 86
    iget-object v7, v7, LBI0;->b:Lorg/chromium/ui/modelutil/PropertyModel;

    .line 87
    .line 88
    invoke-virtual {v7, v1, p2}, Lorg/chromium/ui/modelutil/PropertyModel;->p(LGo1;Ljava/lang/Object;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {v7, v2}, Lorg/chromium/ui/modelutil/PropertyModel;->e(LBo1;)I

    .line 92
    .line 93
    .line 94
    move-result v8

    .line 95
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 96
    .line 97
    .line 98
    move-result v9

    .line 99
    if-ne v8, v9, :cond_2

    .line 100
    .line 101
    move v8, v6

    .line 102
    goto :goto_3

    .line 103
    :cond_2
    move v8, v5

    .line 104
    :goto_3
    invoke-virtual {v7, v4, v8}, Lorg/chromium/ui/modelutil/PropertyModel;->m(LDo1;Z)V

    .line 105
    .line 106
    .line 107
    add-int/lit8 v3, v3, 0x1

    .line 108
    .line 109
    goto :goto_2

    .line 110
    :cond_3
    add-int/lit8 p3, p3, 0x1

    .line 111
    .line 112
    goto :goto_0

    .line 113
    :cond_4
    :goto_4
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x0

    .line 3
    invoke-virtual {p0, v0, v1}, LEd;->j(Ljava/lang/Integer;Z)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final c()V
    .locals 2

    .line 1
    iget-object v0, p0, LEd;->m:Lrd;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    iget-object v0, v0, Lrd;->r:Landroid/widget/PopupWindow;

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    :goto_0
    if-eqz v0, :cond_1

    .line 16
    .line 17
    iget-object v0, p0, LEd;->m:Lrd;

    .line 18
    .line 19
    invoke-virtual {v0}, Lrd;->a()V

    .line 20
    .line 21
    .line 22
    iget-object v0, p0, LEd;->z:LCI0;

    .line 23
    .line 24
    if-eqz v0, :cond_1

    .line 25
    .line 26
    iget-object v1, p0, LEd;->A:LCd;

    .line 27
    .line 28
    invoke-virtual {v0, v1}, LKF0;->n(LIF0;)V

    .line 29
    .line 30
    .line 31
    :cond_1
    return-void
.end method

.method public final e()V
    .locals 0

    .line 1
    return-void
.end method

.method public final f()V
    .locals 0

    .line 1
    invoke-virtual {p0}, LEd;->c()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final g()Z
    .locals 2

    .line 1
    iget-object v0, p0, LEd;->m:Lrd;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_1

    .line 5
    .line 6
    iget-object v0, v0, Lrd;->r:Landroid/widget/PopupWindow;

    .line 7
    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    move v0, v1

    .line 11
    goto :goto_0

    .line 12
    :cond_0
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    :goto_0
    if-eqz v0, :cond_1

    .line 17
    .line 18
    const/4 v0, 0x1

    .line 19
    return v0

    .line 20
    :cond_1
    return v1
.end method

.method public final h(Landroid/view/ContextThemeWrapper;Landroid/view/View;ZLjava/lang/Integer;Landroid/graphics/Rect;Landroid/util/SparseArray;Z)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    .line 1
    iget v6, v4, Landroid/graphics/Rect;->left:I

    const/4 v7, 0x0

    if-gez v6, :cond_0

    iget v6, v4, Landroid/graphics/Rect;->top:I

    if-gez v6, :cond_0

    .line 2
    iput v7, v4, Landroid/graphics/Rect;->left:I

    .line 3
    iput v7, v4, Landroid/graphics/Rect;->top:I

    .line 4
    iget-object v6, v0, LEd;->u:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v6

    iput v6, v4, Landroid/graphics/Rect;->right:I

    .line 5
    iget-object v6, v0, LEd;->u:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v6

    iput v6, v4, Landroid/graphics/Rect;->bottom:I

    .line 6
    :cond_0
    iget-object v6, v0, LEd;->s:LPd;

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    invoke-virtual {v6}, LPd;->q()V

    .line 7
    iget-object v6, v0, LEd;->s:LPd;

    invoke-virtual {v6}, LPd;->d()I

    move-result v6

    .line 8
    iget-object v8, v0, LEd;->s:LPd;

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    iget-object v8, v0, LEd;->s:LPd;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    iget-object v8, v0, LEd;->m:Lrd;

    .line 11
    invoke-virtual/range {p4 .. p4}, Ljava/lang/Integer;->intValue()I

    move-result v9

    iget-object v10, v0, LEd;->s:LPd;

    .line 12
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v10, v0, LEd;->C:Ljava/lang/Integer;

    iget-object v11, v0, LEd;->s:LPd;

    .line 13
    invoke-virtual {v11}, LPd;->h()Z

    move-result v11

    iget-object v12, v0, LEd;->y:LTw;

    .line 14
    invoke-interface {v12}, LTw;->j()I

    move-result v12

    .line 15
    iget-object v13, v0, LEd;->z:LCI0;

    const/4 v15, 0x2

    if-eqz v13, :cond_2

    .line 16
    iget-object v13, v13, LDF0;->n:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-gtz v13, :cond_1

    goto :goto_0

    .line 17
    :cond_1
    iget-object v13, v0, LEd;->z:LCI0;

    .line 18
    iget-object v13, v13, LDF0;->n:Ljava/util/ArrayList;

    .line 19
    invoke-virtual {v13, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    .line 20
    check-cast v13, LBI0;

    iget v13, v13, LBI0;->a:I

    if-eq v13, v15, :cond_2

    const/4 v13, 0x1

    goto :goto_1

    :cond_2
    :goto_0
    move v13, v7

    .line 21
    :goto_1
    iget v7, v8, Lrd;->n:I

    .line 22
    iget-object v15, v8, Lrd;->u:LEd;

    iget-object v14, v8, Lrd;->q:[I

    move-object/from16 v18, v10

    new-instance v10, Landroid/widget/PopupWindow;

    invoke-direct {v10, v1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    iput-object v10, v8, Lrd;->r:Landroid/widget/PopupWindow;

    move/from16 v19, v11

    const/4 v11, 0x1

    .line 23
    invoke-virtual {v10, v11}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 24
    iget-object v10, v8, Lrd;->r:Landroid/widget/PopupWindow;

    const/4 v11, 0x2

    invoke-virtual {v10, v11}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    .line 25
    iget-object v10, v8, Lrd;->r:Landroid/widget/PopupWindow;

    const/16 v11, 0x3ea

    invoke-virtual {v10, v11}, Landroid/widget/PopupWindow;->setWindowLayoutType(I)V

    .line 26
    iget-object v10, v8, Lrd;->r:Landroid/widget/PopupWindow;

    new-instance v11, Lod;

    invoke-direct {v11, v8, v2}, Lod;-><init>(Lrd;Landroid/view/View;)V

    invoke-virtual {v10, v11}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 27
    iget-object v10, v8, Lrd;->r:Landroid/widget/PopupWindow;

    invoke-virtual {v10}, Landroid/widget/PopupWindow;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    .line 28
    iget-object v11, v8, Lrd;->r:Landroid/widget/PopupWindow;

    move/from16 v20, v12

    new-instance v12, Landroid/graphics/drawable/ColorDrawable;

    move/from16 v21, v13

    const/4 v13, 0x0

    invoke-direct {v12, v13}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v11, v12}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 29
    iget-object v11, v8, Lrd;->r:Landroid/widget/PopupWindow;

    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    if-nez v3, :cond_5

    .line 30
    iget-object v11, v8, Lrd;->r:Landroid/widget/PopupWindow;

    if-eqz v19, :cond_3

    const v12, 0x7f1502be

    goto :goto_2

    :cond_3
    if-nez v20, :cond_4

    const v12, 0x7f150173

    goto :goto_2

    :cond_4
    const v12, 0x7f150174

    :goto_2
    invoke-virtual {v11, v12}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    .line 31
    :cond_5
    invoke-static {}, Lorg/chromium/base/SysUtils;->b()Z

    move-result v11

    if-eqz v11, :cond_6

    iget-object v11, v8, Lrd;->r:Landroid/widget/PopupWindow;

    const/4 v13, 0x0

    invoke-virtual {v11, v13}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    .line 32
    :cond_6
    iput v9, v8, Lrd;->w:I

    .line 33
    iput-boolean v3, v8, Lrd;->x:Z

    .line 34
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 35
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    const/4 v12, 0x0

    .line 36
    :goto_3
    iget-object v13, v8, Lrd;->B:LCI0;

    .line 37
    iget-object v13, v13, LDF0;->n:Ljava/util/ArrayList;

    .line 38
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-ge v12, v13, :cond_8

    .line 39
    iget-object v13, v8, Lrd;->B:LCI0;

    .line 40
    iget-object v13, v13, LDF0;->n:Ljava/util/ArrayList;

    .line 41
    invoke-virtual {v13, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    .line 42
    check-cast v13, LBI0;

    iget-object v13, v13, LBI0;->b:Lorg/chromium/ui/modelutil/PropertyModel;

    sget-object v3, LFd;->a:LEo1;

    invoke-virtual {v13, v3}, Lorg/chromium/ui/modelutil/PropertyModel;->e(LBo1;)I

    move-result v3

    .line 43
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 44
    iget-object v3, v8, Lrd;->B:LCI0;

    .line 45
    iget-object v3, v3, LDF0;->n:Ljava/util/ArrayList;

    .line 46
    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 47
    check-cast v3, LBI0;

    iget v3, v3, LBI0;->a:I

    .line 48
    invoke-virtual {v5, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v13

    if-eqz v13, :cond_7

    .line 49
    invoke-virtual {v5, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/function/Function;

    invoke-interface {v3, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_4

    .line 50
    :cond_7
    iget v3, v8, Lrd;->m:I

    .line 51
    :goto_4
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 52
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v12, v12, 0x1

    move/from16 v3, p3

    goto :goto_3

    .line 53
    :cond_8
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    const v5, 0x7f0e005b

    const/4 v12, 0x0

    invoke-virtual {v3, v5, v12}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    if-eqz v21, :cond_9

    const v5, 0x7f09013f

    .line 54
    invoke-virtual {v3, v5}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_5

    :cond_9
    const v5, 0x7f0900c2

    .line 55
    invoke-virtual {v3, v5}, Landroid/view/View;->setBackgroundResource(I)V

    .line 56
    :goto_5
    invoke-static {}, Lorg/chromium/base/SysUtils;->b()Z

    move-result v5

    if-eqz v5, :cond_a

    const v5, 0x7f090498

    .line 57
    invoke-static {v1, v5}, Lcc;->a(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_a

    .line 58
    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    const v13, 0x7f070541

    .line 59
    invoke-virtual {v1, v13}, Landroid/content/Context;->getColor(I)I

    move-result v13

    .line 60
    invoke-virtual {v5, v13}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 61
    sget-object v13, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v5, v13}, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V

    .line 62
    invoke-virtual {v3, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 63
    :cond_a
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    .line 64
    invoke-virtual {v3}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v13, v5}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    .line 65
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v13, 0x7f080680

    invoke-virtual {v1, v13}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 66
    iget v13, v5, Landroid/graphics/Rect;->left:I

    add-int/2addr v13, v1

    iget v12, v5, Landroid/graphics/Rect;->right:I

    add-int/2addr v13, v12

    .line 67
    iget-object v12, v8, Lrd;->r:Landroid/widget/PopupWindow;

    invoke-virtual {v12, v13}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 68
    new-instance v12, Landroid/graphics/Rect;

    invoke-direct {v12, v5}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    if-eqz p3, :cond_b

    if-eqz v10, :cond_b

    .line 69
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    .line 70
    invoke-virtual {v10, v5}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    .line 71
    iget v10, v5, Landroid/graphics/Rect;->top:I

    iput v10, v12, Landroid/graphics/Rect;->top:I

    .line 72
    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    iput v5, v12, Landroid/graphics/Rect;->bottom:I

    :cond_b
    const v5, 0x7f0100ed

    .line 73
    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ListView;

    iput-object v5, v8, Lrd;->s:Landroid/widget/ListView;

    .line 74
    sget-object v5, LvD;->D0:LXx;

    invoke-virtual {v5}, LXx;->b()Z

    move-result v10

    if-eqz v10, :cond_c

    .line 75
    iget-object v10, v8, Lrd;->s:Landroid/widget/ListView;

    move-object/from16 p1, v5

    const/4 v5, 0x2

    invoke-virtual {v10, v5}, Landroid/widget/AbsListView;->setTranscriptMode(I)V

    .line 76
    iget-object v5, v8, Lrd;->s:Landroid/widget/ListView;

    const/4 v10, 0x1

    invoke-virtual {v5, v10}, Landroid/widget/AbsListView;->setStackFromBottom(Z)V

    goto :goto_6

    :cond_c
    move-object/from16 p1, v5

    :goto_6
    if-nez v6, :cond_d

    const/4 v5, 0x0

    .line 77
    iput-object v5, v8, Lrd;->v:Landroid/view/View;

    const/4 v1, 0x0

    goto :goto_7

    :cond_d
    const v5, 0x7f0100ec

    .line 78
    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/view/ViewStub;

    .line 79
    invoke-virtual {v5, v6}, Landroid/view/ViewStub;->setLayoutResource(I)V

    .line 80
    invoke-virtual {v5}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v5

    iput-object v5, v8, Lrd;->v:Landroid/view/View;

    const/high16 v5, 0x40000000    # 2.0f

    .line 81
    invoke-static {v1, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    const/4 v5, 0x0

    .line 82
    invoke-static {v5, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 83
    iget-object v5, v8, Lrd;->v:Landroid/view/View;

    invoke-virtual {v5, v1, v6}, Landroid/view/View;->measure(II)V

    .line 84
    iget-object v1, v8, Lrd;->v:Landroid/view/View;

    .line 85
    iget-object v5, v15, LEd;->s:LPd;

    if-eqz v5, :cond_e

    .line 86
    invoke-virtual {v5, v15, v1}, LPd;->j(LEd;Landroid/view/View;)V

    .line 87
    :cond_e
    iget-object v1, v8, Lrd;->v:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    :goto_7
    if-eqz v18, :cond_11

    .line 88
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 89
    new-instance v6, LSp2;

    const/4 v10, 0x2

    invoke-direct {v6, v10}, LSp2;-><init>(I)V

    .line 90
    instance-of v10, v5, Lorg/chromium/components/browser_ui/widget/chips/ChipView;

    if-eqz v10, :cond_f

    .line 91
    move-object v10, v5

    check-cast v10, Lorg/chromium/components/browser_ui/widget/chips/ChipView;

    move/from16 p6, v13

    .line 92
    iget v13, v10, Lorg/chromium/components/browser_ui/widget/chips/ChipView;->v:I

    .line 93
    iput v13, v6, LSp2;->e:I

    .line 94
    iget v13, v8, Lrd;->p:I

    .line 95
    iput v13, v6, LSp2;->f:I

    .line 96
    invoke-virtual {v10}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v10

    .line 97
    instance-of v13, v10, Landroid/view/ViewGroup;

    if-eqz v13, :cond_10

    .line 98
    check-cast v10, Landroid/view/ViewGroup;

    const/4 v13, 0x0

    .line 99
    invoke-virtual {v10, v13}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 100
    invoke-virtual {v10, v13}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    goto :goto_8

    :cond_f
    move/from16 p6, v13

    .line 101
    :cond_10
    :goto_8
    invoke-static {v5, v6}, LUp2;->b(Landroid/view/View;LSp2;)V

    goto :goto_9

    :cond_11
    move/from16 p6, v13

    .line 102
    :goto_9
    iget-object v5, v8, Lrd;->s:Landroid/widget/ListView;

    iget-object v6, v8, Lrd;->t:LJS0;

    invoke-virtual {v5, v6}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 103
    invoke-virtual {v2, v14}, Landroid/view/View;->getLocationOnScreen([I)V

    const/16 v17, 0x1

    .line 104
    aget v5, v14, v17

    const/4 v13, 0x0

    invoke-static {v5, v13}, Ljava/lang/Math;->max(II)I

    move-result v5

    aput v5, v14, v17

    .line 105
    iget v6, v4, Landroid/graphics/Rect;->top:I

    sub-int/2addr v5, v6

    .line 106
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    aget v6, v14, v17

    iget v10, v4, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v6, v10

    .line 107
    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    .line 108
    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 109
    iget-boolean v6, v8, Lrd;->x:Z

    if-eqz v6, :cond_12

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v6

    goto :goto_a

    :cond_12
    const/4 v6, 0x0

    .line 110
    :goto_a
    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v10

    sub-int/2addr v10, v5

    iget v13, v12, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v10, v13

    sub-int/2addr v10, v1

    sub-int/2addr v10, v6

    .line 111
    invoke-virtual/range {p1 .. p1}, LXx;->b()Z

    .line 112
    iget-boolean v6, v8, Lrd;->x:Z

    if-eqz v6, :cond_13

    iget v13, v12, Landroid/graphics/Rect;->top:I

    sub-int/2addr v10, v13

    :cond_13
    if-gtz v10, :cond_14

    .line 113
    sget-object v13, Lrd;->C:Lgx1;

    if-eqz v13, :cond_14

    .line 114
    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v13

    .line 115
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v4

    move/from16 p1, v10

    iget v10, v12, Landroid/graphics/Rect;->top:I

    iget v0, v12, Landroid/graphics/Rect;->bottom:I

    move/from16 v18, v7

    new-instance v7, Ljava/lang/StringBuilder;

    move-object/from16 v19, v15

    const-string v15, "there is no screen space for app menn, mIsByPermanentButton = "

    invoke-direct {v7, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", anchorViewOffset = "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", appDimensions.height() = "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", anchorView.getHeight() = "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " padding.top = "

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", padding.bottom = "

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", footerHeight = "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", headerHeight = "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v13, 0x0

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 116
    new-instance v4, Lpd;

    invoke-direct {v4, v0}, Lpd;-><init>(Ljava/lang/String;)V

    const/4 v10, 0x1

    invoke-static {v10, v4}, Lorg/chromium/base/task/PostTask;->c(ILjava/lang/Runnable;)V

    goto :goto_b

    :cond_14
    move/from16 v18, v7

    move/from16 p1, v10

    move-object/from16 v19, v15

    :goto_b
    if-lez p1, :cond_15

    move/from16 v0, p1

    goto :goto_c

    :cond_15
    const/4 v0, 0x0

    :goto_c
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 117
    :goto_d
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v4, v6, :cond_16

    .line 118
    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/2addr v5, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    :cond_16
    if-ge v0, v5, :cond_1c

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_e
    add-int/lit8 v6, v5, 0x1

    .line 119
    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    add-int/2addr v4, v5

    .line 120
    invoke-virtual {v11, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    add-int/2addr v5, v4

    if-le v5, v0, :cond_17

    const/4 v10, 0x1

    goto :goto_f

    .line 121
    :cond_17
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v10, 0x1

    sub-int/2addr v5, v10

    if-lt v6, v5, :cond_1b

    .line 122
    :goto_f
    invoke-virtual {v11, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    int-to-float v5, v5

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v5, v7

    float-to-int v5, v5

    :goto_10
    if-le v6, v10, :cond_1a

    add-int v10, v4, v5

    if-gt v10, v0, :cond_18

    .line 123
    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    const v13, 0x7f010378

    if-ne v10, v13, :cond_1a

    :cond_18
    if-gt v4, v0, :cond_19

    const/4 v5, 0x3

    if-ge v6, v5, :cond_19

    sub-int v5, v0, v4

    goto :goto_11

    :cond_19
    add-int/lit8 v5, v6, -0x1

    .line 124
    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    sub-int/2addr v4, v10

    .line 125
    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v7

    float-to-int v5, v5

    add-int/lit8 v6, v6, -0x1

    const/4 v10, 0x1

    goto :goto_10

    :cond_1a
    :goto_11
    add-int/2addr v5, v4

    goto :goto_12

    :cond_1b
    move v5, v6

    goto :goto_e

    .line 126
    :cond_1c
    :goto_12
    iget v0, v12, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, v0

    iget v0, v12, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, v0

    add-int/2addr v1, v5

    .line 127
    iget-object v0, v8, Lrd;->r:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setHeight(I)V

    .line 128
    iget-boolean v0, v8, Lrd;->x:Z

    iget v4, v8, Lrd;->o:I

    iget v5, v8, Lrd;->w:I

    .line 129
    invoke-virtual {v2}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getLayoutDirection()I

    move-result v6

    .line 130
    invoke-virtual {v2, v14}, Landroid/view/View;->getLocationInWindow([I)V

    const/16 v16, 0x0

    .line 131
    aget v7, v14, v16

    const/16 v17, 0x1

    .line 132
    aget v9, v14, v17

    .line 133
    sget-object v10, LvD;->D0:LXx;

    invoke-virtual {v10}, LXx;->b()Z

    move-result v11

    if-eqz v11, :cond_1d

    sub-int/2addr v9, v1

    if-gt v9, v4, :cond_1d

    move v9, v4

    :cond_1d
    const/4 v11, 0x2

    .line 134
    new-array v13, v11, [I

    if-eqz v0, :cond_20

    neg-int v0, v7

    if-eqz v5, :cond_1f

    const/4 v4, 0x1

    if-eq v5, v4, :cond_1e

    if-eq v5, v11, :cond_1f

    :goto_13
    const/16 v16, 0x0

    goto :goto_15

    .line 135
    :cond_1e
    invoke-virtual/range {p5 .. p5}, Landroid/graphics/Rect;->width()I

    move-result v4

    sub-int v4, v4, p6

    :goto_14
    add-int/2addr v0, v4

    goto :goto_13

    .line 136
    :cond_1f
    invoke-virtual/range {p5 .. p5}, Landroid/graphics/Rect;->width()I

    move-result v4

    sub-int v4, v4, p6

    div-int/2addr v4, v11

    goto :goto_14

    .line 137
    :goto_15
    aput v0, v13, v16

    .line 138
    iget v0, v12, Landroid/graphics/Rect;->bottom:I

    neg-int v0, v0

    const/4 v11, 0x1

    aput v0, v13, v11

    goto :goto_16

    :cond_20
    const/4 v11, 0x1

    const/16 v16, 0x0

    neg-int v0, v4

    .line 139
    aput v0, v13, v11

    if-eq v6, v11, :cond_21

    .line 140
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v0

    sub-int v0, v0, p6

    aput v0, v13, v16

    .line 141
    :cond_21
    :goto_16
    aget v0, v13, v16

    add-int/2addr v7, v0

    .line 142
    aget v0, v13, v11

    add-int/2addr v9, v0

    .line 143
    filled-new-array {v7, v9}, [I

    move-result-object v0

    .line 144
    iget-object v4, v8, Lrd;->r:Landroid/widget/PopupWindow;

    invoke-virtual {v4, v3}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 145
    invoke-virtual {v10}, LXx;->b()Z

    move-result v3

    if-eqz v3, :cond_22

    .line 146
    iget-object v3, v8, Lrd;->r:Landroid/widget/PopupWindow;

    sub-int/2addr v1, v11

    invoke-virtual {v3, v1}, Landroid/widget/PopupWindow;->setHeight(I)V

    .line 147
    :cond_22
    :try_start_0
    iget-object v1, v8, Lrd;->r:Landroid/widget/PopupWindow;

    .line 148
    invoke-virtual {v2}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    const/4 v13, 0x0

    aget v3, v0, v13

    aget v0, v0, v11

    .line 149
    invoke-virtual {v1, v2, v13, v3, v0}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V
    :try_end_0
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_0 .. :try_end_0} :catch_0

    .line 150
    iput-boolean v13, v8, Lrd;->A:Z

    .line 151
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, v8, Lrd;->z:J

    .line 152
    iget-object v0, v8, Lrd;->s:Landroid/widget/ListView;

    invoke-virtual {v0, v8}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 153
    iget-object v0, v8, Lrd;->s:Landroid/widget/ListView;

    invoke-virtual {v0, v11}, Landroid/widget/ListView;->setItemsCanFocus(Z)V

    .line 154
    iget-object v0, v8, Lrd;->s:Landroid/widget/ListView;

    invoke-virtual {v0, v8}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    move-object/from16 v0, v19

    .line 155
    iget-object v0, v0, LEd;->p:Ljava/util/ArrayList;

    const/4 v13, 0x0

    :goto_17
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v13, v1, :cond_23

    .line 156
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LLd;

    invoke-interface {v1, v11}, LLd;->onMenuVisibilityChanged(Z)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_17

    :cond_23
    if-lez v18, :cond_24

    .line 157
    iget-object v0, v8, Lrd;->s:Landroid/widget/ListView;

    invoke-virtual {v0, v11}, Landroid/view/View;->setVerticalFadingEdgeEnabled(Z)V

    .line 158
    iget-object v0, v8, Lrd;->s:Landroid/widget/ListView;

    move/from16 v1, v18

    invoke-virtual {v0, v1}, Landroid/view/View;->setFadingEdgeLength(I)V

    .line 159
    :cond_24
    invoke-static {}, Lorg/chromium/base/SysUtils;->b()Z

    move-result v0

    if-nez v0, :cond_25

    .line 160
    iget-object v0, v8, Lrd;->s:Landroid/widget/ListView;

    new-instance v1, Lqd;

    invoke-direct {v1, v8}, Lqd;-><init>(Lrd;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :catch_0
    :cond_25
    move-object/from16 v0, p0

    .line 161
    iget-object v1, v0, LEd;->n:Lyd;

    const/high16 v2, 0x7fc00000    # Float.NaN

    .line 162
    iput v2, v1, Lyd;->g:F

    .line 163
    iput v2, v1, Lyd;->h:F

    const/4 v2, 0x0

    .line 164
    iput v2, v1, Lyd;->d:F

    const/4 v13, 0x0

    .line 165
    iput v13, v1, Lyd;->e:I

    .line 166
    iput v2, v1, Lyd;->f:F

    .line 167
    iput-boolean v13, v1, Lyd;->j:Z

    .line 168
    iput-boolean v13, v1, Lyd;->k:Z

    if-eqz p7, :cond_26

    .line 169
    iget-object v1, v1, Lyd;->c:Landroid/animation/TimeAnimator;

    invoke-virtual {v1}, Landroid/animation/TimeAnimator;->start()V

    .line 170
    :cond_26
    invoke-virtual {v0}, LEd;->a()V

    .line 171
    const-string v1, "MobileMenuShow"

    invoke-static {v1}, LMs1;->a(Ljava/lang/String;)V

    .line 172
    iget-object v1, v0, LEd;->s:LPd;

    .line 173
    iget-object v2, v1, LPd;->d:La5;

    .line 174
    iget-object v2, v2, LG11;->m:Ljava/lang/Object;

    .line 175
    check-cast v2, Lorg/chromium/chrome/browser/tab/Tab;

    if-eqz v2, :cond_27

    .line 176
    invoke-interface {v2}, Lorg/chromium/chrome/browser/tab/Tab;->getUrl()Lorg/chromium/url/GURL;

    move-result-object v3

    invoke-static {v3}, LOn2;->i(Lorg/chromium/url/GURL;)Z

    move-result v3

    if-eqz v3, :cond_27

    .line 177
    invoke-interface {v2}, Lorg/chromium/chrome/browser/tab/Tab;->isIncognito()Z

    move-result v2

    if-nez v2, :cond_27

    const/16 v2, 0x8

    .line 178
    invoke-static {v2}, Lnx;->a(I)V

    .line 179
    :cond_27
    invoke-virtual {v1}, LPd;->f()I

    move-result v1

    if-eqz v1, :cond_2a

    const/4 v10, 0x1

    if-eq v1, v10, :cond_29

    const/4 v11, 0x2

    if-eq v1, v11, :cond_28

    goto :goto_18

    .line 180
    :cond_28
    const-string v1, "MobileMenuShow.TabletEmptyModeMenu"

    invoke-static {v1}, LMs1;->a(Ljava/lang/String;)V

    goto :goto_18

    .line 181
    :cond_29
    const-string v1, "MobileMenuShow.OverviewModeMenu"

    invoke-static {v1}, LMs1;->a(Ljava/lang/String;)V

    goto :goto_18

    .line 182
    :cond_2a
    const-string v1, "MobileMenuShow.PageMenu"

    invoke-static {v1}, LMs1;->a(Ljava/lang/String;)V

    :goto_18
    return-void
.end method

.method public final j(Ljava/lang/Integer;Z)V
    .locals 3

    .line 1
    iget-object v0, p0, LEd;->C:Ljava/lang/Integer;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    if-nez p1, :cond_0

    .line 6
    .line 7
    goto :goto_1

    .line 8
    :cond_0
    if-eqz v0, :cond_1

    .line 9
    .line 10
    invoke-virtual {v0, p1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    goto :goto_1

    .line 17
    :cond_1
    iput-object p1, p0, LEd;->C:Ljava/lang/Integer;

    .line 18
    .line 19
    iget-object p1, p0, LEd;->p:Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    const/4 v1, 0x0

    .line 26
    :goto_0
    if-ge v1, v0, :cond_2

    .line 27
    .line 28
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    add-int/lit8 v1, v1, 0x1

    .line 33
    .line 34
    check-cast v2, LLd;

    .line 35
    .line 36
    invoke-interface {v2, p2}, LLd;->a(Z)V

    .line 37
    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_2
    :goto_1
    return-void
.end method

.method public final k()Z
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_0
    iget-object v2, p0, LEd;->o:Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 6
    .line 7
    .line 8
    move-result v3

    .line 9
    if-ge v1, v3, :cond_1

    .line 10
    .line 11
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    check-cast v2, Lsd;

    .line 16
    .line 17
    invoke-interface {v2}, Lsd;->y0()Z

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    if-nez v2, :cond_0

    .line 22
    .line 23
    return v0

    .line 24
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_1
    const/4 v0, 0x1

    .line 28
    return v0
.end method

.method public final l(Landroid/view/View;Z)Z
    .locals 15

    .line 1
    invoke-virtual {p0}, LEd;->k()Z

    .line 2
    .line 3
    .line 4
    move-result v1

    .line 5
    const/4 v2, 0x0

    .line 6
    if-eqz v1, :cond_c

    .line 7
    .line 8
    invoke-virtual {p0}, LEd;->g()Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    goto/16 :goto_6

    .line 15
    .line 16
    :cond_0
    sget-object v1, Lva2;->i:Ljava/util/HashSet;

    .line 17
    .line 18
    new-instance v1, Ljava/util/HashSet;

    .line 19
    .line 20
    sget-object v3, Lva2;->i:Ljava/util/HashSet;

    .line 21
    .line 22
    invoke-direct {v1, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 30
    .line 31
    .line 32
    move-result v3

    .line 33
    if-eqz v3, :cond_1

    .line 34
    .line 35
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    check-cast v3, Lva2;

    .line 40
    .line 41
    invoke-virtual {v3}, Lva2;->b()V

    .line 42
    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_1
    iget-object v1, p0, LEd;->r:Landroid/content/Context;

    .line 46
    .line 47
    invoke-static {v1}, Lorg/chromium/ui/display/DisplayAndroidManager;->b(Landroid/content/Context;)Landroid/view/Display;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    invoke-virtual {v3}, Landroid/view/Display;->getRotation()I

    .line 52
    .line 53
    .line 54
    move-result v5

    .line 55
    iget-object v4, p0, LEd;->u:Landroid/view/View;

    .line 56
    .line 57
    const/4 v9, 0x1

    .line 58
    if-nez p1, :cond_2

    .line 59
    .line 60
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 61
    .line 62
    .line 63
    move-result-object v6

    .line 64
    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 65
    .line 66
    .line 67
    move-result-object v6

    .line 68
    iget v6, v6, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 69
    .line 70
    new-instance v7, Landroid/graphics/Rect;

    .line 71
    .line 72
    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v4, v7}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 76
    .line 77
    .line 78
    iget v7, v7, Landroid/graphics/Rect;->top:I

    .line 79
    .line 80
    sub-int/2addr v6, v7

    .line 81
    int-to-float v6, v6

    .line 82
    iget-object v7, p0, LEd;->q:Landroid/view/View;

    .line 83
    .line 84
    invoke-virtual {v7, v6}, Landroid/view/View;->setY(F)V

    .line 85
    .line 86
    .line 87
    move-object v6, v4

    .line 88
    move v4, v9

    .line 89
    goto :goto_1

    .line 90
    :cond_2
    move-object/from16 v7, p1

    .line 91
    .line 92
    move-object v6, v4

    .line 93
    move v4, v2

    .line 94
    :goto_1
    invoke-virtual {v6}, Landroid/view/View;->isAttachedToWindow()Z

    .line 95
    .line 96
    .line 97
    move-result v6

    .line 98
    if-eqz v6, :cond_c

    .line 99
    .line 100
    invoke-virtual {v7}, Landroid/view/View;->isAttachedToWindow()Z

    .line 101
    .line 102
    .line 103
    move-result v6

    .line 104
    if-eqz v6, :cond_c

    .line 105
    .line 106
    invoke-virtual {v7}, Landroid/view/View;->getRootView()Landroid/view/View;

    .line 107
    .line 108
    .line 109
    move-result-object v6

    .line 110
    invoke-virtual {v6}, Landroid/view/View;->isAttachedToWindow()Z

    .line 111
    .line 112
    .line 113
    move-result v6

    .line 114
    if-nez v6, :cond_3

    .line 115
    .line 116
    goto/16 :goto_6

    .line 117
    .line 118
    :cond_3
    iget-object v6, p0, LEd;->s:LPd;

    .line 119
    .line 120
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 121
    .line 122
    .line 123
    new-instance v8, Landroid/widget/PopupMenu;

    .line 124
    .line 125
    iget-object v10, v6, LPd;->b:LhC;

    .line 126
    .line 127
    iget-object v11, v6, LPd;->h:Landroid/view/View;

    .line 128
    .line 129
    invoke-direct {v8, v10, v11}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 130
    .line 131
    .line 132
    invoke-virtual {v8}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    .line 133
    .line 134
    .line 135
    move-result-object v10

    .line 136
    invoke-virtual {v8}, Landroid/widget/PopupMenu;->getMenuInflater()Landroid/view/MenuInflater;

    .line 137
    .line 138
    .line 139
    move-result-object v8

    .line 140
    invoke-virtual {v6}, LPd;->b()I

    .line 141
    .line 142
    .line 143
    move-result v11

    .line 144
    invoke-virtual {v8, v11, v10}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 145
    .line 146
    .line 147
    new-instance v8, LCI0;

    .line 148
    .line 149
    invoke-direct {v8}, LDF0;-><init>()V

    .line 150
    .line 151
    .line 152
    invoke-virtual {v6, v10, p0}, LPd;->m(Landroid/view/Menu;LEd;)V

    # Trial window-mode action: real Menu -> Chromium PropertyModel path.
    iget-object v11, v6, LPd;->b:LhC;
    invoke-static {v11, v10}, Lcom/ninepointnine/browser/WindowMode;->prepareMenu(Landroid/app/Activity;Landroid/view/Menu;)V

    .line 153
    .line 154
    .line 155
    move v11, v2

    .line 156
    :goto_2
    invoke-interface {v10}, Landroid/view/Menu;->size()I

    .line 157
    .line 158
    .line 159
    move-result v12

    .line 160
    if-ge v11, v12, :cond_5

    .line 161
    .line 162
    invoke-static {v10, v11}, Lcom/ninepointnine/browser/WindowMode;->menuItemAt(Landroid/view/Menu;I)Landroid/view/MenuItem;

    .line 163
    .line 164
    .line 165
    move-result-object v12

    .line 166
    invoke-interface {v12}, Landroid/view/MenuItem;->isVisible()Z

    .line 167
    .line 168
    .line 169
    move-result v13

    .line 170
    if-nez v13, :cond_4

    .line 171
    .line 172
    invoke-interface {v12}, Landroid/view/MenuItem;->getItemId()I

    .line 173
    .line 174
    .line 175
    goto :goto_3

    .line 176
    :cond_4
    invoke-virtual {v6, v12}, LPd;->a(Landroid/view/MenuItem;)LBI0;

    .line 177
    .line 178
    .line 179
    move-result-object v12

    .line 180
    invoke-virtual {v8, v12}, LDF0;->o(Ljava/lang/Object;)V

    .line 181
    .line 182
    .line 183
    :goto_3
    add-int/lit8 v11, v11, 0x1

    .line 184
    .line 185
    goto :goto_2

    .line 186
    :cond_5
    iget-object v10, v8, LDF0;->n:Ljava/util/ArrayList;

    .line 187
    .line 188
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    .line 189
    .line 190
    .line 191
    move-result v11

    .line 192
    sub-int/2addr v11, v9

    .line 193
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 194
    .line 195
    .line 196
    move-result-object v10

    .line 197
    check-cast v10, LBI0;

    .line 198
    .line 199
    iget v10, v10, LBI0;->a:I

    .line 200
    .line 201
    const/4 v12, 0x3

    .line 202
    if-ne v10, v12, :cond_6

    .line 203
    .line 204
    invoke-virtual {v8, v11}, LDF0;->r(I)Ljava/lang/Object;

    .line 205
    .line 206
    .line 207
    :cond_6
    iput-object v8, v6, LPd;->l:LCI0;

    .line 208
    .line 209
    iput-object v8, p0, LEd;->z:LCI0;

    .line 210
    .line 211
    sget-object v8, LvD;->D0:LXx;

    .line 212
    .line 213
    invoke-virtual {v8}, LXx;->b()Z

    .line 214
    .line 215
    .line 216
    move-result v8

    .line 217
    if-eqz v8, :cond_8

    .line 218
    .line 219
    new-instance v8, LCI0;

    .line 220
    .line 221
    invoke-direct {v8}, LDF0;-><init>()V

    .line 222
    .line 223
    .line 224
    move v10, v2

    .line 225
    :goto_4
    iget-object v11, p0, LEd;->z:LCI0;

    .line 226
    .line 227
    iget-object v11, v11, LDF0;->n:Ljava/util/ArrayList;

    .line 228
    .line 229
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 230
    .line 231
    .line 232
    move-result v11

    .line 233
    if-ge v10, v11, :cond_7

    .line 234
    .line 235
    iget-object v11, p0, LEd;->z:LCI0;

    .line 236
    .line 237
    iget-object v11, v11, LDF0;->n:Ljava/util/ArrayList;

    .line 238
    .line 239
    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 240
    .line 241
    .line 242
    move-result-object v11

    .line 243
    check-cast v11, LBI0;

    .line 244
    .line 245
    invoke-virtual {v8, v2, v11}, LDF0;->p(ILBI0;)V

    .line 246
    .line 247
    .line 248
    add-int/lit8 v10, v10, 0x1

    .line 249
    .line 250
    goto :goto_4

    .line 251
    :cond_7
    iput-object v8, p0, LEd;->z:LCI0;

    .line 252
    .line 253
    :cond_8
    iget-object v8, p0, LEd;->z:LCI0;

    .line 254
    .line 255
    iget-object v10, p0, LEd;->A:LCd;

    .line 256
    .line 257
    invoke-virtual {v8, v10}, LKF0;->i(LIF0;)V

    .line 258
    .line 259
    .line 260
    new-instance v8, Landroid/view/ContextThemeWrapper;

    .line 261
    .line 262
    const v10, 0x7f1501dd

    .line 263
    .line 264
    .line 265
    invoke-direct {v8, v1, v10}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 266
    .line 267
    .line 268
    iget-object v10, p0, LEd;->m:Lrd;

    .line 269
    .line 270
    if-nez v10, :cond_9

    .line 271
    .line 272
    const v10, 0x1010387

    .line 273
    .line 274
    .line 275
    filled-new-array {v10}, [I

    .line 276
    .line 277
    .line 278
    move-result-object v10

    .line 279
    invoke-virtual {v8, v10}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    .line 280
    .line 281
    .line 282
    move-result-object v10

    .line 283
    invoke-virtual {v10, v2, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 284
    .line 285
    .line 286
    move-result v11

    .line 287
    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    .line 288
    .line 289
    .line 290
    new-instance v10, Lrd;

    .line 291
    .line 292
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 293
    .line 294
    .line 295
    move-result-object v13

    .line 296
    invoke-direct {v10, v11, p0, v13}, Lrd;-><init>(ILEd;Landroid/content/res/Resources;)V

    .line 297
    .line 298
    .line 299
    iput-object v10, p0, LEd;->m:Lrd;

    .line 300
    .line 301
    new-instance v13, Lyd;

    .line 302
    .line 303
    invoke-direct {v13, v1, v10, v11}, Lyd;-><init>(Landroid/content/Context;Lrd;I)V

    .line 304
    .line 305
    .line 306
    iput-object v13, p0, LEd;->n:Lyd;

    .line 307
    .line 308
    :cond_9
    iget-object v1, p0, LEd;->z:LCI0;

    .line 309
    .line 310
    iget-object v10, p0, LEd;->C:Ljava/lang/Integer;

    .line 311
    .line 312
    iget-object v11, p0, LEd;->m:Lrd;

    .line 313
    .line 314
    invoke-static {v1, v10, v11, v2}, LEd;->m(LCI0;Ljava/lang/Integer;Lrd;I)V

    .line 315
    .line 316
    .line 317
    new-instance v1, LJS0;

    .line 318
    .line 319
    iget-object v10, p0, LEd;->z:LCI0;

    .line 320
    .line 321
    invoke-direct {v1, v10}, LJS0;-><init>(LCI0;)V

    .line 322
    .line 323
    .line 324
    iget-object v10, p0, LEd;->m:Lrd;

    .line 325
    .line 326
    iget-object v11, p0, LEd;->z:LCI0;

    .line 327
    .line 328
    iput-object v11, v10, Lrd;->B:LCI0;

    .line 329
    .line 330
    iput-object v1, v10, Lrd;->t:LJS0;

    .line 331
    .line 332
    new-instance v10, Landroid/util/SparseArray;

    .line 333
    .line 334
    invoke-direct {v10}, Landroid/util/SparseArray;-><init>()V

    .line 335
    .line 336
    .line 337
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 338
    .line 339
    .line 340
    instance-of v11, v6, Lk82;

    .line 341
    .line 342
    if-eqz v11, :cond_a

    .line 343
    .line 344
    const v11, 0x7f0e01e6

    .line 345
    .line 346
    .line 347
    goto :goto_5

    .line 348
    :cond_a
    const v11, 0x7f0e01e5

    .line 349
    .line 350
    .line 351
    :goto_5
    new-instance v13, LpD0;

    .line 352
    .line 353
    invoke-direct {v13, v11}, LpD0;-><init>(I)V

    .line 354
    .line 355
    .line 356
    new-instance v14, LBd;

    .line 357
    .line 358
    invoke-direct {v14, v2}, LBd;-><init>(I)V

    .line 359
    .line 360
    .line 361
    invoke-virtual {v1, v2, v13, v14}, LJS0;->a(ILDI0;LKo1;)V

    .line 362
    .line 363
    .line 364
    new-instance v2, LDd;

    .line 365
    .line 366
    invoke-direct {v2, v11}, LDd;-><init>(I)V

    .line 367
    .line 368
    .line 369
    new-instance v11, Lorg/chromium/chrome/browser/ui/appmenu/a;

    .line 370
    .line 371
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 372
    .line 373
    .line 374
    invoke-virtual {v1, v9, v2, v11}, LJS0;->a(ILDI0;LKo1;)V

    .line 375
    .line 376
    .line 377
    new-instance v2, LpD0;

    .line 378
    .line 379
    const v11, 0x7f0e0185

    .line 380
    .line 381
    .line 382
    invoke-direct {v2, v11}, LpD0;-><init>(I)V

    .line 383
    .line 384
    .line 385
    new-instance v11, LBd;

    .line 386
    .line 387
    invoke-direct {v11, v9}, LBd;-><init>(I)V

    .line 388
    .line 389
    .line 390
    const/4 v13, 0x2

    .line 391
    invoke-virtual {v1, v13, v2, v11}, LJS0;->a(ILDI0;LKo1;)V

    .line 392
    .line 393
    .line 394
    new-instance v2, LpD0;

    .line 395
    .line 396
    const v11, 0x7f0e0118

    .line 397
    .line 398
    .line 399
    invoke-direct {v2, v11}, LpD0;-><init>(I)V

    .line 400
    .line 401
    .line 402
    new-instance v11, LBd;

    .line 403
    .line 404
    invoke-direct {v11, v13}, LBd;-><init>(I)V

    .line 405
    .line 406
    .line 407
    invoke-virtual {v1, v12, v2, v11}, LJS0;->a(ILDI0;LKo1;)V

    .line 408
    .line 409
    .line 410
    new-instance v2, LAd;

    .line 411
    .line 412
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 413
    .line 414
    .line 415
    invoke-virtual {v10, v12, v2}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 416
    .line 417
    .line 418
    invoke-virtual {v6, v1, v10}, LPd;->p(LJS0;Landroid/util/SparseArray;)V

    .line 419
    .line 420
    .line 421
    new-instance v1, Landroid/graphics/Point;

    .line 422
    .line 423
    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 424
    .line 425
    .line 426
    invoke-virtual {v3, v1}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 427
    .line 428
    .line 429
    iget-object v1, p0, LEd;->x:Lorg/chromium/ui/base/WindowAndroid;

    .line 430
    .line 431
    invoke-virtual {v1}, Lorg/chromium/ui/base/WindowAndroid;->m()LXB0;

    .line 432
    .line 433
    .line 434
    move-result-object v1

    .line 435
    invoke-virtual {v1, v7}, LXB0;->d(Landroid/view/View;)Z

    .line 436
    .line 437
    .line 438
    move-result v2

    .line 439
    if-eqz v2, :cond_b

    .line 440
    .line 441
    new-instance v0, Lzd;

    .line 442
    .line 443
    move-object v3, v7

    .line 444
    move-object v2, v8

    .line 445
    move-object v6, v10

    .line 446
    move/from16 v7, p2

    .line 447
    .line 448
    move-object v8, v1

    .line 449
    move-object v1, p0

    .line 450
    invoke-direct/range {v0 .. v8}, Lzd;-><init>(LEd;Landroid/view/ContextThemeWrapper;Landroid/view/View;ZILandroid/util/SparseArray;ZLXB0;)V

    .line 451
    .line 452
    .line 453
    move-object v1, v0

    .line 454
    move-object v2, v3

    .line 455
    iput-object v1, p0, LEd;->B:Lzd;

    .line 456
    .line 457
    invoke-virtual {v8, v1}, LXB0;->a(LWB0;)V

    .line 458
    .line 459
    .line 460
    invoke-virtual {v8, v2}, LXB0;->c(Landroid/view/View;)V

    .line 461
    .line 462
    .line 463
    return v9

    .line 464
    :cond_b
    move v3, v4

    .line 465
    move-object v2, v7

    .line 466
    move-object v1, v8

    .line 467
    move-object v6, v10

    .line 468
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 469
    .line 470
    .line 471
    move-result-object v4

    .line 472
    iget-object v5, p0, LEd;->w:Lcx1;

    .line 473
    .line 474
    iget-object v5, v5, Lcx1;->n:Lsx1;

    .line 475
    .line 476
    invoke-virtual {v5}, Lsx1;->l()Landroid/graphics/Rect;

    .line 477
    .line 478
    .line 479
    move-result-object v5

    .line 480
    move-object v0, p0

    .line 481
    move/from16 v7, p2

    .line 482
    .line 483
    invoke-virtual/range {v0 .. v7}, LEd;->h(Landroid/view/ContextThemeWrapper;Landroid/view/View;ZLjava/lang/Integer;Landroid/graphics/Rect;Landroid/util/SparseArray;Z)V

    .line 484
    .line 485
    .line 486
    return v9

    .line 487
    :cond_c
    :goto_6
    return v2
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, LEd;->c()V

    .line 2
    .line 3
    .line 4
    return-void
.end method
