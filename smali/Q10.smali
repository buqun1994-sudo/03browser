.class public abstract LQ10;
.super Ljava/lang/Object;
.source "chromium-ChromePublic.apk-stable-720418400"


# direct methods
.method public static a(Lu10;I)I
    .locals 0

    .line 1
    int-to-float p1, p1

    .line 2
    iget p0, p0, Lu10;->f:F

    .line 3
    .line 4
    mul-float/2addr p1, p0

    .line 5
    const/high16 p0, 0x3f000000    # 0.5f

    .line 6
    .line 7
    add-float/2addr p1, p0

    .line 8
    float-to-int p0, p1

    .line 9
    return p0
.end method

.method public static b(Landroid/content/Context;)I
    .locals 3

    .line 1
    invoke-static {p0}, Lu10;->a(Landroid/content/Context;)Lu10;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 6
    .line 7
    const/16 v2, 0x1e

    .line 8
    .line 9
    if-lt v1, v2, :cond_1

    .line 10
    .line 11
    if-lt v1, v2, :cond_0

    .line 12
    .line 13
    const/16 v2, 0x21

    .line 14
    .line 15
    if-ge v1, v2, :cond_0

    .line 16
    .line 17
    move-object v1, v0

    .line 18
    check-cast v1, Lhh1;

    .line 19
    .line 20
    iget-object v1, v1, Lhh1;->v:Landroid/content/Context;

    .line 21
    .line 22
    if-eqz v1, :cond_0

    .line 23
    .line 24
    move-object p0, v1

    .line 25
    :cond_0
    const-string v1, "window"

    .line 26
    .line 27
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    check-cast p0, Landroid/view/WindowManager;

    .line 32
    .line 33
    invoke-static {p0}, LP10;->b(Landroid/view/WindowManager;)Landroid/view/WindowMetrics;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    invoke-static {p0}, Lyj2;->a(Landroid/view/WindowMetrics;)Landroid/graphics/Rect;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    iget v1, p0, Landroid/graphics/Rect;->right:I

    .line 42
    .line 43
    iget v2, p0, Landroid/graphics/Rect;->left:I

    .line 44
    .line 45
    sub-int/2addr v1, v2

    .line 46
    iget v2, p0, Landroid/graphics/Rect;->bottom:I

    .line 47
    .line 48
    iget p0, p0, Landroid/graphics/Rect;->top:I

    .line 49
    .line 50
    sub-int/2addr v2, p0

    .line 51
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    .line 52
    .line 53
    .line 54
    move-result p0

    .line 55
    invoke-static {v0, p0}, LQ10;->g(Lu10;I)I

    .line 56
    .line 57
    .line 58
    move-result p0

    .line 59
    return p0

    .line 60
    :cond_1
    iget-object p0, v0, Lu10;->d:Landroid/graphics/Rect;

    .line 61
    .line 62
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    .line 63
    .line 64
    .line 65
    move-result p0

    .line 66
    iget-object v1, v0, Lu10;->d:Landroid/graphics/Rect;

    .line 67
    .line 68
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    .line 69
    .line 70
    .line 71
    move-result v1

    .line 72
    if-ge p0, v1, :cond_2

    .line 73
    .line 74
    goto :goto_0

    .line 75
    :cond_2
    move p0, v1

    .line 76
    :goto_0
    invoke-static {v0, p0}, LQ10;->g(Lu10;I)I

    .line 77
    .line 78
    .line 79
    move-result p0

    .line 80
    return p0
.end method

