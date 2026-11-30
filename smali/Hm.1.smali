.class public final LHm;
.super Ljava/lang/Object;
.source "chromium-ChromePublic.apk-stable-720418400"


# instance fields
.field public final a:LDm;

.field public final b:Landroid/os/Handler;

.field public final c:Landroid/view/View;

.field public final d:LKi0;

.field public final e:Llh2;

.field public final f:Lln;

.field public final g:Landroidx/appcompat/widget/Toolbar;

.field public h:Lp60;

.field public final i:Landroid/view/animation/Animation;

.field public final j:Landroid/view/animation/Animation;

.field public k:Z

.field public l:Z

.field public m:LFm;


# direct methods
.method public constructor <init>(LhC;Landroid/widget/FrameLayout;LKi0;Llh2;Lln;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, LDm;

    .line 5
    .line 6
    invoke-direct {v0, p0}, LDm;-><init>(LHm;)V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, LHm;->a:LDm;

    .line 10
    .line 11
    new-instance v0, Landroid/os/Handler;

    .line 12
    .line 13
    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, LHm;->b:Landroid/os/Handler;

    .line 17
    .line 18
    new-instance v0, LEm;

    .line 19
    .line 20
    invoke-direct {v0, p0}, LEm;-><init>(LHm;)V

    .line 21
    .line 22
    .line 23
    new-instance v1, LFm;

    .line 24
    .line 25
    invoke-direct {v1, p0}, LFm;-><init>(LHm;)V

    .line 26
    .line 27
    .line 28
    iput-object v1, p0, LHm;->m:LFm;

    .line 29
    .line 30
    iput-object p3, p0, LHm;->d:LKi0;

    .line 31
    .line 32
    iput-object p4, p0, LHm;->e:Llh2;

    .line 33
    .line 34
    iput-object p5, p0, LHm;->f:Lln;

    .line 35
    .line 36
    new-instance p4, Lp60;

    .line 37
    .line 38
    invoke-direct {p4, p1, v0}, Lp60;-><init>(Landroid/content/Context;LEm;)V

    .line 39
    .line 40
    .line 41
    iput-object p4, p0, LHm;->h:Lp60;

    .line 42
    .line 43
    iget-object p4, p0, LHm;->m:LFm;

    .line 44
    .line 45
    invoke-virtual {p3, p4}, LKi0;->a(LNi0;)V

    .line 46
    .line 47
    .line 48
    const p3, 0x7f010143

    .line 49
    .line 50
    .line 51
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 52
    .line 53
    .line 54
    move-result-object p3

    .line 55
    iput-object p3, p0, LHm;->c:Landroid/view/View;

    .line 56
    .line 57
    invoke-static {p1}, LIm;->c(Landroid/content/Context;)Z

    .line 58
    .line 59
    .line 60
    move-result p3

    iget-object v0, p0, LHm;->c:Landroid/view/View;
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    const p4, 0x7f010136

    .line 62
    .line 63
    .line 64
    invoke-virtual {p2, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    check-cast p2, Landroid/view/ViewStub;

    .line 69
    .line 70
    invoke-virtual {p2}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 71
    .line 72
    .line 73
    move-result-object p2

    .line 74
    check-cast p2, Landroidx/appcompat/widget/Toolbar;

    .line 75
    .line 76
    iput-object p2, p0, LHm;->g:Landroidx/appcompat/widget/Toolbar;

    .line 77
    .line 78
    new-instance p4, LCm;

    .line 79
    .line 80
    invoke-direct {p4, p0}, LCm;-><init>(LHm;)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {p2, p4}, Landroidx/appcompat/widget/Toolbar;->D(Landroid/view/View$OnClickListener;)V

    .line 84
    .line 85
    .line 86
    if-eqz p3, :cond_0

    .line 87
    .line 88
    const p2, 0x7f020054

    .line 89
    .line 90
    .line 91
    goto :goto_0

    .line 92
    :cond_0
    const p2, 0x7f020053

    .line 93
    .line 94
    .line 95
    :goto_0
    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    .line 96
    .line 97
    .line 98
    move-result-object p2

    .line 99
    iput-object p2, p0, LHm;->i:Landroid/view/animation/Animation;

    .line 100
    .line 101
    new-instance p4, LGm;

    .line 102
    .line 103
    const/4 p5, 0x0

    .line 104
    invoke-direct {p4, p0, p5}, LGm;-><init>(LHm;I)V

    .line 105
    .line 106
    .line 107
    invoke-virtual {p2, p4}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 108
    .line 109
    .line 110
    if-eqz p3, :cond_1

    .line 111
    .line 112
    const p2, 0x7f020059

    .line 113
    .line 114
    .line 115
    goto :goto_1

    .line 116
    :cond_1
    const p2, 0x7f020058

    .line 117
    .line 118
    .line 119
    :goto_1
    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    iput-object p1, p0, LHm;->j:Landroid/view/animation/Animation;

    .line 124
    .line 125
    new-instance p2, LGm;

    .line 126
    .line 127
    const/4 p3, 0x1

    .line 128
    invoke-direct {p2, p0, p3}, LGm;-><init>(LHm;I)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {p1, p2}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 132
    .line 133
    .line 134
    return-void
.end method