.method public static c(Landroid/content/Context;)F
    .locals 3

    .line 1
    new-instance v0, Landroid/util/TypedValue;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    const v1, 0x7f0800a7

    .line 11
    .line 12
    .line 13
    const/4 v2, 0x1

    .line 14
    invoke-virtual {p0, v1, v0, v2}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    .line 15
    .line 16
    .line 17
    sget-object p0, LKI;->d:LKI;

    .line 18
    .line 19
    const-string v1, "clamp-automotive-scale-up"

    .line 20
    .line 21
    invoke-virtual {p0, v1}, LKI;->c(Ljava/lang/String;)Z

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    if-eqz v2, :cond_0

    .line 26
    .line 27
    invoke-virtual {p0, v1}, LKI;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    :try_start_0
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 32
    .line 33
    .line 34
    move-result p0

    .line 35
    invoke-virtual {v0}, Landroid/util/TypedValue;->getFloat()F

    .line 36
    .line 37
    .line 38
    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    cmpg-float v1, p0, v1

    .line 40
    .line 41
    if-gez v1, :cond_0

    .line 42
    .line 43
    const v1, 0x3fa00000    # 1.25f
    mul-float/2addr p0, v1
    return p0

    .line 44
    :catch_0
    :cond_0
    invoke-virtual {v0}, Landroid/util/TypedValue;->getFloat()F

    .line 45
    .line 46
    .line 47
    move-result p0

    const v1, 0x3fa00000    # 1.25f
    mul-float/2addr p0, v1
    return p0
.end method

.method public static d(Landroid/content/Context;I)I
    .locals 0

    .line 1
    invoke-static {p0}, LQ10;->c(Landroid/content/Context;)F

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    int-to-float p1, p1

    .line 6
    mul-float/2addr p1, p0

    .line 7
    float-to-int p0, p1

    .line 8
    int-to-float p0, p0

    .line 9
    const/high16 p1, 0x41a00000    # 20.0f

    .line 10
    .line 11
    div-float/2addr p0, p1

    .line 12
    float-to-double p0, p0

    .line 13
    invoke-static {p0, p1}, Ljava/lang/Math;->ceil(D)D

    .line 14
    .line 15
    .line 16
    move-result-wide p0

    .line 17
    double-to-int p0, p0

    .line 18
    mul-int/lit8 p0, p0, 0x14

    .line 19
    .line 20
    return p0
.end method

.method public static e(Landroid/content/Context;I)I
    .locals 3

    .line 1
    new-instance v0, Landroid/util/TypedValue;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    const v1, 0x7f080ad8

    .line 11
    .line 12
    .line 13
    const/4 v2, 0x1

    .line 14
    invoke-virtual {p0, v1, v0, v2}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0}, Landroid/util/TypedValue;->getFloat()F

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    int-to-float p1, p1

    .line 22
    mul-float/2addr p1, p0

    .line 23
    float-to-int p0, p1

    .line 24
    int-to-float p0, p0

    .line 25
    const/high16 p1, 0x41200000    # 10.0f

    .line 26
    .line 27
    div-float/2addr p0, p1

    .line 28
    float-to-double p0, p0

    .line 29
    invoke-static {p0, p1}, Ljava/lang/Math;->ceil(D)D

    .line 30
    .line 31
    .line 32
    move-result-wide p0

    .line 33
    double-to-int p0, p0

    .line 34
    mul-int/lit8 p0, p0, 0xa

    .line 35
    .line 36
    return p0
.end method

.method public static f()Z
    .locals 1

    .line 1
    sget-object v0, Lvx;->a:Lorg/chromium/base/BuildInfo;

    .line 2
    .line 3
    iget-boolean v0, v0, Lorg/chromium/base/BuildInfo;->i:Z

    .line 4
    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    invoke-static {}, Lpy2;->a()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 v0, 0x0

    .line 15
    return v0

    .line 16
    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 17
    return v0
.end method

.method public static g(Lu10;I)I
    .locals 0

    .line 1
    int-to-float p1, p1

    .line 2
    iget p0, p0, Lu10;->f:F

    .line 3
    .line 4
    div-float/2addr p1, p0

    .line 5
    const/high16 p0, 0x3f000000    # 0.5f

    .line 6
    .line 7
    add-float/2addr p1, p0

    .line 8
    float-to-int p0, p1

    .line 9
    return p0
.end method

.method public static h(Landroid/content/Context;Landroid/util/DisplayMetrics;ILandroid/content/res/Configuration;)V
    .locals 5

    .line 1
    int-to-float v0, p2

    .line 2
    iget v1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    .line 3
    .line 4
    int-to-float v1, v1

    .line 5
    div-float/2addr v0, v1

    .line 6
    iget v1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 7
    .line 8
    iget v2, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 9
    .line 10
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 11
    .line 12
    const/16 v4, 0x1e

    .line 13
    .line 14
    if-lt v3, v4, :cond_0

    .line 15
    .line 16
    const-string v3, "window"

    .line 17
    .line 18
    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    check-cast p0, Landroid/view/WindowManager;

    .line 23
    .line 24
    invoke-static {p0}, Lyj2;->b(Landroid/view/WindowManager;)Landroid/view/WindowMetrics;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-static {p0}, LYR;->a(Landroid/view/WindowMetrics;)Landroid/view/WindowInsets;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    invoke-static {}, LP10;->a()I

    .line 33
    .line 34
    .line 35
    move-result v3

    .line 36
    invoke-static {p0, v3}, Lnx2;->g(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-static {p0}, LJ40;->e(Landroid/graphics/Insets;)I

    .line 41
    .line 42
    .line 43
    move-result v3

    .line 44
    sub-int/2addr v2, v3

    .line 45
    invoke-static {p0}, LJ40;->g(Landroid/graphics/Insets;)I

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    sub-int/2addr v2, v3

    .line 50
    invoke-static {p0}, LJ40;->a(Landroid/graphics/Insets;)I

    .line 51
    .line 52
    .line 53
    move-result v3

    .line 54
    sub-int/2addr v1, v3

    .line 55
    invoke-static {p0}, LJ40;->f(Landroid/graphics/Insets;)I

    .line 56
    .line 57
    .line 58
    move-result p0

    .line 59
    sub-int/2addr v1, p0

    .line 60
    :cond_0
    iput p2, p3, Landroid/content/res/Configuration;->densityDpi:I

    .line 61
    .line 62
    int-to-float p0, v1

    .line 63
    iget p2, p1, Landroid/util/DisplayMetrics;->density:F

    .line 64
    .line 65
    mul-float/2addr p2, v0

    .line 66
    div-float/2addr p0, p2

    .line 67
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    .line 68
    .line 69
    .line 70
    move-result p0

    .line 71
    iput p0, p3, Landroid/content/res/Configuration;->screenWidthDp:I

    .line 72
    .line 73
    int-to-float p0, v2

    .line 74
    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    .line 75
    .line 76
    mul-float/2addr p1, v0

    .line 77
    div-float/2addr p0, p1

    .line 78
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    .line 79
    .line 80
    .line 81
    move-result p0

    .line 82
    iput p0, p3, Landroid/content/res/Configuration;->screenHeightDp:I

    .line 83
    .line 84
    iget p1, p3, Landroid/content/res/Configuration;->screenWidthDp:I

    .line 85
    .line 86
    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    .line 87
    .line 88
    .line 89
    move-result p0

    .line 90
    iput p0, p3, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    .line 91
    .line 92
    return-void
.end method

.method public static i(ILandroid/util/DisplayMetrics;)V
    .locals 2

    .line 1
    int-to-float v0, p0

    .line 2
    iget v1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    .line 3
    .line 4
    int-to-float v1, v1

    .line 5
    div-float/2addr v0, v1

    .line 6
    iget v1, p1, Landroid/util/DisplayMetrics;->density:F

    .line 7
    .line 8
    mul-float/2addr v1, v0

    .line 9
    iput v1, p1, Landroid/util/DisplayMetrics;->density:F

    .line 10
    .line 11
    iput p0, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    .line 12
    .line 13
    iget p0, p1, Landroid/util/DisplayMetrics;->xdpi:F

    .line 14
    .line 15
    mul-float/2addr p0, v0

    .line 16
    iput p0, p1, Landroid/util/DisplayMetrics;->xdpi:F

    .line 17
    .line 18
    iget p0, p1, Landroid/util/DisplayMetrics;->ydpi:F

    .line 19
    .line 20
    mul-float/2addr p0, v0

    .line 21
    iput p0, p1, Landroid/util/DisplayMetrics;->ydpi:F

    .line 22
    .line 23
    return-void
.end method
