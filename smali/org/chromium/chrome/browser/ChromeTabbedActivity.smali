.class public Lorg/chromium/chrome/browser/ChromeTabbedActivity;
.super LhC;
.source "chromium-ChromePublic.apk-stable-720418400"


# static fields
.field public static final C2:Ljava/util/Set;


# instance fields
.field public final A1:LT31;

.field public A2:LUl0;

.field public final B1:LT31;

.field public B2:Lhf;

.field public final C1:LxF;

.field public final D1:LcF;

.field public final E1:Ll82;

.field public final F1:LQB1;

.field public final G1:LQB1;

.field public final H1:LT31;

.field public final I1:LTI0;

.field public final J1:Ljd;

.field public K1:LfU0;

.field public L1:LWl2;

.field public M1:LYC0;

.field public N1:Landroid/view/ViewGroup;

.field public O1:Lorg/chromium/chrome/browser/toolbar/top/ToolbarControlContainer;

.field public P1:Lr82;

.field public Q1:LM32;

.field public R1:LBF;

.field public S1:LCF;

.field public T1:LyF;

.field public U1:Lsn0;

.field public V1:Lfm2;

.field public W1:Z

.field public X1:Lorg/chromium/chrome/browser/locale/LocaleManager;

.field public Y1:LfF;

.field public Z1:Lorg/chromium/chrome/browser/compositor/CompositorViewHolder;

.field public a2:Z

.field public b2:Z

.field public c2:LzD;

.field public d2:Ljava/lang/Boolean;

.field public e2:LYz0;

.field public f2:Z

.field public g2:LeE;

.field public h2:Lgq0;

.field public i2:LgF;

.field public j2:LG11;

.field public k2:Lyy;

.field public l2:Ln82;

.field public m2:LMr1;

.field public n2:LOR0;

.field public o2:LYo0;

.field public p2:I

.field public q2:I

.field public r2:Ljava/lang/String;

.field public s2:LK50;

.field public t2:J

.field public final u1:Lz32;

.field public u2:J

.field public final v1:LT31;

.field public v2:Lp40;

.field public final w1:LjP1;

.field public w2:Loy2;

.field public final x1:LT31;

.field public x2:Lorg/chromium/chrome/browser/cookies/CookiesFetcher;

.field public final y1:LT31;

.field public y2:LZZ1;

.field public final z1:LT31;

.field public z2:LBS1;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1
    const-class v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-class v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity2;

    .line 8
    .line 9
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    const-string v2, "com.google.android.apps.chrome.Main"

    .line 14
    .line 15
    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    new-instance v1, Ljava/util/HashSet;

    .line 20
    .line 21
    const/4 v2, 0x3

    .line 22
    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    .line 23
    .line 24
    .line 25
    const/4 v3, 0x0

    .line 26
    :goto_0
    if-ge v3, v2, :cond_1

    .line 27
    .line 28
    aget-object v4, v0, v3

    .line 29
    .line 30
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result v5

    .line 37
    if-eqz v5, :cond_0

    .line 38
    .line 39
    add-int/lit8 v3, v3, 0x1

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 43
    .line 44
    const-string v1, "duplicate element: "

    .line 45
    .line 46
    invoke-static {v4, v1}, Lxk0;->a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    throw v0

    .line 54
    :cond_1
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    sput-object v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->C2:Ljava/util/Set;

    .line 59
    .line 60
    return-void
.end method

.method public constructor <init>()V
    .locals 11

    .line 1
    invoke-direct {p0}, LhC;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lz32;

    .line 5
    .line 6
    invoke-direct {v0, p0}, Lz32;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->u1:Lz32;

    .line 10
    .line 11
    new-instance v0, LT31;

    .line 12
    .line 13
    invoke-direct {v0}, LT31;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->v1:LT31;

    .line 17
    .line 18
    new-instance v0, LjP1;

    .line 19
    .line 20
    sget-object v1, LjP1;->q:Lrm2;

    .line 21
    .line 22
    invoke-direct {v0, v1}, Lsm2;-><init>(Lrm2;)V

    .line 23
    .line 24
    .line 25
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->w1:LjP1;

    .line 26
    .line 27
    new-instance v0, LT31;

    .line 28
    .line 29
    invoke-direct {v0}, LT31;-><init>()V

    .line 30
    .line 31
    .line 32
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->x1:LT31;

    .line 33
    .line 34
    new-instance v0, LT31;

    .line 35
    .line 36
    invoke-direct {v0}, LT31;-><init>()V

    .line 37
    .line 38
    .line 39
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->y1:LT31;

    .line 40
    .line 41
    new-instance v0, LT31;

    .line 42
    .line 43
    invoke-direct {v0}, LT31;-><init>()V

    .line 44
    .line 45
    .line 46
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->z1:LT31;

    .line 47
    .line 48
    new-instance v0, LT31;

    .line 49
    .line 50
    invoke-direct {v0}, LT31;-><init>()V

    .line 51
    .line 52
    .line 53
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->A1:LT31;

    .line 54
    .line 55
    new-instance v0, LT31;

    .line 56
    .line 57
    invoke-direct {v0}, LT31;-><init>()V

    .line 58
    .line 59
    .line 60
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->B1:LT31;

    .line 61
    .line 62
    new-instance v0, LxF;

    .line 63
    .line 64
    invoke-direct {v0, p0}, LxF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V

    .line 65
    .line 66
    .line 67
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->C1:LxF;

    .line 68
    .line 69
    new-instance v0, LcF;

    .line 70
    .line 71
    const/4 v1, 0x0

    .line 72
    invoke-direct {v0, p0, v1}, LcF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 73
    .line 74
    .line 75
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->D1:LcF;

    .line 76
    .line 77
    new-instance v0, Ll82;

    .line 78
    .line 79
    new-instance v1, LdF;

    .line 80
    .line 81
    invoke-direct {v1, p0}, LdF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V

    .line 82
    .line 83
    .line 84
    invoke-static {}, LrU0;->m()Z

    .line 85
    .line 86
    .line 87
    move-result v2

    .line 88
    xor-int/lit8 v2, v2, 0x1

    .line 89
    .line 90
    invoke-direct {v0, v1, v2}, Ll82;-><init>(LdF;Z)V

    .line 91
    .line 92
    .line 93
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->E1:Ll82;

    .line 94
    .line 95
    new-instance v0, LQB1;

    .line 96
    .line 97
    const/4 v1, 0x5

    .line 98
    invoke-direct {v0, p0, v1}, LQB1;-><init>(Landroid/content/Context;I)V

    .line 99
    .line 100
    .line 101
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->F1:LQB1;

    .line 102
    .line 103
    new-instance v0, LQB1;

    .line 104
    .line 105
    const/4 v1, 0x4

    .line 106
    invoke-direct {v0, p0, v1}, LQB1;-><init>(Landroid/content/Context;I)V

    .line 107
    .line 108
    .line 109
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->G1:LQB1;

    .line 110
    .line 111
    new-instance v0, LT31;

    .line 112
    .line 113
    invoke-direct {v0}, LT31;-><init>()V

    .line 114
    .line 115
    .line 116
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->H1:LT31;

    .line 117
    .line 118
    new-instance v0, Lyy;

    .line 119
    .line 120
    invoke-direct {v0}, Lyy;-><init>()V

    .line 121
    .line 122
    .line 123
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->k2:Lyy;

    .line 124
    .line 125
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 126
    .line 127
    .line 128
    move-result-wide v0

    .line 129
    iput-wide v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->t2:J

    .line 130
    .line 131
    new-instance v0, LTI0;

    .line 132
    .line 133
    invoke-direct {v0}, LTI0;-><init>()V

    .line 134
    .line 135
    .line 136
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->I1:LTI0;

    .line 137
    .line 138
    new-instance v1, Ljd;

    .line 139
    .line 140
    iget-object v2, p0, Lwg;->W:Lt4;

    .line 141
    .line 142
    new-instance v3, LeF;

    .line 143
    .line 144
    const/4 v0, 0x0

    .line 145
    invoke-direct {v3, p0, v0}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 146
    .line 147
    .line 148
    new-instance v4, LeF;

    .line 149
    .line 150
    const/4 v0, 0x1

    .line 151
    invoke-direct {v4, p0, v0}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 152
    .line 153
    .line 154
    new-instance v5, LeF;

    .line 155
    .line 156
    const/4 v0, 0x2

    .line 157
    invoke-direct {v5, p0, v0}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 158
    .line 159
    .line 160
    new-instance v6, LeF;

    .line 161
    .line 162
    const/4 v0, 0x3

    .line 163
    invoke-direct {v6, p0, v0}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 164
    .line 165
    .line 166
    iget-object v7, p0, LhC;->x0:LW32;

    .line 167
    .line 168
    new-instance v8, LOu0;

    .line 169
    .line 170
    new-instance v0, LeF;

    .line 171
    .line 172
    const/4 v9, 0x4

    .line 173
    invoke-direct {v0, p0, v9}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 174
    .line 175
    .line 176
    iget-object v9, p0, LhC;->u0:LX32;

    .line 177
    .line 178
    sget-object v10, LEF;->a:LbG;

    .line 179
    .line 180
    invoke-direct {v8, v0, v9, v10}, LOu0;-><init>(LeF;LX32;LbG;)V

    .line 181
    .line 182
    .line 183
    invoke-direct/range {v1 .. v8}, Ljd;-><init>(Lt4;LeF;LeF;LeF;LeF;LE11;LOu0;)V

    .line 184
    .line 185
    .line 186
    iput-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->J1:Ljd;

    .line 187
    .line 188
    return-void
.end method

.method public static I2()Z
    .locals 1

    .line 1
    invoke-static {}, LFH;->b()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-static {}, LuL1;->a()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    const/4 v0, 0x1

    .line 14
    return v0

    .line 15
    :cond_0
    const/4 v0, 0x0

    .line 16
    return v0
.end method

.method public static x2(Lorg/chromium/chrome/browser/ChromeTabbedActivity;)Ln82;
    .locals 28

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->l2:Ln82;

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    new-instance v0, Ln82;

    .line 8
    .line 9
    iget-object v2, v1, LhC;->G0:Lsx1;

    .line 10
    .line 11
    invoke-virtual {v2}, Lsx1;->k()LLJ;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    iget-object v3, v1, LhC;->s0:LqH1;

    .line 16
    .line 17
    iget-object v4, v1, LhC;->G0:Lsx1;

    .line 18
    .line 19
    iget-object v5, v4, Lsx1;->F0:LT31;

    .line 20
    .line 21
    move-object v6, v4

    .line 22
    check-cast v6, Le92;

    .line 23
    .line 24
    move-object v7, v5

    .line 25
    new-instance v5, LfF;

    .line 26
    .line 27
    const/16 v8, 0x10

    .line 28
    .line 29
    invoke-direct {v5, v6, v8}, LfF;-><init>(Lsd;I)V

    .line 30
    .line 31
    .line 32
    iget-object v6, v4, Lsx1;->L:Lorg/chromium/components/browser_ui/bottomsheet/l;

    .line 33
    .line 34
    invoke-virtual {v1}, LhC;->a2()LOw;

    .line 35
    .line 36
    .line 37
    move-result-object v8

    .line 38
    invoke-virtual {v1}, LhC;->a2()LOw;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    iget-object v9, v4, LOw;->J:LKi0;

    .line 43
    .line 44
    iget-object v11, v1, LhC;->u0:LX32;

    .line 45
    .line 46
    iget-object v12, v1, LhC;->B0:LG11;

    .line 47
    .line 48
    iget-object v13, v1, LDC;->M:LG11;

    .line 49
    .line 50
    new-instance v14, LeF;

    .line 51
    .line 52
    const/16 v4, 0xa

    .line 53
    .line 54
    invoke-direct {v14, v1, v4}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v1}, LhC;->a2()LOw;

    .line 58
    .line 59
    .line 60
    move-result-object v15

    .line 61
    iget-object v4, v1, LhC;->D0:La5;

    .line 62
    .line 63
    iget-object v10, v1, Lwg;->W:Lt4;

    .line 64
    .line 65
    move-object/from16 v16, v0

    .line 66
    .line 67
    iget-object v0, v1, Lwg;->d0:Lg5;

    .line 68
    .line 69
    move-object/from16 v18, v0

    .line 70
    .line 71
    iget-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->e2:LYz0;

    .line 72
    .line 73
    move-object/from16 v19, v0

    .line 74
    .line 75
    iget-object v0, v1, LhC;->G0:Lsx1;

    .line 76
    .line 77
    iget-object v0, v0, Lsx1;->I:LLf2;

    .line 78
    .line 79
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-object/from16 v17, v2

    .line 83
    .line 84
    new-instance v2, LjF;

    .line 85
    .line 86
    move-object/from16 v20, v3

    .line 87
    .line 88
    const/4 v3, 0x2

    .line 89
    invoke-direct {v2, v3, v0}, LjF;-><init>(ILjava/lang/Object;)V

    .line 90
    .line 91
    .line 92
    iget-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->o2:LYo0;

    .line 93
    .line 94
    iget-object v3, v1, LhC;->K0:LG11;

    .line 95
    .line 96
    move-object/from16 v21, v0

    .line 97
    .line 98
    iget-object v0, v1, LhC;->G0:Lsx1;

    .line 99
    .line 100
    iget-object v0, v0, Lsx1;->I:LLf2;

    .line 101
    .line 102
    iget-object v0, v0, LLf2;->R0:LG11;

    .line 103
    .line 104
    move-object/from16 v23, v0

    .line 105
    .line 106
    iget-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->B1:LT31;

    .line 107
    .line 108
    move-object/from16 v24, v0

    .line 109
    .line 110
    iget-object v0, v1, LhC;->q0:LG11;

    .line 111
    .line 112
    move-object/from16 v25, v0

    .line 113
    .line 114
    iget-object v0, v1, LhC;->Y0:LeP1;

    .line 115
    .line 116
    move-object/from16 v26, v0

    .line 117
    .line 118
    iget-object v0, v1, LhC;->A0:LG11;

    .line 119
    .line 120
    move-object/from16 v27, v0

    .line 121
    .line 122
    move-object/from16 v0, v16

    .line 123
    .line 124
    move-object/from16 v16, v4

    .line 125
    .line 126
    move-object v4, v7

    .line 127
    move-object/from16 v7, p0

    .line 128
    .line 129
    move-object/from16 v22, v3

    .line 130
    .line 131
    move-object/from16 v3, v20

    .line 132
    .line 133
    move-object/from16 v20, v2

    .line 134
    .line 135
    move-object/from16 v2, v17

    .line 136
    .line 137
    move-object/from16 v17, v10

    .line 138
    .line 139
    move-object/from16 v10, p0

    .line 140
    .line 141
    invoke-direct/range {v0 .. v27}, Ln82;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;LLJ;LqH1;LT31;LfF;Lorg/chromium/components/browser_ui/bottomsheet/l;Lorg/chromium/chrome/browser/ChromeTabbedActivity;LOw;LKi0;Lorg/chromium/chrome/browser/ChromeTabbedActivity;LX32;LG11;LG11;LeF;LOw;LVS1;Lt4;Lorg/chromium/ui/base/WindowAndroid;LYz0;LjF;LYo0;LG11;LG11;LT31;LG11;LeP1;LG11;)V

    .line 142
    .line 143
    .line 144
    iput-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->l2:Ln82;

    .line 145
    .line 146
    :cond_0
    iget-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->l2:Ln82;

    .line 147
    .line 148
    return-object v0
.end method

.method public static y2(Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-super {p0, v0}, LhC;->I(Z)LlW1;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    check-cast p0, LVE;

    .line 7
    .line 8
    const-string v0, "chrome-native://newtab/"

    .line 9
    .line 10
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    const-string v1, "origin"

    .line 19
    .line 20
    const-string v2, "web-feed"

    .line 21
    .line 22
    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    const/4 v1, 0x2

    .line 34
    invoke-virtual {p0, v1, v0}, LVE;->i(ILjava/lang/String;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 35
    .line 36
    .line 37
    return-void
.end method

.method public static z2(Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V
    .locals 6

    .line 1
    invoke-virtual {p0}, Lwg;->q()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_6

    .line 6
    .line 7
    iget-object v0, p0, Lwg;->W:Lt4;

    .line 8
    .line 9
    const-string v1, "#createInitialTab executed."

    .line 10
    .line 11
    const-string v2, "cr_ChromeTabbedActivity"

    .line 12
    .line 13
    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    const/4 v1, 0x0

    .line 17
    iput-boolean v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->b2:Z

    .line 18
    .line 19
    invoke-static {}, Lap0;->d()Lap0;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    invoke-static {}, Lap0;->b()Lorg/chromium/url/GURL;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    iget-object v3, v2, Lorg/chromium/url/GURL;->a:Ljava/lang/String;

    .line 31
    .line 32
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    .line 33
    .line 34
    .line 35
    move-result v3

    .line 36
    const-string v4, "chrome-native://newtab/"

    .line 37
    .line 38
    if-eqz v3, :cond_0

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_0
    invoke-static {v2}, LOn2;->i(Lorg/chromium/url/GURL;)Z

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    if-eqz v3, :cond_1

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_1
    invoke-virtual {v2}, Lorg/chromium/url/GURL;->j()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    :goto_0
    invoke-super {p0, v1}, LhC;->I(Z)LlW1;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    check-cast v2, LVE;

    .line 57
    .line 58
    const/16 v3, 0xb

    .line 59
    .line 60
    invoke-virtual {v2, v3, v4}, LVE;->i(ILjava/lang/String;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 61
    .line 62
    .line 63
    invoke-static {}, Lorg/chromium/chrome/browser/partnercustomizations/PartnerBrowserCustomizations;->a()Lorg/chromium/chrome/browser/partnercustomizations/PartnerBrowserCustomizations;

    .line 64
    .line 65
    .line 66
    move-result-object v2

    .line 67
    new-instance v3, LpF;

    .line 68
    .line 69
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 70
    .line 71
    .line 72
    iget-object v5, v2, Lorg/chromium/chrome/browser/partnercustomizations/PartnerBrowserCustomizations;->b:Lh91;

    .line 73
    .line 74
    if-eqz v5, :cond_3

    .line 75
    .line 76
    invoke-virtual {v2}, Lorg/chromium/chrome/browser/partnercustomizations/PartnerBrowserCustomizations;->c()Z

    .line 77
    .line 78
    .line 79
    move-result v2

    .line 80
    iput-object v0, v5, Lh91;->g:Lt4;

    .line 81
    .line 82
    iput-object v3, v5, Lh91;->f:LpF;

    .line 83
    .line 84
    iget-object v3, v5, Lh91;->d:Ljava/lang/Boolean;

    .line 85
    .line 86
    if-eqz v3, :cond_2

    .line 87
    .line 88
    const-string v2, "Multiple initial Tabs being created, e.g. multi-instance."

    .line 89
    .line 90
    const-string v3, "cr_PartnerCustUma"

    .line 91
    .line 92
    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    .line 94
    .line 95
    goto :goto_1

    .line 96
    :cond_2
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 97
    .line 98
    .line 99
    move-result-object v2

    .line 100
    iput-object v2, v5, Lh91;->d:Ljava/lang/Boolean;

    .line 101
    .line 102
    iput-object v4, v5, Lh91;->e:Ljava/lang/String;

    .line 103
    .line 104
    invoke-virtual {v5}, Lh91;->b()V

    .line 105
    .line 106
    .line 107
    :cond_3
    :goto_1
    iget v0, v0, Lt4;->n:I

    .line 108
    .line 109
    const/4 v2, 0x2

    .line 110
    if-eq v0, v2, :cond_4

    .line 111
    .line 112
    const/4 v2, 0x3

    .line 113
    if-ne v0, v2, :cond_5

    .line 114
    .line 115
    :cond_4
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->U2()V

    .line 116
    .line 117
    .line 118
    :cond_5
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->J1:Ljd;

    .line 119
    .line 120
    iput-boolean v1, v0, Ljd;->j:Z

    .line 121
    .line 122
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->O2()V

    .line 123
    .line 124
    .line 125
    :cond_6
    return-void
.end method


# virtual methods
.method public final A0(LQC0;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    instance-of p1, p1, LxP1;

    .line 5
    .line 6
    if-nez p1, :cond_0

    .line 7
    .line 8
    iget-object p1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 9
    .line 10
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    :cond_0
    return-void
.end method

.method public final A2(Lorg/chromium/chrome/browser/tab/Tab;)Z
    .locals 4

    .line 1
    invoke-interface {p1}, Lorg/chromium/chrome/browser/tab/Tab;->isInitialized()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_3

    .line 7
    .line 8
    invoke-interface {p1}, Lorg/chromium/chrome/browser/tab/Tab;->v()Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-nez v0, :cond_3

    .line 13
    .line 14
    invoke-interface {p1}, Lorg/chromium/chrome/browser/tab/Tab;->isDestroyed()Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 22
    .line 23
    invoke-interface {p1}, Lorg/chromium/chrome/browser/tab/Tab;->d()Z

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    invoke-virtual {v0, v2}, LM32;->i(Z)Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    const/4 v2, 0x1

    .line 32
    new-array v3, v2, [Lorg/chromium/chrome/browser/tab/Tab;

    .line 33
    .line 34
    aput-object p1, v3, v1

    .line 35
    .line 36
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 37
    .line 38
    .line 39
    move-result-object v3

    .line 40
    invoke-static {v0, v3}, LRU;->a(Lorg/chromium/chrome/browser/tabmodel/TabModel;Ljava/util/List;)LQU;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    iget-object v0, v0, LQU;->b:Ljava/util/ArrayList;

    .line 45
    .line 46
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 47
    .line 48
    .line 49
    move-result v0

    .line 50
    if-nez v0, :cond_1

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_1
    invoke-interface {p1}, Lorg/chromium/chrome/browser/tab/Tab;->getLaunchType()I

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    if-eqz v0, :cond_2

    .line 58
    .line 59
    if-eq v0, v2, :cond_2

    .line 60
    .line 61
    const/16 v3, 0x12

    .line 62
    .line 63
    if-eq v0, v3, :cond_2

    .line 64
    .line 65
    const/4 v3, 0x4

    .line 66
    if-eq v0, v3, :cond_2

    .line 67
    .line 68
    const/16 v3, 0x1e

    .line 69
    .line 70
    if-eq v0, v3, :cond_2

    .line 71
    .line 72
    const/16 v3, 0x10

    .line 73
    .line 74
    if-eq v0, v3, :cond_2

    .line 75
    .line 76
    const/4 v3, 0x5

    .line 77
    if-eq v0, v3, :cond_2

    .line 78
    .line 79
    const/16 v3, 0xe

    .line 80
    .line 81
    if-eq v0, v3, :cond_2

    .line 82
    .line 83
    const/16 v3, 0x11

    .line 84
    .line 85
    if-eq v0, v3, :cond_2

    .line 86
    .line 87
    const/16 v3, 0x18

    .line 88
    .line 89
    if-eq v0, v3, :cond_2

    .line 90
    .line 91
    const/4 v3, 0x3

    .line 92
    if-ne v0, v3, :cond_3

    .line 93
    .line 94
    invoke-interface {p1}, Lorg/chromium/chrome/browser/tab/Tab;->getParentId()I

    .line 95
    .line 96
    .line 97
    move-result p1

    .line 98
    const/4 v0, -0x1

    .line 99
    if-eq p1, v0, :cond_3

    .line 100
    .line 101
    :cond_2
    return v2

    .line 102
    :cond_3
    :goto_0
    return v1
.end method

.method public final B1()V
    .locals 8

    .line 1
    invoke-super {p0}, LhC;->B1()V

    .line 2
    .line 3
    .line 4
    new-instance v7, LeF;

    .line 5
    .line 6
    const/4 v0, 0x5

    .line 7
    invoke-direct {v7, p0, v0}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 8
    .line 9
    .line 10
    invoke-static {}, LrU0;->m()Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    iget-object v2, p0, LhC;->t0:LG11;

    .line 15
    .line 16
    iget-object v3, p0, Lwg;->X:LqU0;

    .line 17
    .line 18
    iget-object v4, p0, Lwg;->W:Lt4;

    .line 19
    .line 20
    if-eqz v0, :cond_0

    .line 21
    .line 22
    new-instance v0, LbU0;

    .line 23
    .line 24
    iget-object v5, p0, LDC;->M:LG11;

    .line 25
    .line 26
    move-object v6, p0

    .line 27
    move-object v1, p0

    .line 28
    invoke-direct/range {v0 .. v7}, LbU0;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;LG11;LqU0;Lt4;LG11;Lorg/chromium/chrome/browser/ChromeTabbedActivity;LeF;)V

    .line 29
    .line 30
    .line 31
    move-object v2, p0

    .line 32
    goto :goto_0

    .line 33
    :cond_0
    new-instance v1, LfU0;

    .line 34
    .line 35
    move-object v6, p0

    .line 36
    move-object v5, v4

    .line 37
    move-object v4, v3

    .line 38
    move-object v3, v2

    .line 39
    move-object v2, p0

    .line 40
    invoke-direct/range {v1 .. v6}, LfU0;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;LE11;LqU0;Lt4;Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V

    .line 41
    .line 42
    .line 43
    move-object v0, v1

    .line 44
    :goto_0
    iput-object v0, v2, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->K1:LfU0;

    .line 45
    .line 46
    new-instance v0, LfF;

    .line 47
    .line 48
    const/4 v1, 0x0

    .line 49
    invoke-direct {v0, p0, v1}, LfF;-><init>(Lsd;I)V

    .line 50
    .line 51
    .line 52
    iget-object v1, v2, LhC;->H0:Lln;

    .line 53
    .line 54
    iput-object v0, v1, Lln;->s:Ljava/lang/Runnable;

    .line 55
    .line 56
    return-void
.end method

.method public final B2()LQp0;
    .locals 9

    .line 1
    new-instance v0, LeF;

    .line 2
    .line 3
    const/16 v1, 0x15

    .line 4
    .line 5
    invoke-direct {v0, p0, v1}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 6
    .line 7
    .line 8
    new-instance v4, LwD0;

    .line 9
    .line 10
    const/4 v1, 0x1

    .line 11
    invoke-direct {v4, v1, v0}, LwD0;-><init>(ILjava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    new-instance v7, LIm2;

    .line 15
    .line 16
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 17
    .line 18
    iget-object v0, v0, LM32;->e:LG11;

    .line 19
    .line 20
    new-instance v1, LuF;

    .line 21
    .line 22
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 23
    .line 24
    .line 25
    invoke-direct {v7, v0, v1}, LIm2;-><init>(LG11;LuF;)V

    .line 26
    .line 27
    .line 28
    new-instance v2, LQp0;

    .line 29
    .line 30
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->h2:Lgq0;

    .line 31
    .line 32
    iget-object v3, v0, Lgq0;->a:LwD0;

    .line 33
    .line 34
    iget-object v0, p0, LhC;->G0:Lsx1;

    .line 35
    .line 36
    iget-object v5, v0, Lsx1;->N:LRA1;

    .line 37
    .line 38
    new-instance v6, LjF;

    .line 39
    .line 40
    const/4 v0, 0x1

    .line 41
    invoke-direct {v6, v0, v4}, LjF;-><init>(ILjava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    new-instance v8, LoF;

    .line 45
    .line 46
    invoke-direct {v8, p0}, LoF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V

    .line 47
    .line 48
    .line 49
    invoke-direct/range {v2 .. v8}, LQp0;-><init>(LwD0;LwD0;LRA1;LjF;LIm2;LoF;)V

    .line 50
    .line 51
    .line 52
    invoke-static {}, Lpy2;->a()Z

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    if-eqz v0, :cond_0

    .line 57
    .line 58
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 59
    .line 60
    const/16 v1, 0x22

    .line 61
    .line 62
    if-lt v0, v1, :cond_0

    .line 63
    .line 64
    new-instance v3, Loy2;

    .line 65
    .line 66
    iget-object v6, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->k2:Lyy;

    .line 67
    .line 68
    iget-object v0, v2, LQp0;->b:LwD0;

    .line 69
    .line 70
    invoke-virtual {v0}, LxD0;->b()Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    move-object v8, v0

    .line 75
    check-cast v8, Landroid/view/ViewGroup;

    .line 76
    .line 77
    iget-object v5, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->x1:LT31;

    .line 78
    .line 79
    iget-object v7, p0, LhC;->B0:LG11;

    .line 80
    .line 81
    move-object v4, p0

    .line 82
    invoke-direct/range {v3 .. v8}, Loy2;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;LT31;Lyy;LG11;Landroid/view/ViewGroup;)V

    .line 83
    .line 84
    .line 85
    iput-object v3, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->w2:Loy2;

    .line 86
    .line 87
    return-object v2

    .line 88
    :cond_0
    move-object v4, p0

    .line 89
    return-object v2
.end method

.method public final C()V
    .locals 5

    .line 1
    const-string v0, "ChromeTabbedActivity.startNativeInitialization"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v0, v1}, Lorg/chromium/base/TraceEvent;->v0(Ljava/lang/String;Ljava/lang/String;)Lorg/chromium/base/TraceEvent;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    :try_start_0
    invoke-virtual {p0}, LhC;->v2()V

    .line 9
    .line 10
    .line 11
    const-string v2, "ChromeTabbedActivity.setupCompositorContent"

    .line 12
    .line 13
    invoke-static {v2, v1}, Lorg/chromium/base/TraceEvent;->v0(Ljava/lang/String;Ljava/lang/String;)Lorg/chromium/base/TraceEvent;

    .line 14
    .line 15
    .line 16
    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 17
    :try_start_1
    iget-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->M1:LYC0;

    .line 18
    .line 19
    if-eqz v2, :cond_0

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    iget-boolean v2, p0, Lwg;->h0:Z

    .line 23
    .line 24
    if-eqz v2, :cond_1

    .line 25
    .line 26
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->W2()V

    .line 27
    .line 28
    .line 29
    goto :goto_0

    .line 30
    :catchall_0
    move-exception v2

    .line 31
    goto/16 :goto_2

    .line 32
    .line 33
    :cond_1
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->V2()V

    .line 34
    .line 35
    .line 36
    :goto_0
    iget-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->M1:LYC0;

    .line 37
    .line 38
    invoke-static {}, LtY;->a()LtY;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    iget-boolean v3, v3, LtY;->b:Z

    .line 43
    .line 44
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    .line 46
    .line 47
    invoke-static {}, Lpy2;->a()Z

    .line 48
    .line 49
    .line 50
    move-result v4

    .line 51
    if-eqz v4, :cond_2

    .line 52
    .line 53
    const/4 v3, 0x0

    .line 54
    :cond_2
    iput-boolean v3, v2, LYC0;->b0:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 55
    .line 56
    if-eqz v1, :cond_3

    .line 57
    .line 58
    :try_start_2
    invoke-virtual {v1}, Lorg/chromium/base/TraceEvent;->close()V

    .line 59
    .line 60
    .line 61
    :cond_3
    invoke-static {}, Lorg/chromium/ui/base/DeviceFormFactor;->isTablet()Z

    .line 62
    .line 63
    .line 64
    move-result v1

    .line 65
    const/4 v2, 0x7

    .line 66
    if-nez v1, :cond_4

    .line 67
    .line 68
    iget-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->k2:Lyy;

    .line 69
    .line 70
    new-instance v3, LfF;

    .line 71
    .line 72
    const/4 v4, 0x3

    .line 73
    invoke-direct {v3, p0, v4}, LfF;-><init>(Lsd;I)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v1, v3}, Lyy;->c(Ljava/lang/Runnable;)Lxy;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    invoke-static {v2, v1}, Lorg/chromium/base/task/PostTask;->c(ILjava/lang/Runnable;)V

    .line 81
    .line 82
    .line 83
    goto :goto_1

    .line 84
    :catchall_1
    move-exception v1

    .line 85
    goto :goto_3

    .line 86
    :cond_4
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->G2()V

    .line 87
    .line 88
    .line 89
    :goto_1
    iget-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->k2:Lyy;

    .line 90
    .line 91
    new-instance v3, LfF;

    .line 92
    .line 93
    const/4 v4, 0x4

    .line 94
    invoke-direct {v3, p0, v4}, LfF;-><init>(Lsd;I)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v1, v3}, Lyy;->c(Ljava/lang/Runnable;)Lxy;

    .line 98
    .line 99
    .line 100
    move-result-object v1

    .line 101
    invoke-static {v2, v1}, Lorg/chromium/base/task/PostTask;->c(ILjava/lang/Runnable;)V

    .line 102
    .line 103
    .line 104
    iget-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->k2:Lyy;

    .line 105
    .line 106
    new-instance v3, LfF;

    .line 107
    .line 108
    const/4 v4, 0x5

    .line 109
    invoke-direct {v3, p0, v4}, LfF;-><init>(Lsd;I)V

    .line 110
    .line 111
    .line 112
    invoke-virtual {v1, v3}, Lyy;->c(Ljava/lang/Runnable;)Lxy;

    .line 113
    .line 114
    .line 115
    move-result-object v1

    .line 116
    invoke-static {v2, v1}, Lorg/chromium/base/task/PostTask;->c(ILjava/lang/Runnable;)V

    .line 117
    .line 118
    .line 119
    iget-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->k2:Lyy;

    .line 120
    .line 121
    new-instance v3, LfF;

    .line 122
    .line 123
    const/4 v4, 0x6

    .line 124
    invoke-direct {v3, p0, v4}, LfF;-><init>(Lsd;I)V

    .line 125
    .line 126
    .line 127
    invoke-virtual {v1, v3}, Lyy;->c(Ljava/lang/Runnable;)Lxy;

    .line 128
    .line 129
    .line 130
    move-result-object v1

    .line 131
    invoke-static {v2, v1}, Lorg/chromium/base/task/PostTask;->c(ILjava/lang/Runnable;)V

    .line 132
    .line 133
    .line 134
    new-instance v1, LfF;

    .line 135
    .line 136
    const/4 v3, 0x7

    .line 137
    invoke-direct {v1, p0, v3}, LfF;-><init>(Lsd;I)V

    .line 138
    .line 139
    .line 140
    invoke-static {v2, v1}, Lorg/chromium/base/task/PostTask;->c(ILjava/lang/Runnable;)V

    .line 141
    .line 142
    .line 143
    iget-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->k2:Lyy;

    .line 144
    .line 145
    new-instance v3, LfF;

    .line 146
    .line 147
    const/16 v4, 0x8

    .line 148
    .line 149
    invoke-direct {v3, p0, v4}, LfF;-><init>(Lsd;I)V

    .line 150
    .line 151
    .line 152
    invoke-virtual {v1, v3}, Lyy;->c(Ljava/lang/Runnable;)Lxy;

    .line 153
    .line 154
    .line 155
    move-result-object v1

    .line 156
    invoke-static {v2, v1}, Lorg/chromium/base/task/PostTask;->c(ILjava/lang/Runnable;)V

    .line 157
    .line 158
    .line 159
    iget-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->k2:Lyy;

    .line 160
    .line 161
    new-instance v3, LfF;

    .line 162
    .line 163
    const/16 v4, 0x9

    .line 164
    .line 165
    invoke-direct {v3, p0, v4}, LfF;-><init>(Lsd;I)V

    .line 166
    .line 167
    .line 168
    invoke-virtual {v1, v3}, Lyy;->c(Ljava/lang/Runnable;)Lxy;

    .line 169
    .line 170
    .line 171
    move-result-object v1

    .line 172
    invoke-static {v2, v1}, Lorg/chromium/base/task/PostTask;->c(ILjava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 173
    .line 174
    .line 175
    if-eqz v0, :cond_5

    .line 176
    .line 177
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V

    .line 178
    .line 179
    .line 180
    :cond_5
    return-void

    .line 181
    :goto_2
    if-eqz v1, :cond_6

    .line 182
    .line 183
    :try_start_3
    invoke-virtual {v1}, Lorg/chromium/base/TraceEvent;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 184
    .line 185
    .line 186
    :catchall_2
    :cond_6
    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 187
    :goto_3
    if-eqz v0, :cond_7

    .line 188
    .line 189
    :try_start_5
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 190
    .line 191
    .line 192
    :catchall_3
    :cond_7
    throw v1
.end method

.method public final C1(Landroid/content/res/Configuration;)V
    .locals 2

    .line 1
    const-string v0, "ChromeTabbedActivity.performOnConfigurationChanged"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v0, v1}, Lorg/chromium/base/TraceEvent;->v0(Ljava/lang/String;Ljava/lang/String;)Lorg/chromium/base/TraceEvent;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    :try_start_0
    invoke-super {p0, p1}, LhC;->C1(Landroid/content/res/Configuration;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void

    .line 17
    :catchall_0
    move-exception p1

    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    :try_start_1
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 21
    .line 22
    .line 23
    :catchall_1
    :cond_1
    throw p1
.end method

.method public final C2(Z)LN71;
    .locals 28

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    sget-object v0, Lg32;->a:Lf32;

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    new-instance v0, Lf32;

    .line 8
    .line 9
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    sput-object v0, Lg32;->a:Lf32;

    .line 13
    .line 14
    :cond_0
    sget-object v0, Lg32;->a:Lf32;

    .line 15
    .line 16
    invoke-virtual {v1}, LDC;->o0()LxS0;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    iget-object v3, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 21
    .line 22
    iget-object v3, v3, LM32;->d:LKY1;

    .line 23
    .line 24
    iget-object v4, v3, LKY1;->b:LG11;

    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    new-instance v3, LG11;

    .line 30
    .line 31
    invoke-direct {v3}, LG11;-><init>()V

    .line 32
    .line 33
    .line 34
    new-instance v0, Lc32;

    .line 35
    .line 36
    const/4 v5, 0x1

    .line 37
    invoke-direct {v0, v3, v5}, Lc32;-><init>(LVS1;I)V

    .line 38
    .line 39
    .line 40
    iget-object v5, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->A1:LT31;

    .line 41
    .line 42
    invoke-virtual {v5, v0}, LT31;->l(Lorg/chromium/base/Callback;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    new-instance v0, LYX1;

    .line 46
    .line 47
    new-instance v5, Lb32;

    .line 48
    .line 49
    const/4 v6, 0x1

    .line 50
    invoke-direct {v5, v6, v2}, Lb32;-><init>(ILjava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    move-object v2, v5

    .line 54
    new-instance v5, Le32;

    .line 55
    .line 56
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 57
    .line 58
    .line 59
    invoke-direct/range {v0 .. v5}, LYX1;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;Lb32;LG11;LG11;Le32;)V

    .line 60
    .line 61
    .line 62
    move-object/from16 v22, v0

    .line 63
    .line 64
    iget-object v3, v1, Lwg;->e0:LS31;

    .line 65
    .line 66
    invoke-virtual {v1}, LhC;->f2()LM32;

    .line 67
    .line 68
    .line 69
    move-result-object v4

    .line 70
    iget-object v5, v1, LhC;->L0:Lorg/chromium/chrome/browser/tab_ui/TabContentManager;

    .line 71
    .line 72
    iget-object v0, v1, LhC;->v0:LG11;

    .line 73
    .line 74
    iget-object v0, v0, LG11;->m:Ljava/lang/Object;

    .line 75
    .line 76
    move-object v6, v0

    .line 77
    check-cast v6, LmW1;

    .line 78
    .line 79
    invoke-virtual {v1}, LhC;->a2()LOw;

    .line 80
    .line 81
    .line 82
    move-result-object v7

    .line 83
    iget-object v0, v1, LhC;->G0:Lsx1;

    .line 84
    .line 85
    iget-object v9, v0, Lsx1;->N:LRA1;

    .line 86
    .line 87
    invoke-virtual {v1}, LhC;->L()LXM1;

    .line 88
    .line 89
    .line 90
    move-result-object v10

    .line 91
    invoke-virtual {v1}, LDC;->o0()LxS0;

    .line 92
    .line 93
    .line 94
    move-result-object v11

    .line 95
    iget-object v0, v1, LhC;->G0:Lsx1;

    .line 96
    .line 97
    iget-object v12, v0, Lsx1;->L:Lorg/chromium/components/browser_ui/bottomsheet/l;

    .line 98
    .line 99
    invoke-virtual {v0}, Lsx1;->n()LZU;

    .line 100
    .line 101
    .line 102
    move-result-object v13

    .line 103
    iget-object v0, v1, LhC;->G0:Lsx1;

    .line 104
    .line 105
    iget-object v2, v0, Lsx1;->F:LT31;

    .line 106
    .line 107
    new-instance v8, LoF;

    .line 108
    .line 109
    invoke-direct {v8, v1}, LoF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V

    .line 110
    .line 111
    .line 112
    invoke-virtual {v0}, Lsx1;->o()LXc;

    .line 113
    .line 114
    .line 115
    move-result-object v15

    .line 116
    iget-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->u1:Lz32;

    .line 117
    .line 118
    iget-object v0, v0, Lz32;->p:LG11;

    .line 119
    .line 120
    iget-object v14, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->L1:LWl2;

    .line 121
    .line 122
    move-object/from16 v16, v0

    .line 123
    .line 124
    iget-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->h2:Lgq0;

    .line 125
    .line 126
    iget-object v0, v0, Lgq0;->a:LwD0;

    .line 127
    .line 128
    move-object/from16 v17, v2

    .line 129
    .line 130
    iget-object v2, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->B2:Lhf;

    .line 131
    .line 132
    move-object/from16 v18, v2

    .line 133
    .line 134
    new-instance v2, LeF;

    .line 135
    .line 136
    move-object/from16 v19, v3

    .line 137
    .line 138
    const/16 v3, 0x11

    .line 139
    .line 140
    invoke-direct {v2, v1, v3}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 141
    .line 142
    .line 143
    new-instance v3, La72;

    .line 144
    .line 145
    move-object/from16 v21, v2

    .line 146
    .line 147
    new-instance v2, Lb32;

    .line 148
    .line 149
    move-object/from16 v20, v3

    .line 150
    .line 151
    const/4 v3, 0x0

    .line 152
    invoke-direct {v2, v3, v0}, Lb32;-><init>(ILjava/lang/Object;)V

    .line 153
    .line 154
    .line 155
    move-object/from16 v0, v20

    .line 156
    .line 157
    move-object/from16 v20, v2

    .line 158
    .line 159
    iget-object v2, v1, Lwg;->W:Lt4;

    .line 160
    .line 161
    move-object v3, v8

    .line 162
    iget-object v8, v1, Lwg;->X:LqU0;

    .line 163
    .line 164
    move-object/from16 v23, v3

    .line 165
    .line 166
    move-object/from16 v3, v19

    .line 167
    .line 168
    move-object/from16 v19, v14

    .line 169
    .line 170
    iget-object v14, v1, LhC;->H0:Lln;

    .line 171
    .line 172
    move-object/from16 v24, v0

    .line 173
    .line 174
    iget-object v0, v1, LhC;->q0:LG11;

    .line 175
    .line 176
    move-object/from16 v25, v0

    .line 177
    .line 178
    iget-object v0, v1, LhC;->s0:LqH1;

    .line 179
    .line 180
    move-object/from16 v26, v0

    .line 181
    .line 182
    iget-object v0, v1, LhC;->z0:LG11;

    .line 183
    .line 184
    move-object/from16 v27, v16

    .line 185
    .line 186
    move-object/from16 v16, v25

    .line 187
    .line 188
    move-object/from16 v25, v18

    .line 189
    .line 190
    move-object/from16 v18, v0

    .line 191
    .line 192
    move-object/from16 v0, v24

    .line 193
    .line 194
    move-object/from16 v24, v23

    .line 195
    .line 196
    move-object/from16 v23, v17

    .line 197
    .line 198
    move-object/from16 v17, v26

    .line 199
    .line 200
    invoke-direct/range {v0 .. v21}, La72;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;Lt4;LS31;LM32;Lorg/chromium/chrome/browser/tab_ui/TabContentManager;LmW1;LOw;LqU0;LRA1;LXM1;LxS0;Lorg/chromium/components/browser_ui/bottomsheet/l;LZU;Lln;LXc;LG11;LqH1;LG11;LWl2;Lb32;LeF;)V

    .line 201
    .line 202
    .line 203
    new-instance v2, LT31;

    .line 204
    .line 205
    invoke-direct {v2}, LT31;-><init>()V

    .line 206
    .line 207
    .line 208
    new-instance v5, Landroid/os/Handler;

    .line 209
    .line 210
    invoke-direct {v5}, Landroid/os/Handler;-><init>()V

    .line 211
    .line 212
    .line 213
    new-instance v5, Lc32;

    .line 214
    .line 215
    const/4 v6, 0x0

    .line 216
    invoke-direct {v5, v2, v6}, Lc32;-><init>(LVS1;I)V

    .line 217
    .line 218
    .line 219
    invoke-interface {v3, v5}, LS31;->l(Lorg/chromium/base/Callback;)Ljava/lang/Object;

    .line 220
    .line 221
    .line 222
    new-instance v7, Lko2;

    .line 223
    .line 224
    invoke-direct {v7, v2}, Lko2;-><init>(LVS1;)V

    .line 225
    .line 226
    .line 227
    new-instance v5, Ld32;

    .line 228
    .line 229
    move/from16 v14, p1

    .line 230
    .line 231
    invoke-direct {v5, v4, v14}, Ld32;-><init>(LM32;Z)V

    .line 232
    .line 233
    .line 234
    iget-object v6, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->D1:LcF;

    .line 235
    .line 236
    iget-object v9, v1, LhC;->B0:LG11;

    .line 237
    .line 238
    if-eqz v14, :cond_1

    .line 239
    .line 240
    move-object v2, v0

    .line 241
    new-instance v0, Ljv0;

    .line 242
    .line 243
    move-object v3, v5

    .line 244
    move-object v4, v6

    .line 245
    move-object/from16 v8, v16

    .line 246
    .line 247
    move-object/from16 v10, v22

    .line 248
    .line 249
    move-object/from16 v5, v23

    .line 250
    .line 251
    move-object/from16 v6, v24

    .line 252
    .line 253
    invoke-direct/range {v0 .. v10}, Ljv0;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;La72;Ld32;LcF;LT31;LoF;Lko2;LG11;LG11;LYX1;)V

    .line 254
    .line 255
    .line 256
    goto :goto_0

    .line 257
    :cond_1
    move-object v2, v0

    .line 258
    move-object v8, v6

    .line 259
    move-object/from16 v0, v22

    .line 260
    .line 261
    move-object/from16 v6, v24

    .line 262
    .line 263
    new-instance v10, LG62;

    .line 264
    .line 265
    move-object/from16 v20, v2

    .line 266
    .line 267
    sget-object v2, LbN;->a:Landroid/content/SharedPreferences;

    .line 268
    .line 269
    move-object v11, v9

    .line 270
    move-object v9, v7

    .line 271
    new-instance v7, Lc72;

    .line 272
    .line 273
    move-object/from16 v12, v27

    .line 274
    .line 275
    invoke-direct {v7, v1, v4, v12}, Lc72;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;LM32;LG11;)V

    .line 276
    .line 277
    .line 278
    move-object v4, v8

    .line 279
    move-object v8, v6

    .line 280
    move-object v6, v4

    .line 281
    move-object v12, v0

    .line 282
    move-object v0, v10

    .line 283
    move-object/from16 v10, v16

    .line 284
    .line 285
    move-object/from16 v4, v20

    .line 286
    .line 287
    move-object/from16 v13, v25

    .line 288
    .line 289
    invoke-direct/range {v0 .. v13}, LG62;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;Landroid/content/SharedPreferences;LS31;La72;Ld32;LcF;Lc72;LoF;Lko2;LG11;LG11;LYX1;Lhf;)V

    .line 290
    .line 291
    .line 292
    :goto_0
    invoke-static {v0, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 293
    .line 294
    .line 295
    move-result-object v0

    .line 296
    iget-boolean v2, v1, LhC;->Q0:Z

    .line 297
    .line 298
    if-eqz v2, :cond_2

    .line 299
    .line 300
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 301
    .line 302
    check-cast v2, Lorg/chromium/chrome/browser/tasks/tab_management/A;

    .line 303
    .line 304
    invoke-virtual {v2}, Lorg/chromium/chrome/browser/tasks/tab_management/A;->i()V

    .line 305
    .line 306
    .line 307
    :cond_2
    if-eqz v14, :cond_3

    .line 308
    .line 309
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 310
    .line 311
    check-cast v2, Lorg/chromium/chrome/browser/tasks/tab_management/A;

    .line 312
    .line 313
    iget-object v3, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->z1:LT31;

    .line 314
    .line 315
    invoke-virtual {v3, v2}, LT31;->k(Ljava/lang/Object;)V

    .line 316
    .line 317
    .line 318
    goto :goto_1

    .line 319
    :cond_3
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 320
    .line 321
    check-cast v2, Lorg/chromium/chrome/browser/tasks/tab_management/A;

    .line 322
    .line 323
    iget-object v3, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->y1:LT31;

    .line 324
    .line 325
    invoke-virtual {v3, v2}, LT31;->k(Ljava/lang/Object;)V

    .line 326
    .line 327
    .line 328
    :goto_1
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 329
    .line 330
    check-cast v0, LN71;

    .line 331
    .line 332
    return-object v0
.end method

.method public final D()V
    .locals 12

    .line 1
    const-string v0, "cr_ChromeTabbedActivity"

    .line 2
    .line 3
    const-string v1, "ChromeTabbedActivity.initializeState"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    :try_start_0
    invoke-static {v1, v2}, Lorg/chromium/base/TraceEvent;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    sget-object v3, LKI;->d:LKI;

    .line 10
    .line 11
    const-string v4, "enable-test-intents"

    .line 12
    .line 13
    invoke-virtual {v3, v4}, LKI;->c(Ljava/lang/String;)Z

    .line 14
    .line 15
    .line 16
    move-result v4

    .line 17
    sput-boolean v4, LQx0;->d:Z

    .line 18
    .line 19
    const-string v4, "#initializeState"

    .line 20
    .line 21
    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 25
    .line 26
    .line 27
    move-result-object v4

    .line 28
    sget-object v5, LEF;->a:LbG;

    .line 29
    .line 30
    iget-object v6, p0, Lwg;->f0:Landroid/os/Bundle;

    .line 31
    .line 32
    invoke-virtual {v5, v6}, LbG;->c(Landroid/os/Bundle;)Z

    .line 33
    .line 34
    .line 35
    move-result v5

    .line 36
    if-nez v5, :cond_0

    .line 37
    .line 38
    const-string v6, "Removing browsing data"

    .line 39
    .line 40
    invoke-static {v0, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    .line 42
    .line 43
    const/16 v0, 0x1d

    .line 44
    .line 45
    invoke-static {v0}, LJ/N;->V(I)V

    .line 46
    .line 47
    .line 48
    goto :goto_0

    .line 49
    :catchall_0
    move-exception v0

    .line 50
    goto/16 :goto_14

    .line 51
    .line 52
    :cond_0
    :goto_0
    const-string v0, "close_tabs_on_exit"

    .line 53
    .line 54
    const-string v6, "no-restore-state"

    .line 55
    .line 56
    invoke-virtual {v3, v6}, LKI;->c(Ljava/lang/String;)Z

    .line 57
    .line 58
    .line 59
    move-result v3

    .line 60
    const/4 v6, 0x1

    .line 61
    const/4 v7, 0x0

    .line 62
    if-nez v3, :cond_2

    .line 63
    .line 64
    sget-object v3, LbN;->a:Landroid/content/SharedPreferences;

    .line 65
    .line 66
    invoke-interface {v3, v0, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 67
    .line 68
    .line 69
    move-result v0

    .line 70
    if-eqz v0, :cond_1

    .line 71
    .line 72
    goto :goto_1

    .line 73
    :cond_1
    move v0, v7

    .line 74
    goto :goto_2

    .line 75
    :cond_2
    :goto_1
    move v0, v6

    .line 76
    :goto_2
    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 77
    .line 78
    invoke-direct {v3, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 79
    .line 80
    .line 81
    if-eqz v0, :cond_4

    .line 82
    .line 83
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->P1:Lr82;

    .line 84
    .line 85
    iget-boolean v5, v0, LC32;->r:Z

    .line 86
    .line 87
    if-nez v5, :cond_3

    .line 88
    .line 89
    iget-object v0, v0, LC32;->m:Lk52;

    .line 90
    .line 91
    iget-object v5, v0, Lk52;->h:LN42;

    .line 92
    .line 93
    invoke-interface {v5}, LN42;->m()V

    .line 94
    .line 95
    .line 96
    iget-object v5, v0, Lk52;->B:LVF1;

    .line 97
    .line 98
    new-instance v8, LV42;

    .line 99
    .line 100
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 101
    .line 102
    .line 103
    invoke-interface {v5, v8}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v0}, Lk52;->l()V

    .line 107
    .line 108
    .line 109
    :cond_3
    move v5, v7

    .line 110
    goto :goto_4

    .line 111
    :cond_4
    xor-int/lit8 v0, v5, 0x1

    .line 112
    .line 113
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->X2()Z

    .line 114
    .line 115
    .line 116
    move-result v5

    .line 117
    new-instance v8, LYo0;

    .line 118
    .line 119
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 120
    .line 121
    .line 122
    iput-object v8, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->o2:LYo0;

    .line 123
    .line 124
    if-eqz v5, :cond_5

    .line 125
    .line 126
    new-instance v8, LmF;

    .line 127
    .line 128
    const/4 v9, 0x0

    .line 129
    invoke-direct {v8, p0, v3, v9}, LmF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;Ljava/lang/Object;I)V

    .line 130
    .line 131
    .line 132
    goto :goto_3

    .line 133
    :cond_5
    move-object v8, v2

    .line 134
    :goto_3
    iget-object v9, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->P1:Lr82;

    .line 135
    .line 136
    iput-boolean v0, v9, LC32;->t:Z

    .line 137
    .line 138
    iput-object v8, v9, LC32;->q:Lorg/chromium/base/Callback;

    .line 139
    .line 140
    iget-boolean v8, v9, LC32;->r:Z

    .line 141
    .line 142
    if-nez v8, :cond_6

    .line 143
    .line 144
    iget-object v8, v9, LC32;->m:Lk52;

    .line 145
    .line 146
    invoke-virtual {v8, v0}, Lk52;->g(Z)V

    .line 147
    .line 148
    .line 149
    :cond_6
    :goto_4
    iget-object v0, p0, Lwg;->e0:LS31;

    .line 150
    .line 151
    new-instance v8, LiF;

    .line 152
    .line 153
    const/4 v9, 0x1

    .line 154
    invoke-direct {v8, v9, p0}, LiF;-><init>(ILjava/lang/Object;)V

    .line 155
    .line 156
    .line 157
    invoke-interface {v0, v8}, LS31;->l(Lorg/chromium/base/Callback;)Ljava/lang/Object;

    .line 158
    .line 159
    .line 160
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->c2:LzD;

    .line 161
    .line 162
    iget-object v8, p0, Lwg;->W:Lt4;

    .line 163
    .line 164
    iput-object v8, v0, LzD;->m:Lt4;

    .line 165
    .line 166
    invoke-virtual {v8, v0}, Lt4;->c(LeE0;)V

    .line 167
    .line 168
    .line 169
    iget-object v0, p0, Lwg;->f0:Landroid/os/Bundle;

    .line 170
    .line 171
    if-nez v0, :cond_b

    .line 172
    .line 173
    if-eqz v4, :cond_b

    .line 174
    .line 175
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->d2:Ljava/lang/Boolean;

    .line 176
    .line 177
    if-nez v0, :cond_7

    .line 178
    .line 179
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 180
    .line 181
    .line 182
    move-result-object v0

    .line 183
    invoke-static {v0, p0, v7}, LQx0;->s(Landroid/content/Intent;Landroid/content/Context;Z)Z

    .line 184
    .line 185
    .line 186
    move-result v0

    .line 187
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 188
    .line 189
    .line 190
    move-result-object v0

    .line 191
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->d2:Ljava/lang/Boolean;

    .line 192
    .line 193
    :cond_7
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->d2:Ljava/lang/Boolean;

    .line 194
    .line 195
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 196
    .line 197
    .line 198
    move-result v0

    .line 199
    if-nez v0, :cond_a

    .line 200
    .line 201
    invoke-virtual {p0, v4}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->N2(Landroid/content/Intent;)Z

    .line 202
    .line 203
    .line 204
    move-result v0

    .line 205
    if-nez v0, :cond_9

    .line 206
    .line 207
    invoke-virtual {p0, v4}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->M2(Landroid/content/Intent;)Z

    .line 208
    .line 209
    .line 210
    move-result v8

    .line 211
    if-eqz v8, :cond_8

    .line 212
    .line 213
    goto :goto_5

    .line 214
    :cond_8
    move v8, v7

    .line 215
    goto :goto_6

    .line 216
    :cond_9
    :goto_5
    move v8, v6

    .line 217
    goto :goto_6

    .line 218
    :cond_a
    move v0, v7

    .line 219
    move v8, v0

    .line 220
    :goto_6
    invoke-static {v4}, LUx0;->f(Landroid/content/Intent;)Z

    .line 221
    .line 222
    .line 223
    move-result v9

    .line 224
    if-eqz v9, :cond_c

    .line 225
    .line 226
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->K2()V

    .line 227
    .line 228
    .line 229
    goto :goto_7

    .line 230
    :cond_b
    move v0, v7

    .line 231
    move v8, v0

    .line 232
    :cond_c
    :goto_7
    iget-object v9, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->v1:LT31;

    .line 233
    .line 234
    new-instance v10, LTe2;

    .line 235
    .line 236
    invoke-direct {v10, v8}, LTe2;-><init>(Z)V

    .line 237
    .line 238
    .line 239
    invoke-virtual {v9, v10}, LT31;->k(Ljava/lang/Object;)V

    .line 240
    .line 241
    .line 242
    sget-object v9, LSg;->a:LRg;

    .line 243
    .line 244
    invoke-virtual {v9}, LRg;->b()Z

    .line 245
    .line 246
    .line 247
    move-result v9

    .line 248
    if-eqz v9, :cond_d

    .line 249
    .line 250
    iget-object v9, p0, Lwg;->f0:Landroid/os/Bundle;

    .line 251
    .line 252
    if-eqz v9, :cond_e

    .line 253
    .line 254
    :cond_d
    if-eqz v0, :cond_f

    .line 255
    .line 256
    :cond_e
    move v0, v6

    .line 257
    goto :goto_8

    .line 258
    :cond_f
    move v0, v7

    .line 259
    :goto_8
    invoke-virtual {p0}, LhC;->c2()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 260
    .line 261
    .line 262
    move-result-object v9

    .line 263
    invoke-interface {v9}, LJ02;->getCount()I

    .line 264
    .line 265
    .line 266
    move-result v9

    .line 267
    if-gtz v9, :cond_13

    .line 268
    .line 269
    iget-object v9, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->P1:Lr82;

    .line 270
    .line 271
    iget-object v10, v9, LC32;->m:Lk52;

    .line 272
    .line 273
    if-eqz v10, :cond_11

    .line 274
    .line 275
    iget-boolean v9, v9, LC32;->r:Z

    .line 276
    .line 277
    if-eqz v9, :cond_10

    .line 278
    .line 279
    goto :goto_9

    .line 280
    :cond_10
    iget-object v9, v10, Lk52;->q:Ljava/util/ArrayDeque;

    .line 281
    .line 282
    invoke-virtual {v9}, Ljava/util/ArrayDeque;->size()I

    .line 283
    .line 284
    .line 285
    move-result v9

    .line 286
    goto :goto_a

    .line 287
    :cond_11
    :goto_9
    move v9, v7

    .line 288
    :goto_a
    if-gtz v9, :cond_13

    .line 289
    .line 290
    if-nez v8, :cond_13

    .line 291
    .line 292
    if-eqz v0, :cond_12

    .line 293
    .line 294
    goto :goto_b

    .line 295
    :cond_12
    move v9, v7

    .line 296
    goto :goto_c

    .line 297
    :cond_13
    :goto_b
    move v9, v6

    .line 298
    :goto_c
    iput-boolean v9, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->a2:Z

    .line 299
    .line 300
    xor-int/lit8 v9, v8, 0x1

    .line 301
    .line 302
    if-eqz v5, :cond_15

    .line 303
    .line 304
    if-nez v8, :cond_15

    .line 305
    .line 306
    if-nez v0, :cond_15

    .line 307
    .line 308
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 309
    .line 310
    .line 311
    move-result v3

    .line 312
    if-nez v3, :cond_14

    .line 313
    .line 314
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->r2:Ljava/lang/String;

    .line 315
    .line 316
    if-eqz v3, :cond_14

    .line 317
    .line 318
    invoke-super {p0, v7}, LhC;->I(Z)LlW1;

    .line 319
    .line 320
    .line 321
    move-result-object v3

    .line 322
    check-cast v3, LVE;

    .line 323
    .line 324
    iget-object v5, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->o2:LYo0;

    .line 325
    .line 326
    iget-object v8, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 327
    .line 328
    iget-object v9, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->r2:Ljava/lang/String;

    .line 329
    .line 330
    invoke-static {v3, v5, v8, v9, v2}, LUw1;->a(LVE;LYo0;LM32;Ljava/lang/String;Lorg/chromium/chrome/browser/tab/Tab;)V

    .line 331
    .line 332
    .line 333
    iput-boolean v6, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->a2:Z

    .line 334
    .line 335
    iput-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->r2:Ljava/lang/String;

    .line 336
    .line 337
    move v9, v7

    .line 338
    :cond_14
    const-string v3, "NewTabPage.AsHomeSurface.ShownAtStartup"

    .line 339
    .line 340
    invoke-static {v3, v6}, LLs1;->c(Ljava/lang/String;Z)V

    .line 341
    .line 342
    .line 343
    const-string v3, "NewTabPage.AsHomeSurface"

    .line 344
    .line 345
    invoke-static {v3, v6}, LLs1;->c(Ljava/lang/String;Z)V

    .line 346
    .line 347
    .line 348
    :cond_15
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->P1:Lr82;

    .line 349
    .line 350
    invoke-virtual {v3, v9}, LC32;->c(Z)V

    .line 351
    .line 352
    .line 353
    iget-boolean v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->a2:Z

    .line 354
    .line 355
    const-wide/16 v10, 0x0

    .line 356
    .line 357
    if-eqz v3, :cond_16

    .line 358
    .line 359
    if-nez v0, :cond_18

    .line 360
    .line 361
    if-eqz v9, :cond_18

    .line 362
    .line 363
    invoke-virtual {p0}, LhC;->f2()LM32;

    .line 364
    .line 365
    .line 366
    move-result-object v0

    .line 367
    invoke-virtual {v0}, LM32;->m()I

    .line 368
    .line 369
    .line 370
    move-result v0

    .line 371
    if-nez v0, :cond_18

    .line 372
    .line 373
    :cond_16
    iput-boolean v6, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->b2:Z

    .line 374
    .line 375
    invoke-static {}, Lorg/chromium/chrome/browser/partnercustomizations/PartnerBrowserCustomizations;->a()Lorg/chromium/chrome/browser/partnercustomizations/PartnerBrowserCustomizations;

    .line 376
    .line 377
    .line 378
    move-result-object v0

    .line 379
    new-instance v3, LfF;

    .line 380
    .line 381
    const/4 v5, 0x2

    .line 382
    invoke-direct {v3, p0, v5}, LfF;-><init>(Lsd;I)V

    .line 383
    .line 384
    .line 385
    iget-object v5, v0, Lorg/chromium/chrome/browser/partnercustomizations/PartnerBrowserCustomizations;->c:Ljava/util/ArrayList;

    .line 386
    .line 387
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 388
    .line 389
    .line 390
    new-instance v5, Ld91;

    .line 391
    .line 392
    invoke-direct {v5, v0, v3}, Ld91;-><init>(Lorg/chromium/chrome/browser/partnercustomizations/PartnerBrowserCustomizations;LfF;)V

    .line 393
    .line 394
    .line 395
    invoke-virtual {v0}, Lorg/chromium/chrome/browser/partnercustomizations/PartnerBrowserCustomizations;->c()Z

    .line 396
    .line 397
    .line 398
    move-result v0

    .line 399
    if-eqz v0, :cond_17

    .line 400
    .line 401
    move-wide v8, v10

    .line 402
    goto :goto_d

    .line 403
    :cond_17
    const-wide/16 v8, 0x1f4

    .line 404
    .line 405
    :goto_d
    const/4 v0, 0x7

    .line 406
    invoke-static {v0, v5, v8, v9}, Lorg/chromium/base/task/PostTask;->b(ILjava/lang/Runnable;J)V

    .line 407
    .line 408
    .line 409
    :cond_18
    iget-boolean v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->b2:Z

    .line 410
    .line 411
    if-nez v0, :cond_1c

    .line 412
    .line 413
    invoke-virtual {p0}, LhC;->X1()Lorg/chromium/chrome/browser/tab/Tab;

    .line 414
    .line 415
    .line 416
    move-result-object v0

    .line 417
    if-eqz v0, :cond_19

    .line 418
    .line 419
    invoke-interface {v0}, Lorg/chromium/chrome/browser/tab/Tab;->getUrl()Lorg/chromium/url/GURL;

    .line 420
    .line 421
    .line 422
    move-result-object v3

    .line 423
    invoke-static {v3}, LOn2;->i(Lorg/chromium/url/GURL;)Z

    .line 424
    .line 425
    .line 426
    move-result v3

    .line 427
    if-eqz v3, :cond_19

    .line 428
    .line 429
    move v3, v6

    .line 430
    goto :goto_e

    .line 431
    :cond_19
    move v3, v7

    .line 432
    :goto_e
    if-eqz v3, :cond_1a

    .line 433
    .line 434
    invoke-interface {v0}, Lorg/chromium/chrome/browser/tab/Tab;->isIncognito()Z

    .line 435
    .line 436
    .line 437
    move-result v3

    .line 438
    if-nez v3, :cond_1a

    .line 439
    .line 440
    goto :goto_f

    .line 441
    :cond_1a
    move v6, v7

    .line 442
    :goto_f
    if-eqz v6, :cond_1b

    .line 443
    .line 444
    invoke-interface {v0}, Lorg/chromium/chrome/browser/tab/Tab;->isNativePage()Z

    .line 445
    .line 446
    .line 447
    move-result v3

    .line 448
    if-nez v3, :cond_1b

    .line 449
    .line 450
    new-instance v3, LzF;

    .line 451
    .line 452
    invoke-direct {v3, p0}, LzF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V

    .line 453
    .line 454
    .line 455
    invoke-interface {v0, v3}, Lorg/chromium/chrome/browser/tab/Tab;->J(LU70;)V

    .line 456
    .line 457
    .line 458
    goto :goto_10

    .line 459
    :cond_1b
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->J1:Ljd;

    .line 460
    .line 461
    iput-boolean v7, v0, Ljd;->j:Z

    .line 462
    .line 463
    :goto_10
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->O2()V

    .line 464
    .line 465
    .line 466
    :cond_1c
    iget-object v0, p0, Lwg;->f0:Landroid/os/Bundle;

    .line 467
    .line 468
    if-eqz v0, :cond_1f

    .line 469
    .line 470
    const-string v3, "unfold_latency_begin_timestamp"

    .line 471
    .line 472
    invoke-virtual {v0, v3}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;)J

    .line 473
    .line 474
    .line 475
    move-result-wide v5

    .line 476
    cmp-long v0, v5, v10

    .line 477
    .line 478
    if-eqz v0, :cond_1f

    .line 479
    .line 480
    iget-object v0, p0, Lwg;->d0:Lg5;

    .line 481
    .line 482
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 483
    .line 484
    .line 485
    const-string v3, "setUnfoldLatencyBeginTime"

    .line 486
    .line 487
    invoke-static {v3, v2}, Lorg/chromium/base/TraceEvent;->v0(Ljava/lang/String;Ljava/lang/String;)Lorg/chromium/base/TraceEvent;

    .line 488
    .line 489
    .line 490
    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 491
    :try_start_1
    iget-wide v7, v0, Lorg/chromium/ui/base/WindowAndroid;->p:J

    .line 492
    .line 493
    cmp-long v0, v7, v10

    .line 494
    .line 495
    if-eqz v0, :cond_1d

    .line 496
    .line 497
    const/16 v0, 0xb

    .line 498
    .line 499
    invoke-static {v0, v7, v8, v5, v6}, LJ/N;->VJJ(IJJ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 500
    .line 501
    .line 502
    goto :goto_11

    .line 503
    :catchall_1
    move-exception v0

    .line 504
    goto :goto_12

    .line 505
    :cond_1d
    :goto_11
    if-eqz v3, :cond_1f

    .line 506
    .line 507
    :try_start_2
    invoke-virtual {v3}, Lorg/chromium/base/TraceEvent;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 508
    .line 509
    .line 510
    goto :goto_13

    .line 511
    :goto_12
    if-eqz v3, :cond_1e

    .line 512
    .line 513
    :try_start_3
    invoke-virtual {v3}, Lorg/chromium/base/TraceEvent;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 514
    .line 515
    .line 516
    :catchall_2
    :cond_1e
    :try_start_4
    throw v0

    .line 517
    :cond_1f
    :goto_13
    invoke-virtual {p0, v4}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->P2(Landroid/content/Intent;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 518
    .line 519
    .line 520
    invoke-static {v1, v2}, Lorg/chromium/base/TraceEvent;->x(Ljava/lang/String;Ljava/lang/String;)V

    .line 521
    .line 522
    .line 523
    return-void

    .line 524
    :goto_14
    invoke-static {v1, v2}, Lorg/chromium/base/TraceEvent;->x(Ljava/lang/String;Ljava/lang/String;)V

    .line 525
    .line 526
    .line 527
    throw v0
.end method

.method public final D1()V
    .locals 13

    .line 1
    invoke-super {p0}, LhC;->D1()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    goto/16 :goto_0

    .line 11
    .line 12
    :cond_0
    invoke-virtual {p0}, LhC;->f2()LM32;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    new-instance v1, Ldu0;

    .line 17
    .line 18
    invoke-direct {v1, v0}, Ldu0;-><init>(LM32;)V

    .line 19
    .line 20
    .line 21
    iget-object v2, v0, LM32;->i:LL11;

    .line 22
    .line 23
    invoke-virtual {v2, v1}, LL11;->b(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    new-instance v1, Lau0;

    .line 27
    .line 28
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    iget-object v2, v0, LM32;->i:LL11;

    .line 32
    .line 33
    invoke-virtual {v2, v1}, LL11;->b(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    const/16 v2, 0x13

    .line 41
    .line 42
    invoke-virtual {v1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 43
    .line 44
    .line 45
    const v1, 0x1020002

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0, v1}, Ljb;->findViewById(I)Landroid/view/View;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    check-cast v1, Landroid/view/ViewGroup;

    .line 53
    .line 54
    iput-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->N1:Landroid/view/ViewGroup;

    .line 55
    .line 56
    const v1, 0x7f01029b

    .line 57
    .line 58
    .line 59
    invoke-virtual {p0, v1}, Ljb;->findViewById(I)Landroid/view/View;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    check-cast v1, Lorg/chromium/chrome/browser/toolbar/top/ToolbarControlContainer;

    .line 64
    .line 65
    iput-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->O1:Lorg/chromium/chrome/browser/toolbar/top/ToolbarControlContainer;

    .line 66
    .line 67
    new-instance v1, LeF;

    .line 68
    .line 69
    const/4 v2, 0x7

    .line 70
    invoke-direct {v1, p0, v2}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 71
    .line 72
    .line 73
    new-instance v2, LWl2;

    .line 74
    .line 75
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 76
    .line 77
    invoke-direct {v2, p0, v3, p0, v1}, LWl2;-><init>(Landroid/app/Activity;LM32;LWM1;LeF;)V

    .line 78
    .line 79
    .line 80
    iput-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->L1:LWl2;

    .line 81
    .line 82
    iget-object v1, p0, LhC;->u0:LX32;

    .line 83
    .line 84
    iget-object v2, v1, LG11;->m:Ljava/lang/Object;

    .line 85
    .line 86
    check-cast v2, LM32;

    .line 87
    .line 88
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->k2:Lyy;

    .line 89
    .line 90
    new-instance v4, LlF;

    .line 91
    .line 92
    const/4 v5, 0x0

    .line 93
    invoke-direct {v4, v5}, LlF;-><init>(I)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v3, v4}, Lyy;->b(Lorg/chromium/base/Callback;)Lwy;

    .line 97
    .line 98
    .line 99
    move-result-object v3

    .line 100
    invoke-static {v2, v3}, Lm42;->h(LM32;Lorg/chromium/base/Callback;)V

    .line 101
    .line 102
    .line 103
    new-instance v2, LzD;

    .line 104
    .line 105
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 106
    .line 107
    .line 108
    iput-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->c2:LzD;

    .line 109
    .line 110
    sget-object v2, LEF;->a:LbG;

    .line 111
    .line 112
    iget-object v3, p0, Lwg;->f0:Landroid/os/Bundle;

    .line 113
    .line 114
    invoke-virtual {v2, v3}, LbG;->c(Landroid/os/Bundle;)Z

    .line 115
    .line 116
    .line 117
    move-result v2

    .line 118
    const/4 v3, 0x1

    .line 119
    xor-int/2addr v2, v3

    .line 120
    sget-object v4, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->a:Lorg/chromium/base/shared_preferences/SharedPreferencesManager;

    .line 121
    .line 122
    const-string v5, "ChromeTabbedActivity.IsStartup"

    .line 123
    .line 124
    invoke-virtual {v4, v5, v2}, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->i(Ljava/lang/String;Z)V

    .line 125
    .line 126
    .line 127
    new-instance v2, LH72;

    .line 128
    .line 129
    iget-object v4, p0, Lwg;->W:Lt4;

    .line 130
    .line 131
    invoke-direct {v2, v4, v0}, LH72;-><init>(Lt4;LM32;)V

    .line 132
    .line 133
    .line 134
    new-instance v2, LeF;

    .line 135
    .line 136
    const/16 v5, 0x8

    .line 137
    .line 138
    invoke-direct {v2, p0, v5}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 139
    .line 140
    .line 141
    new-instance v5, LSZ1;

    .line 142
    .line 143
    invoke-direct {v5, v4, v0, v2}, LSZ1;-><init>(Lt4;LM32;LeF;)V

    .line 144
    .line 145
    .line 146
    new-instance v6, LiP1;

    .line 147
    .line 148
    iget-object v7, p0, Lwg;->d0:Lg5;

    .line 149
    .line 150
    iget-wide v8, p0, Lwg;->Z:J

    .line 151
    .line 152
    invoke-virtual {p0}, LhC;->a2()LOw;

    .line 153
    .line 154
    .line 155
    move-result-object v10

    .line 156
    invoke-virtual {p0}, LhC;->f2()LM32;

    .line 157
    .line 158
    .line 159
    move-result-object v11

    .line 160
    new-instance v12, LeF;

    .line 161
    .line 162
    const/16 v0, 0x9

    .line 163
    .line 164
    invoke-direct {v12, p0, v0}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 165
    .line 166
    .line 167
    invoke-direct/range {v6 .. v12}, LiP1;-><init>(Lorg/chromium/ui/base/WindowAndroid;JLOw;LM32;LeF;)V

    .line 168
    .line 169
    .line 170
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->w1:LjP1;

    .line 171
    .line 172
    invoke-virtual {v0, v6}, LG11;->f(Ljava/lang/Object;)V

    .line 173
    .line 174
    .line 175
    iget-object v0, p0, LhC;->X0:LJD0;

    .line 176
    .line 177
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 178
    .line 179
    .line 180
    new-instance v0, LHD0;

    .line 181
    .line 182
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 183
    .line 184
    .line 185
    iget-object v2, v6, LiP1;->m:LL11;

    .line 186
    .line 187
    invoke-virtual {v2, v0}, LL11;->b(Ljava/lang/Object;)Z

    .line 188
    .line 189
    .line 190
    iget-object v0, p0, LhC;->Y0:LeP1;

    .line 191
    .line 192
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 193
    .line 194
    .line 195
    new-instance v0, LbP1;

    .line 196
    .line 197
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 198
    .line 199
    .line 200
    invoke-virtual {v2, v0}, LL11;->b(Ljava/lang/Object;)Z

    .line 201
    .line 202
    .line 203
    sget-object v0, LvD;->s0:LXx;

    .line 204
    .line 205
    invoke-virtual {v0}, LXx;->b()Z

    .line 206
    .line 207
    .line 208
    move-result v0

    .line 209
    if-nez v0, :cond_1

    .line 210
    .line 211
    :goto_0
    return-void

    .line 212
    :cond_1
    new-instance v0, LVS0;

    .line 213
    .line 214
    sget-object v2, Lzo0;->a:LAo0;

    .line 215
    .line 216
    invoke-direct {v0, v2, v4}, LVS0;-><init>(LAo0;Lt4;)V

    .line 217
    .line 218
    .line 219
    new-instance v2, LKL1;

    .line 220
    .line 221
    iget-object v4, p0, LhC;->K0:LG11;

    .line 222
    .line 223
    invoke-direct {v2, p0, v1, v4}, LKL1;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;LX32;LG11;)V

    .line 224
    .line 225
    .line 226
    const/4 v1, 0x0

    .line 227
    invoke-virtual {v0, v1, v2}, LVS0;->a(ILRS0;)V

    .line 228
    .line 229
    .line 230
    sget-object v1, LvD;->J0:LXx;

    .line 231
    .line 232
    invoke-virtual {v1}, LXx;->b()Z

    .line 233
    .line 234
    .line 235
    move-result v1

    .line 236
    if-eqz v1, :cond_2

    .line 237
    .line 238
    new-instance v1, LUk1;

    .line 239
    .line 240
    iget-object v2, p0, Lwg;->e0:LS31;

    .line 241
    .line 242
    iget-object v4, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 243
    .line 244
    invoke-direct {v1, p0, v2, v4}, LUk1;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;LS31;LM32;)V

    .line 245
    .line 246
    .line 247
    invoke-virtual {v0, v3, v1}, LVS0;->a(ILRS0;)V

    .line 248
    .line 249
    .line 250
    :cond_2
    sget-object v1, LvD;->M0:LXx;

    .line 251
    .line 252
    invoke-virtual {v1}, LXx;->b()Z

    .line 253
    .line 254
    .line 255
    move-result v1

    .line 256
    if-eqz v1, :cond_3

    .line 257
    .line 258
    new-instance v1, Lorg/chromium/chrome/browser/safety_hub/a;

    .line 259
    .line 260
    iget-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 261
    .line 262
    iget-object v3, p0, LDC;->M:LG11;

    .line 263
    .line 264
    iget-object v4, p0, LhC;->x0:LW32;

    .line 265
    .line 266
    invoke-direct {v1, p0, v4, v2, v3}, Lorg/chromium/chrome/browser/safety_hub/a;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;LE11;LM32;LG11;)V

    .line 267
    .line 268
    .line 269
    const/4 v2, 0x3

    .line 270
    invoke-virtual {v0, v2, v1}, LVS0;->a(ILRS0;)V

    .line 271
    .line 272
    .line 273
    :cond_3
    sget-object v1, LvD;->d0:LXx;

    .line 274
    .line 275
    invoke-virtual {v1}, LXx;->b()Z

    .line 276
    .line 277
    .line 278
    move-result v1

    .line 279
    if-eqz v1, :cond_4

    .line 280
    .line 281
    new-instance v1, Ljava/util/HashSet;

    .line 282
    .line 283
    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 284
    .line 285
    .line 286
    const/4 v2, 0x6

    .line 287
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 288
    .line 289
    .line 290
    move-result-object v2

    .line 291
    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 292
    .line 293
    .line 294
    const/4 v2, 0x7

    .line 295
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 296
    .line 297
    .line 298
    move-result-object v2

    .line 299
    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 300
    .line 301
    .line 302
    const/16 v2, 0x8

    .line 303
    .line 304
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 305
    .line 306
    .line 307
    move-result-object v2

    .line 308
    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 309
    .line 310
    .line 311
    const/16 v2, 0x9

    .line 312
    .line 313
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 314
    .line 315
    .line 316
    move-result-object v2

    .line 317
    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 318
    .line 319
    .line 320
    const/16 v2, 0xa

    .line 321
    .line 322
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 323
    .line 324
    .line 325
    move-result-object v2

    .line 326
    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 327
    .line 328
    .line 329
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 330
    .line 331
    .line 332
    move-result-object v1

    .line 333
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 334
    .line 335
    .line 336
    move-result v2

    .line 337
    if-eqz v2, :cond_4

    .line 338
    .line 339
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 340
    .line 341
    .line 342
    move-result-object v2

    .line 343
    check-cast v2, Ljava/lang/Integer;

    .line 344
    .line 345
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 346
    .line 347
    .line 348
    move-result v2

    .line 349
    new-instance v3, Ld70;

    .line 350
    .line 351
    new-instance v4, LAF;

    .line 352
    .line 353
    invoke-direct {v4, p0}, LAF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V

    .line 354
    .line 355
    .line 356
    invoke-direct {v3, v2, v4}, Ld70;-><init>(ILAF;)V

    .line 357
    .line 358
    .line 359
    invoke-virtual {v0, v2, v3}, LVS0;->a(ILRS0;)V

    .line 360
    .line 361
    .line 362
    goto :goto_1

    .line 363
    :cond_4
    sget-object v1, LvD;->e:LXx;

    .line 364
    .line 365
    invoke-virtual {v1}, LXx;->b()Z

    .line 366
    .line 367
    .line 368
    move-result v1

    .line 369
    if-eqz v1, :cond_5

    .line 370
    .line 371
    iget-object v1, p0, Lwg;->d0:Lg5;

    .line 372
    .line 373
    invoke-static {v1}, Lorg/chromium/ui/base/DeviceFormFactor;->b(Lorg/chromium/ui/base/WindowAndroid;)Z

    .line 374
    .line 375
    .line 376
    move-result v1

    .line 377
    sget-object v2, LKm;->a:LLm;

    .line 378
    .line 379
    invoke-virtual {v2, v1}, LLm;->a(Z)V

    .line 380
    .line 381
    .line 382
    new-instance v1, LMm;

    .line 383
    .line 384
    new-instance v2, LfF;

    .line 385
    .line 386
    const/16 v3, 0xd

    .line 387
    .line 388
    invoke-direct {v2, p0, v3}, LfF;-><init>(Lsd;I)V

    .line 389
    .line 390
    .line 391
    invoke-direct {v1, p0, v2}, LMm;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;LfF;)V

    .line 392
    .line 393
    .line 394
    const/4 v2, 0x5

    .line 395
    invoke-virtual {v0, v2, v1}, LVS0;->a(ILRS0;)V

    .line 396
    .line 397
    .line 398
    :cond_5
    iget-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->B1:LT31;

    .line 399
    .line 400
    invoke-virtual {v1, v0}, LT31;->k(Ljava/lang/Object;)V

    .line 401
    .line 402
    .line 403
    return-void
.end method

.method public final D2()LYC0;
    .locals 1

    .line 1
    iget-object v0, p0, LhC;->B0:LG11;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lorg/chromium/chrome/browser/compositor/CompositorViewHolder;

    .line 8
    .line 9
    iget-object v0, v0, Lorg/chromium/chrome/browser/compositor/CompositorViewHolder;->q:LiD0;

    .line 10
    .line 11
    check-cast v0, LYC0;

    .line 12
    .line 13
    return-object v0
.end method

.method public final E1()V
    .locals 13

    .line 1
    invoke-super {p0}, LhC;->E1()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0}, Lorg/chromium/base/ApplicationStatus;->b(Landroid/app/Activity;)I

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    const/4 v11, 0x0

    .line 12
    if-nez v0, :cond_0

    .line 13
    .line 14
    goto :goto_1

    .line 15
    :cond_0
    invoke-virtual {v0}, Landroid/content/Intent;->getFlags()I

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    const/high16 v3, 0x100000

    .line 20
    .line 21
    and-int/2addr v2, v3

    .line 22
    if-eqz v2, :cond_1

    .line 23
    .line 24
    goto :goto_1

    .line 25
    :cond_1
    invoke-static {v0}, LUx0;->f(Landroid/content/Intent;)Z

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    if-eqz v2, :cond_2

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_2
    const-string v2, "com.android.chrome.invoked_from_shortcut"

    .line 33
    .line 34
    invoke-static {v0, v2, v11}, LUx0;->i(Landroid/content/Intent;Ljava/lang/String;Z)Z

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    if-eqz v2, :cond_3

    .line 39
    .line 40
    invoke-static {v0}, LUx0;->g(Landroid/content/Intent;)Z

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-eqz v0, :cond_3

    .line 45
    .line 46
    :goto_0
    new-instance v0, LXO1;

    .line 47
    .line 48
    invoke-direct {v0}, LXO1;-><init>()V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v0}, LXO1;->a()V

    .line 52
    .line 53
    .line 54
    :cond_3
    :goto_1
    sget-object v0, LvD;->T:LXx;

    .line 55
    .line 56
    invoke-virtual {v0}, LXx;->b()Z

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    if-eqz v0, :cond_5

    .line 61
    .line 62
    new-instance v0, LaA0;

    .line 63
    .line 64
    sget-object v2, LvD;->h2:LFx0;

    .line 65
    .line 66
    invoke-virtual {v2}, LFx0;->d()I

    .line 67
    .line 68
    .line 69
    move-result v2

    .line 70
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 71
    .line 72
    .line 73
    new-instance v3, Ljava/lang/ref/WeakReference;

    .line 74
    .line 75
    invoke-direct {v3, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 76
    .line 77
    .line 78
    new-instance v4, LZz0;

    .line 79
    .line 80
    invoke-direct {v4, v0, v3}, LZz0;-><init>(LaA0;Ljava/lang/ref/WeakReference;)V

    .line 81
    .line 82
    .line 83
    if-gtz v2, :cond_4

    .line 84
    .line 85
    invoke-virtual {v4}, LZz0;->run()V

    .line 86
    .line 87
    .line 88
    goto :goto_2

    .line 89
    :cond_4
    const/4 v3, 0x7

    .line 90
    int-to-long v5, v2

    .line 91
    invoke-static {v3, v4, v5, v6}, Lorg/chromium/base/task/PostTask;->b(ILjava/lang/Runnable;J)V

    .line 92
    .line 93
    .line 94
    :goto_2
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->e2:LYz0;

    .line 95
    .line 96
    goto :goto_3

    .line 97
    :cond_5
    new-instance v0, LQh1;

    .line 98
    .line 99
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 100
    .line 101
    .line 102
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->e2:LYz0;

    .line 103
    .line 104
    :goto_3
    sget-object v0, LTD0;->g:LTD0;

    .line 105
    .line 106
    invoke-virtual {v0}, LTD0;->d()Z

    .line 107
    .line 108
    .line 109
    move-result v0

    .line 110
    const/4 v12, 0x1

    .line 111
    if-nez v0, :cond_6

    .line 112
    .line 113
    iget-object v0, p0, LhC;->X0:LJD0;

    .line 114
    .line 115
    iput v11, v0, LJD0;->d:I

    .line 116
    .line 117
    iput-boolean v12, v0, LJD0;->g:Z

    .line 118
    .line 119
    iget-object v0, p0, LhC;->Y0:LeP1;

    .line 120
    .line 121
    iput v11, v0, LeP1;->h:I

    .line 122
    .line 123
    :cond_6
    invoke-static {}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->I2()Z

    .line 124
    .line 125
    .line 126
    const/16 v0, 0xa

    .line 127
    .line 128
    invoke-virtual {p0}, Ljb;->W0()Lyb;

    .line 129
    .line 130
    .line 131
    move-result-object v2

    .line 132
    invoke-virtual {v2, v0}, Lyb;->i(I)Z

    .line 133
    .line 134
    .line 135
    invoke-static {}, LVu0;->a()LVu0;

    .line 136
    .line 137
    .line 138
    move-result-object v0

    .line 139
    iget-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->C1:LxF;

    .line 140
    .line 141
    iget-object v0, v0, LVu0;->a:Ljava/util/ArrayList;

    .line 142
    .line 143
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 144
    .line 145
    .line 146
    iget-object v0, p0, Lwg;->d0:Lg5;

    .line 147
    .line 148
    iget-object v0, v0, Lorg/chromium/ui/base/WindowAndroid;->y:Lqm2;

    .line 149
    .line 150
    iget-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->w1:LjP1;

    .line 151
    .line 152
    invoke-virtual {v2, v0}, Lsm2;->i(Lqm2;)V

    .line 153
    .line 154
    .line 155
    new-instance v0, LK50;

    .line 156
    .line 157
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 158
    .line 159
    .line 160
    iget-object v2, p0, LhC;->x0:LW32;

    .line 161
    .line 162
    iput-object v2, v0, LK50;->a:LE11;

    .line 163
    .line 164
    new-instance v3, LI50;

    .line 165
    .line 166
    invoke-direct {v3, v0}, LI50;-><init>(LK50;)V

    .line 167
    .line 168
    .line 169
    iput-object v3, v0, LK50;->b:LI50;

    .line 170
    .line 171
    const/4 v4, 0x3

    .line 172
    invoke-virtual {v2, v3, v4}, LG11;->c(Lorg/chromium/base/Callback;I)Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->s2:LK50;

    .line 176
    .line 177
    new-instance v0, Lgq0;

    .line 178
    .line 179
    iget-object v2, p0, Lwg;->e0:LS31;

    .line 180
    .line 181
    new-instance v3, LWW;

    .line 182
    .line 183
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 184
    .line 185
    .line 186
    new-instance v6, LeF;

    .line 187
    .line 188
    const/16 v4, 0xa

    .line 189
    .line 190
    invoke-direct {v6, p0, v4}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 191
    .line 192
    .line 193
    new-instance v8, LeF;

    .line 194
    .line 195
    const/16 v4, 0xb

    .line 196
    .line 197
    invoke-direct {v8, p0, v4}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 198
    .line 199
    .line 200
    iget-object v9, p0, LhC;->q0:LG11;

    .line 201
    .line 202
    iget-object v10, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->G1:LQB1;

    .line 203
    .line 204
    iget-object v4, p0, LhC;->H0:Lln;

    .line 205
    .line 206
    iget-object v7, p0, LhC;->u0:LX32;

    .line 207
    .line 208
    move-object v5, p0

    .line 209
    move-object v1, p0

    .line 210
    invoke-direct/range {v0 .. v10}, Lgq0;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;LS31;LWW;Lln;Lorg/chromium/chrome/browser/ChromeTabbedActivity;LeF;LX32;LeF;LG11;LQB1;)V

    .line 211
    .line 212
    .line 213
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->h2:Lgq0;

    .line 214
    .line 215
    new-instance v2, LeF;

    .line 216
    .line 217
    const/16 v3, 0xc

    .line 218
    .line 219
    invoke-direct {v2, p0, v3}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 220
    .line 221
    .line 222
    new-instance v3, LwD0;

    .line 223
    .line 224
    const/4 v4, 0x1

    .line 225
    invoke-direct {v3, v4, v2}, LwD0;-><init>(ILjava/lang/Object;)V

    .line 226
    .line 227
    .line 228
    iget-object v0, v0, Lgq0;->b:LQ71;

    .line 229
    .line 230
    invoke-virtual {v0, v11, v3}, LQ71;->a(ILwD0;)V

    .line 231
    .line 232
    .line 233
    new-instance v2, LeF;

    .line 234
    .line 235
    const/16 v3, 0xd

    .line 236
    .line 237
    invoke-direct {v2, p0, v3}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 238
    .line 239
    .line 240
    new-instance v3, LwD0;

    .line 241
    .line 242
    invoke-direct {v3, v4, v2}, LwD0;-><init>(ILjava/lang/Object;)V

    .line 243
    .line 244
    .line 245
    invoke-virtual {v0, v12, v3}, LQ71;->a(ILwD0;)V

    .line 246
    .line 247
    .line 248
    sget-object v2, LvD;->W:LXx;

    .line 249
    .line 250
    invoke-virtual {v2}, LXx;->b()Z

    .line 251
    .line 252
    .line 253
    move-result v2

    .line 254
    if-eqz v2, :cond_7

    .line 255
    .line 256
    new-instance v2, LeF;

    .line 257
    .line 258
    const/16 v3, 0xe

    .line 259
    .line 260
    invoke-direct {v2, p0, v3}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 261
    .line 262
    .line 263
    new-instance v3, LwD0;

    .line 264
    .line 265
    const/4 v4, 0x1

    .line 266
    invoke-direct {v3, v4, v2}, LwD0;-><init>(ILjava/lang/Object;)V

    .line 267
    .line 268
    .line 269
    const/4 v2, 0x4

    .line 270
    invoke-virtual {v0, v2, v3}, LQ71;->a(ILwD0;)V

    .line 271
    .line 272
    .line 273
    :cond_7
    sget-object v2, LvD;->o0:LXx;

    .line 274
    .line 275
    invoke-virtual {v2}, LXx;->b()Z

    .line 276
    .line 277
    .line 278
    move-result v2

    .line 279
    if-eqz v2, :cond_8

    .line 280
    .line 281
    new-instance v2, LeF;

    .line 282
    .line 283
    const/16 v3, 0xf

    .line 284
    .line 285
    invoke-direct {v2, p0, v3}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 286
    .line 287
    .line 288
    new-instance v3, LwD0;

    .line 289
    .line 290
    const/4 v4, 0x1

    .line 291
    invoke-direct {v3, v4, v2}, LwD0;-><init>(ILjava/lang/Object;)V

    .line 292
    .line 293
    .line 294
    const/4 v2, 0x5

    .line 295
    invoke-virtual {v0, v2, v3}, LQ71;->a(ILwD0;)V

    .line 296
    .line 297
    .line 298
    :cond_8
    sget-object v2, LvD;->s:LXx;

    .line 299
    .line 300
    invoke-virtual {v2}, LXx;->b()Z

    .line 301
    .line 302
    .line 303
    move-result v2

    .line 304
    if-eqz v2, :cond_9

    .line 305
    .line 306
    new-instance v2, LeF;

    .line 307
    .line 308
    const/16 v3, 0x10

    .line 309
    .line 310
    invoke-direct {v2, p0, v3}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 311
    .line 312
    .line 313
    new-instance v3, LwD0;

    .line 314
    .line 315
    const/4 v4, 0x1

    .line 316
    invoke-direct {v3, v4, v2}, LwD0;-><init>(ILjava/lang/Object;)V

    .line 317
    .line 318
    .line 319
    const/4 v2, 0x2

    .line 320
    invoke-virtual {v0, v2, v3}, LQ71;->a(ILwD0;)V

    .line 321
    .line 322
    .line 323
    :cond_9
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->h2:Lgq0;

    .line 324
    .line 325
    iget-object v0, v0, Lgq0;->a:LwD0;

    .line 326
    .line 327
    new-instance v2, LiF;

    .line 328
    .line 329
    const/4 v3, 0x3

    .line 330
    invoke-direct {v2, v3, p0}, LiF;-><init>(ILjava/lang/Object;)V

    .line 331
    .line 332
    .line 333
    invoke-virtual {v0, v2}, LxD0;->c(Lorg/chromium/base/Callback;)V

    .line 334
    .line 335
    .line 336
    return-void
.end method

.method public final E2(Z)LVE;
    .locals 0

    .line 1
    invoke-super {p0, p1}, LhC;->I(Z)LlW1;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    check-cast p1, LVE;

    .line 6
    .line 7
    return-object p1
.end method

.method public final F2(Landroid/content/Intent;)V
    .locals 2

    .line 1
    const-string v0, "com.google.android.apps.chrome.ACTION_CLOSE_TABS"

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-object p1, p0, LhC;->u0:LX32;

    .line 14
    .line 15
    iget-object p1, p1, LG11;->m:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast p1, LM32;

    .line 18
    .line 19
    const/4 v0, 0x1

    .line 20
    invoke-static {p1, v0}, LpH;->a(LM32;Z)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    const-string v0, "org.chromium.base.ACTION_LOW_MEMORY"

    .line 29
    .line 30
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-eqz v0, :cond_1

    .line 35
    .line 36
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    invoke-virtual {p1}, Landroid/app/Application;->onLowMemory()V

    .line 41
    .line 42
    .line 43
    invoke-virtual {p0}, Landroid/app/Activity;->onLowMemory()V

    .line 44
    .line 45
    .line 46
    return-void

    .line 47
    :cond_1
    const-string v0, "org.chromium.base.ACTION_TRIM_MEMORY"

    .line 48
    .line 49
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-eqz v0, :cond_2

    .line 54
    .line 55
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    .line 56
    .line 57
    .line 58
    move-result-object p1

    .line 59
    const/16 v0, 0x50

    .line 60
    .line 61
    invoke-virtual {p1, v0}, Landroid/app/Application;->onTrimMemory(I)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {p0, v0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->onTrimMemory(I)V

    .line 65
    .line 66
    .line 67
    return-void

    .line 68
    :cond_2
    const-string v0, "org.chromium.base.ACTION_TRIM_MEMORY_RUNNING_CRITICAL"

    .line 69
    .line 70
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    if-eqz v0, :cond_3

    .line 75
    .line 76
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    const/16 v0, 0xf

    .line 81
    .line 82
    invoke-virtual {p1, v0}, Landroid/app/Application;->onTrimMemory(I)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {p0, v0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->onTrimMemory(I)V

    .line 86
    .line 87
    .line 88
    return-void

    .line 89
    :cond_3
    const-string v0, "org.chromium.base.ACTION_TRIM_MEMORY_MODERATE"

    .line 90
    .line 91
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 92
    .line 93
    .line 94
    move-result p1

    .line 95
    if-eqz p1, :cond_4

    .line 96
    .line 97
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    const/16 v0, 0x3c

    .line 102
    .line 103
    invoke-virtual {p1, v0}, Landroid/app/Application;->onTrimMemory(I)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {p0, v0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->onTrimMemory(I)V

    .line 107
    .line 108
    .line 109
    :cond_4
    return-void
.end method

.method public final G2()V
    .locals 4

    .line 1
    const-string v0, "ChromeTabbedActivity.initializeCompositorContent"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v0, v1}, Lorg/chromium/base/TraceEvent;->v0(Ljava/lang/String;Ljava/lang/String;)Lorg/chromium/base/TraceEvent;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    :try_start_0
    iget-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->M1:LYC0;

    .line 9
    .line 10
    const v2, 0x7f010b6f

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0, v2}, Ljb;->findViewById(I)Landroid/view/View;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->O1:Lorg/chromium/chrome/browser/toolbar/top/ToolbarControlContainer;

    .line 18
    .line 19
    invoke-virtual {p0, v1, v2, v3}, LhC;->j2(LiD0;Landroid/view/View;LhO;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 20
    .line 21
    .line 22
    if-eqz v0, :cond_0

    .line 23
    .line 24
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V

    .line 25
    .line 26
    .line 27
    :cond_0
    return-void

    .line 28
    :catchall_0
    move-exception v1

    .line 29
    if-eqz v0, :cond_1

    .line 30
    .line 31
    :try_start_1
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 32
    .line 33
    .line 34
    :catchall_1
    :cond_1
    throw v1
.end method

.method public final H(Landroid/content/Intent;)V
    .locals 4

    .line 1
    const-string v0, "ChromeTabbedActivity.onNewIntentWithNative"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    :try_start_0
    invoke-static {v0, v1}, Lorg/chromium/base/TraceEvent;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    .line 6
    .line 7
    invoke-super {p0, p1}, LhC;->H(Landroid/content/Intent;)V

    .line 8
    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    invoke-static {p1, p0, v2}, LQx0;->s(Landroid/content/Intent;Landroid/content/Context;Z)Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-nez v2, :cond_0

    .line 16
    .line 17
    invoke-virtual {p0, p1}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->M2(Landroid/content/Intent;)Z

    .line 18
    .line 19
    .line 20
    goto :goto_0

    .line 21
    :catchall_0
    move-exception p1

    .line 22
    goto :goto_1

    .line 23
    :cond_0
    :goto_0
    invoke-static {p1}, LUx0;->f(Landroid/content/Intent;)Z

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    if-eqz v2, :cond_1

    .line 28
    .line 29
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->K2()V

    .line 30
    .line 31
    .line 32
    :cond_1
    sget-object v2, LKI;->d:LKI;

    .line 33
    .line 34
    const-string v3, "enable-test-intents"

    .line 35
    .line 36
    invoke-virtual {v2, v3}, LKI;->c(Ljava/lang/String;)Z

    .line 37
    .line 38
    .line 39
    move-result v2

    .line 40
    if-eqz v2, :cond_2

    .line 41
    .line 42
    invoke-virtual {p0, p1}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->F2(Landroid/content/Intent;)V

    .line 43
    .line 44
    .line 45
    :cond_2
    invoke-virtual {p0, p1}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->P2(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    .line 47
    .line 48
    invoke-static {v0, v1}, Lorg/chromium/base/TraceEvent;->x(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    return-void

    .line 52
    :goto_1
    invoke-static {v0, v1}, Lorg/chromium/base/TraceEvent;->x(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    throw p1
.end method

.method public final H2()V
    .locals 9

    .line 1
    sget-object v0, LvD;->k1:LvU0;

    .line 2
    .line 3
    invoke-virtual {v0}, LvU0;->a()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    sget-object v0, LvD;->l1:LvU0;

    .line 10
    .line 11
    invoke-virtual {v0}, LvU0;->a()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    const-string v0, "Chrome.Tab.ArchiveAutoDeleteDecisionMade"

    .line 18
    .line 19
    sget-object v1, LbN;->a:Landroid/content/SharedPreferences;

    .line 20
    .line 21
    const/4 v2, 0x0

    .line 22
    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-nez v0, :cond_0

    .line 27
    .line 28
    new-instance v3, Lhf;

    .line 29
    .line 30
    iget-object v0, p0, LhC;->G0:Lsx1;

    .line 31
    .line 32
    iget-object v5, v0, Lsx1;->L:Lorg/chromium/components/browser_ui/bottomsheet/l;

    .line 33
    .line 34
    new-instance v6, LlV1;

    .line 35
    .line 36
    invoke-direct {v6}, LlV1;-><init>()V

    .line 37
    .line 38
    .line 39
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 40
    .line 41
    invoke-virtual {v0}, LM32;->f()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    invoke-interface {v0}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->a()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-static {v0}, LVe;->f(Lorg/chromium/chrome/browser/profiles/Profile;)LVe;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    iget-object v7, v0, LVe;->U:LHe;

    .line 54
    .line 55
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 56
    .line 57
    invoke-virtual {v0, v2}, LM32;->i(Z)Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 58
    .line 59
    .line 60
    move-result-object v8

    .line 61
    move-object v4, p0

    .line 62
    invoke-direct/range {v3 .. v8}, Lhf;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;Lorg/chromium/components/browser_ui/bottomsheet/l;LlV1;LHe;Lorg/chromium/chrome/browser/tabmodel/TabModel;)V

    .line 63
    .line 64
    .line 65
    iput-object v3, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->B2:Lhf;

    .line 66
    .line 67
    return-void

    .line 68
    :cond_0
    move-object v4, p0

    .line 69
    return-void
.end method

.method public bridge synthetic I(Z)LlW1;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->E2(Z)LVE;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    return-object p1
.end method

.method public final J2(Lorg/chromium/content_public/browser/LoadUrlParams;Ljava/lang/String;ZLandroid/content/Intent;)Lorg/chromium/chrome/browser/tab/Tab;
    .locals 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    move-object/from16 v1, p2

    .line 6
    .line 7
    move-object/from16 v7, p4

    .line 8
    .line 9
    iget-boolean v3, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->W1:Z

    .line 10
    .line 11
    const/4 v9, 0x1

    .line 12
    const/4 v15, 0x0

    .line 13
    if-eqz v3, :cond_1

    .line 14
    .line 15
    const-string v3, "org.chromium.chrome.browser.url_drag_source"

    .line 16
    .line 17
    invoke-static {v7, v3}, LUx0;->u(Landroid/content/Intent;Ljava/lang/String;)Z

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    if-nez v3, :cond_0

    .line 22
    .line 23
    iget-object v3, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->a:Ljava/lang/String;

    .line 24
    .line 25
    invoke-static {v3}, LOn2;->h(Ljava/lang/String;)Z

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    if-nez v3, :cond_1

    .line 30
    .line 31
    :cond_0
    invoke-virtual {v0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->D2()LYC0;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    invoke-virtual {v3, v9, v15}, LYC0;->U(IZ)V

    .line 36
    .line 37
    .line 38
    iget-object v3, v0, LhC;->G0:Lsx1;

    .line 39
    .line 40
    iget-object v3, v3, Lsx1;->I:LLf2;

    .line 41
    .line 42
    iget-boolean v4, v3, LLf2;->I0:Z

    .line 43
    .line 44
    if-eqz v4, :cond_1

    .line 45
    .line 46
    iget-object v3, v3, LLf2;->q:LKg2;

    .line 47
    .line 48
    iget-object v3, v3, LKg2;->a:LWe2;

    .line 49
    .line 50
    invoke-virtual {v3}, LWe2;->e()V

    .line 51
    .line 52
    .line 53
    :cond_1
    invoke-static {v7}, LUx0;->g(Landroid/content/Intent;)Z

    .line 54
    .line 55
    .line 56
    move-result v3

    .line 57
    const/4 v10, 0x0

    .line 58
    if-eqz v3, :cond_a

    .line 59
    .line 60
    const-string v1, "com.google.android.apps.chrome.EXTRA_OPEN_NEW_INCOGNITO_TAB"

    .line 61
    .line 62
    invoke-static {v7, v1, v15}, LUx0;->i(Landroid/content/Intent;Ljava/lang/String;Z)Z

    .line 63
    .line 64
    .line 65
    move-result v1

    .line 66
    const-string v3, "org.chromium.chrome.browser.tab_launch_type"

    .line 67
    .line 68
    invoke-static {v7, v3}, LUx0;->q(Landroid/content/Intent;Ljava/lang/String;)Ljava/io/Serializable;

    .line 69
    .line 70
    .line 71
    move-result-object v3

    .line 72
    check-cast v3, Ljava/lang/Integer;

    .line 73
    .line 74
    if-nez v3, :cond_5

    .line 75
    .line 76
    const-string v3, "com.android.chrome.invoked_from_shortcut"

    .line 77
    .line 78
    invoke-static {v7, v3, v15}, LUx0;->i(Landroid/content/Intent;Ljava/lang/String;Z)Z

    .line 79
    .line 80
    .line 81
    move-result v3

    .line 82
    if-eqz v3, :cond_2

    .line 83
    .line 84
    const/4 v3, 0x7

    .line 85
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 86
    .line 87
    .line 88
    move-result-object v3

    .line 89
    goto :goto_0

    .line 90
    :cond_2
    const-string v3, "com.android.chrome.invoked_from_app_widget"

    .line 91
    .line 92
    invoke-static {v7, v3, v15}, LUx0;->i(Landroid/content/Intent;Ljava/lang/String;Z)Z

    .line 93
    .line 94
    .line 95
    move-result v3

    .line 96
    if-eqz v3, :cond_3

    .line 97
    .line 98
    const/16 v3, 0xf

    .line 99
    .line 100
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 101
    .line 102
    .line 103
    move-result-object v3

    .line 104
    goto :goto_0

    .line 105
    :cond_3
    invoke-static {v7}, Lorg/chromium/chrome/browser/incognito/IncognitoTabLauncher;->a(Landroid/content/Intent;)Z

    .line 106
    .line 107
    .line 108
    move-result v3

    .line 109
    if-eqz v3, :cond_4

    .line 110
    .line 111
    const/16 v3, 0xa

    .line 112
    .line 113
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 114
    .line 115
    .line 116
    move-result-object v3

    .line 117
    goto :goto_0

    .line 118
    :cond_4
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 119
    .line 120
    .line 121
    move-result-object v3

    .line 122
    :cond_5
    :goto_0
    invoke-super {v0, v1}, LhC;->I(Z)LlW1;

    .line 123
    .line 124
    .line 125
    move-result-object v1

    .line 126
    check-cast v1, LVE;

    .line 127
    .line 128
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 129
    .line 130
    .line 131
    move-result v3

    .line 132
    invoke-virtual {v1, v2, v3, v10, v7}, LVE;->k(Lorg/chromium/content_public/browser/LoadUrlParams;ILorg/chromium/chrome/browser/tab/Tab;Landroid/content/Intent;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 133
    .line 134
    .line 135
    move-result-object v3

    .line 136
    const-string v4, "org.chromium.chrome.browser.additional_urls"

    .line 137
    .line 138
    invoke-static {v7, v4}, LUx0;->q(Landroid/content/Intent;Ljava/lang/String;)Ljava/io/Serializable;

    .line 139
    .line 140
    .line 141
    move-result-object v4

    .line 142
    check-cast v4, Ljava/util/List;

    .line 143
    .line 144
    const-string v5, "org.chromium.chrome.browser.open_additional_urls_in_tab_group"

    .line 145
    .line 146
    invoke-static {v7, v5, v15}, LUx0;->i(Landroid/content/Intent;Ljava/lang/String;Z)Z

    .line 147
    .line 148
    .line 149
    move-result v5

    .line 150
    if-eqz v4, :cond_9

    .line 151
    .line 152
    if-eqz v5, :cond_6

    .line 153
    .line 154
    move-object v6, v3

    .line 155
    goto :goto_1

    .line 156
    :cond_6
    move-object v6, v10

    .line 157
    :goto_1
    if-eqz v5, :cond_7

    .line 158
    .line 159
    const/16 v5, 0xe

    .line 160
    .line 161
    goto :goto_2

    .line 162
    :cond_7
    const/4 v5, 0x3

    .line 163
    :goto_2
    move v7, v15

    .line 164
    :goto_3
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 165
    .line 166
    .line 167
    move-result v8

    .line 168
    if-ge v7, v8, :cond_9

    .line 169
    .line 170
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 171
    .line 172
    .line 173
    move-result-object v8

    .line 174
    check-cast v8, Ljava/lang/String;

    .line 175
    .line 176
    new-instance v9, Lorg/chromium/content_public/browser/LoadUrlParams;

    .line 177
    .line 178
    iget-object v11, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->a:Ljava/lang/String;

    .line 179
    .line 180
    invoke-direct {v9, v15, v11}, Lorg/chromium/content_public/browser/LoadUrlParams;-><init>(ILjava/lang/String;)V

    .line 181
    .line 182
    .line 183
    iget-object v11, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->b:Lorg/chromium/url/Origin;

    .line 184
    .line 185
    iput-object v11, v9, Lorg/chromium/content_public/browser/LoadUrlParams;->b:Lorg/chromium/url/Origin;

    .line 186
    .line 187
    iget v11, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->c:I

    .line 188
    .line 189
    iput v11, v9, Lorg/chromium/content_public/browser/LoadUrlParams;->c:I

    .line 190
    .line 191
    iget v11, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->d:I

    .line 192
    .line 193
    iput v11, v9, Lorg/chromium/content_public/browser/LoadUrlParams;->d:I

    .line 194
    .line 195
    iget-object v11, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->e:LPt1;

    .line 196
    .line 197
    iput-object v11, v9, Lorg/chromium/content_public/browser/LoadUrlParams;->e:LPt1;

    .line 198
    .line 199
    iget-object v11, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->f:Ljava/util/HashMap;

    .line 200
    .line 201
    if-eqz v11, :cond_8

    .line 202
    .line 203
    new-instance v11, Ljava/util/HashMap;

    .line 204
    .line 205
    iget-object v12, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->f:Ljava/util/HashMap;

    .line 206
    .line 207
    invoke-direct {v11, v12}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 208
    .line 209
    .line 210
    iput-object v11, v9, Lorg/chromium/content_public/browser/LoadUrlParams;->f:Ljava/util/HashMap;

    .line 211
    .line 212
    :cond_8
    iget-object v11, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->h:Ljava/lang/String;

    .line 213
    .line 214
    iput-object v11, v9, Lorg/chromium/content_public/browser/LoadUrlParams;->h:Ljava/lang/String;

    .line 215
    .line 216
    iget v11, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->i:I

    .line 217
    .line 218
    iput v11, v9, Lorg/chromium/content_public/browser/LoadUrlParams;->i:I

    .line 219
    .line 220
    iget-object v11, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->j:Lorg/chromium/content_public/common/ResourceRequestBody;

    .line 221
    .line 222
    iput-object v11, v9, Lorg/chromium/content_public/browser/LoadUrlParams;->j:Lorg/chromium/content_public/common/ResourceRequestBody;

    .line 223
    .line 224
    iget-object v11, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->k:Ljava/lang/String;

    .line 225
    .line 226
    iput-object v11, v9, Lorg/chromium/content_public/browser/LoadUrlParams;->k:Ljava/lang/String;

    .line 227
    .line 228
    iget-boolean v11, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->l:Z

    .line 229
    .line 230
    iput-boolean v11, v9, Lorg/chromium/content_public/browser/LoadUrlParams;->l:Z

    .line 231
    .line 232
    iget-boolean v11, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->m:Z

    .line 233
    .line 234
    iput-boolean v11, v9, Lorg/chromium/content_public/browser/LoadUrlParams;->m:Z

    .line 235
    .line 236
    iget-wide v11, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->n:J

    .line 237
    .line 238
    iput-wide v11, v9, Lorg/chromium/content_public/browser/LoadUrlParams;->n:J

    .line 239
    .line 240
    iget-wide v11, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->o:J

    .line 241
    .line 242
    iput-wide v11, v9, Lorg/chromium/content_public/browser/LoadUrlParams;->o:J

    .line 243
    .line 244
    iget-boolean v11, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->p:Z

    .line 245
    .line 246
    iput-boolean v11, v9, Lorg/chromium/content_public/browser/LoadUrlParams;->p:Z

    .line 247
    .line 248
    iget-boolean v11, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->q:Z

    .line 249
    .line 250
    iput-boolean v11, v9, Lorg/chromium/content_public/browser/LoadUrlParams;->q:Z

    .line 251
    .line 252
    iget-object v11, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->r:Lorg/chromium/content_public/browser/AdditionalNavigationParams;

    .line 253
    .line 254
    iput-object v11, v9, Lorg/chromium/content_public/browser/LoadUrlParams;->r:Lorg/chromium/content_public/browser/AdditionalNavigationParams;

    .line 255
    .line 256
    iput-object v8, v9, Lorg/chromium/content_public/browser/LoadUrlParams;->a:Ljava/lang/String;

    .line 257
    .line 258
    invoke-virtual {v1, v9, v5, v6, v10}, LVE;->k(Lorg/chromium/content_public/browser/LoadUrlParams;ILorg/chromium/chrome/browser/tab/Tab;Landroid/content/Intent;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 259
    .line 260
    .line 261
    add-int/lit8 v7, v7, 0x1

    .line 262
    .line 263
    goto :goto_3

    .line 264
    :cond_9
    return-object v3

    .line 265
    :cond_a
    sget-object v3, LHr1;->B:Ljava/util/LinkedHashSet;

    .line 266
    .line 267
    const-string v3, "enable-dom-distiller"

    .line 268
    .line 269
    sget-object v4, LKI;->d:LKI;

    .line 270
    .line 271
    invoke-virtual {v4, v3}, LKI;->c(Ljava/lang/String;)Z

    .line 272
    .line 273
    .line 274
    move-result v3

    .line 275
    if-eqz v3, :cond_b

    .line 276
    .line 277
    const-string v3, "disable-reader-mode-bottom-bar"

    .line 278
    .line 279
    invoke-virtual {v4, v3}, LKI;->c(Ljava/lang/String;)Z

    .line 280
    .line 281
    .line 282
    move-result v3

    .line 283
    if-nez v3, :cond_b

    .line 284
    .line 285
    invoke-static {}, Li20;->a()I

    .line 286
    .line 287
    .line 288
    move-result v3

    .line 289
    if-eqz v3, :cond_b

    .line 290
    .line 291
    invoke-virtual {v7}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    .line 292
    .line 293
    .line 294
    move-result-object v3

    .line 295
    const-string v4, "org.chromium.chrome.browser.dom_distiller.EXTRA_READER_MODE_PARENT"

    .line 296
    .line 297
    const/4 v5, -0x1

    .line 298
    invoke-static {v4, v5, v3}, LUx0;->l(Ljava/lang/String;ILandroid/os/Bundle;)I

    .line 299
    .line 300
    .line 301
    move-result v3

    .line 302
    if-eq v3, v5, :cond_b

    .line 303
    .line 304
    invoke-virtual {v7}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    .line 305
    .line 306
    .line 307
    move-result-object v3

    .line 308
    invoke-static {v4, v5, v3}, LUx0;->l(Ljava/lang/String;ILandroid/os/Bundle;)I

    .line 309
    .line 310
    .line 311
    move-result v6

    .line 312
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 313
    .line 314
    .line 315
    if-eq v6, v5, :cond_b

    .line 316
    .line 317
    iget-object v3, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 318
    .line 319
    if-eqz v3, :cond_b

    .line 320
    .line 321
    invoke-virtual {v0}, LhC;->f2()LM32;

    .line 322
    .line 323
    .line 324
    move-result-object v1

    .line 325
    invoke-virtual {v1}, LM32;->p()Z

    .line 326
    .line 327
    .line 328
    move-result v1

    .line 329
    invoke-virtual {v0, v1}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->I(Z)LlW1;

    .line 330
    .line 331
    .line 332
    move-result-object v1

    .line 333
    check-cast v1, LVE;

    .line 334
    .line 335
    new-instance v3, Lorg/chromium/content_public/browser/LoadUrlParams;

    .line 336
    .line 337
    iget-object v2, v2, Lorg/chromium/content_public/browser/LoadUrlParams;->a:Ljava/lang/String;

    .line 338
    .line 339
    invoke-direct {v3, v15, v2}, Lorg/chromium/content_public/browser/LoadUrlParams;-><init>(ILjava/lang/String;)V

    .line 340
    .line 341
    .line 342
    iget-object v2, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 343
    .line 344
    invoke-virtual {v2, v6}, LM32;->l(I)Lorg/chromium/chrome/browser/tab/Tab;

    .line 345
    .line 346
    .line 347
    move-result-object v2

    .line 348
    invoke-virtual {v1, v3, v15, v2, v10}, LVE;->k(Lorg/chromium/content_public/browser/LoadUrlParams;ILorg/chromium/chrome/browser/tab/Tab;Landroid/content/Intent;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 349
    .line 350
    .line 351
    move-result-object v1

    .line 352
    return-object v1

    .line 353
    :cond_b
    invoke-super {v0, v15}, LhC;->I(Z)LlW1;

    .line 354
    .line 355
    .line 356
    move-result-object v3

    .line 357
    check-cast v3, LVE;

    .line 358
    .line 359
    iget-object v4, v3, LVE;->a:LhC;

    .line 360
    .line 361
    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 362
    .line 363
    .line 364
    move-result-object v4

    .line 365
    invoke-static {v1, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    .line 366
    .line 367
    .line 368
    move-result v4

    .line 369
    if-nez p3, :cond_c

    .line 370
    .line 371
    if-eqz v4, :cond_d

    .line 372
    .line 373
    :cond_c
    move-object v1, v3

    .line 374
    move-object v3, v10

    .line 375
    goto/16 :goto_6

    .line 376
    .line 377
    :cond_d
    if-nez v1, :cond_e

    .line 378
    .line 379
    const-string v1, "com.google.android.apps.chrome.unknown_app"

    .line 380
    .line 381
    :cond_e
    move-object v11, v1

    .line 382
    move v6, v15

    .line 383
    :goto_4
    iget-object v1, v3, LVE;->i:Lu32;

    .line 384
    .line 385
    invoke-interface {v1}, LJ02;->getCount()I

    .line 386
    .line 387
    .line 388
    move-result v1

    .line 389
    if-ge v6, v1, :cond_11

    .line 390
    .line 391
    iget-object v1, v3, LVE;->i:Lu32;

    .line 392
    .line 393
    invoke-interface {v1, v6}, LJ02;->getTabAt(I)Lorg/chromium/chrome/browser/tab/Tab;

    .line 394
    .line 395
    .line 396
    move-result-object v12

    .line 397
    invoke-static {v12}, LyV1;->g(Lorg/chromium/chrome/browser/tab/Tab;)LyV1;

    .line 398
    .line 399
    .line 400
    move-result-object v1

    .line 401
    if-eqz v1, :cond_f

    .line 402
    .line 403
    iget-object v1, v1, LyV1;->n:Ljava/lang/String;

    .line 404
    .line 405
    goto :goto_5

    .line 406
    :cond_f
    move-object v1, v10

    .line 407
    :goto_5
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 408
    .line 409
    .line 410
    move-result v1

    .line 411
    if-eqz v1, :cond_10

    .line 412
    .line 413
    const/4 v5, 0x0

    .line 414
    const/4 v8, 0x0

    .line 415
    move-object v1, v3

    .line 416
    const/4 v3, 0x0

    .line 417
    const/4 v4, 0x1

    .line 418
    invoke-virtual/range {v1 .. v8}, LVE;->l(Lorg/chromium/content_public/browser/LoadUrlParams;Ljava/lang/String;ILorg/chromium/chrome/browser/tab/Tab;ILandroid/content/Intent;Z)Lorg/chromium/chrome/browser/tab/Tab;

    .line 419
    .line 420
    .line 421
    move-result-object v2

    .line 422
    invoke-static {v2}, LyV1;->f(Lorg/chromium/chrome/browser/tab/Tab;)LyV1;

    .line 423
    .line 424
    .line 425
    move-result-object v3

    .line 426
    iput-object v11, v3, LyV1;->n:Ljava/lang/String;

    .line 427
    .line 428
    iget-object v1, v1, LVE;->i:Lu32;

    .line 429
    .line 430
    invoke-interface {v1}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->v()Lm52;

    .line 431
    .line 432
    .line 433
    move-result-object v1

    .line 434
    move-object v3, v10

    .line 435
    new-instance v10, LOV1;

    .line 436
    .line 437
    new-array v4, v9, [Lorg/chromium/chrome/browser/tab/Tab;

    .line 438
    .line 439
    const/4 v5, 0x0

    .line 440
    aput-object v12, v4, v5

    .line 441
    .line 442
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 443
    .line 444
    .line 445
    move-result-object v11

    .line 446
    const/16 v18, 0x0

    .line 447
    .line 448
    const/16 v20, 0x0

    .line 449
    .line 450
    const/4 v12, 0x0

    .line 451
    const/4 v13, 0x0

    .line 452
    const/4 v14, 0x0

    .line 453
    const/16 v16, 0x0

    .line 454
    .line 455
    const/16 v17, 0x1

    .line 456
    .line 457
    const/16 v19, 0x0

    .line 458
    .line 459
    invoke-direct/range {v10 .. v20}, LOV1;-><init>(Ljava/util/List;ZLorg/chromium/chrome/browser/tab/Tab;ZZZZILjava/lang/Runnable;Z)V

    .line 460
    .line 461
    .line 462
    invoke-interface {v1, v10, v15, v3}, Lm52;->d(LOV1;ZLq32;)V

    .line 463
    .line 464
    .line 465
    return-object v2

    .line 466
    :cond_10
    move-object v1, v3

    .line 467
    move-object v3, v10

    .line 468
    add-int/lit8 v6, v6, 0x1

    .line 469
    .line 470
    move-object v3, v1

    .line 471
    goto :goto_4

    .line 472
    :cond_11
    move-object v1, v3

    .line 473
    move-object v3, v10

    .line 474
    invoke-virtual {v1, v2, v9, v3, v7}, LVE;->k(Lorg/chromium/content_public/browser/LoadUrlParams;ILorg/chromium/chrome/browser/tab/Tab;Landroid/content/Intent;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 475
    .line 476
    .line 477
    move-result-object v1

    .line 478
    invoke-static {v1}, LyV1;->f(Lorg/chromium/chrome/browser/tab/Tab;)LyV1;

    .line 479
    .line 480
    .line 481
    move-result-object v2

    .line 482
    iput-object v11, v2, LyV1;->n:Ljava/lang/String;

    .line 483
    .line 484
    return-object v1

    .line 485
    :goto_6
    xor-int/2addr v4, v9

    .line 486
    invoke-virtual {v1, v2, v4, v3, v7}, LVE;->k(Lorg/chromium/content_public/browser/LoadUrlParams;ILorg/chromium/chrome/browser/tab/Tab;Landroid/content/Intent;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 487
    .line 488
    .line 489
    move-result-object v1

    .line 490
    return-object v1
.end method

.method public final K2()V
    .locals 6

    .line 1
    sget-object v0, LvD;->a:LXx;

    .line 2
    .line 3
    sget-object v0, LwD;->b:LwD;

    .line 4
    .line 5
    const-string v1, "ReengagementNotification"

    .line 6
    .line 7
    invoke-virtual {v0, v1}, LKb0;->f(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->k2:Lyy;

    .line 14
    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    new-instance v1, LP31;

    .line 18
    .line 19
    new-instance v2, LlF;

    .line 20
    .line 21
    const/4 v3, 0x2

    .line 22
    invoke-direct {v2, v3}, LlF;-><init>(I)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, v2}, Lyy;->b(Lorg/chromium/base/Callback;)Lwy;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    iget-object v2, p0, LhC;->x0:LW32;

    .line 30
    .line 31
    invoke-direct {v1, v2, v0}, LP31;-><init>(LE11;Lorg/chromium/base/Callback;)V

    .line 32
    .line 33
    .line 34
    :cond_0
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->c2:LzD;

    .line 35
    .line 36
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 37
    .line 38
    .line 39
    sget-object v0, LbN;->a:Landroid/content/SharedPreferences;

    .line 40
    .line 41
    const-string v1, "ChromeTabbedActivity.BackgroundTimeMs"

    .line 42
    .line 43
    const-wide/16 v2, -0x1

    .line 44
    .line 45
    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 46
    .line 47
    .line 48
    move-result-wide v0

    .line 49
    cmp-long v4, v0, v2

    .line 50
    .line 51
    if-nez v4, :cond_1

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 55
    .line 56
    .line 57
    move-result-wide v2

    .line 58
    sub-long/2addr v2, v0

    .line 59
    :goto_0
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->I1:LTI0;

    .line 60
    .line 61
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 62
    .line 63
    .line 64
    const-string v1, "MobileStartup.MainIntentReceived"

    .line 65
    .line 66
    invoke-static {v1}, LMs1;->a(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    const-wide/32 v4, 0x5265c00

    .line 70
    .line 71
    .line 72
    cmp-long v1, v2, v4

    .line 73
    .line 74
    if-ltz v1, :cond_2

    .line 75
    .line 76
    const-string v1, "MobileStartup.MainIntentReceived.After24Hours"

    .line 77
    .line 78
    invoke-static {v1}, LMs1;->a(Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    goto :goto_1

    .line 82
    :cond_2
    const-wide/32 v4, 0x2932e00

    .line 83
    .line 84
    .line 85
    cmp-long v1, v2, v4

    .line 86
    .line 87
    if-ltz v1, :cond_3

    .line 88
    .line 89
    const-string v1, "MobileStartup.MainIntentReceived.After12Hours"

    .line 90
    .line 91
    invoke-static {v1}, LMs1;->a(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    goto :goto_1

    .line 95
    :cond_3
    const-wide/32 v4, 0x1499700

    .line 96
    .line 97
    .line 98
    cmp-long v1, v2, v4

    .line 99
    .line 100
    if-ltz v1, :cond_4

    .line 101
    .line 102
    const-string v1, "MobileStartup.MainIntentReceived.After6Hours"

    .line 103
    .line 104
    invoke-static {v1}, LMs1;->a(Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    goto :goto_1

    .line 108
    :cond_4
    const-wide/32 v4, 0x36ee80

    .line 109
    .line 110
    .line 111
    cmp-long v1, v2, v4

    .line 112
    .line 113
    if-ltz v1, :cond_5

    .line 114
    .line 115
    const-string v1, "MobileStartup.MainIntentReceived.After1Hour"

    .line 116
    .line 117
    invoke-static {v1}, LMs1;->a(Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    :cond_5
    :goto_1
    invoke-virtual {v0}, LTI0;->a()V

    .line 121
    .line 122
    .line 123
    return-void
.end method

.method public final L2(ILandroid/content/Intent;)I
    .locals 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-class v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const/4 v1, 0x0

    .line 12
    if-eqz v0, :cond_4

    .line 13
    .line 14
    const-string v0, "android.intent.action.VIEW"

    .line 15
    .line 16
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-eqz v0, :cond_4

    .line 25
    .line 26
    invoke-virtual {p2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    if-eqz v0, :cond_4

    .line 31
    .line 32
    invoke-virtual {p2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    const-string v2, "com.google.android.apps.chrome.Main"

    .line 41
    .line 42
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    if-eqz v0, :cond_4

    .line 47
    .line 48
    new-instance v0, LKC0;

    .line 49
    .line 50
    invoke-direct {v0, p0, p2}, LKC0;-><init>(Landroid/app/Activity;Landroid/content/Intent;)V

    .line 51
    .line 52
    .line 53
    iget-object v2, v0, LKC0;->b:Landroid/content/Intent;

    .line 54
    .line 55
    invoke-static {v2}, LKC0;->d(Landroid/content/Intent;)Z

    .line 56
    .line 57
    .line 58
    move-result v2

    .line 59
    const/4 v3, 0x1

    .line 60
    if-nez v2, :cond_0

    .line 61
    .line 62
    goto :goto_0

    .line 63
    :cond_0
    invoke-virtual {v0}, LKC0;->e()Z

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    if-eqz v0, :cond_1

    .line 68
    .line 69
    move v1, v3

    .line 70
    :cond_1
    :goto_0
    if-eq p1, v3, :cond_2

    .line 71
    .line 72
    const/4 v0, 0x2

    .line 73
    :cond_2
    if-nez v1, :cond_4

    .line 74
    .line 75
    const/4 p1, 0x0

    .line 76
    invoke-static {p1, p2}, LQx0;->d(Landroid/app/Activity;Landroid/content/Intent;)I

    .line 77
    .line 78
    .line 79
    move-result p1

    .line 80
    const/4 v0, 0x5

    .line 81
    if-ne p1, v0, :cond_4

    .line 82
    .line 83
    invoke-static {}, Lorg/chromium/base/ApkInfo;->a()Lorg/chromium/base/ApkInfo;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    iget-object p1, p1, Lorg/chromium/base/ApkInfo;->b:Lorg/chromium/base/IApkInfo;

    .line 88
    .line 89
    iget-boolean p1, p1, Lorg/chromium/base/IApkInfo;->q:Z

    .line 90
    .line 91
    if-eqz p1, :cond_4

    .line 92
    .line 93
    sget-object p1, LKI;->d:LKI;

    .line 94
    .line 95
    const-string v0, "dont-crash-on-view-main-intents"

    .line 96
    .line 97
    invoke-virtual {p1, v0}, LKI;->c(Ljava/lang/String;)Z

    .line 98
    .line 99
    .line 100
    move-result p1

    .line 101
    if-nez p1, :cond_4

    .line 102
    .line 103
    invoke-virtual {p2}, Landroid/content/Intent;->toString()Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object p1

    .line 107
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    .line 108
    .line 109
    .line 110
    move-result-object p2

    .line 111
    if-eqz p2, :cond_3

    .line 112
    .line 113
    const-string v0, ", "

    .line 114
    .line 115
    invoke-virtual {p2}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    .line 116
    .line 117
    .line 118
    move-result-object p2

    .line 119
    invoke-static {v0, p2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object p2

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    .line 124
    .line 125
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 126
    .line 127
    .line 128
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    const-string p1, ", extras.keySet = ["

    .line 132
    .line 133
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    .line 138
    .line 139
    const-string p1, "]"

    .line 140
    .line 141
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    .line 143
    .line 144
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object p1

    .line 148
    :cond_3
    const-string p2, "VIEW intent sent to .Main activity alias was not dispatched. PLEASE report the following info to crbug.com/789732: \""

    .line 149
    .line 150
    const-string v0, "\". Use --dont-crash-on-view-main-intents flag to disable this check."

    .line 151
    .line 152
    invoke-static {p2, p1, v0}, LdM0;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object p1

    .line 156
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 157
    .line 158
    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 159
    .line 160
    .line 161
    throw p2

    .line 162
    :cond_4
    return v1
.end method

.method public final M1()LGC0;
    .locals 1

    .line 1
    new-instance v0, Le82;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Le82;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method

.method public final M2(Landroid/content/Intent;)Z
    .locals 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v5, p1

    .line 4
    .line 5
    invoke-static {v5}, LQx0;->j(Landroid/content/Intent;)LBY1;

    .line 6
    .line 7
    .line 8
    move-result-object v6

    .line 9
    const/4 v7, -0x1

    .line 10
    const-string v8, "com.android.browser.application_id"

    .line 11
    .line 12
    if-eqz v6, :cond_b

    .line 13
    .line 14
    iget-object v11, v6, LBY1;->k:Ljava/util/ArrayList;

    .line 15
    .line 16
    invoke-static {v5}, LQx0;->l(Landroid/content/Intent;)I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    iget-object v12, v6, LBY1;->d:Lorg/chromium/base/Token;

    .line 21
    .line 22
    iget-boolean v13, v6, LBY1;->h:Z

    .line 23
    .line 24
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 25
    .line 26
    .line 27
    move-result v14

    .line 28
    const-string v1, "Android.Reparent.TabGroup.GroupSize"

    .line 29
    .line 30
    invoke-static {v14, v1}, LLs1;->d(ILjava/lang/String;)V

    .line 31
    .line 32
    .line 33
    new-instance v15, Ljava/util/LinkedList;

    .line 34
    .line 35
    invoke-direct {v15}, Ljava/util/LinkedList;-><init>()V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    const/4 v3, 0x0

    .line 43
    :goto_0
    if-ge v3, v1, :cond_0

    .line 44
    .line 45
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v4

    .line 49
    add-int/lit8 v16, v3, 0x1

    .line 50
    .line 51
    check-cast v4, Ljava/util/Map$Entry;

    .line 52
    .line 53
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    check-cast v3, Ljava/lang/Integer;

    .line 58
    .line 59
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 60
    .line 61
    .line 62
    move-result v3

    .line 63
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v4

    .line 67
    check-cast v4, Ljava/lang/String;

    .line 68
    .line 69
    const-string v10, "com.android.chrome.tab_id"

    .line 70
    .line 71
    invoke-virtual {v5, v10, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 72
    .line 73
    .line 74
    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 75
    .line 76
    .line 77
    move-result-object v3

    .line 78
    invoke-virtual {v5, v3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 79
    .line 80
    .line 81
    iget-wide v9, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->t2:J

    .line 82
    .line 83
    invoke-static {v9, v10, v5, v4}, LQx0;->a(JLandroid/content/Intent;Ljava/lang/String;)Lorg/chromium/content_public/browser/LoadUrlParams;

    .line 84
    .line 85
    .line 86
    move-result-object v3

    .line 87
    move v4, v1

    .line 88
    move-object v1, v3

    .line 89
    invoke-static {v5, v8}, LUx0;->t(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v3

    .line 93
    move v9, v4

    .line 94
    const/4 v4, -0x1

    .line 95
    invoke-virtual/range {v0 .. v5}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q2(Lorg/chromium/content_public/browser/LoadUrlParams;ILjava/lang/String;ILandroid/content/Intent;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 96
    .line 97
    .line 98
    move-result-object v1

    .line 99
    const/4 v3, 0x0

    .line 100
    invoke-virtual {v15, v3, v1}, Ljava/util/LinkedList;->add(ILjava/lang/Object;)V

    .line 101
    .line 102
    .line 103
    move v1, v9

    .line 104
    move/from16 v3, v16

    .line 105
    .line 106
    goto :goto_0

    .line 107
    :cond_0
    iget-object v1, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 108
    .line 109
    iget-object v1, v1, LM32;->d:LKY1;

    .line 110
    .line 111
    iget-boolean v2, v6, LBY1;->j:Z

    .line 112
    .line 113
    invoke-virtual {v1, v2}, LKY1;->c(Z)LGY1;

    .line 114
    .line 115
    .line 116
    move-result-object v1

    .line 117
    iget-object v2, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->M1:LYC0;

    .line 118
    .line 119
    if-eqz v2, :cond_2

    .line 120
    .line 121
    invoke-virtual {v2}, LiD0;->q()LNR1;

    .line 122
    .line 123
    .line 124
    move-result-object v2

    .line 125
    if-eqz v2, :cond_1

    .line 126
    .line 127
    invoke-virtual {v2}, LNR1;->u()I

    .line 128
    .line 129
    .line 130
    move-result v2

    .line 131
    if-nez v2, :cond_1

    .line 132
    .line 133
    goto :goto_1

    .line 134
    :cond_1
    const/4 v2, 0x0

    .line 135
    goto :goto_2

    .line 136
    :cond_2
    :goto_1
    const/4 v2, 0x1

    .line 137
    :goto_2
    const-string v3, "com.android.chrome.tab_index"

    .line 138
    .line 139
    invoke-virtual {v5, v3, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 140
    .line 141
    .line 142
    move-result v3

    .line 143
    invoke-virtual {v0}, LhC;->c2()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 144
    .line 145
    .line 146
    move-result-object v4

    .line 147
    if-nez v13, :cond_3

    .line 148
    .line 149
    :goto_3
    const/4 v2, 0x1

    .line 150
    goto :goto_4

    .line 151
    :cond_3
    const/4 v7, 0x3

    .line 152
    if-nez v2, :cond_5

    .line 153
    .line 154
    invoke-interface {v4, v3, v7}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->p(II)V

    .line 155
    .line 156
    .line 157
    :cond_4
    const/4 v2, 0x0

    .line 158
    goto :goto_4

    .line 159
    :cond_5
    invoke-static {v4}, Lm42;->b(LJ02;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 160
    .line 161
    .line 162
    move-result-object v2

    .line 163
    if-nez v2, :cond_6

    .line 164
    .line 165
    const/4 v3, 0x0

    .line 166
    invoke-interface {v4, v3, v7}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->p(II)V

    .line 167
    .line 168
    .line 169
    :cond_6
    if-eqz v2, :cond_4

    .line 170
    .line 171
    goto :goto_3

    .line 172
    :goto_4
    iget-object v3, v6, LBY1;->f:Ljava/lang/String;

    .line 173
    .line 174
    iget v4, v6, LBY1;->e:I

    .line 175
    .line 176
    check-cast v1, LFY1;

    .line 177
    .line 178
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 179
    .line 180
    .line 181
    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    .line 182
    .line 183
    .line 184
    move-result v6

    .line 185
    if-eqz v6, :cond_7

    .line 186
    .line 187
    const/4 v6, 0x0

    .line 188
    goto :goto_5

    .line 189
    :cond_7
    const/4 v6, 0x0

    .line 190
    invoke-virtual {v15, v6}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    .line 191
    .line 192
    .line 193
    move-result-object v7

    .line 194
    check-cast v7, Lorg/chromium/chrome/browser/tab/Tab;

    .line 195
    .line 196
    invoke-virtual {v1, v7, v12}, LFY1;->E(Lorg/chromium/chrome/browser/tab/Tab;Lorg/chromium/base/Token;)V

    .line 197
    .line 198
    .line 199
    invoke-virtual {v15}, Ljava/util/LinkedList;->size()I

    .line 200
    .line 201
    .line 202
    move-result v8

    .line 203
    const/4 v9, 0x1

    .line 204
    if-ne v8, v9, :cond_8

    .line 205
    .line 206
    goto :goto_5

    .line 207
    :cond_8
    invoke-virtual {v1, v15, v7, v6}, LFY1;->o0(Ljava/util/List;Lorg/chromium/chrome/browser/tab/Tab;Z)V

    .line 208
    .line 209
    .line 210
    :goto_5
    invoke-virtual {v15, v6}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    .line 211
    .line 212
    .line 213
    move-result-object v7

    .line 214
    check-cast v7, Lorg/chromium/chrome/browser/tab/Tab;

    .line 215
    .line 216
    invoke-interface {v7}, Lorg/chromium/chrome/browser/tab/Tab;->D()I

    .line 217
    .line 218
    .line 219
    move-result v7

    .line 220
    invoke-virtual {v1, v7, v4}, LFY1;->B0(II)V

    .line 221
    .line 222
    .line 223
    invoke-virtual {v1, v7, v3}, LFY1;->C0(ILjava/lang/String;)V

    .line 224
    .line 225
    .line 226
    if-eqz v2, :cond_9

    .line 227
    .line 228
    invoke-virtual {v1, v7, v13, v6}, LFY1;->A0(IZZ)V

    .line 229
    .line 230
    .line 231
    :cond_9
    invoke-virtual {v1, v12}, LFY1;->a0(Lorg/chromium/base/Token;)I

    .line 232
    .line 233
    .line 234
    move-result v1

    .line 235
    const-string v2, "Android.Reparent.TabGroup.GroupSize.Diff"

    .line 236
    .line 237
    sub-int/2addr v14, v1

    .line 238
    invoke-static {v14, v2}, LLs1;->d(ILjava/lang/String;)V

    .line 239
    .line 240
    .line 241
    const-wide/16 v1, -0x1

    .line 242
    .line 243
    const-string v3, "org.chromium.chrome.browser.reparent_start_time"

    .line 244
    .line 245
    invoke-static {v1, v2, v5, v3}, LUx0;->n(JLandroid/content/Intent;Ljava/lang/String;)J

    .line 246
    .line 247
    .line 248
    move-result-wide v1

    .line 249
    const-wide/16 v6, 0x0

    .line 250
    .line 251
    cmp-long v4, v1, v6

    .line 252
    .line 253
    if-lez v4, :cond_a

    .line 254
    .line 255
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 256
    .line 257
    .line 258
    move-result-wide v6

    .line 259
    const-string v4, "Android.Reparent.TabGroup.Duration"

    .line 260
    .line 261
    sub-long/2addr v6, v1

    .line 262
    invoke-static {v6, v7, v4}, LLs1;->k(JLjava/lang/String;)V

    .line 263
    .line 264
    .line 265
    :cond_a
    invoke-static {v5, v3}, LUx0;->v(Landroid/content/Intent;Ljava/lang/String;)V

    .line 266
    .line 267
    .line 268
    const-string v1, "org.chromium.chrome.browser.tab_group_metadata"

    .line 269
    .line 270
    invoke-static {v5, v1}, LUx0;->v(Landroid/content/Intent;Ljava/lang/String;)V

    .line 271
    .line 272
    .line 273
    const/16 v17, 0x1

    .line 274
    .line 275
    return v17

    .line 276
    :cond_b
    invoke-static {v5}, LQx0;->n(Landroid/content/Intent;)Ljava/lang/String;

    .line 277
    .line 278
    .line 279
    move-result-object v1

    .line 280
    invoke-static {v5}, LQx0;->l(Landroid/content/Intent;)I

    .line 281
    .line 282
    .line 283
    move-result v2

    .line 284
    invoke-static {v5}, LQx0;->f(Landroid/content/Intent;)I

    .line 285
    .line 286
    .line 287
    move-result v4

    .line 288
    if-nez v1, :cond_c

    .line 289
    .line 290
    if-ne v4, v7, :cond_c

    .line 291
    .line 292
    const/16 v18, 0x0

    .line 293
    .line 294
    return v18

    .line 295
    :cond_c
    iget-wide v6, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->t2:J

    .line 296
    .line 297
    invoke-static {v6, v7, v5, v1}, LQx0;->a(JLandroid/content/Intent;Ljava/lang/String;)Lorg/chromium/content_public/browser/LoadUrlParams;

    .line 298
    .line 299
    .line 300
    move-result-object v3

    .line 301
    invoke-static {v5}, LQx0;->n(Landroid/content/Intent;)Ljava/lang/String;

    .line 302
    .line 303
    .line 304
    move-result-object v6

    .line 305
    if-nez v6, :cond_d

    .line 306
    .line 307
    goto :goto_7

    .line 308
    :cond_d
    invoke-static {v6}, Lia0;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 309
    .line 310
    .line 311
    move-result-object v7

    .line 312
    const-string v9, "content"

    .line 313
    .line 314
    invoke-static {v7, v9}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    .line 315
    .line 316
    .line 317
    move-result v9

    .line 318
    const-string v10, "file"

    .line 319
    .line 320
    invoke-static {v7, v10}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    .line 321
    .line 322
    .line 323
    move-result v7

    .line 324
    if-nez v9, :cond_e

    .line 325
    .line 326
    if-nez v7, :cond_e

    .line 327
    .line 328
    goto :goto_7

    .line 329
    :cond_e
    invoke-virtual {v5}, Landroid/content/Intent;->getType()Ljava/lang/String;

    .line 330
    .line 331
    .line 332
    move-result-object v9

    .line 333
    if-eqz v9, :cond_f

    .line 334
    .line 335
    const-string v10, "multipart/related"

    .line 336
    .line 337
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 338
    .line 339
    .line 340
    move-result v10

    .line 341
    if-nez v10, :cond_11

    .line 342
    .line 343
    const-string v10, "message/rfc822"

    .line 344
    .line 345
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 346
    .line 347
    .line 348
    move-result v10

    .line 349
    if-eqz v10, :cond_f

    .line 350
    .line 351
    goto :goto_6

    .line 352
    :cond_f
    if-eqz v7, :cond_12

    .line 353
    .line 354
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 355
    .line 356
    .line 357
    move-result v7

    .line 358
    if-nez v7, :cond_10

    .line 359
    .line 360
    const-string v7, "application/octet-stream"

    .line 361
    .line 362
    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 363
    .line 364
    .line 365
    move-result v7

    .line 366
    if-nez v7, :cond_10

    .line 367
    .line 368
    goto :goto_7

    .line 369
    :cond_10
    invoke-static {v6}, LTd0;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 370
    .line 371
    .line 372
    move-result-object v6

    .line 373
    const-string v7, "mhtml"

    .line 374
    .line 375
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 376
    .line 377
    .line 378
    move-result v7

    .line 379
    if-nez v7, :cond_11

    .line 380
    .line 381
    const-string v7, "mht"

    .line 382
    .line 383
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 384
    .line 385
    .line 386
    move-result v6

    .line 387
    if-eqz v6, :cond_12

    .line 388
    .line 389
    :cond_11
    :goto_6
    if-nez v2, :cond_12

    .line 390
    .line 391
    iget-object v6, v3, Lorg/chromium/content_public/browser/LoadUrlParams;->e:LPt1;

    .line 392
    .line 393
    if-nez v6, :cond_12

    .line 394
    .line 395
    iget-object v6, v3, Lorg/chromium/content_public/browser/LoadUrlParams;->h:Ljava/lang/String;

    .line 396
    .line 397
    if-nez v6, :cond_12

    .line 398
    .line 399
    iget-object v2, v0, Lwg;->e0:LS31;

    .line 400
    .line 401
    new-instance v3, LhF;

    .line 402
    .line 403
    invoke-direct {v3, v0, v1, v5}, LhF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;Ljava/lang/String;Landroid/content/Intent;)V

    .line 404
    .line 405
    .line 406
    invoke-interface {v2, v3}, LS31;->o(Lorg/chromium/base/Callback;)V

    .line 407
    .line 408
    .line 409
    const/16 v17, 0x1

    .line 410
    .line 411
    return v17

    .line 412
    :cond_12
    :goto_7
    const/16 v17, 0x1

    .line 413
    .line 414
    invoke-static {v5, v8}, LUx0;->t(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    .line 415
    .line 416
    .line 417
    move-result-object v1

    .line 418
    move-object/from16 v19, v3

    .line 419
    .line 420
    move-object v3, v1

    .line 421
    move-object/from16 v1, v19

    .line 422
    .line 423
    invoke-virtual/range {v0 .. v5}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q2(Lorg/chromium/content_public/browser/LoadUrlParams;ILjava/lang/String;ILandroid/content/Intent;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 424
    .line 425
    .line 426
    return v17
.end method

.method public final N1()Lsx1;
    .locals 47

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    new-instance v0, Le92;

    .line 4
    .line 5
    new-instance v2, LiF;

    .line 6
    .line 7
    const/4 v3, 0x5

    .line 8
    invoke-direct {v2, v3, v1}, LiF;-><init>(ILjava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v1}, LhC;->a2()LOw;

    .line 12
    .line 13
    .line 14
    move-result-object v14

    .line 15
    iget-object v15, v1, Lwg;->d0:Lg5;

    .line 16
    .line 17
    new-instance v3, LeF;

    .line 18
    .line 19
    const/16 v4, 0x12

    .line 20
    .line 21
    invoke-direct {v3, v1, v4}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 22
    .line 23
    .line 24
    new-instance v4, LnF;

    .line 25
    .line 26
    const/4 v5, 0x1

    .line 27
    invoke-direct {v4, v1, v5}, LnF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 28
    .line 29
    .line 30
    new-instance v5, LnF;

    .line 31
    .line 32
    const/4 v6, 0x2

    .line 33
    invoke-direct {v5, v1, v6}, LnF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v1}, LhC;->a2()LOw;

    .line 37
    .line 38
    .line 39
    move-result-object v6

    .line 40
    iget-object v6, v6, LOw;->J:LKi0;

    .line 41
    .line 42
    iget-object v7, v1, LhC;->K0:LG11;

    .line 43
    .line 44
    new-instance v8, LeF;

    .line 45
    .line 46
    const/16 v9, 0xa

    .line 47
    .line 48
    invoke-direct {v8, v1, v9}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 49
    .line 50
    .line 51
    new-instance v9, LeF;

    .line 52
    .line 53
    const/16 v10, 0x13

    .line 54
    .line 55
    invoke-direct {v9, v1, v10}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 56
    .line 57
    .line 58
    new-instance v34, LT31;

    .line 59
    .line 60
    invoke-direct/range {v34 .. v34}, LT31;-><init>()V

    .line 61
    .line 62
    .line 63
    iget-object v10, v1, LDC;->Q:LCw0;

    .line 64
    .line 65
    new-instance v11, LrF;

    .line 66
    .line 67
    invoke-direct {v11, v1}, LrF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V

    .line 68
    .line 69
    .line 70
    new-instance v12, LiF;

    .line 71
    .line 72
    const/4 v13, 0x6

    .line 73
    invoke-direct {v12, v13, v1}, LiF;-><init>(ILjava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 77
    .line 78
    .line 79
    move-result-object v13

    .line 80
    invoke-virtual {v13}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    .line 81
    .line 82
    .line 83
    move-result-object v13

    .line 84
    invoke-static {v13}, LQx0;->o(Landroid/os/Bundle;)Z

    .line 85
    .line 86
    .line 87
    move-result v39

    .line 88
    iget-object v13, v1, Lwg;->f0:Landroid/os/Bundle;

    .line 89
    .line 90
    move-object/from16 v16, v0

    .line 91
    .line 92
    iget-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->K1:LfU0;

    .line 93
    .line 94
    move-object/from16 v42, v0

    .line 95
    .line 96
    new-instance v0, LG11;

    .line 97
    .line 98
    const/16 v17, 0x0

    .line 99
    .line 100
    move-object/from16 v18, v2

    .line 101
    .line 102
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 103
    .line 104
    .line 105
    move-result-object v2

    .line 106
    invoke-direct {v0, v2}, LG11;-><init>(Ljava/lang/Object;)V

    .line 107
    .line 108
    .line 109
    new-instance v2, LmF;

    .line 110
    .line 111
    move-object/from16 v19, v3

    .line 112
    .line 113
    const/4 v3, 0x1

    .line 114
    invoke-direct {v2, v1, v0, v3}, LmF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;Ljava/lang/Object;I)V

    .line 115
    .line 116
    .line 117
    move-object/from16 v37, v11

    .line 118
    .line 119
    iget-object v11, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->A1:LT31;

    .line 120
    .line 121
    invoke-virtual {v11, v2}, LT31;->l(Lorg/chromium/base/Callback;)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    iget-object v2, v1, LDC;->S:Lv60;

    .line 125
    .line 126
    iget-object v3, v1, LhC;->A0:LG11;

    .line 127
    .line 128
    move-object/from16 v46, v3

    .line 129
    .line 130
    iget-object v3, v1, LhC;->s0:LqH1;

    .line 131
    .line 132
    move-object/from16 v22, v4

    .line 133
    .line 134
    iget-object v4, v1, LhC;->D0:La5;

    .line 135
    .line 136
    move-object/from16 v23, v5

    .line 137
    .line 138
    iget-object v5, v1, LhC;->x0:LW32;

    .line 139
    .line 140
    move-object/from16 v25, v6

    .line 141
    .line 142
    iget-object v6, v1, LhC;->y0:LG11;

    .line 143
    .line 144
    move-object/from16 v27, v7

    .line 145
    .line 146
    iget-object v7, v1, LhC;->z0:LG11;

    .line 147
    .line 148
    move-object/from16 v28, v8

    .line 149
    .line 150
    iget-object v8, v1, LhC;->u0:LX32;

    .line 151
    .line 152
    move-object/from16 v31, v9

    .line 153
    .line 154
    iget-object v9, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->y1:LT31;

    .line 155
    .line 156
    move-object/from16 v36, v10

    .line 157
    .line 158
    iget-object v10, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->z1:LT31;

    .line 159
    .line 160
    move-object/from16 v38, v12

    .line 161
    .line 162
    iget-object v12, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->v1:LT31;

    .line 163
    .line 164
    move-object/from16 v41, v13

    .line 165
    .line 166
    iget-object v13, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->x1:LT31;

    .line 167
    .line 168
    move-object/from16 v43, v0

    .line 169
    .line 170
    iget-object v0, v1, Lwg;->W:Lt4;

    .line 171
    .line 172
    move-object/from16 v17, v0

    .line 173
    .line 174
    iget-object v0, v1, LhC;->C0:LG11;

    .line 175
    .line 176
    move-object/from16 v20, v0

    .line 177
    .line 178
    iget-object v0, v1, LDC;->M:LG11;

    .line 179
    .line 180
    move-object/from16 v21, v0

    .line 181
    .line 182
    iget-object v0, v1, LhC;->v0:LG11;

    .line 183
    .line 184
    move-object/from16 v24, v0

    .line 185
    .line 186
    iget-object v0, v1, LhC;->B0:LG11;

    .line 187
    .line 188
    move-object/from16 v26, v0

    .line 189
    .line 190
    iget-object v0, v1, LhC;->q0:LG11;

    .line 191
    .line 192
    move-object/from16 v29, v0

    .line 193
    .line 194
    iget-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->H1:LT31;

    .line 195
    .line 196
    move-object/from16 v30, v0

    .line 197
    .line 198
    iget-object v0, v1, Lwg;->Y:LSx0;

    .line 199
    .line 200
    move-object/from16 v35, v0

    .line 201
    .line 202
    iget-object v0, v1, LhC;->H0:Lln;

    .line 203
    .line 204
    move-object/from16 v40, v0

    .line 205
    .line 206
    iget-object v0, v1, LhC;->r0:LOJ0;

    .line 207
    .line 208
    move-object/from16 v45, v2

    .line 209
    .line 210
    move-object/from16 v2, v18

    .line 211
    .line 212
    move-object/from16 v18, p0

    .line 213
    .line 214
    move-object/from16 v44, v0

    .line 215
    .line 216
    move-object/from16 v0, v16

    .line 217
    .line 218
    move-object/from16 v16, v17

    .line 219
    .line 220
    move-object/from16 v17, v20

    .line 221
    .line 222
    move-object/from16 v20, v21

    .line 223
    .line 224
    move-object/from16 v21, p0

    .line 225
    .line 226
    move-object/from16 v32, p0

    .line 227
    .line 228
    move-object/from16 v33, p0

    .line 229
    .line 230
    invoke-direct/range {v0 .. v46}, Le92;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;LiF;LqH1;La5;LE11;LG11;LG11;LX32;LT31;LT31;LT31;LT31;LT31;LOw;Lg5;Lt4;LG11;Lorg/chromium/chrome/browser/ChromeTabbedActivity;LeF;LG11;Lorg/chromium/chrome/browser/ChromeTabbedActivity;LnF;LnF;LG11;LKi0;LG11;LG11;LeF;LG11;LT31;LeF;Lorg/chromium/chrome/browser/ChromeTabbedActivity;Lorg/chromium/chrome/browser/ChromeTabbedActivity;LT31;LSx0;LCw0;LrF;LiF;ZLln;Landroid/os/Bundle;LfU0;LG11;LOJ0;Lv60;LG11;)V

    .line 231
    .line 232
    .line 233
    return-object v0
.end method

.method public final N2(Landroid/content/Intent;)Z
    .locals 10

    .line 1
    invoke-static {p1}, LQx0;->j(Landroid/content/Intent;)LBY1;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x4

    .line 6
    const/4 v2, 0x2

    .line 7
    const/4 v3, 0x3

    .line 8
    const-string v4, "org.chromium.chrome.browser.url_drag_source"

    .line 9
    .line 10
    const/4 v5, 0x0

    .line 11
    const/4 v6, 0x1

    .line 12
    if-eqz v0, :cond_4

    .line 13
    .line 14
    invoke-static {p1, v4, v5}, LUx0;->m(Landroid/content/Intent;Ljava/lang/String;I)I

    .line 15
    .line 16
    .line 17
    move-result v7

    .line 18
    if-eq v7, v3, :cond_0

    .line 19
    .line 20
    goto :goto_1

    .line 21
    :cond_0
    iget-object v7, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->K1:LfU0;

    .line 22
    .line 23
    if-nez v7, :cond_1

    .line 24
    .line 25
    goto :goto_1

    .line 26
    :cond_1
    invoke-virtual {v7, p0, v0, v5}, LfU0;->v(Landroid/app/Activity;LBY1;I)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    if-eq p1, v6, :cond_3

    .line 34
    .line 35
    if-eq p1, v2, :cond_2

    .line 36
    .line 37
    if-eq p1, v3, :cond_2

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_2
    move v1, v2

    .line 41
    goto :goto_0

    .line 42
    :cond_3
    move v1, v3

    .line 43
    :goto_0
    iget-object p1, p0, LhC;->G0:Lsx1;

    .line 44
    .line 45
    invoke-virtual {p1}, Lsx1;->o()LXc;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    invoke-static {p1}, LZc;->a(LXc;)Z

    .line 50
    .line 51
    .line 52
    move-result p1

    .line 53
    invoke-static {v1, p1, v6}, Lt40;->b(IZZ)V

    .line 54
    .line 55
    .line 56
    return v6

    .line 57
    :cond_4
    const-string v0, "org.chromium.chrome.browser.dragdrop.tab_id"

    .line 58
    .line 59
    const/4 v7, -0x1

    .line 60
    invoke-static {p1, v0, v7}, LUx0;->m(Landroid/content/Intent;Ljava/lang/String;I)I

    .line 61
    .line 62
    .line 63
    move-result v0

    .line 64
    if-ne v0, v7, :cond_5

    .line 65
    .line 66
    goto :goto_1

    .line 67
    :cond_5
    invoke-static {p1}, LUx0;->g(Landroid/content/Intent;)Z

    .line 68
    .line 69
    .line 70
    move-result v8

    .line 71
    if-nez v8, :cond_6

    .line 72
    .line 73
    goto :goto_1

    .line 74
    :cond_6
    iget-object v8, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->K1:LfU0;

    .line 75
    .line 76
    if-nez v8, :cond_7

    .line 77
    .line 78
    :goto_1
    return v5

    .line 79
    :cond_7
    const-string v8, "com.android.chrome.dragdrop_tab_window_id"

    .line 80
    .line 81
    invoke-static {p1, v8, v7}, LUx0;->m(Landroid/content/Intent;Ljava/lang/String;I)I

    .line 82
    .line 83
    .line 84
    move-result v7

    .line 85
    invoke-static {}, Ld82;->a()Lc82;

    .line 86
    .line 87
    .line 88
    move-result-object v8

    .line 89
    invoke-virtual {v8, v7}, Lc82;->f(I)LM32;

    .line 90
    .line 91
    .line 92
    move-result-object v7

    .line 93
    const/4 v9, 0x0

    .line 94
    if-nez v7, :cond_8

    .line 95
    .line 96
    move-object v7, v9

    .line 97
    goto :goto_2

    .line 98
    :cond_8
    invoke-virtual {v7, v0}, LM32;->l(I)Lorg/chromium/chrome/browser/tab/Tab;

    .line 99
    .line 100
    .line 101
    move-result-object v7

    .line 102
    :goto_2
    if-eqz v7, :cond_9

    .line 103
    .line 104
    goto :goto_4

    .line 105
    :cond_9
    iget-object v7, v8, Lc82;->g:LRg;

    .line 106
    .line 107
    iget-object v7, v7, LRg;->a:Landroid/util/SparseArray;

    .line 108
    .line 109
    invoke-virtual {v7, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object v7

    .line 113
    check-cast v7, LPg;

    .line 114
    .line 115
    if-eqz v7, :cond_a

    .line 116
    .line 117
    invoke-interface {v7}, LPg;->b()Lorg/chromium/chrome/browser/tab/Tab;

    .line 118
    .line 119
    .line 120
    move-result-object v9

    .line 121
    goto :goto_3

    .line 122
    :cond_a
    iget-object v7, v8, Lc82;->i:Lbf;

    .line 123
    .line 124
    if-eqz v7, :cond_b

    .line 125
    .line 126
    invoke-virtual {v7, v0}, LM32;->l(I)Lorg/chromium/chrome/browser/tab/Tab;

    .line 127
    .line 128
    .line 129
    move-result-object v9

    .line 130
    :cond_b
    :goto_3
    move-object v7, v9

    .line 131
    :goto_4
    const-string v0, "Android.MultiWindowMode.DraggedTabOpenedNewWindow"

    .line 132
    .line 133
    if-nez v7, :cond_c

    .line 134
    .line 135
    invoke-static {v0, v5}, LLs1;->c(Ljava/lang/String;Z)V

    .line 136
    .line 137
    .line 138
    return v5

    .line 139
    :cond_c
    invoke-interface {v7}, Lorg/chromium/chrome/browser/tab/Tab;->getTabGroupId()Lorg/chromium/base/Token;

    .line 140
    .line 141
    .line 142
    move-result-object v8

    .line 143
    if-eqz v8, :cond_d

    .line 144
    .line 145
    move v8, v6

    .line 146
    goto :goto_5

    .line 147
    :cond_d
    move v8, v5

    .line 148
    :goto_5
    iget-object v9, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->K1:LfU0;

    .line 149
    .line 150
    invoke-virtual {v9, p0, v7, v5}, LfU0;->y(Landroid/app/Activity;Lorg/chromium/chrome/browser/tab/Tab;I)V

    .line 151
    .line 152
    .line 153
    if-eqz v8, :cond_e

    .line 154
    .line 155
    const-string v7, "MobileToolbarReorderTab.TabRemovedFromGroup"

    .line 156
    .line 157
    invoke-static {v7}, LMs1;->a(Ljava/lang/String;)V

    .line 158
    .line 159
    .line 160
    :cond_e
    invoke-static {v0, v6}, LLs1;->c(Ljava/lang/String;Z)V

    .line 161
    .line 162
    .line 163
    invoke-virtual {p1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 164
    .line 165
    .line 166
    move-result p1

    .line 167
    if-eq p1, v6, :cond_10

    .line 168
    .line 169
    if-eq p1, v2, :cond_f

    .line 170
    .line 171
    if-eq p1, v3, :cond_f

    .line 172
    .line 173
    goto :goto_6

    .line 174
    :cond_f
    move v1, v2

    .line 175
    goto :goto_6

    .line 176
    :cond_10
    move v1, v3

    .line 177
    :goto_6
    iget-object p1, p0, LhC;->G0:Lsx1;

    .line 178
    .line 179
    invoke-virtual {p1}, Lsx1;->o()LXc;

    .line 180
    .line 181
    .line 182
    move-result-object p1

    .line 183
    invoke-static {p1}, LZc;->a(LXc;)Z

    .line 184
    .line 185
    .line 186
    move-result p1

    .line 187
    invoke-static {v1, p1, v5}, Lt40;->b(IZZ)V

    .line 188
    .line 189
    .line 190
    return v6
.end method

.method public final O1()Landroid/util/Pair;
    .locals 11

    .line 1
    new-instance v0, LVE;

    .line 2
    .line 3
    iget-object v2, p0, Lwg;->d0:Lg5;

    .line 4
    .line 5
    new-instance v3, LeF;

    .line 6
    .line 7
    const/16 v1, 0x16

    .line 8
    .line 9
    invoke-direct {v3, p0, v1}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 10
    .line 11
    .line 12
    iget-object v4, p0, Lwg;->e0:LS31;

    .line 13
    .line 14
    sget-object v6, LSg;->a:LRg;

    .line 15
    .line 16
    const/4 v5, 0x0

    .line 17
    iget-object v7, p0, LhC;->u0:LX32;

    .line 18
    .line 19
    iget-object v8, p0, LhC;->B0:LG11;

    .line 20
    .line 21
    move-object v1, p0

    .line 22
    invoke-direct/range {v0 .. v8}, LVE;-><init>(LhC;Lorg/chromium/ui/base/WindowAndroid;LVS1;LS31;ZLRg;LVS1;LVS1;)V

    .line 23
    .line 24
    .line 25
    new-instance v3, LVE;

    .line 26
    .line 27
    move-object v5, v4

    .line 28
    new-instance v4, LeF;

    .line 29
    .line 30
    const/16 v9, 0x16

    .line 31
    .line 32
    invoke-direct {v4, p0, v9}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 33
    .line 34
    .line 35
    move-object v9, v8

    .line 36
    move-object v8, v7

    .line 37
    move-object v7, v6

    .line 38
    const/4 v6, 0x1

    .line 39
    move-object v10, v2

    .line 40
    move-object v2, v1

    .line 41
    move-object v1, v3

    .line 42
    move-object v3, v10

    .line 43
    invoke-direct/range {v1 .. v9}, LVE;-><init>(LhC;Lorg/chromium/ui/base/WindowAndroid;LVS1;LS31;ZLRg;LVS1;LVS1;)V

    .line 44
    .line 45
    .line 46
    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    return-object v0
.end method

.method public final O2()V
    .locals 3

    .line 1
    invoke-static {}, LRn0;->w()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    const-string v1, "org.chromium.chrome.browser.open_history"

    .line 13
    .line 14
    const/4 v2, 0x0

    .line 15
    invoke-static {v0, v1, v2}, LUx0;->i(Landroid/content/Intent;Ljava/lang/String;Z)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-nez v0, :cond_1

    .line 20
    .line 21
    :goto_0
    return-void

    .line 22
    :cond_1
    iget-object v0, p0, Lwg;->e0:LS31;

    .line 23
    .line 24
    new-instance v1, LiF;

    .line 25
    .line 26
    const/16 v2, 0x9

    .line 27
    .line 28
    invoke-direct {v1, v2, p0}, LiF;-><init>(ILjava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    invoke-interface {v0, v1}, LS31;->o(Lorg/chromium/base/Callback;)V

    .line 32
    .line 33
    .line 34
    return-void
.end method

.method public final P1()LC32;
    .locals 4

    .line 1
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->K1:LfU0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, LfU0;->r()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    goto :goto_0

    .line 13
    :cond_0
    const/4 v0, 0x0

    .line 14
    :goto_0
    new-instance v1, Lr82;

    .line 15
    .line 16
    iget-object v2, p0, Lwg;->W:Lt4;

    .line 17
    .line 18
    sget-object v3, LEF;->a:LbG;

    .line 19
    .line 20
    invoke-direct {v1, v0, v2, v3}, Lr82;-><init>(ZLt4;LbG;)V

    .line 21
    .line 22
    .line 23
    iput-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->P1:Lr82;

    .line 24
    .line 25
    new-instance v0, LG11;

    .line 26
    .line 27
    invoke-direct {v0}, LG11;-><init>()V

    .line 28
    .line 29
    .line 30
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->j2:LG11;

    .line 31
    .line 32
    iget-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->P1:Lr82;

    .line 33
    .line 34
    iput-object v0, v1, LC32;->s:LG11;

    .line 35
    .line 36
    return-object v1
.end method

.method public final P2(Landroid/content/Intent;)V
    .locals 10

    .line 1
    invoke-static {}, Lw72;->b()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    goto/16 :goto_0

    .line 8
    .line 9
    :cond_0
    invoke-static {p1}, LUx0;->g(Landroid/content/Intent;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-nez v0, :cond_1

    .line 14
    .line 15
    goto/16 :goto_0

    .line 16
    .line 17
    :cond_1
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 18
    .line 19
    invoke-virtual {v0}, LM32;->p()Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_2

    .line 24
    .line 25
    goto/16 :goto_0

    .line 26
    .line 27
    :cond_2
    const-string v0, "org.chromium.chrome.browser.data_sharing.invitation_url"

    .line 28
    .line 29
    invoke-static {p1, v0}, LUx0;->u(Landroid/content/Intent;Ljava/lang/String;)Z

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    const/4 v2, 0x1

    .line 34
    const/4 v3, 0x0

    .line 35
    if-eqz v1, :cond_4

    .line 36
    .line 37
    invoke-static {p1, v0}, LUx0;->t(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    new-instance v9, Lorg/chromium/url/GURL;

    .line 42
    .line 43
    invoke-direct {v9, p1}, Lorg/chromium/url/GURL;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    iget-object p1, p0, LhC;->G0:Lsx1;

    .line 47
    .line 48
    invoke-virtual {p1}, Lsx1;->n()LZU;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    new-instance v0, LiF;

    .line 53
    .line 54
    const/4 v1, 0x7

    .line 55
    invoke-direct {v0, v1, p0}, LiF;-><init>(ILjava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    .line 60
    .line 61
    invoke-static {v3}, LHU;->a(I)V

    .line 62
    .line 63
    .line 64
    iget-object v1, p1, LZU;->k:Lorg/chromium/chrome/browser/profiles/Profile;

    .line 65
    .line 66
    if-eqz v1, :cond_3

    .line 67
    .line 68
    invoke-static {v2}, LHU;->a(I)V

    .line 69
    .line 70
    .line 71
    iget-object v1, p1, LZU;->j:LV82;

    .line 72
    .line 73
    invoke-virtual {v1, v3, v0}, LV82;->a(ILiF;)Lorg/chromium/chrome/browser/collaboration/CollaborationControllerDelegateImpl;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    iput-object v0, p1, LZU;->o:Lorg/chromium/chrome/browser/collaboration/CollaborationControllerDelegateImpl;

    .line 78
    .line 79
    iget-object p1, p1, LZU;->n:Lorg/chromium/components/collaboration/CollaborationServiceImpl;

    .line 80
    .line 81
    iget-wide v5, p1, Lorg/chromium/components/collaboration/CollaborationServiceImpl;->b:J

    .line 82
    .line 83
    iget-wide v7, v0, Lorg/chromium/chrome/browser/collaboration/CollaborationControllerDelegateImpl;->g:J

    .line 84
    .line 85
    const/4 v4, 0x3

    .line 86
    invoke-static/range {v4 .. v9}, LJ/N;->VJJO(IJJLjava/lang/Object;)V

    .line 87
    .line 88
    .line 89
    return-void

    .line 90
    :cond_3
    iget-object v1, p1, LZU;->h:Ljava/util/LinkedList;

    .line 91
    .line 92
    new-instance v2, LUU;

    .line 93
    .line 94
    invoke-direct {v2, p1, v9, v0}, LUU;-><init>(LZU;Lorg/chromium/url/GURL;LiF;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v1, v2}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 98
    .line 99
    .line 100
    return-void

    .line 101
    :cond_4
    const-string v0, "org.chromium.chrome.browser.data_sharing.tab_group_sync_id"

    .line 102
    .line 103
    invoke-static {p1, v0}, LUx0;->u(Landroid/content/Intent;Ljava/lang/String;)Z

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    if-eqz v1, :cond_5

    .line 108
    .line 109
    invoke-static {p1, v0}, LUx0;->t(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object p1

    .line 113
    new-instance v0, LgF;

    .line 114
    .line 115
    const/4 v1, 0x2

    .line 116
    invoke-direct {v0, v1, p0, p1}, LgF;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 117
    .line 118
    .line 119
    new-instance p1, LT31;

    .line 120
    .line 121
    invoke-direct {p1}, LT31;-><init>()V

    .line 122
    .line 123
    .line 124
    new-instance v4, LP31;

    .line 125
    .line 126
    new-instance v5, Lh42;

    .line 127
    .line 128
    invoke-direct {v5, p1}, Lh42;-><init>(LT31;)V

    .line 129
    .line 130
    .line 131
    iget-object v6, p0, LhC;->u0:LX32;

    .line 132
    .line 133
    invoke-direct {v4, v6, v5}, LP31;-><init>(LE11;Lorg/chromium/base/Callback;)V

    .line 134
    .line 135
    .line 136
    new-instance v4, LgF;

    .line 137
    .line 138
    invoke-direct {v4, v3, p0, v0}, LgF;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 139
    .line 140
    .line 141
    new-array v0, v1, [LVS1;

    .line 142
    .line 143
    aput-object p1, v0, v3

    .line 144
    .line 145
    iget-object p1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->x1:LT31;

    .line 146
    .line 147
    aput-object p1, v0, v2

    .line 148
    .line 149
    invoke-static {v4, v0}, LYS1;->a(Ljava/lang/Runnable;[LVS1;)V

    .line 150
    .line 151
    .line 152
    :cond_5
    :goto_0
    return-void
.end method

.method public final Q1()V
    .locals 21

    .line 1
    move-object/from16 v4, p0

    .line 2
    .line 3
    iget-object v0, v4, Lwg;->f0:Landroid/os/Bundle;

    .line 4
    .line 5
    invoke-static {}, LY7;->a()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const/4 v2, 0x0

    .line 10
    if-nez v1, :cond_1

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    const-string v1, "is_incognito_selected"

    .line 15
    .line 16
    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    if-eqz v0, :cond_0

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    move v10, v2

    .line 24
    goto :goto_1

    .line 25
    :cond_1
    :goto_0
    const/4 v10, 0x1

    .line 26
    :goto_1
    new-instance v0, LeE;

    .line 27
    .line 28
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    new-instance v1, LdE;

    .line 32
    .line 33
    invoke-direct {v1, v0}, LdE;-><init>(LeE;)V

    .line 34
    .line 35
    .line 36
    iget-object v3, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->x1:LT31;

    .line 37
    .line 38
    invoke-virtual {v3, v1}, LT31;->l(Lorg/chromium/base/Callback;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    iput-object v0, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->g2:LeE;

    .line 42
    .line 43
    iget-object v11, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->P1:Lr82;

    .line 44
    .line 45
    invoke-virtual {v4}, LDC;->o0()LxS0;

    .line 46
    .line 47
    .line 48
    move-result-object v6

    .line 49
    iget-object v7, v4, Lwg;->e0:LS31;

    .line 50
    .line 51
    iget-object v8, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->g2:LeE;

    .line 52
    .line 53
    iget v1, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->p2:I

    .line 54
    .line 55
    iget-boolean v12, v11, Lr82;->y:Z

    .line 56
    .line 57
    iput-object v7, v11, Lr82;->D:LS31;

    .line 58
    .line 59
    invoke-static {}, LrU0;->m()Z

    .line 60
    .line 61
    .line 62
    move-result v0

    .line 63
    if-eqz v0, :cond_4

    .line 64
    .line 65
    invoke-static {}, LrU0;->g()I

    .line 66
    .line 67
    .line 68
    move-result v0

    .line 69
    if-nez v0, :cond_3

    .line 70
    .line 71
    :cond_2
    :goto_2
    const/4 v13, 0x1

    .line 72
    goto :goto_4

    .line 73
    :cond_3
    move v13, v2

    .line 74
    goto :goto_4

    .line 75
    :cond_4
    if-eqz v12, :cond_5

    .line 76
    .line 77
    invoke-virtual {v4}, Landroid/app/Activity;->isInMultiWindowMode()Z

    .line 78
    .line 79
    .line 80
    move-result v0

    .line 81
    if-nez v0, :cond_5

    .line 82
    .line 83
    const/4 v0, 0x1

    .line 84
    goto :goto_3

    .line 85
    :cond_5
    move v0, v2

    .line 86
    :goto_3
    sget-object v3, LfU0;->B:Ljava/lang/Class;

    .line 87
    .line 88
    if-eqz v3, :cond_6

    .line 89
    .line 90
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 91
    .line 92
    .line 93
    move-result-object v5

    .line 94
    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    move-result v3

    .line 98
    if-eqz v3, :cond_6

    .line 99
    .line 100
    if-eqz v0, :cond_3

    .line 101
    .line 102
    sget-object v0, LrU0;->p:LrU0;

    .line 103
    .line 104
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 105
    .line 106
    .line 107
    invoke-static {v4}, LXa;->b(Landroid/app/Activity;)Ljava/util/ArrayList;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 112
    .line 113
    .line 114
    move-result v0

    .line 115
    const/4 v3, 0x2

    .line 116
    if-ne v0, v3, :cond_2

    .line 117
    .line 118
    invoke-static {}, Ld82;->a()Lc82;

    .line 119
    .line 120
    .line 121
    move-result-object v0

    .line 122
    iget-object v0, v0, Lc82;->e:Ljava/util/HashMap;

    .line 123
    .line 124
    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    .line 125
    .line 126
    .line 127
    move-result v0

    .line 128
    if-nez v0, :cond_3

    .line 129
    .line 130
    goto :goto_2

    .line 131
    :cond_6
    if-eqz v0, :cond_3

    .line 132
    .line 133
    invoke-static {}, Ld82;->a()Lc82;

    .line 134
    .line 135
    .line 136
    move-result-object v0

    .line 137
    iget-object v0, v0, Lc82;->e:Ljava/util/HashMap;

    .line 138
    .line 139
    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    .line 140
    .line 141
    .line 142
    move-result v0

    .line 143
    if-nez v0, :cond_3

    .line 144
    .line 145
    goto :goto_2

    .line 146
    :goto_4
    const/4 v14, 0x0

    .line 147
    if-eqz v13, :cond_7

    .line 148
    .line 149
    sput-object v14, LfU0;->B:Ljava/lang/Class;

    .line 150
    .line 151
    :cond_7
    invoke-static {}, Ld82;->a()Lc82;

    .line 152
    .line 153
    .line 154
    move-result-object v0

    .line 155
    iget-object v15, v0, Lc82;->b:Ljava/util/HashMap;

    .line 156
    .line 157
    iget-object v3, v0, Lc82;->e:Ljava/util/HashMap;

    .line 158
    .line 159
    iget v5, v0, Lc82;->h:I

    .line 160
    .line 161
    iget-object v9, v0, Lc82;->a:Ljava/util/HashMap;

    .line 162
    .line 163
    const-string v14, "cr_MultiInstance"

    .line 164
    .line 165
    if-ltz v1, :cond_8

    .line 166
    .line 167
    if-lt v1, v5, :cond_9

    .line 168
    .line 169
    :cond_8
    move/from16 v17, v10

    .line 170
    .line 171
    goto/16 :goto_c

    .line 172
    .line 173
    :cond_9
    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    move-result-object v16

    .line 177
    iget-object v2, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->E1:Ll82;

    .line 178
    .line 179
    if-eqz v16, :cond_c

    .line 180
    .line 181
    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    .line 183
    .line 184
    move-result-object v3

    .line 185
    move-object v6, v3

    .line 186
    check-cast v6, LM32;

    .line 187
    .line 188
    move-object v3, v2

    .line 189
    const/4 v2, 0x0

    .line 190
    :goto_5
    if-ge v2, v5, :cond_b

    .line 191
    .line 192
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 193
    .line 194
    .line 195
    move-result-object v7

    .line 196
    invoke-virtual {v9, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    .line 198
    .line 199
    move-result-object v7

    .line 200
    if-ne v7, v6, :cond_a

    .line 201
    .line 202
    move-object v5, v3

    .line 203
    const-string v3, "Activity already mapped; "

    .line 204
    .line 205
    invoke-virtual/range {v0 .. v5}, Lc82;->a(IILjava/lang/String;Lorg/chromium/chrome/browser/ChromeTabbedActivity;Ll82;)I

    .line 206
    .line 207
    .line 208
    move-result v0

    .line 209
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 210
    .line 211
    .line 212
    move-result-object v0

    .line 213
    invoke-static {v0, v6}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 214
    .line 215
    .line 216
    move-result-object v0

    .line 217
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 218
    .line 219
    .line 220
    move-result-object v2

    .line 221
    new-instance v3, Ljava/lang/StringBuilder;

    .line 222
    .line 223
    const-string v4, "Returning existing selector with window id: "

    .line 224
    .line 225
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 226
    .line 227
    .line 228
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    .line 230
    .line 231
    const-string v2, ". Requested window id: "

    .line 232
    .line 233
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 234
    .line 235
    .line 236
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 237
    .line 238
    .line 239
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 240
    .line 241
    .line 242
    move-result-object v1

    .line 243
    invoke-static {v14, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    .line 245
    .line 246
    :goto_6
    move-object/from16 v4, p0

    .line 247
    .line 248
    move/from16 v17, v10

    .line 249
    .line 250
    goto/16 :goto_d

    .line 251
    .line 252
    :cond_a
    move/from16 v20, v5

    .line 253
    .line 254
    move-object v5, v3

    .line 255
    move/from16 v3, v20

    .line 256
    .line 257
    add-int/lit8 v2, v2, 0x1

    .line 258
    .line 259
    move-object v4, v5

    .line 260
    move v5, v3

    .line 261
    move-object v3, v4

    .line 262
    move-object/from16 v4, p0

    .line 263
    .line 264
    goto :goto_5

    .line 265
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 266
    .line 267
    const-string v1, "TabModelSelector is assigned to an Activity but has no mapped window id."

    .line 268
    .line 269
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 270
    .line 271
    .line 272
    throw v0

    .line 273
    :cond_c
    move/from16 v20, v5

    .line 274
    .line 275
    move-object v5, v2

    .line 276
    move/from16 v2, v20

    .line 277
    .line 278
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 279
    .line 280
    .line 281
    move-result-object v4

    .line 282
    invoke-virtual {v9, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    .line 284
    .line 285
    move-result-object v4

    .line 286
    if-eqz v4, :cond_10

    .line 287
    .line 288
    iget-object v4, v0, Lc82;->d:Ljava/util/HashMap;

    .line 289
    .line 290
    move-object/from16 v16, v0

    .line 291
    .line 292
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 293
    .line 294
    .line 295
    move-result-object v0

    .line 296
    invoke-virtual {v9, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 297
    .line 298
    .line 299
    move-result v0

    .line 300
    if-nez v0, :cond_d

    .line 301
    .line 302
    goto :goto_7

    .line 303
    :cond_d
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 304
    .line 305
    .line 306
    move-result-object v0

    .line 307
    invoke-virtual {v9, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 308
    .line 309
    .line 310
    move-result-object v0

    .line 311
    check-cast v0, LM32;

    .line 312
    .line 313
    invoke-virtual {v4, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 314
    .line 315
    .line 316
    move-result v18

    .line 317
    if-nez v18, :cond_f

    .line 318
    .line 319
    :goto_7
    const/4 v0, 0x0

    .line 320
    :goto_8
    if-ge v0, v2, :cond_11

    .line 321
    .line 322
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 323
    .line 324
    .line 325
    move-result-object v4

    .line 326
    invoke-virtual {v9, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    .line 328
    .line 329
    move-result-object v4

    .line 330
    if-nez v4, :cond_e

    .line 331
    .line 332
    move v2, v0

    .line 333
    goto :goto_a

    .line 334
    :cond_e
    add-int/lit8 v0, v0, 0x1

    .line 335
    .line 336
    goto :goto_8

    .line 337
    :cond_f
    invoke-virtual {v4, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 338
    .line 339
    .line 340
    move-result-object v2

    .line 341
    check-cast v2, LUX;

    .line 342
    .line 343
    invoke-interface {v2}, LUX;->destroy()V

    .line 344
    .line 345
    .line 346
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 347
    .line 348
    .line 349
    move-result-object v2

    .line 350
    invoke-virtual {v9, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 351
    .line 352
    .line 353
    invoke-virtual {v15, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 354
    .line 355
    .line 356
    goto :goto_9

    .line 357
    :cond_10
    move-object/from16 v16, v0

    .line 358
    .line 359
    :cond_11
    :goto_9
    move v2, v1

    .line 360
    :goto_a
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 361
    .line 362
    .line 363
    move-result-object v0

    .line 364
    invoke-virtual {v9, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 365
    .line 366
    .line 367
    move-result-object v0

    .line 368
    if-eqz v0, :cond_12

    .line 369
    .line 370
    const/4 v0, 0x0

    .line 371
    goto :goto_6

    .line 372
    :cond_12
    move-object v0, v3

    .line 373
    const-string v3, "Window id in use; "

    .line 374
    .line 375
    move-object/from16 v4, p0

    .line 376
    .line 377
    move-object/from16 v19, v0

    .line 378
    .line 379
    move-object/from16 v0, v16

    .line 380
    .line 381
    invoke-virtual/range {v0 .. v5}, Lc82;->a(IILjava/lang/String;Lorg/chromium/chrome/browser/ChromeTabbedActivity;Ll82;)I

    .line 382
    .line 383
    .line 384
    move-result v16

    .line 385
    iget-object v1, v0, Lc82;->f:LlX;

    .line 386
    .line 387
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 388
    .line 389
    .line 390
    move-object v2, v6

    .line 391
    sget-object v6, LSg;->a:LRg;

    .line 392
    .line 393
    move-object v1, v0

    .line 394
    new-instance v0, LS32;

    .line 395
    .line 396
    move-object v3, v7

    .line 397
    const/4 v7, 0x1

    .line 398
    move-object v5, v8

    .line 399
    const/4 v8, 0x0

    .line 400
    move/from16 v17, v10

    .line 401
    .line 402
    move-object v10, v1

    .line 403
    move-object/from16 v1, p0

    .line 404
    .line 405
    invoke-direct/range {v0 .. v8}, LS32;-><init>(Landroid/content/Context;LxS0;LS31;LmW1;LMX0;LRg;ZI)V

    .line 406
    .line 407
    .line 408
    move-object v4, v1

    .line 409
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 410
    .line 411
    .line 412
    move-result-object v1

    .line 413
    invoke-virtual {v9, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 414
    .line 415
    .line 416
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 417
    .line 418
    .line 419
    move-result-object v1

    .line 420
    invoke-virtual {v15, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 421
    .line 422
    .line 423
    move-object/from16 v1, v19

    .line 424
    .line 425
    invoke-virtual {v1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 426
    .line 427
    .line 428
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 429
    .line 430
    .line 431
    move-result-object v1

    .line 432
    invoke-static {v1, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 433
    .line 434
    .line 435
    move-result-object v0

    .line 436
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 437
    .line 438
    .line 439
    move-result-object v1

    .line 440
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 441
    .line 442
    .line 443
    move-result-object v2

    .line 444
    new-instance v3, Ljava/lang/StringBuilder;

    .line 445
    .line 446
    const-string v5, "Returning new selector for "

    .line 447
    .line 448
    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 449
    .line 450
    .line 451
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 452
    .line 453
    .line 454
    const-string v1, " with window id: "

    .line 455
    .line 456
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 457
    .line 458
    .line 459
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 460
    .line 461
    .line 462
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 463
    .line 464
    .line 465
    move-result-object v1

    .line 466
    invoke-static {v14, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 467
    .line 468
    .line 469
    iget-object v1, v10, Lc82;->c:LL11;

    .line 470
    .line 471
    invoke-static {v1, v1}, Lme;->a(LL11;LL11;)LK11;

    .line 472
    .line 473
    .line 474
    move-result-object v1

    .line 475
    :goto_b
    invoke-virtual {v1}, LK11;->hasNext()Z

    .line 476
    .line 477
    .line 478
    move-result v2

    .line 479
    if-eqz v2, :cond_13

    .line 480
    .line 481
    invoke-virtual {v1}, LK11;->next()Ljava/lang/Object;

    .line 482
    .line 483
    .line 484
    move-result-object v2

    .line 485
    check-cast v2, Lorg/chromium/chrome/browser/tab_group_sync/TabGroupSyncDelegate;

    .line 486
    .line 487
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 488
    .line 489
    .line 490
    goto :goto_b

    .line 491
    :goto_c
    const/4 v0, 0x0

    .line 492
    :cond_13
    :goto_d
    if-nez v0, :cond_14

    .line 493
    .line 494
    const/4 v1, 0x0

    .line 495
    iput-object v1, v11, LC32;->n:LM32;

    .line 496
    .line 497
    goto :goto_e

    .line 498
    :cond_14
    iget-object v1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 499
    .line 500
    check-cast v1, LM32;

    .line 501
    .line 502
    iput-object v1, v11, LC32;->n:LM32;

    .line 503
    .line 504
    :goto_e
    iget-object v1, v11, LC32;->n:LM32;

    .line 505
    .line 506
    if-nez v1, :cond_15

    .line 507
    .line 508
    const/4 v1, 0x1

    .line 509
    iput-boolean v1, v11, LC32;->p:Z

    .line 510
    .line 511
    const v0, 0x7f1410b5

    .line 512
    .line 513
    .line 514
    invoke-virtual {v4, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 515
    .line 516
    .line 517
    move-result-object v0

    .line 518
    invoke-static {v4, v0, v1}, LJd2;->c(Landroid/content/Context;Ljava/lang/CharSequence;I)LJd2;

    .line 519
    .line 520
    .line 521
    move-result-object v0

    .line 522
    invoke-virtual {v0}, LJd2;->d()V

    .line 523
    .line 524
    .line 525
    invoke-virtual {v4}, Landroid/app/Activity;->finishAndRemoveTask()V

    .line 526
    .line 527
    .line 528
    return-void

    .line 529
    :cond_15
    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 530
    .line 531
    check-cast v0, Ljava/lang/Integer;

    .line 532
    .line 533
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 534
    .line 535
    .line 536
    move-result v0

    .line 537
    new-instance v2, Lx82;

    .line 538
    .line 539
    invoke-direct {v2, v0, v13, v12}, Lx82;-><init>(IZZ)V

    .line 540
    .line 541
    .line 542
    iput-object v2, v11, LC32;->o:LN42;

    .line 543
    .line 544
    new-instance v0, Lk52;

    .line 545
    .line 546
    iget-object v3, v11, LC32;->n:LM32;

    .line 547
    .line 548
    invoke-static {}, Ld82;->a()Lc82;

    .line 549
    .line 550
    .line 551
    move-result-object v5

    .line 552
    iget-object v6, v11, Lr82;->A:LbG;

    .line 553
    .line 554
    const-string v1, "Regular"

    .line 555
    .line 556
    invoke-direct/range {v0 .. v6}, Lk52;-><init>(Ljava/lang/String;LN42;LM32;LmW1;Lc82;LbG;)V

    .line 557
    .line 558
    .line 559
    iput-object v0, v11, LC32;->m:Lk52;

    .line 560
    .line 561
    iget-boolean v1, v11, LC32;->r:Z

    .line 562
    .line 563
    if-eqz v1, :cond_16

    .line 564
    .line 565
    :goto_f
    const/4 v1, 0x1

    .line 566
    goto :goto_10

    .line 567
    :cond_16
    new-instance v1, LB32;

    .line 568
    .line 569
    invoke-direct {v1, v11}, LB32;-><init>(LC32;)V

    .line 570
    .line 571
    .line 572
    iget-object v0, v0, Lk52;->m:LL11;

    .line 573
    .line 574
    invoke-virtual {v0, v1}, LL11;->b(Ljava/lang/Object;)Z

    .line 575
    .line 576
    .line 577
    goto :goto_f

    .line 578
    :goto_10
    iput-boolean v1, v11, LC32;->p:Z

    .line 579
    .line 580
    iget-object v0, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->K1:LfU0;

    .line 581
    .line 582
    if-eqz v0, :cond_19

    .line 583
    .line 584
    invoke-static {}, Ld82;->a()Lc82;

    .line 585
    .line 586
    .line 587
    move-result-object v0

    .line 588
    invoke-virtual {v0, v4}, Lc82;->c(Landroid/app/Activity;)I

    .line 589
    .line 590
    .line 591
    move-result v0

    .line 592
    invoke-static {v4}, Lorg/chromium/base/ApplicationStatus;->c(Landroid/app/Activity;)I

    .line 593
    .line 594
    .line 595
    move-result v1

    .line 596
    sget-object v2, LyE;->a:LVA0;

    .line 597
    .line 598
    invoke-static {v2}, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->e(LVA0;)Ljava/util/HashMap;

    .line 599
    .line 600
    .line 601
    move-result-object v2

    .line 602
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 603
    .line 604
    .line 605
    move-result-object v3

    .line 606
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 607
    .line 608
    .line 609
    move-result-object v5

    .line 610
    iget v6, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->p2:I

    .line 611
    .line 612
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 613
    .line 614
    .line 615
    move-result-object v6

    .line 616
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 617
    .line 618
    .line 619
    move-result-object v7

    .line 620
    filled-new-array {v5, v6, v7, v2}, [Ljava/lang/Object;

    .line 621
    .line 622
    .line 623
    move-result-object v2

    .line 624
    const-string v5, "Instance mismatch for assignedIndex: %d, mWindowId: %d with taskId: %s and taskMap: %s"

    .line 625
    .line 626
    invoke-static {v3, v5, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 627
    .line 628
    .line 629
    move-result-object v2

    .line 630
    invoke-static {}, LrU0;->m()Z

    .line 631
    .line 632
    .line 633
    move-result v3

    .line 634
    if-eqz v3, :cond_18

    .line 635
    .line 636
    iget v3, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->p2:I

    .line 637
    .line 638
    if-ne v0, v3, :cond_17

    .line 639
    .line 640
    goto :goto_11

    .line 641
    :cond_17
    invoke-static {v14, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 642
    .line 643
    .line 644
    :cond_18
    :goto_11
    iget-object v2, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->K1:LfU0;

    .line 645
    .line 646
    invoke-virtual {v2, v0, v1}, LfU0;->q(II)V

    .line 647
    .line 648
    .line 649
    :cond_19
    iget-object v0, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->P1:Lr82;

    .line 650
    .line 651
    iget-object v0, v0, LC32;->n:LM32;

    .line 652
    .line 653
    iput-object v0, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 654
    .line 655
    new-instance v1, LBF;

    .line 656
    .line 657
    invoke-direct {v1, v4}, LBF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V

    .line 658
    .line 659
    .line 660
    iput-object v1, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->R1:LBF;

    .line 661
    .line 662
    invoke-virtual {v0, v1}, LM32;->c(LT32;)V

    .line 663
    .line 664
    .line 665
    new-instance v0, LCF;

    .line 666
    .line 667
    iget-object v1, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 668
    .line 669
    invoke-direct {v0, v4, v1}, LCF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;LM32;)V

    .line 670
    .line 671
    .line 672
    iput-object v0, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->S1:LCF;

    .line 673
    .line 674
    if-eqz v17, :cond_1a

    .line 675
    .line 676
    iget-object v0, v4, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 677
    .line 678
    const/4 v1, 0x1

    .line 679
    invoke-virtual {v0, v1}, LM32;->y(Z)V

    .line 680
    .line 681
    .line 682
    :cond_1a
    return-void
.end method

.method public final Q2(Lorg/chromium/content_public/browser/LoadUrlParams;ILjava/lang/String;ILandroid/content/Intent;)Lorg/chromium/chrome/browser/tab/Tab;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    move/from16 v3, p4

    .line 8
    .line 9
    move-object/from16 v4, p5

    .line 10
    .line 11
    invoke-virtual {v0}, Lwg;->q()Z

    .line 12
    .line 13
    .line 14
    move-result v5

    .line 15
    const/4 v7, 0x0

    .line 16
    if-eqz v5, :cond_0

    .line 17
    .line 18
    return-object v7

    .line 19
    :cond_0
    invoke-static {v4}, LUx0;->g(Landroid/content/Intent;)Z

    .line 20
    .line 21
    .line 22
    move-result v5

    .line 23
    if-nez v5, :cond_2

    .line 24
    .line 25
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v5

    .line 29
    invoke-static {v2, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    .line 30
    .line 31
    .line 32
    move-result v5

    .line 33
    if-eqz v5, :cond_1

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_1
    const-string v5, "MobileTabbedModeViewIntentFromApp"

    .line 37
    .line 38
    invoke-static {v5}, LMs1;->a(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    goto :goto_1

    .line 42
    :cond_2
    :goto_0
    const-string v5, "MobileTabbedModeViewIntentFromChrome"

    .line 43
    .line 44
    invoke-static {v5}, LMs1;->a(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    :goto_1
    invoke-static {v0, v4}, LQx0;->d(Landroid/app/Activity;Landroid/content/Intent;)I

    .line 48
    .line 49
    .line 50
    move-result v5

    .line 51
    const/4 v6, 0x5

    .line 52
    const/4 v8, 0x2

    .line 53
    const/4 v9, -0x1

    .line 54
    const/4 v10, 0x1

    .line 55
    if-ne v5, v6, :cond_3

    .line 56
    .line 57
    goto :goto_4

    .line 58
    :cond_3
    const-string v6, "MobileIntent.PageLoadDueToExternalApp"

    .line 59
    .line 60
    const/16 v11, 0x14

    .line 61
    .line 62
    invoke-static {v5, v11, v6}, LLs1;->i(IILjava/lang/String;)V

    .line 63
    .line 64
    .line 65
    const/16 v6, 0x11

    .line 66
    .line 67
    if-ne v5, v6, :cond_c

    .line 68
    .line 69
    const/16 v11, 0x13

    .line 70
    .line 71
    if-eq v5, v11, :cond_4

    .line 72
    .line 73
    goto :goto_4

    .line 74
    :cond_4
    if-ne v5, v6, :cond_5

    .line 75
    .line 76
    const-string v5, "PixelLauncher"

    .line 77
    .line 78
    goto :goto_2

    .line 79
    :cond_5
    const-string v5, "ThirdPartyLauncher"

    .line 80
    .line 81
    :goto_2
    const-string v6, "com.android.chrome.clicked_data_type"

    .line 82
    .line 83
    invoke-static {v4, v6, v9}, LUx0;->m(Landroid/content/Intent;Ljava/lang/String;I)I

    .line 84
    .line 85
    .line 86
    move-result v6

    .line 87
    if-ltz v6, :cond_c

    .line 88
    .line 89
    if-le v6, v8, :cond_6

    .line 90
    .line 91
    goto :goto_4

    .line 92
    :cond_6
    const-string v11, "com.android.chrome.clicked_data_position"

    .line 93
    .line 94
    invoke-static {v4, v11, v9}, LUx0;->m(Landroid/content/Intent;Ljava/lang/String;I)I

    .line 95
    .line 96
    .line 97
    move-result v11

    .line 98
    if-gez v11, :cond_7

    .line 99
    .line 100
    goto :goto_4

    .line 101
    :cond_7
    new-instance v12, Ljava/lang/StringBuilder;

    .line 102
    .line 103
    const-string v13, "Search.AuxiliarySearch.LaunchedFromExternalApp."

    .line 104
    .line 105
    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    .line 110
    .line 111
    if-eqz v6, :cond_a

    .line 112
    .line 113
    if-eq v6, v10, :cond_9

    .line 114
    .line 115
    if-eq v6, v8, :cond_8

    .line 116
    .line 117
    move-object v5, v7

    .line 118
    goto :goto_3

    .line 119
    :cond_8
    const-string v5, ".TopSites"

    .line 120
    .line 121
    goto :goto_3

    .line 122
    :cond_9
    const-string v5, ".CustomTabs"

    .line 123
    .line 124
    goto :goto_3

    .line 125
    :cond_a
    const-string v5, ".Tabs"

    .line 126
    .line 127
    :goto_3
    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    const/16 v5, 0x9

    .line 131
    .line 132
    if-le v11, v5, :cond_b

    .line 133
    .line 134
    move v11, v5

    .line 135
    :cond_b
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v6

    .line 139
    invoke-static {v11, v5, v6}, LLs1;->i(IILjava/lang/String;)V

    .line 140
    .line 141
    .line 142
    :cond_c
    :goto_4
    const-string v5, "org.chromium.chrome.browser.eenp"

    .line 143
    .line 144
    invoke-static {v4, v5}, LUx0;->s(Landroid/content/Intent;Ljava/lang/String;)Ljava/util/ArrayList;

    .line 145
    .line 146
    .line 147
    move-result-object v5

    .line 148
    if-eqz v5, :cond_d

    .line 149
    .line 150
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 151
    .line 152
    .line 153
    move-result v5

    .line 154
    if-lez v5, :cond_d

    .line 155
    .line 156
    const-string v5, "MobileExternalNavigationReceived"

    .line 157
    .line 158
    invoke-static {v5}, LMs1;->a(Ljava/lang/String;)V

    .line 159
    .line 160
    .line 161
    :cond_d
    iget-object v5, v1, Lorg/chromium/content_public/browser/LoadUrlParams;->a:Ljava/lang/String;

    .line 162
    .line 163
    const-string v6, "com.android.chrome.invoked_from_shortcut"

    .line 164
    .line 165
    const/4 v11, 0x0

    .line 166
    invoke-static {v4, v6, v11}, LUx0;->i(Landroid/content/Intent;Ljava/lang/String;Z)Z

    .line 167
    .line 168
    .line 169
    move-result v6

    .line 170
    const-string v12, "com.android.chrome.invoked_from_app_widget"

    .line 171
    .line 172
    invoke-static {v4, v12, v11}, LUx0;->i(Landroid/content/Intent;Ljava/lang/String;Z)Z

    .line 173
    .line 174
    .line 175
    move-result v12

    .line 176
    invoke-virtual {v0}, LhC;->c2()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 177
    .line 178
    .line 179
    move-result-object v13

    .line 180
    const-string v14, "cr_ChromeTabbedActivity"

    .line 181
    .line 182
    const/4 v15, 0x3

    .line 183
    packed-switch p2, :pswitch_data_0

    .line 184
    .line 185
    .line 186
    :cond_e
    move-object v6, v7

    .line 187
    goto/16 :goto_11

    .line 188
    .line 189
    :pswitch_0
    const-string v3, "REUSE_TAB_MATCHING_ID"

    .line 190
    .line 191
    invoke-static {v4, v3, v9}, LUx0;->m(Landroid/content/Intent;Ljava/lang/String;I)I

    .line 192
    .line 193
    .line 194
    move-result v3

    .line 195
    if-eq v3, v9, :cond_e

    .line 196
    .line 197
    iget-object v6, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->P1:Lr82;

    .line 198
    .line 199
    iget-object v8, v6, LC32;->n:LM32;

    .line 200
    .line 201
    invoke-virtual {v8}, LM32;->q()Z

    .line 202
    .line 203
    .line 204
    move-result v8

    .line 205
    if-eqz v8, :cond_f

    .line 206
    .line 207
    iget-boolean v8, v6, LC32;->r:Z

    .line 208
    .line 209
    if-nez v8, :cond_f

    .line 210
    .line 211
    iget-object v6, v6, LC32;->m:Lk52;

    .line 212
    .line 213
    invoke-virtual {v6, v3, v7}, Lk52;->r(ILjava/lang/String;)V

    .line 214
    .line 215
    .line 216
    :cond_f
    invoke-static {v3, v13}, Lm42;->f(ILJ02;)I

    .line 217
    .line 218
    .line 219
    move-result v3

    .line 220
    if-eq v3, v9, :cond_12

    .line 221
    .line 222
    invoke-interface {v13, v3}, LJ02;->getTabAt(I)Lorg/chromium/chrome/browser/tab/Tab;

    .line 223
    .line 224
    .line 225
    move-result-object v6

    .line 226
    invoke-interface {v6}, Lorg/chromium/chrome/browser/tab/Tab;->getUrl()Lorg/chromium/url/GURL;

    .line 227
    .line 228
    .line 229
    move-result-object v8

    .line 230
    invoke-virtual {v8}, Lorg/chromium/url/GURL;->j()Ljava/lang/String;

    .line 231
    .line 232
    .line 233
    move-result-object v8

    .line 234
    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 235
    .line 236
    .line 237
    move-result v5

    .line 238
    if-nez v5, :cond_11

    .line 239
    .line 240
    const-string v5, "REUSE_TAB_ORIGINAL_URL"

    .line 241
    .line 242
    invoke-static {v4, v5}, LUx0;->t(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    .line 243
    .line 244
    .line 245
    move-result-object v5

    .line 246
    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 247
    .line 248
    .line 249
    move-result v5

    .line 250
    if-eqz v5, :cond_10

    .line 251
    .line 252
    goto :goto_5

    .line 253
    :cond_10
    invoke-virtual {v0, v1, v2, v11, v4}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->J2(Lorg/chromium/content_public/browser/LoadUrlParams;Ljava/lang/String;ZLandroid/content/Intent;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 254
    .line 255
    .line 256
    move-result-object v6

    .line 257
    goto/16 :goto_11

    .line 258
    .line 259
    :cond_11
    :goto_5
    invoke-interface {v13, v3, v15}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->p(II)V

    .line 260
    .line 261
    .line 262
    invoke-interface {v6, v1}, Lorg/chromium/chrome/browser/tab/Tab;->i(Lorg/chromium/content_public/browser/LoadUrlParams;)LhV1;

    .line 263
    .line 264
    .line 265
    goto/16 :goto_11

    .line 266
    .line 267
    :cond_12
    invoke-virtual {v0, v1, v2, v11, v4}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->J2(Lorg/chromium/content_public/browser/LoadUrlParams;Ljava/lang/String;ZLandroid/content/Intent;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 268
    .line 269
    .line 270
    move-result-object v6

    .line 271
    goto/16 :goto_11

    .line 272
    .line 273
    :pswitch_1
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 274
    .line 275
    .line 276
    move-result-object v3

    .line 277
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    .line 278
    .line 279
    .line 280
    move-result v3

    .line 281
    if-nez v3, :cond_13

    .line 282
    .line 283
    const-string v1, "Only Chrome is allowed to open incognito tabs"

    .line 284
    .line 285
    invoke-static {v14, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    .line 287
    .line 288
    return-object v7

    .line 289
    :cond_13
    iget-object v3, v0, Lwg;->e0:LS31;

    .line 290
    .line 291
    invoke-interface {v3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    .line 292
    .line 293
    .line 294
    move-result-object v3

    .line 295
    check-cast v3, Lho1;

    .line 296
    .line 297
    invoke-interface {v3}, Lho1;->d()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 298
    .line 299
    .line 300
    move-result-object v3

    .line 301
    const/16 v8, 0xe

    .line 302
    .line 303
    invoke-static {v8, v3}, LJ/N;->ZO(ILjava/lang/Object;)Z

    .line 304
    .line 305
    .line 306
    move-result v3

    .line 307
    if-nez v3, :cond_16

    .line 308
    .line 309
    if-nez v12, :cond_15

    .line 310
    .line 311
    if-eqz v6, :cond_14

    .line 312
    .line 313
    goto :goto_6

    .line 314
    :cond_14
    const-string v1, "Tried to open incognito tab while incognito disabled"

    .line 315
    .line 316
    invoke-static {v14, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    .line 318
    .line 319
    return-object v7

    .line 320
    :cond_15
    :goto_6
    const v1, 0x7f140cf8

    .line 321
    .line 322
    .line 323
    invoke-static {v0, v1, v10}, LJd2;->b(Landroid/content/Context;II)LJd2;

    .line 324
    .line 325
    .line 326
    move-result-object v1

    .line 327
    invoke-virtual {v1}, LJd2;->d()V

    .line 328
    .line 329
    .line 330
    return-object v7

    .line 331
    :cond_16
    const-string v3, "chrome-native://newtab/"

    .line 332
    .line 333
    if-eqz v5, :cond_18

    .line 334
    .line 335
    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 336
    .line 337
    .line 338
    move-result v5

    .line 339
    if-eqz v5, :cond_17

    .line 340
    .line 341
    goto :goto_7

    .line 342
    :cond_17
    invoke-virtual {v0, v1, v2, v10, v4}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->J2(Lorg/chromium/content_public/browser/LoadUrlParams;Ljava/lang/String;ZLandroid/content/Intent;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 343
    .line 344
    .line 345
    move-result-object v6

    .line 346
    goto/16 :goto_11

    .line 347
    .line 348
    :cond_18
    :goto_7
    if-eqz v6, :cond_19

    .line 349
    .line 350
    invoke-super {v0, v10}, LhC;->I(Z)LlW1;

    .line 351
    .line 352
    .line 353
    move-result-object v1

    .line 354
    check-cast v1, LVE;

    .line 355
    .line 356
    const/4 v2, 0x7

    .line 357
    invoke-virtual {v1, v2, v3}, LVE;->i(ILjava/lang/String;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 358
    .line 359
    .line 360
    move-result-object v6

    .line 361
    const-string v1, "Android.LauncherShortcut.NewIncognitoTab"

    .line 362
    .line 363
    invoke-static {v1}, LMs1;->a(Ljava/lang/String;)V

    .line 364
    .line 365
    .line 366
    invoke-virtual {v0, v10}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->R2(Z)V

    .line 367
    .line 368
    .line 369
    goto/16 :goto_11

    .line 370
    .line 371
    :cond_19
    if-eqz v12, :cond_1a

    .line 372
    .line 373
    const-string v1, "QuickActionSearchWidget.StartIncognito"

    .line 374
    .line 375
    invoke-static {v1}, LMs1;->a(Ljava/lang/String;)V

    .line 376
    .line 377
    .line 378
    invoke-super {v0, v10}, LhC;->I(Z)LlW1;

    .line 379
    .line 380
    .line 381
    move-result-object v1

    .line 382
    check-cast v1, LVE;

    .line 383
    .line 384
    const/16 v2, 0xf

    .line 385
    .line 386
    invoke-virtual {v1, v2, v3}, LVE;->i(ILjava/lang/String;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 387
    .line 388
    .line 389
    move-result-object v6

    .line 390
    goto/16 :goto_11

    .line 391
    .line 392
    :cond_1a
    invoke-static {v4}, Lorg/chromium/chrome/browser/incognito/IncognitoTabLauncher;->a(Landroid/content/Intent;)Z

    .line 393
    .line 394
    .line 395
    move-result v1

    .line 396
    if-eqz v1, :cond_1b

    .line 397
    .line 398
    invoke-super {v0, v10}, LhC;->I(Z)LlW1;

    .line 399
    .line 400
    .line 401
    move-result-object v1

    .line 402
    check-cast v1, LVE;

    .line 403
    .line 404
    const/16 v2, 0xa

    .line 405
    .line 406
    invoke-virtual {v1, v2, v3}, LVE;->i(ILjava/lang/String;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 407
    .line 408
    .line 409
    move-result-object v6

    .line 410
    const-string v1, "org.chromium.chrome.browser.senders_package_name"

    .line 411
    .line 412
    invoke-virtual {v4, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 413
    .line 414
    .line 415
    move-result-object v1

    .line 416
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 417
    .line 418
    .line 419
    const-string v1, "Android.LaunchNewIncognitoTab"

    .line 420
    .line 421
    invoke-static {v1}, LMs1;->a(Ljava/lang/String;)V

    .line 422
    .line 423
    .line 424
    goto/16 :goto_11

    .line 425
    .line 426
    :cond_1b
    invoke-super {v0, v10}, LhC;->I(Z)LlW1;

    .line 427
    .line 428
    .line 429
    move-result-object v1

    .line 430
    check-cast v1, LVE;

    .line 431
    .line 432
    const/4 v3, 0x2

    .line 433
    iget-wide v5, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->t2:J

    .line 434
    .line 435
    const-string v2, "chrome-native://newtab/"

    .line 436
    .line 437
    invoke-virtual/range {v1 .. v6}, LVE;->n(Ljava/lang/String;ILandroid/content/Intent;J)Lorg/chromium/chrome/browser/tab/Tab;

    .line 438
    .line 439
    .line 440
    move-result-object v6

    .line 441
    goto/16 :goto_11

    .line 442
    .line 443
    :pswitch_2
    iget-object v1, v0, LhC;->x0:LW32;

    .line 444
    .line 445
    invoke-virtual {v1}, LW32;->t()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 446
    .line 447
    .line 448
    move-result-object v1

    .line 449
    invoke-static {v1}, LVe;->f(Lorg/chromium/chrome/browser/profiles/Profile;)LVe;

    .line 450
    .line 451
    .line 452
    move-result-object v1

    .line 453
    iget-object v2, v1, LC32;->n:LM32;

    .line 454
    .line 455
    if-nez v2, :cond_1c

    .line 456
    .line 457
    move-object v2, v7

    .line 458
    goto :goto_8

    .line 459
    :cond_1c
    invoke-virtual {v2, v11}, LM32;->i(Z)Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 460
    .line 461
    .line 462
    move-result-object v2

    .line 463
    :goto_8
    if-nez v2, :cond_1d

    .line 464
    .line 465
    move-object v2, v7

    .line 466
    goto :goto_a

    .line 467
    :cond_1d
    iget-object v2, v1, LC32;->n:LM32;

    .line 468
    .line 469
    if-nez v2, :cond_1e

    .line 470
    .line 471
    move-object v2, v7

    .line 472
    goto :goto_9

    .line 473
    :cond_1e
    invoke-virtual {v2, v11}, LM32;->i(Z)Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 474
    .line 475
    .line 476
    move-result-object v2

    .line 477
    :goto_9
    invoke-interface {v2, v3}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->e(I)Lorg/chromium/chrome/browser/tab/Tab;

    .line 478
    .line 479
    .line 480
    move-result-object v2

    .line 481
    :goto_a
    if-eqz v2, :cond_1f

    .line 482
    .line 483
    iget-object v1, v1, LVe;->H:LwV1;

    .line 484
    .line 485
    invoke-interface {v13}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->s()LlW1;

    .line 486
    .line 487
    .line 488
    move-result-object v4

    .line 489
    new-array v5, v10, [Lorg/chromium/chrome/browser/tab/Tab;

    .line 490
    .line 491
    aput-object v2, v5, v11

    .line 492
    .line 493
    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 494
    .line 495
    .line 496
    move-result-object v2

    .line 497
    invoke-virtual {v1, v4, v2, v10, v10}, LwV1;->h(LlW1;Ljava/util/List;ZZ)V

    .line 498
    .line 499
    .line 500
    goto :goto_b

    .line 501
    :cond_1f
    iget-object v1, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->P1:Lr82;

    .line 502
    .line 503
    iget-object v2, v1, LC32;->n:LM32;

    .line 504
    .line 505
    invoke-virtual {v2}, LM32;->q()Z

    .line 506
    .line 507
    .line 508
    move-result v2

    .line 509
    if-eqz v2, :cond_20

    .line 510
    .line 511
    iget-boolean v2, v1, LC32;->r:Z

    .line 512
    .line 513
    if-nez v2, :cond_20

    .line 514
    .line 515
    iget-object v1, v1, LC32;->m:Lk52;

    .line 516
    .line 517
    invoke-virtual {v1, v3, v7}, Lk52;->r(ILjava/lang/String;)V

    .line 518
    .line 519
    .line 520
    :cond_20
    :goto_b
    invoke-static {v3, v13}, Lm42;->f(ILJ02;)I

    .line 521
    .line 522
    .line 523
    move-result v1

    .line 524
    if-ne v1, v9, :cond_22

    .line 525
    .line 526
    invoke-virtual {v0}, LhC;->f2()LM32;

    .line 527
    .line 528
    .line 529
    move-result-object v1

    .line 530
    invoke-interface {v13}, LJ02;->isIncognito()Z

    .line 531
    .line 532
    .line 533
    move-result v2

    .line 534
    xor-int/2addr v2, v10

    .line 535
    invoke-virtual {v1, v2}, LM32;->i(Z)Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 536
    .line 537
    .line 538
    move-result-object v1

    .line 539
    invoke-static {v3, v1}, Lm42;->f(ILJ02;)I

    .line 540
    .line 541
    .line 542
    move-result v2

    .line 543
    if-eq v2, v9, :cond_21

    .line 544
    .line 545
    invoke-virtual {v0}, LhC;->f2()LM32;

    .line 546
    .line 547
    .line 548
    move-result-object v3

    .line 549
    invoke-interface {v1}, LJ02;->isIncognito()Z

    .line 550
    .line 551
    .line 552
    move-result v4

    .line 553
    invoke-virtual {v3, v4}, LM32;->y(Z)V

    .line 554
    .line 555
    .line 556
    invoke-interface {v1, v2, v15}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->p(II)V

    .line 557
    .line 558
    .line 559
    invoke-interface {v1, v2}, LJ02;->getTabAt(I)Lorg/chromium/chrome/browser/tab/Tab;

    .line 560
    .line 561
    .line 562
    move-result-object v1

    .line 563
    :goto_c
    move-object v6, v1

    .line 564
    goto :goto_d

    .line 565
    :cond_21
    const-string v1, "Failed to bring tab to front because it doesn\'t exist."

    .line 566
    .line 567
    invoke-static {v14, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 568
    .line 569
    .line 570
    return-object v7

    .line 571
    :cond_22
    invoke-interface {v13, v1, v15}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->p(II)V

    .line 572
    .line 573
    .line 574
    invoke-interface {v13, v1}, LJ02;->getTabAt(I)Lorg/chromium/chrome/browser/tab/Tab;

    .line 575
    .line 576
    .line 577
    move-result-object v1

    .line 578
    goto :goto_c

    .line 579
    :goto_d
    invoke-virtual {v0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->D2()LYC0;

    .line 580
    .line 581
    .line 582
    move-result-object v1

    .line 583
    if-eqz v1, :cond_29

    .line 584
    .line 585
    invoke-virtual {v1, v8}, LiD0;->C(I)Z

    .line 586
    .line 587
    .line 588
    move-result v2

    .line 589
    if-eqz v2, :cond_29

    .line 590
    .line 591
    invoke-virtual {v1, v10, v11}, LYC0;->U(IZ)V

    .line 592
    .line 593
    .line 594
    goto/16 :goto_11

    .line 595
    .line 596
    :pswitch_3
    invoke-virtual {v0}, LhC;->X1()Lorg/chromium/chrome/browser/tab/Tab;

    .line 597
    .line 598
    .line 599
    move-result-object v6

    .line 600
    if-eqz v6, :cond_23

    .line 601
    .line 602
    invoke-static {v6, v4}, LLt1;->I1(Lorg/chromium/chrome/browser/tab/Tab;Landroid/content/Intent;)V

    .line 603
    .line 604
    .line 605
    invoke-interface {v6, v1}, Lorg/chromium/chrome/browser/tab/Tab;->i(Lorg/chromium/content_public/browser/LoadUrlParams;)LhV1;

    .line 606
    .line 607
    .line 608
    goto/16 :goto_11

    .line 609
    .line 610
    :cond_23
    invoke-virtual {v0, v1, v2, v10, v4}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->J2(Lorg/chromium/content_public/browser/LoadUrlParams;Ljava/lang/String;ZLandroid/content/Intent;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 611
    .line 612
    .line 613
    move-result-object v6

    .line 614
    goto/16 :goto_11

    .line 615
    .line 616
    :pswitch_4
    invoke-virtual {v0, v1, v2, v11, v4}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->J2(Lorg/chromium/content_public/browser/LoadUrlParams;Ljava/lang/String;ZLandroid/content/Intent;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 617
    .line 618
    .line 619
    move-result-object v6

    .line 620
    goto/16 :goto_11

    .line 621
    .line 622
    :pswitch_5
    iget-object v3, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->P1:Lr82;

    .line 623
    .line 624
    iget-object v6, v3, LC32;->n:LM32;

    .line 625
    .line 626
    invoke-virtual {v6}, LM32;->q()Z

    .line 627
    .line 628
    .line 629
    move-result v6

    .line 630
    if-eqz v6, :cond_24

    .line 631
    .line 632
    iget-boolean v6, v3, LC32;->r:Z

    .line 633
    .line 634
    if-nez v6, :cond_24

    .line 635
    .line 636
    iget-object v3, v3, LC32;->m:Lk52;

    .line 637
    .line 638
    invoke-virtual {v3, v9, v5}, Lk52;->r(ILjava/lang/String;)V

    .line 639
    .line 640
    .line 641
    :cond_24
    invoke-interface {v13}, LJ02;->getCount()I

    .line 642
    .line 643
    .line 644
    move-result v3

    .line 645
    move v6, v11

    .line 646
    :goto_e
    if-ge v6, v3, :cond_26

    .line 647
    .line 648
    invoke-interface {v13, v6}, LJ02;->w(I)Lorg/chromium/chrome/browser/tab/Tab;

    .line 649
    .line 650
    .line 651
    move-result-object v8

    .line 652
    invoke-interface {v8}, Lorg/chromium/chrome/browser/tab/Tab;->getUrl()Lorg/chromium/url/GURL;

    .line 653
    .line 654
    .line 655
    move-result-object v8

    .line 656
    invoke-virtual {v8}, Lorg/chromium/url/GURL;->j()Ljava/lang/String;

    .line 657
    .line 658
    .line 659
    move-result-object v8

    .line 660
    invoke-virtual {v8, v5}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    .line 661
    .line 662
    .line 663
    move-result v8

    .line 664
    if-eqz v8, :cond_25

    .line 665
    .line 666
    move v9, v6

    .line 667
    goto :goto_f

    .line 668
    :cond_25
    add-int/lit8 v6, v6, 0x1

    .line 669
    .line 670
    goto :goto_e

    .line 671
    :cond_26
    :goto_f
    invoke-interface {v13, v9}, LJ02;->getTabAt(I)Lorg/chromium/chrome/browser/tab/Tab;

    .line 672
    .line 673
    .line 674
    move-result-object v3

    .line 675
    if-eqz v3, :cond_27

    .line 676
    .line 677
    invoke-interface {v13, v9, v15}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->p(II)V

    .line 678
    .line 679
    .line 680
    invoke-interface {v3}, Lorg/chromium/chrome/browser/tab/Tab;->e()V

    .line 681
    .line 682
    .line 683
    move-object v6, v3

    .line 684
    goto :goto_10

    .line 685
    :cond_27
    invoke-virtual {v0, v1, v2, v10, v4}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->J2(Lorg/chromium/content_public/browser/LoadUrlParams;Ljava/lang/String;ZLandroid/content/Intent;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 686
    .line 687
    .line 688
    move-result-object v1

    .line 689
    move-object v6, v1

    .line 690
    :goto_10
    const-string v1, "org.chromium.chrome.browser.webapp_source"

    .line 691
    .line 692
    invoke-virtual {v4, v1, v11}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 693
    .line 694
    .line 695
    move-result v1

    .line 696
    sget-object v2, LMC0;->a:Ljava/util/ArrayList;

    .line 697
    .line 698
    new-instance v3, LLC0;

    .line 699
    .line 700
    invoke-direct {v3, v5, v10, v1, v7}, LLC0;-><init>(Ljava/lang/String;ZILtv2;)V

    .line 701
    .line 702
    .line 703
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 704
    .line 705
    .line 706
    if-eqz v12, :cond_29

    .line 707
    .line 708
    const-string v1, "chrome://dino/"

    .line 709
    .line 710
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 711
    .line 712
    .line 713
    move-result v1

    .line 714
    if-eqz v1, :cond_29

    .line 715
    .line 716
    const-string v1, "QuickActionSearchWidget.StartDinoGame"

    .line 717
    .line 718
    invoke-static {v1}, LMs1;->a(Ljava/lang/String;)V

    .line 719
    .line 720
    .line 721
    goto :goto_11

    .line 722
    :pswitch_6
    if-eqz v6, :cond_28

    .line 723
    .line 724
    const-string v3, "Android.LauncherShortcut.NewTab"

    .line 725
    .line 726
    invoke-static {v3}, LMs1;->a(Ljava/lang/String;)V

    .line 727
    .line 728
    .line 729
    invoke-virtual {v0, v11}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->R2(Z)V

    .line 730
    .line 731
    .line 732
    :cond_28
    invoke-virtual {v0, v1, v2, v10, v4}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->J2(Lorg/chromium/content_public/browser/LoadUrlParams;Ljava/lang/String;ZLandroid/content/Intent;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 733
    .line 734
    .line 735
    move-result-object v6

    .line 736
    :cond_29
    :goto_11
    iget-object v1, v0, LhC;->G0:Lsx1;

    .line 737
    .line 738
    iget-object v1, v1, Lsx1;->I:LLf2;

    .line 739
    .line 740
    iget-boolean v2, v1, LLf2;->I0:Z

    .line 741
    .line 742
    if-eqz v2, :cond_2a

    .line 743
    .line 744
    const/16 v2, 0xc

    .line 745
    .line 746
    invoke-virtual {v1, v7, v2, v11}, LLf2;->t(Ljava/lang/String;IZ)V

    .line 747
    .line 748
    .line 749
    :cond_2a
    invoke-interface {v13}, LJ02;->getCount()I

    .line 750
    .line 751
    .line 752
    move-result v1

    .line 753
    if-lez v1, :cond_2b

    .line 754
    .line 755
    invoke-virtual {v0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->l2()Z

    .line 756
    .line 757
    .line 758
    move-result v1

    .line 759
    if-eqz v1, :cond_2b

    .line 760
    .line 761
    iget-boolean v1, v0, Lwg;->h0:Z

    .line 762
    .line 763
    if-nez v1, :cond_2b

    .line 764
    .line 765
    invoke-virtual {v0}, LhC;->c2()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 766
    .line 767
    .line 768
    move-result-object v1

    .line 769
    invoke-interface {v1}, LJ02;->getCount()I

    .line 770
    .line 771
    .line 772
    move-result v1

    .line 773
    if-eqz v1, :cond_2b

    .line 774
    .line 775
    iget-object v1, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->M1:LYC0;

    .line 776
    .line 777
    invoke-virtual {v1, v10, v11}, LYC0;->U(IZ)V

    .line 778
    .line 779
    .line 780
    :cond_2b
    return-object v6

    .line 781
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final R1()V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->P1:Lr82;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Lr82;->destroy()V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public final R2(Z)V
    .locals 1

    .line 1
    const-class v0, Landroid/content/pm/ShortcutManager;

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Landroid/content/pm/ShortcutManager;

    .line 8
    .line 9
    if-eqz p1, :cond_0

    .line 10
    .line 11
    const-string p1, "new-incognito-tab-shortcut"

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const-string p1, "new-tab-shortcut"

    .line 15
    .line 16
    :goto_0
    invoke-virtual {v0, p1}, Landroid/content/pm/ShortcutManager;->reportShortcutUsed(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method public final S2()V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->P1:Lr82;

    .line 2
    .line 3
    invoke-virtual {v0}, Lr82;->d()V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    invoke-virtual {v0, v1}, LM32;->i(Z)Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-static {v0}, Lm42;->b(LJ02;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    invoke-interface {v0}, Lorg/chromium/chrome/browser/tab/Tab;->getUrl()Lorg/chromium/url/GURL;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-virtual {v0}, Lorg/chromium/url/GURL;->j()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    const/16 v2, 0x3a

    .line 28
    .line 29
    invoke-static {v2, v0}, LJ/N;->ZO(ILjava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    if-eqz v0, :cond_0

    .line 34
    .line 35
    const/4 v1, 0x1

    .line 36
    :cond_0
    sget-object v0, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->a:Lorg/chromium/base/shared_preferences/SharedPreferencesManager;

    .line 37
    .line 38
    const-string v2, "Chrome.StartSurface.IsLastVisitedTabSRP"

    .line 39
    .line 40
    invoke-virtual {v0, v2, v1}, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->i(Ljava/lang/String;Z)V

    .line 41
    .line 42
    .line 43
    return-void
.end method

.method public final T2(Lorg/chromium/chrome/browser/tab/Tab;)V
    .locals 3

    .line 1
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "sendToBackground(): "

    .line 6
    .line 7
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    const-string v1, "cr_ChromeTabbedActivity"

    .line 12
    .line 13
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    const/4 v0, 0x1

    .line 17
    invoke-virtual {p0, v0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->moveTaskToBack(Z)Z

    .line 18
    .line 19
    .line 20
    if-eqz p1, :cond_0

    .line 21
    .line 22
    new-instance v0, LgF;

    .line 23
    .line 24
    const/4 v1, 0x1

    .line 25
    invoke-direct {v0, v1, p0, p1}, LgF;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    const-wide/16 v1, 0x1f4

    .line 29
    .line 30
    iget-object p1, p0, Lwg;->U:Landroid/os/Handler;

    .line 31
    .line 32
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 33
    .line 34
    .line 35
    :cond_0
    return-void
.end method

.method public final U(IZLET0;)Z
    .locals 21

    move/from16 v0, p1
    const v2, 0x6e990101
    if-ne v0, v2, :trial_window_mode_continue
    invoke-static/range {p0 .. p0}, Lcom/ninepointnine/browser/WindowMode;->toggle(Landroid/app/Activity;)V
    const/4 v0, 0x1
    return v0
    :trial_window_mode_continue

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move/from16 v0, p1

    .line 4
    .line 5
    invoke-virtual {v1}, LhC;->X1()Lorg/chromium/chrome/browser/tab/Tab;

    .line 6
    .line 7
    .line 8
    move-result-object v6

    .line 9
    const/4 v8, 0x1

    .line 10
    const/4 v7, 0x0

    .line 11
    if-eqz v6, :cond_0

    .line 12
    .line 13
    invoke-interface {v6}, Lorg/chromium/chrome/browser/tab/Tab;->getUrl()Lorg/chromium/url/GURL;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-static {v2}, LOn2;->i(Lorg/chromium/url/GURL;)Z

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    if-eqz v2, :cond_0

    .line 22
    .line 23
    move v2, v8

    .line 24
    goto :goto_0

    .line 25
    :cond_0
    move v2, v7

    .line 26
    :goto_0
    const v3, 0x7f010699

    .line 27
    .line 28
    .line 29
    const-string v4, "MobileNewTabOpened"

    .line 30
    .line 31
    const/4 v5, 0x2

    .line 32
    const/4 v9, 0x0

    .line 33
    if-ne v0, v3, :cond_3

    .line 34
    .line 35
    iget-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 36
    .line 37
    iget-boolean v0, v0, LM32;->m:Z

    .line 38
    .line 39
    if-nez v0, :cond_1

    .line 40
    .line 41
    goto/16 :goto_5

    .line 42
    .line 43
    :cond_1
    invoke-virtual {v1}, LhC;->f2()LM32;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-virtual {v0, v7}, LM32;->i(Z)Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    invoke-interface {v0}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->l()V

    .line 52
    .line 53
    .line 54
    const-string v0, "MobileMenuNewTab"

    .line 55
    .line 56
    invoke-static {v0}, LMs1;->a(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    invoke-static {v4}, LMs1;->a(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v1, v7}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->R2(Z)V

    .line 63
    .line 64
    .line 65
    if-eqz p2, :cond_2

    .line 66
    .line 67
    const-string v0, "MobileMenuNewTab.AppMenu"

    .line 68
    .line 69
    invoke-static {v0}, LMs1;->a(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    :cond_2
    invoke-super {v1, v7}, LhC;->I(Z)LlW1;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    check-cast v0, LVE;

    .line 77
    .line 78
    invoke-virtual {v0, v5}, LlW1;->h(I)V

    .line 79
    .line 80
    .line 81
    iget-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->X1:Lorg/chromium/chrome/browser/locale/LocaleManager;

    .line 82
    .line 83
    invoke-virtual {v0, v1, v9}, Lorg/chromium/chrome/browser/locale/LocaleManager;->c(Landroid/app/Activity;Lorg/chromium/base/Callback;)V

    .line 84
    .line 85
    .line 86
    return v8

    .line 87
    :cond_3
    const v3, 0x7f01068e

    .line 88
    .line 89
    .line 90
    if-ne v0, v3, :cond_6

    .line 91
    .line 92
    iget-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 93
    .line 94
    iget-boolean v2, v0, LM32;->m:Z

    .line 95
    .line 96
    if-nez v2, :cond_4

    .line 97
    .line 98
    goto/16 :goto_5

    .line 99
    .line 100
    :cond_4
    invoke-virtual {v0}, LM32;->f()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    invoke-interface {v0}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->a()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    const/16 v2, 0xe

    .line 109
    .line 110
    invoke-static {v2, v0}, LJ/N;->ZO(ILjava/lang/Object;)Z

    .line 111
    .line 112
    .line 113
    move-result v2

    .line 114
    if-eqz v2, :cond_28

    .line 115
    .line 116
    invoke-virtual {v1}, LhC;->f2()LM32;

    .line 117
    .line 118
    .line 119
    move-result-object v2

    .line 120
    invoke-virtual {v2, v7}, LM32;->i(Z)Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 121
    .line 122
    .line 123
    move-result-object v2

    .line 124
    invoke-interface {v2}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->l()V

    .line 125
    .line 126
    .line 127
    const-string v2, "MobileMenuNewIncognitoTab"

    .line 128
    .line 129
    invoke-static {v2}, LMs1;->a(Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    invoke-static {v4}, LMs1;->a(Ljava/lang/String;)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {v1, v8}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->R2(Z)V

    .line 136
    .line 137
    .line 138
    if-eqz p2, :cond_5

    .line 139
    .line 140
    const-string v2, "MobileMenuNewIncognitoTab.AppMenu"

    .line 141
    .line 142
    invoke-static {v2}, LMs1;->a(Ljava/lang/String;)V

    .line 143
    .line 144
    .line 145
    :cond_5
    invoke-super {v1, v8}, LhC;->I(Z)LlW1;

    .line 146
    .line 147
    .line 148
    move-result-object v2

    .line 149
    check-cast v2, LVE;

    .line 150
    .line 151
    invoke-virtual {v2, v5}, LlW1;->h(I)V

    .line 152
    .line 153
    .line 154
    invoke-static {v0}, LQi2;->a(Lorg/chromium/chrome/browser/profiles/Profile;)LPi2;

    .line 155
    .line 156
    .line 157
    move-result-object v0

    .line 158
    const-string v2, "app_menu_new_incognito_tab_clicked"

    .line 159
    .line 160
    invoke-interface {v0, v2}, LPi2;->notifyEvent(Ljava/lang/String;)V

    .line 161
    .line 162
    .line 163
    return v8

    .line 164
    :cond_6
    const v3, 0x7f0100ae

    .line 165
    .line 166
    .line 167
    iget-object v4, v1, LhC;->x0:LW32;

    .line 168
    .line 169
    if-eq v0, v3, :cond_7

    .line 170
    .line 171
    const v10, 0x7f0100ab

    .line 172
    .line 173
    .line 174
    if-eq v0, v10, :cond_7

    .line 175
    .line 176
    const v10, 0x7f0100ac

    .line 177
    .line 178
    .line 179
    if-ne v0, v10, :cond_8

    .line 180
    .line 181
    :cond_7
    move-object v10, v4

    .line 182
    goto/16 :goto_4

    .line 183
    .line 184
    :cond_8
    const v3, 0x7f0100cb

    .line 185
    .line 186
    .line 187
    const/4 v10, 0x6

    .line 188
    const/4 v11, 0x4

    .line 189
    if-ne v0, v3, :cond_a

    .line 190
    .line 191
    iget-object v0, v1, LhC;->B0:LG11;

    .line 192
    .line 193
    iget-object v0, v0, LG11;->m:Ljava/lang/Object;

    .line 194
    .line 195
    check-cast v0, Lorg/chromium/chrome/browser/compositor/CompositorViewHolder;

    .line 196
    .line 197
    new-instance v3, LfF;

    .line 198
    .line 199
    invoke-direct {v3, v1, v8}, LfF;-><init>(Lsd;I)V

    .line 200
    .line 201
    .line 202
    invoke-virtual {v0, v3}, Lorg/chromium/chrome/browser/compositor/CompositorViewHolder;->r(Ljava/lang/Runnable;)V

    .line 203
    .line 204
    .line 205
    if-eqz v2, :cond_9

    .line 206
    .line 207
    invoke-static {v10}, LLX0;->a(I)V

    .line 208
    .line 209
    .line 210
    :cond_9
    invoke-virtual {v1}, LhC;->c2()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 211
    .line 212
    .line 213
    move-result-object v0

    .line 214
    invoke-interface {v0}, LJ02;->isIncognito()Z

    .line 215
    .line 216
    .line 217
    move-result v0

    .line 218
    const-string v2, "Bookmarks.OpenBookmarkManager.PerProfileType"

    .line 219
    .line 220
    invoke-static {v0, v11, v2}, LLs1;->i(IILjava/lang/String;)V

    .line 221
    .line 222
    .line 223
    const-string v0, "MobileMenuAllBookmarks"

    .line 224
    .line 225
    invoke-static {v0}, LMs1;->a(Ljava/lang/String;)V

    .line 226
    .line 227
    .line 228
    return v8

    .line 229
    :cond_a
    const v3, 0x7f0108c5

    .line 230
    .line 231
    .line 232
    if-ne v0, v3, :cond_f

    .line 233
    .line 234
    new-instance v0, Lorg/chromium/content_public/browser/LoadUrlParams;

    .line 235
    .line 236
    const-string v3, "chrome-native://recent-tabs/"

    .line 237
    .line 238
    invoke-direct {v0, v5, v3}, Lorg/chromium/content_public/browser/LoadUrlParams;-><init>(ILjava/lang/String;)V

    .line 239
    .line 240
    .line 241
    invoke-virtual {v1}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->l2()Z

    .line 242
    .line 243
    .line 244
    move-result v3

    .line 245
    if-eqz v6, :cond_c

    .line 246
    .line 247
    sget-object v4, LvD;->g1:LvU0;

    .line 248
    .line 249
    invoke-virtual {v4}, LvU0;->a()Z

    .line 250
    .line 251
    .line 252
    move-result v4

    .line 253
    if-eqz v4, :cond_b

    .line 254
    .line 255
    sget-object v4, LvD;->Q2:LtU0;

    .line 256
    .line 257
    invoke-virtual {v4}, LtU0;->a()Z

    .line 258
    .line 259
    .line 260
    move-result v4

    .line 261
    if-eqz v4, :cond_b

    .line 262
    .line 263
    goto :goto_1

    .line 264
    :cond_b
    invoke-interface {v6, v0}, Lorg/chromium/chrome/browser/tab/Tab;->i(Lorg/chromium/content_public/browser/LoadUrlParams;)LhV1;

    .line 265
    .line 266
    .line 267
    goto :goto_2

    .line 268
    :cond_c
    :goto_1
    invoke-virtual {v1}, LhC;->c2()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 269
    .line 270
    .line 271
    move-result-object v4

    .line 272
    invoke-interface {v4}, LJ02;->isIncognito()Z

    .line 273
    .line 274
    .line 275
    move-result v4

    .line 276
    invoke-super {v1, v4}, LhC;->I(Z)LlW1;

    .line 277
    .line 278
    .line 279
    move-result-object v4

    .line 280
    check-cast v4, LVE;

    .line 281
    .line 282
    invoke-virtual {v4, v0, v5, v9, v9}, LVE;->k(Lorg/chromium/content_public/browser/LoadUrlParams;ILorg/chromium/chrome/browser/tab/Tab;Landroid/content/Intent;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 283
    .line 284
    .line 285
    :goto_2
    if-eqz v3, :cond_d

    .line 286
    .line 287
    iget-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->M1:LYC0;

    .line 288
    .line 289
    invoke-virtual {v0, v8, v8}, LYC0;->U(IZ)V

    .line 290
    .line 291
    .line 292
    :cond_d
    if-eqz v2, :cond_e

    .line 293
    .line 294
    invoke-static {v11}, LLX0;->a(I)V

    .line 295
    .line 296
    .line 297
    :cond_e
    const-string v0, "MobileMenuRecentTabs"

    .line 298
    .line 299
    invoke-static {v0}, LMs1;->a(Ljava/lang/String;)V

    .line 300
    .line 301
    .line 302
    return v8

    .line 303
    :cond_f
    const v3, 0x7f010228

    .line 304
    .line 305
    .line 306
    if-ne v0, v3, :cond_10

    .line 307
    .line 308
    invoke-virtual {v1}, LhC;->c2()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 309
    .line 310
    .line 311
    move-result-object v0

    .line 312
    invoke-interface {v0}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->v()Lm52;

    .line 313
    .line 314
    .line 315
    move-result-object v0

    .line 316
    new-instance v10, LOV1;

    .line 317
    .line 318
    new-array v2, v8, [Lorg/chromium/chrome/browser/tab/Tab;

    .line 319
    .line 320
    aput-object v6, v2, v7

    .line 321
    .line 322
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 323
    .line 324
    .line 325
    move-result-object v11

    .line 326
    const/16 v18, 0x0

    .line 327
    .line 328
    const/16 v20, 0x0

    .line 329
    .line 330
    const/4 v12, 0x0

    .line 331
    const/4 v13, 0x0

    .line 332
    const/4 v14, 0x0

    .line 333
    const/4 v15, 0x1

    .line 334
    const/16 v16, 0x0

    .line 335
    .line 336
    const/16 v17, 0x1

    .line 337
    .line 338
    const/16 v19, 0x0

    .line 339
    .line 340
    invoke-direct/range {v10 .. v20}, LOV1;-><init>(Ljava/util/List;ZLorg/chromium/chrome/browser/tab/Tab;ZZZZILjava/lang/Runnable;Z)V

    .line 341
    .line 342
    .line 343
    invoke-interface {v0, v10, v8, v9}, Lm52;->d(LOV1;ZLq32;)V

    .line 344
    .line 345
    .line 346
    const-string v0, "MobileTabClosed"

    .line 347
    .line 348
    invoke-static {v0}, LMs1;->a(Ljava/lang/String;)V

    .line 349
    .line 350
    .line 351
    return v8

    .line 352
    :cond_10
    const v3, 0x7f0103f4

    .line 353
    .line 354
    .line 355
    if-ne v0, v3, :cond_11

    .line 356
    .line 357
    invoke-static {v7}, Lorg/chromium/chrome/browser/lifetime/ApplicationLifetime;->terminate(Z)V

    .line 358
    .line 359
    .line 360
    return v8

    .line 361
    :cond_11
    const v3, 0x7f010221

    .line 362
    .line 363
    .line 364
    iget-object v12, v1, LDC;->M:LG11;

    .line 365
    .line 366
    iget-object v13, v1, LhC;->u0:LX32;

    .line 367
    .line 368
    if-ne v0, v3, :cond_12

    .line 369
    .line 370
    invoke-static/range {p3 .. p3}, LPV1;->b(LET0;)Z

    .line 371
    .line 372
    .line 373
    move-result v0

    .line 374
    iget-object v2, v13, LG11;->m:Ljava/lang/Object;

    .line 375
    .line 376
    check-cast v2, LM32;

    .line 377
    .line 378
    new-instance v3, LoH;

    .line 379
    .line 380
    invoke-direct {v3, v2, v7, v0}, LoH;-><init>(LM32;ZZ)V

    .line 381
    .line 382
    .line 383
    invoke-static {v1, v12, v2, v3}, LmH;->a(Lorg/chromium/chrome/browser/ChromeTabbedActivity;LG11;LM32;LoH;)V

    .line 384
    .line 385
    .line 386
    const-string v0, "MobileMenuCloseAllTabs"

    .line 387
    .line 388
    invoke-static {v0}, LMs1;->a(Ljava/lang/String;)V

    .line 389
    .line 390
    .line 391
    return v8

    .line 392
    :cond_12
    const v3, 0x7f010163

    .line 393
    .line 394
    .line 395
    if-ne v0, v3, :cond_14

    .line 396
    .line 397
    invoke-virtual {v1}, LhC;->f2()LM32;

    .line 398
    .line 399
    .line 400
    move-result-object v0

    .line 401
    invoke-virtual {v0}, LM32;->f()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 402
    .line 403
    .line 404
    move-result-object v0

    .line 405
    invoke-interface {v0}, LJ02;->getCount()I

    .line 406
    .line 407
    .line 408
    move-result v2

    .line 409
    new-instance v3, Ljava/lang/StringBuilder;

    .line 410
    .line 411
    const-string v4, "bookmarkAllTabs(): "

    .line 412
    .line 413
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 414
    .line 415
    .line 416
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 417
    .line 418
    .line 419
    const-string v4, " tabs to bookmark"

    .line 420
    .line 421
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 422
    .line 423
    .line 424
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 425
    .line 426
    .line 427
    move-result-object v3

    .line 428
    const-string v4, "cr_ChromeTabbedActivity"

    .line 429
    .line 430
    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    .line 432
    .line 433
    if-nez v2, :cond_13

    .line 434
    .line 435
    goto/16 :goto_7

    .line 436
    .line 437
    :cond_13
    iget-object v2, v1, LhC;->y0:LG11;

    .line 438
    .line 439
    iget-object v2, v2, LG11;->m:Ljava/lang/Object;

    .line 440
    .line 441
    check-cast v2, Lorg/chromium/chrome/browser/bookmarks/BookmarkModel;

    .line 442
    .line 443
    new-instance v3, LkF;

    .line 444
    .line 445
    invoke-direct {v3, v1, v0, v2}, LkF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;Lorg/chromium/chrome/browser/tabmodel/TabModel;Lorg/chromium/chrome/browser/bookmarks/BookmarkModel;)V

    .line 446
    .line 447
    .line 448
    invoke-virtual {v2, v3}, Lorg/chromium/chrome/browser/bookmarks/BookmarkBridge;->e(Ljava/lang/Runnable;)V

    .line 449
    .line 450
    .line 451
    return v8

    .line 452
    :cond_14
    const v3, 0x7f01021d

    .line 453
    .line 454
    .line 455
    if-ne v0, v3, :cond_15

    .line 456
    .line 457
    invoke-static/range {p3 .. p3}, LPV1;->b(LET0;)Z

    .line 458
    .line 459
    .line 460
    move-result v0

    .line 461
    iget-object v2, v13, LG11;->m:Ljava/lang/Object;

    .line 462
    .line 463
    check-cast v2, LM32;

    .line 464
    .line 465
    new-instance v3, LoH;

    .line 466
    .line 467
    invoke-direct {v3, v2, v8, v0}, LoH;-><init>(LM32;ZZ)V

    .line 468
    .line 469
    .line 470
    invoke-static {v1, v12, v2, v3}, LmH;->a(Lorg/chromium/chrome/browser/ChromeTabbedActivity;LG11;LM32;LoH;)V

    .line 471
    .line 472
    .line 473
    const-string v0, "MobileMenuCloseAllIncognitoTabs"

    .line 474
    .line 475
    invoke-static {v0}, LMs1;->a(Ljava/lang/String;)V

    .line 476
    .line 477
    .line 478
    return v8

    .line 479
    :cond_15
    const v3, 0x7f010472

    .line 480
    .line 481
    .line 482
    const/16 v12, 0xb

    .line 483
    .line 484
    if-ne v0, v3, :cond_17

    .line 485
    .line 486
    invoke-virtual {v1}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->l2()Z

    .line 487
    .line 488
    .line 489
    move-result v0

    .line 490
    if-nez v0, :cond_28

    .line 491
    .line 492
    iget-boolean v0, v1, Lwg;->h0:Z

    .line 493
    .line 494
    if-eqz v0, :cond_16

    .line 495
    .line 496
    invoke-virtual {v1}, LhC;->c2()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 497
    .line 498
    .line 499
    move-result-object v0

    .line 500
    invoke-interface {v0}, LJ02;->getCount()I

    .line 501
    .line 502
    .line 503
    move-result v0

    .line 504
    if-eqz v0, :cond_28

    .line 505
    .line 506
    :cond_16
    iget-object v0, v1, LhC;->G0:Lsx1;

    .line 507
    .line 508
    iget-object v0, v0, Lsx1;->I:LLf2;

    .line 509
    .line 510
    invoke-virtual {v0, v9, v12, v8}, LLf2;->t(Ljava/lang/String;IZ)V

    .line 511
    .line 512
    .line 513
    return v8

    .line 514
    :cond_17
    const v3, 0x7f010470

    .line 515
    .line 516
    .line 517
    if-ne v0, v3, :cond_19

    .line 518
    .line 519
    invoke-virtual {v1}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->l2()Z

    .line 520
    .line 521
    .line 522
    move-result v0

    .line 523
    if-nez v0, :cond_28

    .line 524
    .line 525
    iget-boolean v0, v1, Lwg;->h0:Z

    .line 526
    .line 527
    if-eqz v0, :cond_18

    .line 528
    .line 529
    invoke-virtual {v1}, LhC;->c2()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 530
    .line 531
    .line 532
    move-result-object v0

    .line 533
    invoke-interface {v0}, LJ02;->getCount()I

    .line 534
    .line 535
    .line 536
    move-result v0

    .line 537
    if-eqz v0, :cond_28

    .line 538
    .line 539
    :cond_18
    iget-object v0, v1, LhC;->G0:Lsx1;

    .line 540
    .line 541
    iget-object v0, v0, Lsx1;->I:LLf2;

    .line 542
    .line 543
    const-string v2, ""

    .line 544
    .line 545
    invoke-virtual {v0, v2, v12, v8}, LLf2;->t(Ljava/lang/String;IZ)V

    .line 546
    .line 547
    .line 548
    return v8

    .line 549
    :cond_19
    const v3, 0x7f010387

    .line 550
    .line 551
    .line 552
    if-ne v0, v3, :cond_1c

    .line 553
    .line 554
    if-eqz v6, :cond_1a

    .line 555
    .line 556
    invoke-interface {v6}, Lorg/chromium/chrome/browser/tab/Tab;->a()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 557
    .line 558
    .line 559
    move-result-object v0

    .line 560
    iget-object v9, v0, Lorg/chromium/chrome/browser/profiles/Profile;->a:Lorg/chromium/chrome/browser/profiles/OtrProfileId;

    .line 561
    .line 562
    :cond_1a
    const/16 v0, 0x9

    .line 563
    .line 564
    invoke-static {v1, v6, v9, v0}, Lorg/chromium/chrome/browser/download/DownloadUtils;->i(Lorg/chromium/chrome/browser/ChromeTabbedActivity;Lorg/chromium/chrome/browser/tab/Tab;Lorg/chromium/chrome/browser/profiles/OtrProfileId;I)Z

    .line 565
    .line 566
    .line 567
    if-eqz v2, :cond_1b

    .line 568
    .line 569
    const/4 v0, 0x7

    .line 570
    invoke-static {v0}, LLX0;->a(I)V

    .line 571
    .line 572
    .line 573
    :cond_1b
    const-string v0, "MobileMenuDownloadManager"

    .line 574
    .line 575
    invoke-static {v0}, LMs1;->a(Ljava/lang/String;)V

    .line 576
    .line 577
    .line 578
    return v8

    .line 579
    :cond_1c
    const v2, 0x7f010b9c

    .line 580
    .line 581
    .line 582
    if-ne v0, v2, :cond_1d

    .line 583
    .line 584
    invoke-interface {v6}, Lorg/chromium/chrome/browser/tab/Tab;->g()Lorg/chromium/content_public/browser/WebContents;

    .line 585
    .line 586
    .line 587
    move-result-object v0

    .line 588
    invoke-interface {v0}, Lorg/chromium/content_public/browser/WebContents;->h()Lorg/chromium/content_public/browser/NavigationController;

    .line 589
    .line 590
    .line 591
    move-result-object v0

    .line 592
    new-instance v2, Lorg/chromium/content_public/browser/LoadUrlParams;

    .line 593
    .line 594
    invoke-interface {v6}, Lorg/chromium/chrome/browser/tab/Tab;->getUrl()Lorg/chromium/url/GURL;

    .line 595
    .line 596
    .line 597
    move-result-object v3

    .line 598
    invoke-virtual {v3}, Lorg/chromium/url/GURL;->j()Ljava/lang/String;

    .line 599
    .line 600
    .line 601
    move-result-object v3

    .line 602
    const-string v4, "view-source:"

    .line 603
    .line 604
    invoke-static {v4, v3}, Lee;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 605
    .line 606
    .line 607
    move-result-object v3

    .line 608
    invoke-direct {v2, v7, v3}, Lorg/chromium/content_public/browser/LoadUrlParams;-><init>(ILjava/lang/String;)V

    .line 609
    .line 610
    .line 611
    invoke-interface {v0, v2}, Lorg/chromium/content_public/browser/NavigationController;->i(Lorg/chromium/content_public/browser/LoadUrlParams;)Lorg/chromium/content_public/browser/NavigationHandle;

    .line 612
    .line 613
    .line 614
    return v8

    .line 615
    :cond_1d
    const v2, 0x7f0106f0

    .line 616
    .line 617
    .line 618
    if-ne v0, v2, :cond_1f

    .line 619
    .line 620
    iget-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 621
    .line 622
    invoke-virtual {v0}, LM32;->f()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 623
    .line 624
    .line 625
    move-result-object v0

    .line 626
    invoke-interface {v0}, LJ02;->isIncognito()Z

    .line 627
    .line 628
    .line 629
    move-result v2

    .line 630
    if-nez v2, :cond_1e

    .line 631
    .line 632
    invoke-interface {v0}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->f()V

    .line 633
    .line 634
    .line 635
    :cond_1e
    const-string v0, "MobileTabClosedUndoShortCut"

    .line 636
    .line 637
    invoke-static {v0}, LMs1;->a(Ljava/lang/String;)V

    .line 638
    .line 639
    .line 640
    return v8

    .line 641
    :cond_1f
    const v2, 0x7f0108a3

    .line 642
    .line 643
    .line 644
    if-ne v0, v2, :cond_21

    .line 645
    .line 646
    invoke-virtual {v1}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->D2()LYC0;

    .line 647
    .line 648
    .line 649
    move-result-object v0

    .line 650
    invoke-virtual {v0}, LiD0;->l()I

    .line 651
    .line 652
    .line 653
    move-result v0

    .line 654
    const/16 v2, 0xd

    .line 655
    .line 656
    const-string v3, "Privacy.QuickDelete"

    .line 657
    .line 658
    if-ne v0, v5, :cond_20

    .line 659
    .line 660
    invoke-static {v11, v2, v3}, LLs1;->i(IILjava/lang/String;)V

    .line 661
    .line 662
    .line 663
    goto :goto_3

    .line 664
    :cond_20
    invoke-static {v7, v2, v3}, LLs1;->i(IILjava/lang/String;)V

    .line 665
    .line 666
    .line 667
    :goto_3
    new-instance v0, Lkq1;

    .line 668
    .line 669
    new-instance v2, Lnq1;

    .line 670
    .line 671
    iget-object v3, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->y1:LT31;

    .line 672
    .line 673
    invoke-direct {v2, v4, v3}, Lnq1;-><init>(LVS1;LVS1;)V

    .line 674
    .line 675
    .line 676
    invoke-virtual {v1}, LDC;->o0()LxS0;

    .line 677
    .line 678
    .line 679
    move-result-object v3

    .line 680
    move-object v5, v4

    .line 681
    invoke-virtual {v1}, LhC;->L()LXM1;

    .line 682
    .line 683
    .line 684
    move-result-object v4

    .line 685
    move-object v10, v5

    .line 686
    invoke-virtual {v1}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->D2()LYC0;

    .line 687
    .line 688
    .line 689
    move-result-object v5

    .line 690
    iget-object v6, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 691
    .line 692
    invoke-virtual {v10}, LW32;->t()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 693
    .line 694
    .line 695
    move-result-object v7

    .line 696
    invoke-static {v7}, LVe;->f(Lorg/chromium/chrome/browser/profiles/Profile;)LVe;

    .line 697
    .line 698
    .line 699
    move-result-object v7

    .line 700
    iget-object v7, v7, LC32;->n:LM32;

    .line 701
    .line 702
    invoke-direct/range {v0 .. v7}, Lkq1;-><init>(LhC;Lnq1;LxS0;LXM1;LiD0;LM32;LM32;)V

    .line 703
    .line 704
    .line 705
    return v8

    .line 706
    :cond_21
    const v2, 0x7f010a5b

    .line 707
    .line 708
    .line 709
    if-ne v0, v2, :cond_22

    .line 710
    .line 711
    iget-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 712
    .line 713
    invoke-virtual {v0, v8}, LM32;->y(Z)V

    .line 714
    .line 715
    .line 716
    const-string v0, "MobileMenuSwitchToIncognito"

    .line 717
    .line 718
    invoke-static {v0}, LMs1;->a(Ljava/lang/String;)V

    .line 719
    .line 720
    .line 721
    return v8

    .line 722
    :cond_22
    const v2, 0x7f010a59

    .line 723
    .line 724
    .line 725
    if-ne v0, v2, :cond_23

    .line 726
    .line 727
    iget-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 728
    .line 729
    invoke-virtual {v0, v7}, LM32;->y(Z)V

    .line 730
    .line 731
    .line 732
    const-string v0, "MobileMenuSwitchOutOfIncognito"

    .line 733
    .line 734
    invoke-static {v0}, LMs1;->a(Ljava/lang/String;)V

    .line 735
    .line 736
    .line 737
    return v8

    .line 738
    :cond_23
    const v2, 0x7f0106c6

    .line 739
    .line 740
    .line 741
    if-ne v0, v2, :cond_24

    .line 742
    .line 743
    new-instance v0, LeF;

    .line 744
    .line 745
    invoke-direct {v0, v1, v10}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 746
    .line 747
    .line 748
    new-instance v2, Lk11;

    .line 749
    .line 750
    iget-object v3, v1, LhC;->G0:Lsx1;

    .line 751
    .line 752
    iget-object v3, v3, Lsx1;->L:Lorg/chromium/components/browser_ui/bottomsheet/l;

    .line 753
    .line 754
    invoke-direct {v2, v1, v3, v0, v7}, Lk11;-><init>(Landroid/content/Context;Lorg/chromium/components/browser_ui/bottomsheet/BottomSheetController;LVS1;I)V

    .line 755
    .line 756
    .line 757
    invoke-virtual {v2}, Lk11;->a()V

    .line 758
    .line 759
    .line 760
    const-string v0, "NewTabPage.Customization.OpenBottomSheetEntry"

    .line 761
    .line 762
    const/4 v2, 0x3

    .line 763
    invoke-static {v7, v2, v0}, LLs1;->i(IILjava/lang/String;)V

    .line 764
    .line 765
    .line 766
    const-string v0, "MobileMenuNtpCustomization"

    .line 767
    .line 768
    invoke-static {v0}, LMs1;->a(Ljava/lang/String;)V

    .line 769
    .line 770
    .line 771
    return v8

    .line 772
    :cond_24
    invoke-super/range {p0 .. p3}, LhC;->U(IZLET0;)Z

    .line 773
    .line 774
    .line 775
    move-result v0

    .line 776
    return v0

    .line 777
    :goto_4
    iget-object v2, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 778
    .line 779
    iget-boolean v2, v2, LM32;->m:Z

    .line 780
    .line 781
    if-nez v2, :cond_25

    .line 782
    .line 783
    :goto_5
    return v7

    .line 784
    :cond_25
    invoke-virtual {v10}, LW32;->t()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 785
    .line 786
    .line 787
    move-result-object v5

    .line 788
    iget-object v2, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 789
    .line 790
    iget-object v2, v2, LM32;->d:LKY1;

    .line 791
    .line 792
    invoke-virtual {v2}, LKY1;->b()LGY1;

    .line 793
    .line 794
    .line 795
    move-result-object v2

    .line 796
    if-ne v0, v3, :cond_27

    .line 797
    .line 798
    invoke-static {v5}, LQi2;->a(Lorg/chromium/chrome/browser/profiles/Profile;)LPi2;

    .line 799
    .line 800
    .line 801
    move-result-object v0

    .line 802
    const-string v3, "menu_add_to_group_clicked"

    .line 803
    .line 804
    invoke-interface {v0, v3}, LPi2;->notifyEvent(Ljava/lang/String;)V

    .line 805
    .line 806
    .line 807
    move-object v0, v2

    .line 808
    check-cast v0, LFY1;

    .line 809
    .line 810
    invoke-virtual {v0}, LFY1;->c0()I

    .line 811
    .line 812
    .line 813
    move-result v0

    .line 814
    if-nez v0, :cond_26

    .line 815
    .line 816
    const-string v0, "MobileMenuAddToNewGroup"

    .line 817
    .line 818
    invoke-static {v0}, LMs1;->a(Ljava/lang/String;)V

    .line 819
    .line 820
    .line 821
    goto :goto_6

    .line 822
    :cond_26
    const-string v0, "MobileMenuAddToGroup"

    .line 823
    .line 824
    invoke-static {v0}, LMs1;->a(Ljava/lang/String;)V

    .line 825
    .line 826
    .line 827
    :cond_27
    :goto_6
    new-instance v0, LzY1;

    .line 828
    .line 829
    iget-object v3, v1, LhC;->G0:Lsx1;

    .line 830
    .line 831
    iget-object v3, v3, Lsx1;->L:Lorg/chromium/components/browser_ui/bottomsheet/l;

    .line 832
    .line 833
    invoke-virtual {v1}, LDC;->o0()LxS0;

    .line 834
    .line 835
    .line 836
    move-result-object v4

    .line 837
    invoke-direct/range {v0 .. v5}, LzY1;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;LGY1;Lorg/chromium/components/browser_ui/bottomsheet/l;LxS0;Lorg/chromium/chrome/browser/profiles/Profile;)V

    .line 838
    .line 839
    .line 840
    iget-object v1, v0, LzY1;->b:LGY1;

    .line 841
    .line 842
    move-object v2, v1

    .line 843
    check-cast v2, LFY1;

    .line 844
    .line 845
    invoke-virtual {v2}, LFY1;->c0()I

    .line 846
    .line 847
    .line 848
    move-result v3

    .line 849
    if-nez v3, :cond_29

    .line 850
    .line 851
    invoke-virtual {v2, v6}, LFY1;->D(Lorg/chromium/chrome/browser/tab/Tab;)V

    .line 852
    .line 853
    .line 854
    invoke-interface {v6}, Lorg/chromium/chrome/browser/tab/Tab;->getTabGroupId()Lorg/chromium/base/Token;

    .line 855
    .line 856
    .line 857
    move-result-object v2

    .line 858
    if-eqz v2, :cond_28

    .line 859
    .line 860
    new-instance v3, LWX1;

    .line 861
    .line 862
    iget-object v4, v0, LzY1;->a:Lorg/chromium/chrome/browser/ChromeTabbedActivity;

    .line 863
    .line 864
    iget-object v0, v0, LzY1;->d:LxS0;

    .line 865
    .line 866
    invoke-direct {v3, v0, v4, v9}, LWX1;-><init>(LxS0;Landroid/content/Context;Ljava/lang/Runnable;)V

    .line 867
    .line 868
    .line 869
    invoke-virtual {v3, v2, v1}, LWX1;->a(Lorg/chromium/base/Token;LGY1;)V

    .line 870
    .line 871
    .line 872
    :cond_28
    :goto_7
    return v8

    .line 873
    :cond_29
    new-instance v13, LyY1;

    .line 874
    .line 875
    invoke-direct {v13, v0}, LyY1;-><init>(LzY1;)V

    .line 876
    .line 877
    .line 878
    iget-object v15, v0, LzY1;->c:Lorg/chromium/components/browser_ui/bottomsheet/BottomSheetController;

    .line 879
    .line 880
    const/16 v16, 0x1

    .line 881
    .line 882
    iget-object v10, v0, LzY1;->f:LyR1;

    .line 883
    .line 884
    iget-object v11, v0, LzY1;->a:Lorg/chromium/chrome/browser/ChromeTabbedActivity;

    .line 885
    .line 886
    iget-object v12, v0, LzY1;->e:Lorg/chromium/chrome/browser/profiles/Profile;

    .line 887
    .line 888
    iget-object v14, v0, LzY1;->b:LGY1;

    .line 889
    .line 890
    invoke-virtual/range {v10 .. v16}, LyR1;->a(Landroid/content/Context;Lorg/chromium/chrome/browser/profiles/Profile;LjY1;LGY1;Lorg/chromium/components/browser_ui/bottomsheet/BottomSheetController;Z)LkY1;

    .line 891
    .line 892
    .line 893
    move-result-object v1

    .line 894
    iget-object v0, v0, LzY1;->g:LG11;

    .line 895
    .line 896
    invoke-virtual {v0, v1}, LG11;->f(Ljava/lang/Object;)V

    .line 897
    .line 898
    .line 899
    filled-new-array {v6}, [Ljava/lang/Object;

    .line 900
    .line 901
    .line 902
    move-result-object v0

    .line 903
    new-instance v2, Ljava/util/ArrayList;

    .line 904
    .line 905
    invoke-direct {v2, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 906
    .line 907
    .line 908
    aget-object v0, v0, v7

    .line 909
    .line 910
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 911
    .line 912
    .line 913
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 914
    .line 915
    .line 916
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 917
    .line 918
    .line 919
    move-result-object v0

    .line 920
    invoke-virtual {v1, v0}, LkY1;->a(Ljava/util/List;)V

    .line 921
    .line 922
    .line 923
    return v8
.end method

.method public final U2()V
    .locals 12

    .line 1
    iget-boolean v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->f2:Z

    .line 2
    .line 3
    if-eqz v0, :cond_9

    .line 4
    .line 5
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 6
    .line 7
    invoke-virtual {v0}, LM32;->p()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->X2()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    invoke-virtual {p0}, LhC;->c2()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    const/4 v3, 0x0

    .line 20
    invoke-super {p0, v3}, LhC;->I(Z)LlW1;

    .line 21
    .line 22
    .line 23
    move-result-object v4

    .line 24
    check-cast v4, LVE;

    .line 25
    .line 26
    iget-object v5, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->o2:LYo0;

    .line 27
    .line 28
    if-nez v0, :cond_9

    .line 29
    .line 30
    if-eqz v1, :cond_9

    .line 31
    .line 32
    if-nez v5, :cond_0

    .line 33
    .line 34
    goto/16 :goto_4

    .line 35
    .line 36
    :cond_0
    invoke-interface {v2}, LJ02;->index()I

    .line 37
    .line 38
    .line 39
    invoke-static {v2}, Lm42;->b(LJ02;)Lorg/chromium/chrome/browser/tab/Tab;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    if-nez v0, :cond_1

    .line 44
    .line 45
    goto/16 :goto_4

    .line 46
    .line 47
    :cond_1
    invoke-interface {v0}, Lorg/chromium/chrome/browser/tab/Tab;->getUrl()Lorg/chromium/url/GURL;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    invoke-static {v1}, LOn2;->i(Lorg/chromium/url/GURL;)Z

    .line 52
    .line 53
    .line 54
    move-result v1

    .line 55
    const/4 v6, 0x1

    .line 56
    const/4 v7, 0x0

    .line 57
    if-eqz v1, :cond_4

    .line 58
    .line 59
    iget-object v1, v5, LYo0;->a:Lorg/chromium/chrome/browser/tab/Tab;

    .line 60
    .line 61
    if-nez v1, :cond_2

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_2
    if-ne v1, v0, :cond_3

    .line 65
    .line 66
    goto :goto_3

    .line 67
    :cond_3
    :goto_0
    iput-object v0, v5, LYo0;->a:Lorg/chromium/chrome/browser/tab/Tab;

    .line 68
    .line 69
    iput-object v7, v5, LYo0;->b:Lorg/chromium/chrome/browser/tab/Tab;

    .line 70
    .line 71
    goto :goto_3

    .line 72
    :cond_4
    invoke-interface {v2}, LJ02;->getCount()I

    .line 73
    .line 74
    .line 75
    move-result v1

    .line 76
    move v8, v3

    .line 77
    :goto_1
    const/4 v9, -0x1

    .line 78
    if-ge v8, v1, :cond_6

    .line 79
    .line 80
    invoke-interface {v2, v8}, LJ02;->w(I)Lorg/chromium/chrome/browser/tab/Tab;

    .line 81
    .line 82
    .line 83
    move-result-object v10

    .line 84
    invoke-interface {v10}, Lorg/chromium/chrome/browser/tab/Tab;->getUrl()Lorg/chromium/url/GURL;

    .line 85
    .line 86
    .line 87
    move-result-object v10

    .line 88
    invoke-virtual {v10}, Lorg/chromium/url/GURL;->j()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v10

    .line 92
    const-string v11, "chrome-native://newtab/"

    .line 93
    .line 94
    invoke-virtual {v10, v11}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    .line 95
    .line 96
    .line 97
    move-result v10

    .line 98
    if-eqz v10, :cond_5

    .line 99
    .line 100
    goto :goto_2

    .line 101
    :cond_5
    add-int/lit8 v8, v8, 0x1

    .line 102
    .line 103
    goto :goto_1

    .line 104
    :cond_6
    move v8, v9

    .line 105
    :goto_2
    if-eq v8, v9, :cond_8

    .line 106
    .line 107
    invoke-interface {v2, v8}, LJ02;->getTabAt(I)Lorg/chromium/chrome/browser/tab/Tab;

    .line 108
    .line 109
    .line 110
    move-result-object v1

    .line 111
    invoke-interface {v1}, Lorg/chromium/chrome/browser/tab/Tab;->getUrl()Lorg/chromium/url/GURL;

    .line 112
    .line 113
    .line 114
    move-result-object v4

    .line 115
    invoke-static {v4}, LOn2;->i(Lorg/chromium/url/GURL;)Z

    .line 116
    .line 117
    .line 118
    move-result v4

    .line 119
    if-nez v4, :cond_7

    .line 120
    .line 121
    const-string v0, "NewTabPage.FailToShowHomeSurfaceUI"

    .line 122
    .line 123
    const/4 v1, 0x5

    .line 124
    invoke-static {v6, v1, v0}, LLs1;->i(IILjava/lang/String;)V

    .line 125
    .line 126
    .line 127
    return-void

    .line 128
    :cond_7
    const/4 v4, 0x3

    .line 129
    invoke-interface {v2, v8, v4}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->p(II)V

    .line 130
    .line 131
    .line 132
    invoke-static {v1, v0, v5}, LUw1;->b(Lorg/chromium/chrome/browser/tab/Tab;Lorg/chromium/chrome/browser/tab/Tab;LYo0;)V

    .line 133
    .line 134
    .line 135
    goto :goto_3

    .line 136
    :cond_8
    invoke-static {v4, v5, v7, v7, v0}, LUw1;->a(LVE;LYo0;LM32;Ljava/lang/String;Lorg/chromium/chrome/browser/tab/Tab;)V

    .line 137
    .line 138
    .line 139
    :goto_3
    const-string v0, "NewTabPage.AsHomeSurface.ShownAtStartup"

    .line 140
    .line 141
    invoke-static {v0, v6}, LLs1;->c(Ljava/lang/String;Z)V

    .line 142
    .line 143
    .line 144
    const-string v0, "NewTabPage.AsHomeSurface"

    .line 145
    .line 146
    invoke-static {v0, v6}, LLs1;->c(Ljava/lang/String;Z)V

    .line 147
    .line 148
    .line 149
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->M1:LYC0;

    .line 150
    .line 151
    const/4 v1, 0x2

    .line 152
    invoke-virtual {v0, v1}, LiD0;->C(I)Z

    .line 153
    .line 154
    .line 155
    move-result v0

    .line 156
    if-eqz v0, :cond_9

    .line 157
    .line 158
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->M1:LYC0;

    .line 159
    .line 160
    invoke-virtual {v0, v6, v3}, LYC0;->U(IZ)V

    .line 161
    .line 162
    .line 163
    :cond_9
    :goto_4
    return-void
.end method

.method public final V()LPd;
    .locals 14

    .line 1
    new-instance v0, Lk82;

    .line 2
    .line 3
    invoke-virtual {p0}, LhC;->f2()LM32;

    .line 4
    .line 5
    .line 6
    move-result-object v4

    .line 7
    iget-object v1, p0, LhC;->G0:Lsx1;

    .line 8
    .line 9
    iget-object v5, v1, Lsx1;->I:LLf2;

    .line 10
    .line 11
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 16
    .line 17
    .line 18
    move-result-object v6

    .line 19
    new-instance v10, LvF;

    .line 20
    .line 21
    invoke-direct {v10, p0}, LvF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, LDC;->o0()LxS0;

    .line 25
    .line 26
    .line 27
    move-result-object v11

    .line 28
    invoke-virtual {p0}, LhC;->L()LXM1;

    .line 29
    .line 30
    .line 31
    move-result-object v12

    .line 32
    iget-object v1, p0, LhC;->G0:Lsx1;

    .line 33
    .line 34
    iget-object v13, v1, Lsx1;->F:LT31;

    .line 35
    .line 36
    iget-object v9, v1, Lsx1;->p:Ljr1;

    .line 37
    .line 38
    iget-object v2, p0, LhC;->D0:La5;

    .line 39
    .line 40
    iget-object v3, p0, Lwg;->X:LqU0;

    .line 41
    .line 42
    iget-object v7, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->x1:LT31;

    .line 43
    .line 44
    iget-object v8, p0, LhC;->y0:LG11;

    .line 45
    .line 46
    move-object v1, p0

    .line 47
    invoke-direct/range {v0 .. v9}, LPd;-><init>(LhC;La5;LqU0;LM32;LLf2;Landroid/view/View;LS31;LE11;LVS1;)V

    .line 48
    .line 49
    .line 50
    new-instance v1, Lyy;

    .line 51
    .line 52
    invoke-direct {v1}, Lyy;-><init>()V

    .line 53
    .line 54
    .line 55
    iput-object v10, v0, Lk82;->p:LvF;

    .line 56
    .line 57
    iput-object v11, v0, Lk82;->q:LxS0;

    .line 58
    .line 59
    iput-object v12, v0, Lk82;->r:LXM1;

    .line 60
    .line 61
    new-instance v2, Lh82;

    .line 62
    .line 63
    invoke-direct {v2, v0}, Lh82;-><init>(Lk82;)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v1, v2}, Lyy;->b(Lorg/chromium/base/Callback;)Lwy;

    .line 67
    .line 68
    .line 69
    move-result-object v1

    .line 70
    invoke-virtual {v13, v1}, LT31;->l(Lorg/chromium/base/Callback;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    return-object v0
.end method

.method public final V2()V
    .locals 13

    .line 1
    iget-object v8, p0, LhC;->B0:LG11;

    .line 2
    .line 3
    iget-boolean v0, p0, Lwg;->h0:Z

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    const-string v0, "ChromeTabbedActivity.setupCompositorContentForPhone"

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    invoke-static {v0, v1}, Lorg/chromium/base/TraceEvent;->v0(Ljava/lang/String;Ljava/lang/String;)Lorg/chromium/base/TraceEvent;

    .line 12
    .line 13
    .line 14
    move-result-object v12

    .line 15
    :try_start_0
    iget-object v0, v8, LG11;->m:Ljava/lang/Object;

    .line 16
    .line 17
    move-object v1, v0

    .line 18
    check-cast v1, Lorg/chromium/chrome/browser/compositor/CompositorViewHolder;

    .line 19
    .line 20
    new-instance v0, LZC0;

    .line 21
    .line 22
    iget-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->N1:Landroid/view/ViewGroup;

    .line 23
    .line 24
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->y1:LT31;

    .line 25
    .line 26
    iget-object v4, p0, LhC;->u0:LX32;

    .line 27
    .line 28
    iget-object v5, p0, LhC;->K0:LG11;

    .line 29
    .line 30
    iget-object v6, p0, LhC;->G0:Lsx1;

    .line 31
    .line 32
    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-object v7, v6

    .line 36
    new-instance v6, LqF;

    .line 37
    .line 38
    const/4 v9, 0x1

    .line 39
    invoke-direct {v6, v7, v9}, LqF;-><init>(Lsx1;I)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->B2()LQp0;

    .line 43
    .line 44
    .line 45
    move-result-object v7

    .line 46
    invoke-virtual {p0}, LDC;->j1()Landroid/view/ViewGroup;

    .line 47
    .line 48
    .line 49
    move-result-object v9

    .line 50
    iget-object v10, p0, LhC;->G0:Lsx1;

    .line 51
    .line 52
    move-object v11, v10

    .line 53
    iget-object v10, v11, Lsx1;->I:LLf2;

    .line 54
    .line 55
    iget-object v11, v11, Lsx1;->N:LRA1;

    .line 56
    .line 57
    iget-object v11, v11, LRA1;->a:LG11;

    .line 58
    .line 59
    invoke-direct/range {v0 .. v11}, LZC0;-><init>(LcD0;Landroid/view/ViewGroup;LT31;LX32;LG11;LqF;LQp0;LG11;Landroid/view/ViewGroup;LLf2;LG11;)V

    .line 60
    .line 61
    .line 62
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->M1:LYC0;

    .line 63
    .line 64
    iget-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->x1:LT31;

    .line 65
    .line 66
    invoke-virtual {v1, v0}, LT31;->k(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    .line 68
    .line 69
    if-eqz v12, :cond_1

    .line 70
    .line 71
    invoke-virtual {v12}, Lorg/chromium/base/TraceEvent;->close()V

    .line 72
    .line 73
    .line 74
    :cond_1
    :goto_0
    return-void

    .line 75
    :catchall_0
    move-exception v0

    .line 76
    if-eqz v12, :cond_2

    .line 77
    .line 78
    :try_start_1
    invoke-virtual {v12}, Lorg/chromium/base/TraceEvent;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 79
    .line 80
    .line 81
    :catchall_1
    :cond_2
    throw v0
.end method

.method public final W2()V
    .locals 27

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget-boolean v0, v1, Lwg;->h0:Z

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    goto/16 :goto_0

    .line 8
    .line 9
    :cond_0
    const-string v0, "ChromeTabbedActivity.setupCompositorContentForTablet"

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    invoke-static {v0, v2}, Lorg/chromium/base/TraceEvent;->v0(Ljava/lang/String;Ljava/lang/String;)Lorg/chromium/base/TraceEvent;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    :try_start_0
    iget-object v0, v1, LhC;->B0:LG11;

    .line 17
    .line 18
    iget-object v0, v0, LG11;->m:Ljava/lang/Object;

    .line 19
    .line 20
    move-object v4, v0

    .line 21
    check-cast v4, Lorg/chromium/chrome/browser/compositor/CompositorViewHolder;

    .line 22
    .line 23
    const v0, 0x7f010a8a

    .line 24
    .line 25
    .line 26
    invoke-virtual {v1, v0}, Ljb;->findViewById(I)Landroid/view/View;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    move-object/from16 v17, v0

    .line 31
    .line 32
    check-cast v17, Landroid/view/ViewStub;

    .line 33
    .line 34
    const v0, 0x7f010aab

    .line 35
    .line 36
    .line 37
    invoke-virtual {v1, v0}, Ljb;->findViewById(I)Landroid/view/View;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    move-object/from16 v18, v0

    .line 42
    .line 43
    check-cast v18, Landroid/view/ViewStub;

    .line 44
    .line 45
    const v0, 0x7f010b21

    .line 46
    .line 47
    .line 48
    invoke-virtual {v1, v0}, Ljb;->findViewById(I)Landroid/view/View;

    .line 49
    .line 50
    .line 51
    move-result-object v16

    .line 52
    new-instance v0, Lp40;

    .line 53
    .line 54
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 55
    .line 56
    .line 57
    iput-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->v2:Lp40;

    .line 58
    .line 59
    new-instance v3, LqD;

    .line 60
    .line 61
    new-instance v5, LeF;

    .line 62
    .line 63
    const/16 v6, 0x14

    .line 64
    .line 65
    invoke-direct {v5, v1, v6}, LeF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 66
    .line 67
    .line 68
    invoke-direct {v3, v5}, LqD;-><init>(LVS1;)V

    .line 69
    .line 70
    .line 71
    iput-object v3, v0, Lp40;->s:LqD;

    .line 72
    .line 73
    new-instance v0, LR3;

    .line 74
    .line 75
    iget-object v3, v1, LhC;->x0:LW32;

    .line 76
    .line 77
    invoke-virtual {v3}, LW32;->t()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 78
    .line 79
    .line 80
    move-result-object v3

    .line 81
    iget-object v5, v1, LDC;->M:LG11;

    .line 82
    .line 83
    iget-object v5, v5, LG11;->m:Ljava/lang/Object;

    .line 84
    .line 85
    check-cast v5, LxS0;

    .line 86
    .line 87
    invoke-direct {v0, v3, v1, v5}, LR3;-><init>(Lorg/chromium/chrome/browser/profiles/Profile;Landroid/content/Context;LxS0;)V

    .line 88
    .line 89
    .line 90
    new-instance v3, LbD0;

    .line 91
    .line 92
    iget-object v5, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->N1:Landroid/view/ViewGroup;

    .line 93
    .line 94
    iget-object v6, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->y1:LT31;

    .line 95
    .line 96
    iget-object v7, v1, LhC;->u0:LX32;

    .line 97
    .line 98
    invoke-virtual {v1}, LhC;->a2()LOw;

    .line 99
    .line 100
    .line 101
    move-result-object v8

    .line 102
    iget-object v9, v1, LhC;->K0:LG11;

    .line 103
    .line 104
    iget-object v10, v1, LhC;->G0:Lsx1;

    .line 105
    .line 106
    invoke-static {v10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    new-instance v11, LqF;

    .line 110
    .line 111
    const/4 v12, 0x1

    .line 112
    invoke-direct {v11, v10, v12}, LqF;-><init>(Lsx1;I)V

    .line 113
    .line 114
    .line 115
    move-object v10, v11

    .line 116
    iget-object v11, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->j2:LG11;

    .line 117
    .line 118
    iget-object v12, v1, Lwg;->W:Lt4;

    .line 119
    .line 120
    invoke-virtual {v1}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->B2()LQp0;

    .line 121
    .line 122
    .line 123
    move-result-object v13

    .line 124
    iget-object v14, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->K1:LfU0;

    .line 125
    .line 126
    iget-object v15, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->v2:Lp40;

    .line 127
    .line 128
    move-object/from16 v22, v0

    .line 129
    .line 130
    iget-object v0, v1, Lwg;->d0:Lg5;

    .line 131
    .line 132
    move-object/from16 v19, v0

    .line 133
    .line 134
    iget-object v0, v1, LhC;->G0:Lsx1;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 135
    .line 136
    move-object/from16 v26, v2

    .line 137
    .line 138
    :try_start_1
    iget-object v2, v0, Lsx1;->I:LLf2;

    .line 139
    .line 140
    invoke-virtual {v0}, Lsx1;->o()LXc;

    .line 141
    .line 142
    .line 143
    move-result-object v21

    .line 144
    iget-object v0, v1, LhC;->G0:Lsx1;

    .line 145
    .line 146
    invoke-virtual {v0}, Lsx1;->n()LZU;

    .line 147
    .line 148
    .line 149
    move-result-object v23

    .line 150
    iget-object v0, v1, LhC;->G0:Lsx1;

    .line 151
    .line 152
    move-object/from16 v20, v2

    .line 153
    .line 154
    iget-object v2, v0, Lsx1;->L:Lorg/chromium/components/browser_ui/bottomsheet/l;

    .line 155
    .line 156
    iget-object v0, v0, Lsx1;->v:LE11;

    .line 157
    .line 158
    move-object/from16 v25, v0

    .line 159
    .line 160
    move-object/from16 v24, v2

    .line 161
    .line 162
    invoke-direct/range {v3 .. v25}, LbD0;-><init>(LcD0;Landroid/view/ViewGroup;LT31;LX32;LOw;LG11;LqF;LG11;Lt4;LQp0;LfU0;Lp40;Landroid/view/View;Landroid/view/ViewStub;Landroid/view/ViewStub;Lorg/chromium/ui/base/WindowAndroid;LLf2;LXc;LR3;LZU;Lorg/chromium/components/browser_ui/bottomsheet/l;LVS1;)V

    .line 163
    .line 164
    .line 165
    iput-object v3, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->M1:LYC0;

    .line 166
    .line 167
    iget-object v0, v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->x1:LT31;

    .line 168
    .line 169
    invoke-virtual {v0, v3}, LT31;->k(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 170
    .line 171
    .line 172
    if-eqz v26, :cond_1

    .line 173
    .line 174
    invoke-virtual/range {v26 .. v26}, Lorg/chromium/base/TraceEvent;->close()V

    .line 175
    .line 176
    .line 177
    :cond_1
    :goto_0
    return-void

    .line 178
    :catchall_0
    move-exception v0

    .line 179
    goto :goto_1

    .line 180
    :catchall_1
    move-exception v0

    .line 181
    move-object/from16 v26, v2

    .line 182
    .line 183
    :goto_1
    if-eqz v26, :cond_2

    .line 184
    .line 185
    :try_start_2
    invoke-virtual/range {v26 .. v26}, Lorg/chromium/base/TraceEvent;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 186
    .line 187
    .line 188
    :catchall_2
    :cond_2
    throw v0
.end method

.method public final X2()Z
    .locals 12

    .line 1
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 2
    .line 3
    invoke-virtual {v0}, LM32;->p()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    goto/16 :goto_7

    .line 11
    .line 12
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    iget-object v2, p0, Lwg;->f0:Landroid/os/Bundle;

    .line 17
    .line 18
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->c2:LzD;

    .line 19
    .line 20
    if-nez v2, :cond_1

    .line 21
    .line 22
    move v2, v1

    .line 23
    goto :goto_0

    .line 24
    :cond_1
    const-string v4, "is_from_recreating"

    .line 25
    .line 26
    invoke-virtual {v2, v4, v1}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    :goto_0
    if-eqz v2, :cond_2

    .line 31
    .line 32
    goto/16 :goto_7

    .line 33
    .line 34
    :cond_2
    sget-object v2, LHy2;->a:LXx;

    .line 35
    .line 36
    invoke-virtual {v2}, LXx;->b()Z

    .line 37
    .line 38
    .line 39
    move-result v4

    .line 40
    if-nez v4, :cond_3

    .line 41
    .line 42
    goto/16 :goto_7

    .line 43
    .line 44
    :cond_3
    invoke-static {v0}, LUx0;->f(Landroid/content/Intent;)Z

    .line 45
    .line 46
    .line 47
    move-result v4

    .line 48
    const/4 v5, 0x1

    .line 49
    if-nez v4, :cond_5

    .line 50
    .line 51
    const-string v4, "org.chromium.chrome.browser.BrowserRestartActivity.restart"

    .line 52
    .line 53
    invoke-static {v0, v4, v1}, LUx0;->i(Landroid/content/Intent;Ljava/lang/String;Z)Z

    .line 54
    .line 55
    .line 56
    move-result v4

    .line 57
    if-eqz v4, :cond_4

    .line 58
    .line 59
    goto :goto_1

    .line 60
    :cond_4
    move v4, v1

    .line 61
    goto :goto_2

    .line 62
    :cond_5
    :goto_1
    move v4, v5

    .line 63
    :goto_2
    if-eqz v4, :cond_7

    .line 64
    .line 65
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 66
    .line 67
    .line 68
    invoke-virtual {v2}, LXx;->b()Z

    .line 69
    .line 70
    .line 71
    move-result v2

    .line 72
    const-string v4, "ChromeTabbedActivity.IsStartup"

    .line 73
    .line 74
    if-eqz v2, :cond_6

    .line 75
    .line 76
    sget-object v2, LbN;->a:Landroid/content/SharedPreferences;

    .line 77
    .line 78
    invoke-interface {v2, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 79
    .line 80
    .line 81
    move-result v2

    .line 82
    if-eqz v2, :cond_6

    .line 83
    .line 84
    move v2, v5

    .line 85
    goto :goto_3

    .line 86
    :cond_6
    move v2, v1

    .line 87
    :goto_3
    if-eqz v2, :cond_7

    .line 88
    .line 89
    sget-object v0, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->a:Lorg/chromium/base/shared_preferences/SharedPreferencesManager;

    .line 90
    .line 91
    invoke-virtual {v0, v4, v1}, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->i(Ljava/lang/String;Z)V

    .line 92
    .line 93
    .line 94
    return v5

    .line 95
    :cond_7
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 96
    .line 97
    .line 98
    const-string v2, "Chrome.StartSurface.LastVisibleTimeMs"

    .line 99
    .line 100
    sget-object v3, LbN;->a:Landroid/content/SharedPreferences;

    .line 101
    .line 102
    const-wide/16 v6, -0x1

    .line 103
    .line 104
    invoke-interface {v3, v2, v6, v7}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 105
    .line 106
    .line 107
    move-result-wide v2

    .line 108
    const-string v4, "ChromeTabbedActivity.BackgroundTimeMs"

    .line 109
    .line 110
    sget-object v8, LbN;->a:Landroid/content/SharedPreferences;

    .line 111
    .line 112
    invoke-interface {v8, v4, v6, v7}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 113
    .line 114
    .line 115
    move-result-wide v8

    .line 116
    invoke-static {v0}, LUx0;->f(Landroid/content/Intent;)Z

    .line 117
    .line 118
    .line 119
    move-result v0

    .line 120
    if-eqz v0, :cond_b

    .line 121
    .line 122
    invoke-static {v8, v9, v2, v3}, Ljava/lang/Math;->max(JJ)J

    .line 123
    .line 124
    .line 125
    move-result-wide v2

    .line 126
    sget-object v0, LvD;->E2:LFx0;

    .line 127
    .line 128
    invoke-virtual {v0}, LFx0;->d()I

    .line 129
    .line 130
    .line 131
    move-result v0

    .line 132
    int-to-long v8, v0

    .line 133
    const-wide/16 v10, 0x3e8

    .line 134
    .line 135
    mul-long/2addr v8, v10

    .line 136
    cmp-long v0, v2, v6

    .line 137
    .line 138
    const-wide/16 v6, 0x0

    .line 139
    .line 140
    if-nez v0, :cond_9

    .line 141
    .line 142
    cmp-long v0, v8, v6

    .line 143
    .line 144
    if-nez v0, :cond_8

    .line 145
    .line 146
    :goto_4
    move v0, v5

    .line 147
    goto :goto_6

    .line 148
    :cond_8
    :goto_5
    move v0, v1

    .line 149
    goto :goto_6

    .line 150
    :cond_9
    cmp-long v0, v8, v6

    .line 151
    .line 152
    if-gez v0, :cond_a

    .line 153
    .line 154
    goto :goto_5

    .line 155
    :cond_a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 156
    .line 157
    .line 158
    move-result-wide v6

    .line 159
    sub-long/2addr v6, v2

    .line 160
    cmp-long v0, v6, v8

    .line 161
    .line 162
    if-ltz v0, :cond_8

    .line 163
    .line 164
    goto :goto_4

    .line 165
    :goto_6
    if-eqz v0, :cond_b

    .line 166
    .line 167
    return v5

    .line 168
    :cond_b
    :goto_7
    return v1
.end method

.method public final Y1()I
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    return v0
.end method

.method public final b()V
    .locals 14

    .line 1
    invoke-virtual {p0}, LhC;->v2()V

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->f2:Z

    .line 5
    .line 6
    const/4 v1, 0x1

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->U2()V

    .line 10
    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    iput-boolean v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->f2:Z

    .line 14
    .line 15
    :goto_0
    invoke-super {p0}, LhC;->b()V

    .line 16
    .line 17
    .line 18
    invoke-static {}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->I2()Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-nez v0, :cond_2

    .line 23
    .line 24
    invoke-static {p0}, Lorg/chromium/base/ApplicationStatus;->b(Landroid/app/Activity;)I

    .line 25
    .line 26
    .line 27
    iget v0, p0, LhC;->f1:I

    .line 28
    .line 29
    const/4 v2, 0x6

    .line 30
    if-eq v0, v2, :cond_1

    .line 31
    .line 32
    const/4 v2, 0x7

    .line 33
    if-ne v0, v2, :cond_2

    .line 34
    .line 35
    :cond_1
    new-instance v0, LXO1;

    .line 36
    .line 37
    invoke-direct {v0}, LXO1;-><init>()V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v0}, LXO1;->a()V

    .line 41
    .line 42
    .line 43
    :cond_2
    iget-object v0, p0, Lwg;->e0:LS31;

    .line 44
    .line 45
    new-instance v2, LiF;

    .line 46
    .line 47
    const/4 v3, 0x2

    .line 48
    invoke-direct {v2, v3, p0}, LiF;-><init>(ILjava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    invoke-interface {v0, v2}, LS31;->o(Lorg/chromium/base/Callback;)V

    .line 52
    .line 53
    .line 54
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->X1:Lorg/chromium/chrome/browser/locale/LocaleManager;

    .line 55
    .line 56
    invoke-virtual {p0}, LhC;->L()LXM1;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    invoke-virtual {v0, v2}, Lorg/chromium/chrome/browser/locale/LocaleManager;->b(LXM1;)V

    .line 61
    .line 62
    .line 63
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->X1:Lorg/chromium/chrome/browser/locale/LocaleManager;

    .line 64
    .line 65
    iget-object v0, v0, Lorg/chromium/chrome/browser/locale/LocaleManager;->a:LTG0;

    .line 66
    .line 67
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    sget-object v2, LbN;->a:Landroid/content/SharedPreferences;

    .line 71
    .line 72
    const-string v3, "LocaleManager_WAS_IN_SPECIAL_LOCALE"

    .line 73
    .line 74
    const/4 v4, 0x0

    .line 75
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 76
    .line 77
    .line 78
    move-result v5

    .line 79
    const/4 v6, 0x0

    .line 80
    const v7, 0x7f140e59

    .line 81
    .line 82
    .line 83
    if-eqz v5, :cond_7

    .line 84
    .line 85
    const-string v5, "LocaleManager_PREF_AUTO_SWITCH"

    .line 86
    .line 87
    sget-object v8, LbN;->a:Landroid/content/SharedPreferences;

    .line 88
    .line 89
    invoke-interface {v8, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 90
    .line 91
    .line 92
    move-result v5

    .line 93
    const/16 v8, 0xa

    .line 94
    .line 95
    const-string v9, "US"

    .line 96
    .line 97
    if-eqz v5, :cond_5

    .line 98
    .line 99
    iget-object v5, v0, LTG0;->d:LUG0;

    .line 100
    .line 101
    if-nez v5, :cond_3

    .line 102
    .line 103
    new-instance v5, LUG0;

    .line 104
    .line 105
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 106
    .line 107
    .line 108
    invoke-static {}, Lorg/chromium/chrome/browser/profiles/ProfileManager;->b()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 109
    .line 110
    .line 111
    move-result-object v10

    .line 112
    invoke-static {v8, v9, v10}, LJ/N;->JOO(ILjava/lang/Object;Ljava/lang/Object;)J

    .line 113
    .line 114
    .line 115
    move-result-wide v10

    .line 116
    iput-wide v10, v5, LUG0;->a:J

    .line 117
    .line 118
    iput-object v5, v0, LTG0;->d:LUG0;

    .line 119
    .line 120
    :cond_3
    iget-object v5, v0, LTG0;->d:LUG0;

    .line 121
    .line 122
    iget-wide v10, v5, LUG0;->a:J

    .line 123
    .line 124
    const/16 v5, 0x3a

    .line 125
    .line 126
    invoke-static {v5, v10, v11}, LJ/N;->VJ(IJ)V

    .line 127
    .line 128
    .line 129
    sget-object v5, LcN;->a:Landroid/content/Context;

    .line 130
    .line 131
    const v10, 0x7f1410d4

    .line 132
    .line 133
    .line 134
    invoke-virtual {v5, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object v5

    .line 138
    iget-object v10, v0, LTG0;->b:Ljava/lang/ref/WeakReference;

    .line 139
    .line 140
    invoke-virtual {v10}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    move-result-object v10

    .line 144
    check-cast v10, LXM1;

    .line 145
    .line 146
    if-nez v10, :cond_4

    .line 147
    .line 148
    goto :goto_1

    .line 149
    :cond_4
    sget-object v11, LcN;->a:Landroid/content/Context;

    .line 150
    .line 151
    iget-object v12, v0, LTG0;->e:LSG0;

    .line 152
    .line 153
    const/16 v13, 0xe

    .line 154
    .line 155
    invoke-static {v5, v12, v1, v13}, LPM1;->a(Ljava/lang/CharSequence;LVM1;II)LPM1;

    .line 156
    .line 157
    .line 158
    move-result-object v5

    .line 159
    const/16 v12, 0x1770

    .line 160
    .line 161
    iput v12, v5, LPM1;->j:I

    .line 162
    .line 163
    invoke-virtual {v11, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v11

    .line 167
    iput-object v11, v5, LPM1;->d:Ljava/lang/String;

    .line 168
    .line 169
    iput-object v6, v5, LPM1;->e:Ljava/lang/Object;

    .line 170
    .line 171
    invoke-virtual {v10, v5}, LXM1;->g(LPM1;)V

    .line 172
    .line 173
    .line 174
    :cond_5
    :goto_1
    iget-object v5, v0, LTG0;->d:LUG0;

    .line 175
    .line 176
    if-nez v5, :cond_6

    .line 177
    .line 178
    new-instance v5, LUG0;

    .line 179
    .line 180
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 181
    .line 182
    .line 183
    invoke-static {}, Lorg/chromium/chrome/browser/profiles/ProfileManager;->b()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 184
    .line 185
    .line 186
    move-result-object v10

    .line 187
    invoke-static {v8, v9, v10}, LJ/N;->JOO(ILjava/lang/Object;Ljava/lang/Object;)J

    .line 188
    .line 189
    .line 190
    move-result-wide v8

    .line 191
    iput-wide v8, v5, LUG0;->a:J

    .line 192
    .line 193
    iput-object v5, v0, LTG0;->d:LUG0;

    .line 194
    .line 195
    :cond_6
    iget-object v0, v0, LTG0;->d:LUG0;

    .line 196
    .line 197
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 198
    .line 199
    .line 200
    :cond_7
    sget-object v0, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->a:Lorg/chromium/base/shared_preferences/SharedPreferencesManager;

    .line 201
    .line 202
    invoke-virtual {v0, v3, v4}, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->i(Ljava/lang/String;Z)V

    .line 203
    .line 204
    .line 205
    invoke-virtual {p0}, LhC;->L()LXM1;

    .line 206
    .line 207
    .line 208
    move-result-object v3

    .line 209
    const-string v5, "search_engine_choice_requested_timestamp"

    .line 210
    .line 211
    invoke-interface {v2, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 212
    .line 213
    .line 214
    move-result v5

    .line 215
    const-string v8, "search_engine_choice_presented_version"

    .line 216
    .line 217
    invoke-interface {v2, v8, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 218
    .line 219
    .line 220
    move-result-object v9

    .line 221
    invoke-static {v9}, LRo2;->a(Ljava/lang/String;)LRo2;

    .line 222
    .line 223
    .line 224
    move-result-object v9

    .line 225
    if-eqz v9, :cond_8

    .line 226
    .line 227
    move v9, v1

    .line 228
    goto :goto_2

    .line 229
    :cond_8
    move v9, v4

    .line 230
    :goto_2
    invoke-static {}, Lorg/chromium/chrome/browser/profiles/ProfileManager;->b()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 231
    .line 232
    .line 233
    move-result-object v10

    .line 234
    invoke-static {v10}, Lma2;->a(Lorg/chromium/chrome/browser/profiles/Profile;)Lorg/chromium/components/search_engines/TemplateUrlService;

    .line 235
    .line 236
    .line 237
    move-result-object v10

    .line 238
    iget-wide v11, v10, Lorg/chromium/components/search_engines/TemplateUrlService;->c:J

    .line 239
    .line 240
    const/16 v13, 0x1f

    .line 241
    .line 242
    invoke-static {v13, v11, v12, v10}, LJ/N;->ZJO(IJLjava/lang/Object;)Z

    .line 243
    .line 244
    .line 245
    move-result v10

    .line 246
    const/4 v11, 0x3

    .line 247
    const-string v12, "Android.SearchEngineChoice.Events"

    .line 248
    .line 249
    if-eqz v5, :cond_9

    .line 250
    .line 251
    if-nez v10, :cond_9

    .line 252
    .line 253
    if-nez v9, :cond_9

    .line 254
    .line 255
    const v2, 0x7f140e0a

    .line 256
    .line 257
    .line 258
    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 259
    .line 260
    .line 261
    move-result-object v2

    .line 262
    new-instance v5, LjC1;

    .line 263
    .line 264
    invoke-direct {v5, p0}, LjC1;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V

    .line 265
    .line 266
    .line 267
    invoke-static {v2, v5, v1, v13}, LPM1;->a(Ljava/lang/CharSequence;LVM1;II)LPM1;

    .line 268
    .line 269
    .line 270
    move-result-object v2

    .line 271
    invoke-virtual {p0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 272
    .line 273
    .line 274
    move-result-object v5

    .line 275
    iput-object v5, v2, LPM1;->d:Ljava/lang/String;

    .line 276
    .line 277
    iput-object v6, v2, LPM1;->e:Ljava/lang/Object;

    .line 278
    .line 279
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 280
    .line 281
    const-wide/16 v6, 0xa

    .line 282
    .line 283
    invoke-virtual {v5, v6, v7}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    .line 284
    .line 285
    .line 286
    move-result-wide v5

    .line 287
    long-to-int v5, v5

    .line 288
    iput v5, v2, LPM1;->j:I

    .line 289
    .line 290
    iput-boolean v4, v2, LPM1;->i:Z

    .line 291
    .line 292
    iput v1, v2, LPM1;->n:I

    .line 293
    .line 294
    invoke-virtual {v3, v2}, LXM1;->g(LPM1;)V

    .line 295
    .line 296
    .line 297
    const-string v1, "138.0.7204.184"

    .line 298
    .line 299
    invoke-virtual {v0, v8, v1}, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->writeString(Ljava/lang/String;Ljava/lang/String;)V

    .line 300
    .line 301
    .line 302
    invoke-static {v4, v11, v12}, LLs1;->i(IILjava/lang/String;)V

    .line 303
    .line 304
    .line 305
    goto :goto_6

    .line 306
    :cond_9
    const-string v3, "search_engine_choice_default_type_before"

    .line 307
    .line 308
    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 309
    .line 310
    .line 311
    move-result v5

    .line 312
    const/4 v6, 0x2

    .line 313
    if-nez v5, :cond_a

    .line 314
    .line 315
    goto :goto_5

    .line 316
    :cond_a
    const/4 v5, -0x1

    .line 317
    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 318
    .line 319
    .line 320
    move-result v2

    .line 321
    invoke-static {}, Lorg/chromium/chrome/browser/profiles/ProfileManager;->b()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 322
    .line 323
    .line 324
    move-result-object v7

    .line 325
    invoke-static {v7}, Lma2;->a(Lorg/chromium/chrome/browser/profiles/Profile;)Lorg/chromium/components/search_engines/TemplateUrlService;

    .line 326
    .line 327
    .line 328
    move-result-object v7

    .line 329
    invoke-virtual {v7}, Lorg/chromium/components/search_engines/TemplateUrlService;->b()Lorg/chromium/components/search_engines/TemplateUrl;

    .line 330
    .line 331
    .line 332
    move-result-object v8

    .line 333
    if-nez v8, :cond_b

    .line 334
    .line 335
    goto :goto_3

    .line 336
    :cond_b
    invoke-virtual {v8}, Lorg/chromium/components/search_engines/TemplateUrl;->b()Ljava/lang/String;

    .line 337
    .line 338
    .line 339
    move-result-object v5

    .line 340
    iget-wide v8, v7, Lorg/chromium/components/search_engines/TemplateUrlService;->c:J

    .line 341
    .line 342
    invoke-static {v6, v8, v9, v7, v5}, LJ/N;->IJOO(IJLjava/lang/Object;Ljava/lang/Object;)I

    .line 343
    .line 344
    .line 345
    move-result v5

    .line 346
    :goto_3
    if-eq v2, v5, :cond_c

    .line 347
    .line 348
    goto :goto_4

    .line 349
    :cond_c
    move v1, v4

    .line 350
    :goto_4
    if-eqz v1, :cond_d

    .line 351
    .line 352
    const-string v2, "Android.SearchEngineChoice.ChosenSearchEngine"

    .line 353
    .line 354
    const/16 v4, 0x52

    .line 355
    .line 356
    invoke-static {v5, v4, v2}, LLs1;->i(IILjava/lang/String;)V

    .line 357
    .line 358
    .line 359
    :cond_d
    invoke-virtual {v0, v3}, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->removeKey(Ljava/lang/String;)V

    .line 360
    .line 361
    .line 362
    move v4, v1

    .line 363
    :goto_5
    if-eqz v4, :cond_e

    .line 364
    .line 365
    invoke-static {v6, v11, v12}, LLs1;->i(IILjava/lang/String;)V

    .line 366
    .line 367
    .line 368
    :cond_e
    :goto_6
    iget-boolean v0, p0, Lwg;->j0:Z

    .line 369
    .line 370
    if-nez v0, :cond_f

    .line 371
    .line 372
    iget-object v0, p0, Lwg;->e0:LS31;

    .line 373
    .line 374
    new-instance v1, LlF;

    .line 375
    .line 376
    const/4 v2, 0x1

    .line 377
    invoke-direct {v1, v2}, LlF;-><init>(I)V

    .line 378
    .line 379
    .line 380
    invoke-interface {v0, v1}, LS31;->o(Lorg/chromium/base/Callback;)V

    .line 381
    .line 382
    .line 383
    return-void

    .line 384
    :cond_f
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->c2:LzD;

    .line 385
    .line 386
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 387
    .line 388
    .line 389
    move-result-wide v1

    .line 390
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 391
    .line 392
    .line 393
    invoke-static {v1, v2}, LzD;->a(J)V

    .line 394
    .line 395
    .line 396
    return-void
.end method

.method public final b2()I
    .locals 1

    .line 1
    const v0, 0x7f0e00db

    .line 2
    .line 3
    .line 4
    return v0
.end method

.method public final d()V
    .locals 10

    .line 1
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 2
    .line 3
    invoke-virtual {v0}, LM32;->d()V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->x2:Lorg/chromium/chrome/browser/cookies/CookiesFetcher;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    iget-object v2, v0, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->m:Lho1;

    .line 12
    .line 13
    invoke-interface {v2, v1}, Lho1;->a(Z)Lorg/chromium/chrome/browser/profiles/Profile;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    if-nez v2, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    const/16 v3, 0xa

    .line 21
    .line 22
    invoke-static {v3, v2, v0}, LJ/N;->VOO(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->X1:Lorg/chromium/chrome/browser/locale/LocaleManager;

    .line 26
    .line 27
    const/4 v2, 0x0

    .line 28
    invoke-virtual {v0, v2}, Lorg/chromium/chrome/browser/locale/LocaleManager;->b(LXM1;)V

    .line 29
    .line 30
    .line 31
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->X1:Lorg/chromium/chrome/browser/locale/LocaleManager;

    .line 32
    .line 33
    iget-object v0, v0, Lorg/chromium/chrome/browser/locale/LocaleManager;->a:LTG0;

    .line 34
    .line 35
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 36
    .line 37
    .line 38
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->c2:LzD;

    .line 39
    .line 40
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 41
    .line 42
    .line 43
    move-result-wide v2

    .line 44
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    .line 46
    .line 47
    const-string v0, "ChromeTabbedActivity.BackgroundTimeMs"

    .line 48
    .line 49
    sget-object v4, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->a:Lorg/chromium/base/shared_preferences/SharedPreferencesManager;

    .line 50
    .line 51
    invoke-virtual {v4, v2, v3, v0}, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->k(JLjava/lang/String;)V

    .line 52
    .line 53
    .line 54
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 55
    .line 56
    iget v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->p2:I

    .line 57
    .line 58
    sget-object v3, LrU0;->p:LrU0;

    .line 59
    .line 60
    iget-object v0, v0, LM32;->a:Ljava/util/ArrayList;

    .line 61
    .line 62
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 63
    .line 64
    .line 65
    move-result v3

    .line 66
    move v5, v1

    .line 67
    move v6, v5

    .line 68
    :cond_2
    if-ge v6, v3, :cond_3

    .line 69
    .line 70
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v7

    .line 74
    add-int/lit8 v6, v6, 0x1

    .line 75
    .line 76
    check-cast v7, Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 77
    .line 78
    move v8, v1

    .line 79
    :goto_1
    invoke-interface {v7}, LJ02;->getCount()I

    .line 80
    .line 81
    .line 82
    move-result v9

    .line 83
    if-ge v8, v9, :cond_2

    .line 84
    .line 85
    invoke-interface {v7, v8}, LJ02;->getTabAt(I)Lorg/chromium/chrome/browser/tab/Tab;

    .line 86
    .line 87
    .line 88
    add-int/lit8 v5, v5, 0x1

    .line 89
    .line 90
    add-int/lit8 v8, v8, 0x1

    .line 91
    .line 92
    goto :goto_1

    .line 93
    :cond_3
    invoke-virtual {v4}, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->b()LWI1;

    .line 94
    .line 95
    .line 96
    move-result-object v0

    .line 97
    sget-object v1, LyE;->e:LVA0;

    .line 98
    .line 99
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v2

    .line 103
    invoke-virtual {v1, v2}, LVA0;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object v1

    .line 107
    invoke-virtual {v0, v1, v5}, LWI1;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 108
    .line 109
    .line 110
    invoke-virtual {v0}, LWI1;->commit()Z

    .line 111
    .line 112
    .line 113
    invoke-super {p0}, LhC;->d()V

    .line 114
    .line 115
    .line 116
    return-void
.end method

.method public final d0()V
    .locals 6

    .line 1
    const-string v0, "ChromeTabbedActivity.initializeCompositor"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    :try_start_0
    invoke-static {v0, v1}, Lorg/chromium/base/TraceEvent;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    .line 6
    .line 7
    invoke-super {p0}, LhC;->d0()V

    .line 8
    .line 9
    .line 10
    sget-object v2, Lorg/chromium/chrome/browser/locale/LocaleManager;->b:Lorg/chromium/chrome/browser/locale/LocaleManager;

    .line 11
    .line 12
    iput-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->X1:Lorg/chromium/chrome/browser/locale/LocaleManager;

    .line 13
    .line 14
    invoke-virtual {v2, p0, v1}, Lorg/chromium/chrome/browser/locale/LocaleManager;->c(Landroid/app/Activity;Lorg/chromium/base/Callback;)V

    .line 15
    .line 16
    .line 17
    iget-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->P1:Lr82;

    .line 18
    .line 19
    iget-object v3, p0, LhC;->L0:Lorg/chromium/chrome/browser/tab_ui/TabContentManager;

    .line 20
    .line 21
    invoke-virtual {v2, v3}, Lr82;->b(Lorg/chromium/chrome/browser/tab_ui/TabContentManager;)V

    .line 22
    .line 23
    .line 24
    iget-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 25
    .line 26
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->k2:Lyy;

    .line 27
    .line 28
    new-instance v4, LiF;

    .line 29
    .line 30
    const/4 v5, 0x0

    .line 31
    invoke-direct {v4, v5, p0}, LiF;-><init>(ILjava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {v3, v4}, Lyy;->b(Lorg/chromium/base/Callback;)Lwy;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    invoke-static {v2, v3}, Lm42;->h(LM32;Lorg/chromium/base/Callback;)V

    .line 39
    .line 40
    .line 41
    iget-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->u1:Lz32;

    .line 42
    .line 43
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 44
    .line 45
    invoke-virtual {v2, v3}, Lz32;->c(LM32;)V

    .line 46
    .line 47
    .line 48
    iget-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 49
    .line 50
    invoke-virtual {v2}, LM32;->f()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    invoke-interface {v2}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->a()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    invoke-static {}, LY7;->a()Z

    .line 59
    .line 60
    .line 61
    move-result v3

    .line 62
    invoke-static {}, Lorg/chromium/chrome/browser/profiles/ProfileManager;->b()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 63
    .line 64
    .line 65
    move-result-object v4

    .line 66
    invoke-static {v4}, Llo2;->a(Lorg/chromium/content_public/browser/BrowserContextHandle;)Lorg/chromium/components/prefs/PrefService;

    .line 67
    .line 68
    .line 69
    move-result-object v4

    .line 70
    const-string v5, "incognito_site_setting_enabled"

    .line 71
    .line 72
    invoke-virtual {v4, v5}, Lorg/chromium/components/prefs/PrefService;->b(Ljava/lang/String;)Z

    .line 73
    .line 74
    .line 75
    move-result v4

    .line 76
    if-eqz v3, :cond_0

    .line 77
    .line 78
    if-nez v4, :cond_1

    .line 79
    .line 80
    :cond_0
    if-nez v3, :cond_2

    .line 81
    .line 82
    :cond_1
    new-instance v4, Lsn0;

    .line 83
    .line 84
    iget-object v5, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 85
    .line 86
    iget-object v5, v5, LM32;->d:LKY1;

    .line 87
    .line 88
    invoke-virtual {v5, v3}, LKY1;->c(Z)LGY1;

    .line 89
    .line 90
    .line 91
    move-result-object v3

    .line 92
    invoke-direct {v4, v3}, Lsn0;-><init>(LGY1;)V

    .line 93
    .line 94
    .line 95
    iput-object v4, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->U1:Lsn0;

    .line 96
    .line 97
    invoke-static {v2}, LVe;->f(Lorg/chromium/chrome/browser/profiles/Profile;)LVe;

    .line 98
    .line 99
    .line 100
    move-result-object v2

    .line 101
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    new-instance v3, LjF;

    .line 105
    .line 106
    const/4 v5, 0x0

    .line 107
    invoke-direct {v3, v5, v2}, LjF;-><init>(ILjava/lang/Object;)V

    .line 108
    .line 109
    .line 110
    iget-object v2, v4, Lsn0;->n:Ltn0;

    .line 111
    .line 112
    iget-object v2, v2, Ltn0;->a:Ljava/util/ArrayList;

    .line 113
    .line 114
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    goto :goto_0

    .line 118
    :catchall_0
    move-exception v2

    .line 119
    goto :goto_1

    .line 120
    :cond_2
    :goto_0
    new-instance v2, Lfm2;

    .line 121
    .line 122
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 123
    .line 124
    iget-object v4, p0, LhC;->C0:LG11;

    .line 125
    .line 126
    iget-boolean v5, p0, Lwg;->h0:Z

    .line 127
    .line 128
    invoke-direct {v2, v4, v3, v5}, Lfm2;-><init>(LG11;LM32;Z)V

    .line 129
    .line 130
    .line 131
    iput-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->V1:Lfm2;

    .line 132
    .line 133
    new-instance v2, LyF;

    .line 134
    .line 135
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 136
    .line 137
    invoke-direct {v2, p0, v3}, LyF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;LM32;)V

    .line 138
    .line 139
    .line 140
    iput-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->T1:LyF;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 141
    .line 142
    invoke-static {v0, v1}, Lorg/chromium/base/TraceEvent;->x(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    .line 144
    .line 145
    return-void

    .line 146
    :goto_1
    invoke-static {v0, v1}, Lorg/chromium/base/TraceEvent;->x(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    throw v2
.end method

.method public final d1()V
    .locals 1

    .line 1
    sget-object v0, LvD;->m:LXx;

    .line 2
    .line 3
    invoke-virtual {v0}, LXx;->b()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    sget-object v0, LAb2;->a:Lzb2;

    .line 10
    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    new-instance v0, Lzb2;

    .line 14
    .line 15
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 16
    .line 17
    .line 18
    sput-object v0, LAb2;->a:Lzb2;

    .line 19
    .line 20
    :cond_0
    sget-object v0, LAb2;->a:Lzb2;

    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    :cond_1
    invoke-static {}, LQq0;->b()Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    if-nez v0, :cond_2

    .line 30
    .line 31
    const v0, 0x7f150188

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0, v0}, LDC;->c1(I)V

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_2
    const v0, 0x7f150189

    .line 39
    .line 40
    .line 41
    invoke-virtual {p0, v0}, LDC;->c1(I)V

    .line 42
    .line 43
    .line 44
    :goto_0
    invoke-super {p0}, LDC;->d1()V

    .line 45
    .line 46
    .line 47
    return-void
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 1
    iget-boolean v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->W1:Z

    .line 2
    .line 3
    invoke-virtual {p0}, LhC;->a2()LOw;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    iget-object v1, v1, LOw;->J:LKi0;

    .line 8
    .line 9
    invoke-static {p1, v0, v1, p0}, Lorg/chromium/chrome/browser/KeyboardShortcuts;->a(Landroid/view/KeyEvent;ZLKi0;LhC;)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 14
    .line 15
    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-eqz v1, :cond_0

    .line 20
    .line 21
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 22
    .line 23
    .line 24
    move-result p1

    .line 25
    return p1

    .line 26
    :cond_0
    if-eqz v0, :cond_1

    .line 27
    .line 28
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 29
    .line 30
    .line 31
    move-result p1

    .line 32
    return p1

    .line 33
    :cond_1
    invoke-super {p0, p1}, Ljb;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 34
    .line 35
    .line 36
    move-result p1

    .line 37
    return p1
.end method

.method public final e()V
    .locals 9

    .line 1
    invoke-virtual {p0}, LhC;->v2()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->I1:LTI0;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    sget-boolean v1, LTI0;->c:Z

    .line 10
    .line 11
    const/4 v2, 0x1

    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    sput-boolean v2, LTI0;->c:Z

    .line 16
    .line 17
    new-instance v1, LRI0;

    .line 18
    .line 19
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 20
    .line 21
    .line 22
    invoke-static {v1}, Lorg/chromium/base/ApplicationStatus;->g(Lte;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    sget-boolean v1, LTI0;->b:Z

    .line 26
    .line 27
    if-eqz v1, :cond_1

    .line 28
    .line 29
    goto :goto_1

    .line 30
    :cond_1
    invoke-static {}, Lorg/chromium/base/ThreadUtils;->b()Landroid/os/Handler;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    iget-object v0, v0, LTI0;->a:LSI0;

    .line 35
    .line 36
    const-wide/16 v3, 0x2710

    .line 37
    .line 38
    invoke-virtual {v1, v0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 39
    .line 40
    .line 41
    :goto_1
    invoke-super {p0}, LhC;->e()V

    .line 42
    .line 43
    .line 44
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->N1:Landroid/view/ViewGroup;

    .line 45
    .line 46
    new-instance v1, LfF;

    .line 47
    .line 48
    const/16 v3, 0xa

    .line 49
    .line 50
    invoke-direct {v1, p0, v3}, LfF;-><init>(Lsd;I)V

    .line 51
    .line 52
    .line 53
    new-instance v3, LWe0;

    .line 54
    .line 55
    invoke-direct {v3, v0, v1}, LWe0;-><init>(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    iget-object v1, v3, LWe0;->d:LTe0;

    .line 63
    .line 64
    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    .line 65
    .line 66
    .line 67
    iget-boolean v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->b2:Z

    .line 68
    .line 69
    if-nez v0, :cond_2

    .line 70
    .line 71
    iget-boolean v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->f2:Z

    .line 72
    .line 73
    if-nez v0, :cond_2

    .line 74
    .line 75
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->U2()V

    .line 76
    .line 77
    .line 78
    :cond_2
    iget-object v0, p0, Lwg;->f0:Landroid/os/Bundle;

    .line 79
    .line 80
    const-wide/16 v3, -0x1

    .line 81
    .line 82
    if-eqz v0, :cond_4

    .line 83
    .line 84
    const-string v1, "is_incognito_selected"

    .line 85
    .line 86
    const/4 v5, 0x0

    .line 87
    invoke-virtual {v0, v1, v5}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    .line 88
    .line 89
    .line 90
    move-result v1

    .line 91
    if-eqz v1, :cond_4

    .line 92
    .line 93
    invoke-virtual {p0}, LhC;->c2()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    invoke-interface {v1}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->a()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 98
    .line 99
    .line 100
    move-result-object v1

    .line 101
    iget-wide v5, v1, Lorg/chromium/chrome/browser/profiles/Profile;->b:J

    .line 102
    .line 103
    invoke-static {v5, v6, v2}, LJ/N;->OJZ(JZ)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v1

    .line 107
    check-cast v1, Lorg/chromium/chrome/browser/profiles/Profile;

    .line 108
    .line 109
    const-string v2, "incognito_session_startup_time"

    .line 110
    .line 111
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;J)J

    .line 112
    .line 113
    .line 114
    move-result-wide v5

    .line 115
    cmp-long v2, v5, v3

    .line 116
    .line 117
    if-nez v2, :cond_3

    .line 118
    .line 119
    goto :goto_2

    .line 120
    :cond_3
    const-string v2, "incognito_session_last_reported_duration"

    .line 121
    .line 122
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;J)J

    .line 123
    .line 124
    .line 125
    move-result-wide v7

    .line 126
    new-instance v0, Lorg/chromium/chrome/browser/metrics/AndroidSessionDurationsServiceState;

    .line 127
    .line 128
    invoke-direct {v0, v5, v6, v7, v8}, Lorg/chromium/chrome/browser/metrics/AndroidSessionDurationsServiceState;-><init>(JJ)V

    .line 129
    .line 130
    .line 131
    const/16 v2, 0x1b

    .line 132
    .line 133
    invoke-static {v2, v1, v0}, LJ/N;->VOO(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 134
    .line 135
    .line 136
    :cond_4
    :goto_2
    const/4 v0, 0x0

    .line 137
    iput-object v0, p0, Lwg;->f0:Landroid/os/Bundle;

    .line 138
    .line 139
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->c2:LzD;

    .line 140
    .line 141
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 142
    .line 143
    .line 144
    const-string v0, "ChromeTabbedActivity.BackgroundTimeMs"

    .line 145
    .line 146
    sget-object v1, LbN;->a:Landroid/content/SharedPreferences;

    .line 147
    .line 148
    invoke-interface {v1, v0, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 149
    .line 150
    .line 151
    move-result-wide v0

    .line 152
    cmp-long v2, v0, v3

    .line 153
    .line 154
    if-nez v2, :cond_5

    .line 155
    .line 156
    goto :goto_3

    .line 157
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 158
    .line 159
    .line 160
    move-result-wide v2

    .line 161
    sub-long v3, v2, v0

    .line 162
    .line 163
    :goto_3
    sget v0, LRu;->a:I

    .line 164
    .line 165
    int-to-long v0, v0

    .line 166
    cmp-long v0, v3, v0

    .line 167
    .line 168
    if-lez v0, :cond_6

    .line 169
    .line 170
    sget-object v0, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->a:Lorg/chromium/base/shared_preferences/SharedPreferencesManager;

    .line 171
    .line 172
    const-string v1, "enhanced_bookmark_last_used_url"

    .line 173
    .line 174
    invoke-virtual {v0, v1}, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->removeKey(Ljava/lang/String;)V

    .line 175
    .line 176
    .line 177
    :cond_6
    iget-object v0, p0, LhC;->G0:Lsx1;

    .line 178
    .line 179
    invoke-virtual {v0}, Lsx1;->o()LXc;

    .line 180
    .line 181
    .line 182
    move-result-object v0

    .line 183
    iget v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->q2:I

    .line 184
    .line 185
    iget-boolean v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->f2:Z

    .line 186
    .line 187
    sget-object v3, LrU0;->p:LrU0;

    .line 188
    .line 189
    invoke-static {v0}, LZc;->a(LXc;)Z

    .line 190
    .line 191
    .line 192
    move-result v0

    .line 193
    if-nez v0, :cond_7

    .line 194
    .line 195
    goto :goto_4

    .line 196
    :cond_7
    if-eqz v2, :cond_8

    .line 197
    .line 198
    :goto_4
    return-void

    .line 199
    :cond_8
    const-string v0, "Android.MultiInstance.NumActivities.DesktopWindow"

    .line 200
    .line 201
    invoke-static {}, LbU0;->I()I

    .line 202
    .line 203
    .line 204
    move-result v2

    .line 205
    invoke-static {v1, v2, v0}, LrU0;->p(IILjava/lang/String;)V

    .line 206
    .line 207
    .line 208
    const-string v0, "Android.MultiInstance.NumInstances.DesktopWindow"

    .line 209
    .line 210
    invoke-static {}, LrU0;->g()I

    .line 211
    .line 212
    .line 213
    move-result v2

    .line 214
    invoke-static {v1, v2, v0}, LrU0;->p(IILjava/lang/String;)V

    .line 215
    .line 216
    .line 217
    return-void
.end method

.method public final f()V
    .locals 0

    .line 1
    invoke-super {p0}, LhC;->f()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->S2()V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final g1()LT31;
    .locals 3

    .line 1
    invoke-static {}, LB60;->c()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->H1:LT31;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    new-instance v0, Lh92;

    .line 10
    .line 11
    invoke-virtual {p0}, LDC;->h1()Lu60;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    invoke-direct {v0, v2, v1}, Lh92;-><init>(Lu60;LT31;)V

    .line 16
    .line 17
    .line 18
    iget-object v1, p0, LDC;->N:LT31;

    .line 19
    .line 20
    invoke-virtual {v1, v0}, LT31;->k(Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    return-object v1

    .line 24
    :cond_0
    sget-object v0, LvD;->Z:LXx;

    .line 25
    .line 26
    invoke-virtual {v0}, LXx;->b()Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-eqz v0, :cond_1

    .line 31
    .line 32
    return-object v1

    .line 33
    :cond_1
    invoke-super {p0}, LDC;->g1()LT31;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    return-object v0
.end method

.method public final h2()I
    .locals 1

    .line 1
    iget-boolean v0, p0, Lwg;->h0:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const v0, 0x7f0e0357

    .line 6
    .line 7
    .line 8
    return v0

    .line 9
    :cond_0
    const v0, 0x7f0e0355

    .line 10
    .line 11
    .line 12
    return v0
.end method

.method public final i2()V
    .locals 3

    .line 1
    invoke-super {p0}, LhC;->i2()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, LtX;->b()LtX;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    new-instance v1, LfF;

    .line 9
    .line 10
    const/16 v2, 0xc

    .line 11
    .line 12
    invoke-direct {v1, p0, v2}, LfF;-><init>(Lsd;I)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, v1}, LtX;->a(Ljava/lang/Runnable;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final l2()Z
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->M1:LYC0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v1, 0x2

    .line 6
    invoke-virtual {v0, v1}, LiD0;->C(I)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    const/4 v0, 0x1

    .line 13
    return v0

    .line 14
    :cond_0
    const/4 v0, 0x0

    .line 15
    return v0
.end method

.method public final moveTaskToBack(Z)Z
    .locals 0

    .line 1
    :try_start_0
    invoke-super {p0, p1}, Landroid/app/Activity;->moveTaskToBack(Z)Z

    .line 2
    .line 3
    .line 4
    move-result p1
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5
    return p1

    .line 6
    :catch_0
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 7
    .line 8
    .line 9
    const/4 p1, 0x1

    .line 10
    return p1
.end method

.method public final n()V
    .locals 10

    .line 1
    const-string v0, "GroupSuggestionService"

    .line 2
    .line 3
    const-string v1, "ChromeTabbedActivity.finishNativeInitialization"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-static {v1, v2}, Lorg/chromium/base/TraceEvent;->v0(Ljava/lang/String;Ljava/lang/String;)Lorg/chromium/base/TraceEvent;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    :try_start_0
    new-instance v3, LUV0;

    .line 11
    .line 12
    iget-object v4, p0, Lwg;->e0:LS31;

    .line 13
    .line 14
    invoke-interface {v4}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    check-cast v4, Lho1;

    .line 19
    .line 20
    invoke-interface {v4}, Lho1;->d()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 21
    .line 22
    .line 23
    move-result-object v4

    .line 24
    iget-object v5, p0, Lwg;->W:Lt4;

    .line 25
    .line 26
    new-instance v6, LnF;

    .line 27
    .line 28
    const/4 v7, 0x0

    .line 29
    invoke-direct {v6, p0, v7}, LnF;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;I)V

    .line 30
    .line 31
    .line 32
    invoke-direct {v3, v4, v5, v6}, LUV0;-><init>(Lorg/chromium/chrome/browser/profiles/Profile;Lt4;LnF;)V

    .line 33
    .line 34
    .line 35
    invoke-super {p0}, LhC;->n()V

    .line 36
    .line 37
    .line 38
    sget-object v3, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->a:Lorg/chromium/base/shared_preferences/SharedPreferencesManager;

    .line 39
    .line 40
    const-string v4, "Chrome.FirstCtaStart.Timestamp"

    .line 41
    .line 42
    sget-object v5, LbN;->a:Landroid/content/SharedPreferences;

    .line 43
    .line 44
    const-wide/16 v8, -0x1

    .line 45
    .line 46
    invoke-interface {v5, v4, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 47
    .line 48
    .line 49
    move-result-wide v5

    .line 50
    cmp-long v5, v5, v8

    .line 51
    .line 52
    if-nez v5, :cond_0

    .line 53
    .line 54
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 55
    .line 56
    .line 57
    move-result-wide v5

    .line 58
    invoke-virtual {v3, v5, v6, v4}, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->k(JLjava/lang/String;)V

    .line 59
    .line 60
    .line 61
    :cond_0
    iget-object v3, p0, LhC;->B0:LG11;

    .line 62
    .line 63
    iget-object v3, v3, LG11;->m:Ljava/lang/Object;

    .line 64
    .line 65
    check-cast v3, Lorg/chromium/chrome/browser/compositor/CompositorViewHolder;

    .line 66
    .line 67
    iput-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Z1:Lorg/chromium/chrome/browser/compositor/CompositorViewHolder;

    .line 68
    .line 69
    iget-object v4, p0, LhC;->G0:Lsx1;

    .line 70
    .line 71
    if-nez v4, :cond_1

    .line 72
    .line 73
    goto :goto_0

    .line 74
    :cond_1
    iget-object v2, v4, Lsx1;->m:Lv42;

    .line 75
    .line 76
    iget-object v2, v2, LG11;->m:Ljava/lang/Object;

    .line 77
    .line 78
    check-cast v2, Lu42;

    .line 79
    .line 80
    :goto_0
    invoke-virtual {v2, v3}, Lu42;->a(Ls42;)V

    .line 81
    .line 82
    .line 83
    invoke-static {}, LLB;->a()LLB;

    .line 84
    .line 85
    .line 86
    move-result-object v2

    .line 87
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->M1:LYC0;

    .line 88
    .line 89
    iget-object v4, v2, LLB;->m:LL11;

    .line 90
    .line 91
    if-nez v4, :cond_2

    .line 92
    .line 93
    new-instance v4, LL11;

    .line 94
    .line 95
    invoke-direct {v4}, LL11;-><init>()V

    .line 96
    .line 97
    .line 98
    iput-object v4, v2, LLB;->m:LL11;

    .line 99
    .line 100
    :cond_2
    iget-object v2, v2, LLB;->m:LL11;

    .line 101
    .line 102
    invoke-virtual {v2, v3}, LL11;->b(Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    invoke-static {}, Lorg/chromium/ui/accessibility/AccessibilityState;->c()Z

    .line 106
    .line 107
    .line 108
    move-result v2

    .line 109
    invoke-virtual {v3, v2}, LYC0;->a(Z)V

    .line 110
    .line 111
    .line 112
    iget-boolean v2, p0, Lwg;->h0:Z

    .line 113
    .line 114
    if-eqz v2, :cond_4

    .line 115
    .line 116
    invoke-static {}, LLB;->a()LLB;

    .line 117
    .line 118
    .line 119
    move-result-object v2

    .line 120
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Z1:Lorg/chromium/chrome/browser/compositor/CompositorViewHolder;

    .line 121
    .line 122
    iget-object v4, v2, LLB;->m:LL11;

    .line 123
    .line 124
    if-nez v4, :cond_3

    .line 125
    .line 126
    new-instance v4, LL11;

    .line 127
    .line 128
    invoke-direct {v4}, LL11;-><init>()V

    .line 129
    .line 130
    .line 131
    iput-object v4, v2, LLB;->m:LL11;

    .line 132
    .line 133
    :cond_3
    iget-object v2, v2, LLB;->m:LL11;

    .line 134
    .line 135
    invoke-virtual {v2, v3}, LL11;->b(Ljava/lang/Object;)Z

    .line 136
    .line 137
    .line 138
    invoke-static {}, Lorg/chromium/ui/accessibility/AccessibilityState;->c()Z

    .line 139
    .line 140
    .line 141
    move-result v2

    .line 142
    invoke-virtual {v3, v2}, Lorg/chromium/chrome/browser/compositor/CompositorViewHolder;->a(Z)V

    .line 143
    .line 144
    .line 145
    goto :goto_1

    .line 146
    :catchall_0
    move-exception v0

    .line 147
    goto/16 :goto_2

    .line 148
    .line 149
    :cond_4
    :goto_1
    iget-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->y1:LT31;

    .line 150
    .line 151
    invoke-virtual {v2}, LT31;->get()Ljava/lang/Object;

    .line 152
    .line 153
    .line 154
    move-result-object v2

    .line 155
    check-cast v2, Lorg/chromium/chrome/browser/tasks/tab_management/A;

    .line 156
    .line 157
    if-eqz v2, :cond_5

    .line 158
    .line 159
    invoke-virtual {v2}, Lorg/chromium/chrome/browser/tasks/tab_management/A;->i()V

    .line 160
    .line 161
    .line 162
    :cond_5
    iget-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->z1:LT31;

    .line 163
    .line 164
    invoke-virtual {v2}, LT31;->get()Ljava/lang/Object;

    .line 165
    .line 166
    .line 167
    move-result-object v2

    .line 168
    check-cast v2, Lorg/chromium/chrome/browser/tasks/tab_management/A;

    .line 169
    .line 170
    if-eqz v2, :cond_6

    .line 171
    .line 172
    invoke-virtual {v2}, Lorg/chromium/chrome/browser/tasks/tab_management/A;->i()V

    .line 173
    .line 174
    .line 175
    :cond_6
    iget-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->c2:LzD;

    .line 176
    .line 177
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 178
    .line 179
    .line 180
    move-result-wide v3

    .line 181
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 182
    .line 183
    .line 184
    invoke-static {v3, v4}, LzD;->a(J)V

    .line 185
    .line 186
    .line 187
    invoke-virtual {p0}, LhC;->L()LXM1;

    .line 188
    .line 189
    .line 190
    move-result-object v2

    .line 191
    iget-object v3, p0, LhC;->q0:LG11;

    .line 192
    .line 193
    iget-object v3, v3, LG11;->m:Ljava/lang/Object;

    .line 194
    .line 195
    check-cast v3, Ls60;

    .line 196
    .line 197
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 198
    .line 199
    .line 200
    sget-object v2, LvD;->a:LXx;

    .line 201
    .line 202
    sget-object v2, LwD;->b:LwD;

    .line 203
    .line 204
    invoke-virtual {v2, v0}, LKb0;->f(Ljava/lang/String;)Z

    .line 205
    .line 206
    .line 207
    move-result v3

    .line 208
    if-eqz v3, :cond_7

    .line 209
    .line 210
    new-instance v3, LBS1;

    .line 211
    .line 212
    iget-object v4, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 213
    .line 214
    iget-object v5, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->A1:LT31;

    .line 215
    .line 216
    invoke-direct {v3, v4, v5}, LBS1;-><init>(LM32;LT31;)V

    .line 217
    .line 218
    .line 219
    iput-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->z2:LBS1;

    .line 220
    .line 221
    const-string v3, "create_suggestions_promotion_ui"

    .line 222
    .line 223
    const/4 v4, 0x1

    .line 224
    invoke-virtual {v2, v0, v3, v4}, LKb0;->c(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 225
    .line 226
    .line 227
    move-result v0

    .line 228
    if-eqz v0, :cond_7

    .line 229
    .line 230
    new-instance v0, LUl0;

    .line 231
    .line 232
    iget-object v2, p0, LhC;->G0:Lsx1;

    .line 233
    .line 234
    iget-object v2, v2, Lsx1;->L:Lorg/chromium/components/browser_ui/bottomsheet/l;

    .line 235
    .line 236
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 237
    .line 238
    iget-object v3, v3, LM32;->d:LKY1;

    .line 239
    .line 240
    invoke-virtual {v3, v7}, LKY1;->c(Z)LGY1;

    .line 241
    .line 242
    .line 243
    move-result-object v3

    .line 244
    invoke-direct {v0, p0, v2, v3}, LUl0;-><init>(Lorg/chromium/chrome/browser/ChromeTabbedActivity;Lorg/chromium/components/browser_ui/bottomsheet/l;LGY1;)V

    .line 245
    .line 246
    .line 247
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->A2:LUl0;

    .line 248
    .line 249
    :cond_7
    iget-object v0, p0, Lwg;->e0:LS31;

    .line 250
    .line 251
    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    .line 252
    .line 253
    .line 254
    move-result-object v0

    .line 255
    check-cast v0, Lho1;

    .line 256
    .line 257
    invoke-interface {v0}, Lho1;->d()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 258
    .line 259
    .line 260
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->H2()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 261
    .line 262
    .line 263
    if-eqz v1, :cond_8

    .line 264
    .line 265
    invoke-virtual {v1}, Lorg/chromium/base/TraceEvent;->close()V

    .line 266
    .line 267
    .line 268
    :cond_8
    return-void

    .line 269
    :goto_2
    if-eqz v1, :cond_9

    .line 270
    .line 271
    :try_start_1
    invoke-virtual {v1}, Lorg/chromium/base/TraceEvent;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 272
    .line 273
    .line 274
    :catchall_1
    :cond_9
    throw v0
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 1
    const-string v0, "ChromeTabbedActivity.onActivityResult"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v0, v1}, Lorg/chromium/base/TraceEvent;->v0(Ljava/lang/String;Ljava/lang/String;)Lorg/chromium/base/TraceEvent;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    :try_start_0
    invoke-super {p0, p1, p2, p3}, Lwg;->onActivityResult(IILandroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void

    .line 17
    :catchall_0
    move-exception p1

    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    :try_start_1
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 21
    .line 22
    .line 23
    :catchall_1
    :cond_1
    throw p1
.end method

.method public final onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 9

    .line 1
    iget-boolean v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->W1:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    return p1

    .line 10
    :cond_0
    const/4 v0, 0x4

    .line 11
    if-ne p1, v0, :cond_2

    .line 12
    .line 13
    iget-boolean v0, p0, Lwg;->h0:Z

    .line 14
    .line 15
    if-nez v0, :cond_2

    .line 16
    .line 17
    invoke-virtual {p0}, LhC;->a2()LOw;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    iget-object v0, v0, LOw;->J:LKi0;

    .line 22
    .line 23
    invoke-virtual {v0}, LKi0;->g()Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-nez v0, :cond_2

    .line 28
    .line 29
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Y1:LfF;

    .line 30
    .line 31
    if-nez v0, :cond_1

    .line 32
    .line 33
    new-instance v0, LfF;

    .line 34
    .line 35
    const/16 v1, 0xe

    .line 36
    .line 37
    invoke-direct {v0, p0, v1}, LfF;-><init>(Lsd;I)V

    .line 38
    .line 39
    .line 40
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Y1:LfF;

    .line 41
    .line 42
    :cond_1
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Y1:LfF;

    .line 43
    .line 44
    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    int-to-long v1, v1

    .line 49
    iget-object v3, p0, Lwg;->U:Landroid/os/Handler;

    .line 50
    .line 51
    invoke-virtual {v3, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 52
    .line 53
    .line 54
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    .line 55
    .line 56
    .line 57
    move-result p1

    .line 58
    return p1

    .line 59
    :cond_2
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->l2()Z

    .line 60
    .line 61
    .line 62
    move-result v0

    .line 63
    const/4 v1, 0x0

    .line 64
    const/4 v2, 0x1

    .line 65
    if-nez v0, :cond_4

    .line 66
    .line 67
    iget-boolean v0, p0, Lwg;->h0:Z

    .line 68
    .line 69
    if-eqz v0, :cond_3

    .line 70
    .line 71
    invoke-virtual {p0}, LhC;->c2()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-interface {v0}, LJ02;->getCount()I

    .line 76
    .line 77
    .line 78
    move-result v0

    .line 79
    if-eqz v0, :cond_4

    .line 80
    .line 81
    :cond_3
    move v4, v2

    .line 82
    goto :goto_0

    .line 83
    :cond_4
    move v4, v1

    .line 84
    :goto_0
    invoke-virtual {p0}, LhC;->f2()LM32;

    .line 85
    .line 86
    .line 87
    move-result-object v6

    .line 88
    iget-object v0, p0, LhC;->G0:Lsx1;

    .line 89
    .line 90
    iget-object v8, v0, Lsx1;->I:LLf2;

    .line 91
    .line 92
    const/4 v5, 0x1

    .line 93
    move-object v7, p0

    .line 94
    move-object v3, p2

    .line 95
    invoke-static/range {v3 .. v8}, Lorg/chromium/chrome/browser/KeyboardShortcuts;->c(Landroid/view/KeyEvent;ZZLM32;LhC;LLf2;)Z

    .line 96
    .line 97
    .line 98
    move-result p2

    .line 99
    if-eqz p2, :cond_5

    .line 100
    .line 101
    const-string v0, "MobileKeyboardShortcutUsed"

    .line 102
    .line 103
    invoke-static {v0}, LMs1;->a(Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    :cond_5
    if-nez p2, :cond_7

    .line 107
    .line 108
    invoke-super {p0, p1, v3}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    .line 109
    .line 110
    .line 111
    move-result p1

    .line 112
    if-eqz p1, :cond_6

    .line 113
    .line 114
    goto :goto_1

    .line 115
    :cond_6
    return v1

    .line 116
    :cond_7
    :goto_1
    return v2
.end method

.method public final onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 4

    .line 1
    const/4 v0, 0x4

    .line 2
    if-ne p1, v0, :cond_1

    .line 3
    .line 4
    iget-boolean v0, p0, Lwg;->h0:Z

    .line 5
    .line 6
    if-nez v0, :cond_1

    .line 7
    .line 8
    iget-object v0, p0, Lwg;->U:Landroid/os/Handler;

    .line 9
    .line 10
    iget-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Y1:LfF;

    .line 11
    .line 12
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 13
    .line 14
    .line 15
    const/4 v0, 0x0

    .line 16
    iput-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Y1:LfF;

    .line 17
    .line 18
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getEventTime()J

    .line 19
    .line 20
    .line 21
    move-result-wide v0

    .line 22
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getDownTime()J

    .line 23
    .line 24
    .line 25
    move-result-wide v2

    .line 26
    sub-long/2addr v0, v2

    .line 27
    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    int-to-long v2, v2

    .line 32
    cmp-long v0, v0, v2

    .line 33
    .line 34
    if-ltz v0, :cond_1

    .line 35
    .line 36
    iget-object v0, p0, LhC;->G0:Lsx1;

    .line 37
    .line 38
    iget-object v0, v0, Lsx1;->L:Lorg/chromium/components/browser_ui/bottomsheet/l;

    .line 39
    .line 40
    if-nez v0, :cond_0

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_0
    invoke-virtual {v0}, Lorg/chromium/components/browser_ui/bottomsheet/l;->n()LHv;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    instance-of v1, v1, LYV0;

    .line 48
    .line 49
    if-eqz v1, :cond_1

    .line 50
    .line 51
    invoke-virtual {v0}, Lorg/chromium/components/browser_ui/bottomsheet/l;->v()Z

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    if-eqz v0, :cond_1

    .line 56
    .line 57
    const/4 p1, 0x1

    .line 58
    return p1

    .line 59
    :cond_1
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    .line 60
    .line 61
    .line 62
    move-result p1

    .line 63
    return p1
.end method

.method public final onNewIntent(Landroid/content/Intent;)V
    .locals 4

    .line 1
    const-string v0, "ChromeTabbedActivity.onNewIntent"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v0, v1}, Lorg/chromium/base/TraceEvent;->v0(Ljava/lang/String;Ljava/lang/String;)Lorg/chromium/base/TraceEvent;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 9
    .line 10
    .line 11
    move-result-wide v1

    .line 12
    iput-wide v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->t2:J

    .line 13
    .line 14
    invoke-static {p1}, LUx0;->g(Landroid/content/Intent;)Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    const/4 v2, 0x0

    .line 19
    if-nez v1, :cond_0

    .line 20
    .line 21
    move v1, v2

    .line 22
    goto :goto_0

    .line 23
    :cond_0
    const-string v1, "org.chromium.chrome.extra.CLEAN_SHARE_SHEET"

    .line 24
    .line 25
    invoke-static {p1, v1, v2}, LUx0;->i(Landroid/content/Intent;Ljava/lang/String;Z)Z

    .line 26
    .line 27
    .line 28
    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 29
    :goto_0
    if-eqz v1, :cond_1

    .line 30
    .line 31
    if-eqz v0, :cond_4

    .line 32
    .line 33
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :cond_1
    :try_start_1
    new-instance v1, Landroid/content/Intent;

    .line 38
    .line 39
    invoke-direct {v1, p1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 40
    .line 41
    .line 42
    const/high16 v3, 0x10000000

    .line 43
    .line 44
    invoke-virtual {v1, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 45
    .line 46
    .line 47
    const/4 v3, 0x2

    .line 48
    invoke-virtual {p0, v3, v1}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->L2(ILandroid/content/Intent;)I

    .line 49
    .line 50
    .line 51
    move-result v1

    .line 52
    if-eqz v1, :cond_2

    .line 53
    .line 54
    const/4 p1, 0x1

    .line 55
    invoke-virtual {p0, p1}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->moveTaskToBack(Z)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 56
    .line 57
    .line 58
    if-eqz v0, :cond_4

    .line 59
    .line 60
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V

    .line 61
    .line 62
    .line 63
    return-void

    .line 64
    :catchall_0
    move-exception p1

    .line 65
    goto :goto_1

    .line 66
    :cond_2
    :try_start_2
    invoke-super {p0, p1}, Lwg;->onNewIntent(Landroid/content/Intent;)V
    invoke-static {p0}, Lcom/ninepointnine/browser/CredentialLoginFlow;->onNewIntent(Landroid/app/Activity;)V

    .line 67
    .line 68
    .line 69
    const-string v1, "org.chromium.chrome.browser.open_regular_overview_mode"

    .line 70
    .line 71
    invoke-static {p1, v1, v2}, LUx0;->i(Landroid/content/Intent;Ljava/lang/String;Z)Z

    .line 72
    .line 73
    .line 74
    move-result v1

    .line 75
    if-eqz v1, :cond_3

    .line 76
    .line 77
    invoke-static {p1}, LUx0;->g(Landroid/content/Intent;)Z

    .line 78
    .line 79
    .line 80
    move-result p1

    .line 81
    if-eqz p1, :cond_3

    .line 82
    .line 83
    iget-object p1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 84
    .line 85
    invoke-virtual {p1, v2}, LM32;->y(Z)V

    .line 86
    .line 87
    .line 88
    iget-object p1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->M1:LYC0;

    .line 89
    .line 90
    invoke-virtual {p1, v3, v2}, LYC0;->U(IZ)V

    .line 91
    .line 92
    .line 93
    :cond_3
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->O2()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 94
    .line 95
    .line 96
    if-eqz v0, :cond_4

    .line 97
    .line 98
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V

    .line 99
    .line 100
    .line 101
    :cond_4
    return-void

    .line 102
    :goto_1
    if-eqz v0, :cond_5

    .line 103
    .line 104
    :try_start_3
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 105
    .line 106
    .line 107
    :catchall_1
    :cond_5
    throw p1
.end method

.method public final onPause()V
    .locals 5

    .line 1
    const-string v0, "ChromeTabbedActivity.onPause"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v0, v1}, Lorg/chromium/base/TraceEvent;->v0(Ljava/lang/String;Ljava/lang/String;)Lorg/chromium/base/TraceEvent;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    :try_start_0
    invoke-static {}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->I2()Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-nez v1, :cond_2

    .line 13
    .line 14
    invoke-static {p0}, Lorg/chromium/base/ApplicationStatus;->b(Landroid/app/Activity;)I

    .line 15
    .line 16
    .line 17
    iget v1, p0, LhC;->f1:I

    .line 18
    .line 19
    const/4 v2, 0x6

    .line 20
    if-eq v1, v2, :cond_1

    .line 21
    .line 22
    const/4 v2, 0x7

    .line 23
    if-ne v1, v2, :cond_0

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    const/4 v1, 0x0

    .line 27
    goto :goto_1

    .line 28
    :cond_1
    :goto_0
    const/4 v1, 0x1

    .line 29
    :goto_1
    if-eqz v1, :cond_2

    .line 30
    .line 31
    iget-wide v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->u2:J

    .line 32
    .line 33
    const-wide/16 v3, 0x0

    .line 34
    .line 35
    cmp-long v3, v1, v3

    .line 36
    .line 37
    if-eqz v3, :cond_2

    .line 38
    .line 39
    const-string v3, "Startup.Android.Warm.MainIntentTimeToFirstDraw"

    .line 40
    .line 41
    invoke-static {v1, v2, v3}, LLs1;->o(JLjava/lang/String;)V

    .line 42
    .line 43
    .line 44
    goto :goto_2

    .line 45
    :catchall_0
    move-exception v1

    .line 46
    goto :goto_3

    .line 47
    :cond_2
    :goto_2
    invoke-super {p0}, Lwg;->onPause()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 48
    .line 49
    .line 50
    if-eqz v0, :cond_3

    .line 51
    .line 52
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V

    .line 53
    .line 54
    .line 55
    :cond_3
    return-void

    .line 56
    :goto_3
    if-eqz v0, :cond_4

    .line 57
    .line 58
    :try_start_1
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 59
    .line 60
    .line 61
    :catchall_1
    :cond_4
    throw v1
.end method

.method public final onProvideKeyboardShortcuts(Ljava/util/List;Landroid/view/Menu;I)V
    .locals 6

    .line 1
    sget-object p2, Lorg/chromium/chrome/browser/KeyboardShortcuts;->a:Ljava/util/LinkedHashMap;

    .line 2
    .line 3
    const p2, 0x7f1407f9

    .line 4
    .line 5
    .line 6
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 7
    .line 8
    .line 9
    move-result-object p2

    .line 10
    new-instance p3, Ljava/util/LinkedHashMap;

    .line 11
    .line 12
    invoke-direct {p3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 13
    .line 14
    .line 15
    sget-object v0, Lorg/chromium/chrome/browser/KeyboardShortcuts;->a:Ljava/util/LinkedHashMap;

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    if-eqz v1, :cond_1

    .line 30
    .line 31
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    check-cast v1, LTB0;

    .line 36
    .line 37
    iget v2, v1, LTB0;->c:I

    .line 38
    .line 39
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 40
    .line 41
    .line 42
    move-result-object v3

    .line 43
    invoke-virtual {p3, v3}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v3

    .line 47
    if-nez v3, :cond_0

    .line 48
    .line 49
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 50
    .line 51
    .line 52
    move-result-object v3

    .line 53
    new-instance v4, Landroid/view/KeyboardShortcutGroup;

    .line 54
    .line 55
    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v5

    .line 59
    invoke-direct {v4, v5}, Landroid/view/KeyboardShortcutGroup;-><init>(Ljava/lang/CharSequence;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p3, v3, v4}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    :cond_0
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 66
    .line 67
    .line 68
    move-result-object v2

    .line 69
    invoke-virtual {p3, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    check-cast v2, Landroid/view/KeyboardShortcutGroup;

    .line 74
    .line 75
    iget v3, v1, LTB0;->b:I

    .line 76
    .line 77
    iget-object v1, v1, LTB0;->a:LSB0;

    .line 78
    .line 79
    iget v4, v1, LSB0;->a:I

    .line 80
    .line 81
    iget v1, v1, LSB0;->b:I

    .line 82
    .line 83
    new-instance v5, Landroid/view/KeyboardShortcutInfo;

    .line 84
    .line 85
    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v3

    .line 89
    invoke-direct {v5, v3, v4, v1}, Landroid/view/KeyboardShortcutInfo;-><init>(Ljava/lang/CharSequence;II)V

    .line 90
    .line 91
    .line 92
    invoke-virtual {v2, v5}, Landroid/view/KeyboardShortcutGroup;->addItem(Landroid/view/KeyboardShortcutInfo;)V

    .line 93
    .line 94
    .line 95
    goto :goto_0

    .line 96
    :cond_1
    invoke-static {p0}, Lgs;->b(Landroid/content/Context;)Z

    .line 97
    .line 98
    .line 99
    move-result v0

    .line 100
    if-eqz v0, :cond_2

    .line 101
    .line 102
    invoke-virtual {p3, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    check-cast v0, Landroid/view/KeyboardShortcutGroup;

    .line 107
    .line 108
    new-instance v1, Landroid/view/KeyboardShortcutInfo;

    .line 109
    .line 110
    const v2, 0x7f140814

    .line 111
    .line 112
    .line 113
    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v2

    .line 117
    const/16 v3, 0x1e

    .line 118
    .line 119
    const/16 v4, 0x1001

    .line 120
    .line 121
    invoke-direct {v1, v2, v3, v4}, Landroid/view/KeyboardShortcutInfo;-><init>(Ljava/lang/CharSequence;II)V

    .line 122
    .line 123
    .line 124
    invoke-virtual {v0, v1}, Landroid/view/KeyboardShortcutGroup;->addItem(Landroid/view/KeyboardShortcutInfo;)V

    .line 125
    .line 126
    .line 127
    :cond_2
    invoke-virtual {p3, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    .line 129
    .line 130
    move-result-object p2

    .line 131
    check-cast p2, Landroid/view/KeyboardShortcutGroup;

    .line 132
    .line 133
    new-instance v0, Landroid/view/KeyboardShortcutInfo;

    .line 134
    .line 135
    const v1, 0x7f1407f6

    .line 136
    .line 137
    .line 138
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v1

    .line 142
    const/16 v2, 0x20

    .line 143
    .line 144
    const/4 v3, 0x2

    .line 145
    invoke-direct {v0, v1, v2, v3}, Landroid/view/KeyboardShortcutInfo;-><init>(Ljava/lang/CharSequence;II)V

    .line 146
    .line 147
    .line 148
    invoke-virtual {p2, v0}, Landroid/view/KeyboardShortcutGroup;->addItem(Landroid/view/KeyboardShortcutInfo;)V

    .line 149
    .line 150
    .line 151
    new-instance p2, Ljava/util/ArrayList;

    .line 152
    .line 153
    invoke-virtual {p3}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 154
    .line 155
    .line 156
    move-result-object p3

    .line 157
    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 158
    .line 159
    .line 160
    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 161
    .line 162
    .line 163
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0
    invoke-super {p0, p1}, LhC;->onWindowFocusChanged(Z)V
    if-eqz p1, :window_mode_focus_done
    invoke-static {p0}, Lcom/ninepointnine/browser/WindowMode;->restore(Landroid/app/Activity;)V
    invoke-static {p0}, Lcom/ninepointnine/browser/CredentialLoginFlow;->attach(Landroid/app/Activity;)V
    :window_mode_focus_done
    return-void
.end method

.method public final onResume()V
    .locals 2

    .line 1
    const-string v0, "ChromeTabbedActivity.onResume"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v0, v1}, Lorg/chromium/base/TraceEvent;->v0(Ljava/lang/String;Ljava/lang/String;)Lorg/chromium/base/TraceEvent;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    :try_start_0
    invoke-super {p0}, LhC;->onResume()V
    invoke-static {p0}, Lcom/ninepointnine/browser/WindowMode;->restore(Landroid/app/Activity;)V
    invoke-static {p0}, Lcom/ninepointnine/browser/CredentialLoginFlow;->attach(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void

    .line 17
    :catchall_0
    move-exception v1

    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    :try_start_1
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 21
    .line 22
    .line 23
    :catchall_1
    :cond_1
    throw v1
.end method

.method public final onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 5

    .line 1
    const-string v0, "ChromeTabbedActivity.onSaveInstanceState"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v0, v1}, Lorg/chromium/base/TraceEvent;->v0(Ljava/lang/String;Ljava/lang/String;)Lorg/chromium/base/TraceEvent;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    :try_start_0
    invoke-super {p0, p1}, LhC;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 9
    .line 10
    .line 11
    sget-object v1, LEF;->a:LbG;

    .line 12
    .line 13
    const/4 v2, 0x0

    .line 14
    invoke-virtual {v1, v2}, LbG;->b(Z)LaG;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    if-nez v1, :cond_0

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    iget-object v2, v1, LaG;->b:[B

    .line 22
    .line 23
    iget-object v1, v1, LaG;->a:Ljava/security/Key;

    .line 24
    .line 25
    invoke-interface {v1}, Ljava/security/Key;->getEncoded()[B

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    if-eqz v1, :cond_1

    .line 30
    .line 31
    const-string v3, "org.chromium.content.browser.crypto.CipherFactory.KEY"

    .line 32
    .line 33
    invoke-virtual {p1, v3, v1}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 34
    .line 35
    .line 36
    const-string v1, "org.chromium.content.browser.crypto.CipherFactory.IV"

    .line 37
    .line 38
    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 39
    .line 40
    .line 41
    :cond_1
    :goto_0
    const-string v1, "window_index"

    .line 42
    .line 43
    invoke-static {}, Ld82;->a()Lc82;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    invoke-virtual {v2, p0}, Lc82;->c(Landroid/app/Activity;)I

    .line 48
    .line 49
    .line 50
    move-result v2

    .line 51
    invoke-virtual {p1, v1, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0}, LhC;->c2()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    invoke-interface {v1}, LJ02;->isIncognito()Z

    .line 59
    .line 60
    .line 61
    move-result v1

    .line 62
    const-string v2, "is_incognito_selected"

    .line 63
    .line 64
    invoke-virtual {p1, v2, v1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 65
    .line 66
    .line 67
    if-eqz v1, :cond_2

    .line 68
    .line 69
    sget-boolean v1, Lorg/chromium/chrome/browser/profiles/ProfileManager;->b:Z

    .line 70
    .line 71
    if-eqz v1, :cond_2

    .line 72
    .line 73
    invoke-virtual {p0}, LhC;->c2()Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    invoke-interface {v1}, Lorg/chromium/chrome/browser/tabmodel/TabModel;->a()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    const/16 v2, 0x15

    .line 82
    .line 83
    invoke-static {v2, v1}, LJ/N;->OO(ILjava/lang/Object;)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    check-cast v1, Lorg/chromium/chrome/browser/metrics/AndroidSessionDurationsServiceState;

    .line 88
    .line 89
    const-string v2, "incognito_session_startup_time"

    .line 90
    .line 91
    iget-wide v3, v1, Lorg/chromium/chrome/browser/metrics/AndroidSessionDurationsServiceState;->a:J

    .line 92
    .line 93
    invoke-virtual {p1, v2, v3, v4}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    .line 94
    .line 95
    .line 96
    const-string v2, "incognito_session_last_reported_duration"

    .line 97
    .line 98
    iget-wide v3, v1, Lorg/chromium/chrome/browser/metrics/AndroidSessionDurationsServiceState;->b:J

    .line 99
    .line 100
    invoke-virtual {p1, v2, v3, v4}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 101
    .line 102
    .line 103
    goto :goto_1

    .line 104
    :catchall_0
    move-exception p1

    .line 105
    goto :goto_2

    .line 106
    :cond_2
    :goto_1
    if-eqz v0, :cond_3

    .line 107
    .line 108
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V

    .line 109
    .line 110
    .line 111
    :cond_3
    return-void

    .line 112
    :goto_2
    if-eqz v0, :cond_4

    .line 113
    .line 114
    :try_start_1
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 115
    .line 116
    .line 117
    :catchall_1
    :cond_4
    throw p1
.end method

.method public final onStart()V
    .locals 2

    .line 1
    const-string v0, "ChromeTabbedActivity.onStart"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v0, v1}, Lorg/chromium/base/TraceEvent;->v0(Ljava/lang/String;Ljava/lang/String;)Lorg/chromium/base/TraceEvent;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    :try_start_0
    invoke-super {p0}, LhC;->onStart()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void

    .line 17
    :catchall_0
    move-exception v1

    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    :try_start_1
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 21
    .line 22
    .line 23
    :catchall_1
    :cond_1
    throw v1
.end method

.method public final onStop()V
    .locals 2

    .line 1
    const-string v0, "ChromeTabbedActivity.onStop"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v0, v1}, Lorg/chromium/base/TraceEvent;->v0(Ljava/lang/String;Ljava/lang/String;)Lorg/chromium/base/TraceEvent;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    :try_start_0
    invoke-super {p0}, LhC;->onStop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void

    .line 17
    :catchall_0
    move-exception v1

    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    :try_start_1
    invoke-virtual {v0}, Lorg/chromium/base/TraceEvent;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 21
    .line 22
    .line 23
    :catchall_1
    :cond_1
    throw v1
.end method

.method public final onTrimMemory(I)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, LhC;->onTrimMemory(I)V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, LoC;->d(I)Z

    .line 5
    .line 6
    .line 7
    move-result p1

    .line 8
    if-eqz p1, :cond_2

    .line 9
    .line 10
    sget-object p1, LRU0;->b:LRU0;

    .line 11
    .line 12
    iget-object p1, p1, LRU0;->a:Ljava/util/ArrayList;

    .line 13
    .line 14
    const/4 v0, 0x0

    .line 15
    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-ge v0, v1, :cond_1

    .line 20
    .line 21
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 26
    .line 27
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    check-cast v1, Lorg/chromium/chrome/browser/tab/Tab;

    .line 32
    .line 33
    if-eqz v1, :cond_0

    .line 34
    .line 35
    invoke-interface {v1}, Lorg/chromium/chrome/browser/tab/Tab;->Q()V

    .line 36
    .line 37
    .line 38
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 42
    .line 43
    .line 44
    :cond_2
    return-void
.end method

.method public final p2()V
    .locals 12

    .line 1
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->m2:LMr1;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    invoke-virtual {v0}, LMr1;->destroy()V

    .line 7
    .line 8
    .line 9
    iput-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->m2:LMr1;

    .line 10
    .line 11
    :cond_0
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->n2:LOR0;

    .line 12
    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    invoke-virtual {v0}, LOR0;->destroy()V

    .line 16
    .line 17
    .line 18
    iput-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->n2:LOR0;

    .line 19
    .line 20
    :cond_1
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->k2:Lyy;

    .line 21
    .line 22
    if-eqz v0, :cond_2

    .line 23
    .line 24
    invoke-virtual {v0}, Lyy;->a()V

    .line 25
    .line 26
    .line 27
    iput-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->k2:Lyy;

    .line 28
    .line 29
    :cond_2
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->e2:LYz0;

    .line 30
    .line 31
    if-eqz v0, :cond_3

    .line 32
    .line 33
    invoke-interface {v0}, LYz0;->destroy()V

    .line 34
    .line 35
    .line 36
    iput-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->e2:LYz0;

    .line 37
    .line 38
    :cond_3
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->S1:LCF;

    .line 39
    .line 40
    if-eqz v0, :cond_4

    .line 41
    .line 42
    invoke-virtual {v0}, Ld42;->destroy()V

    .line 43
    .line 44
    .line 45
    iput-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->S1:LCF;

    .line 46
    .line 47
    :cond_4
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->u1:Lz32;

    .line 48
    .line 49
    invoke-virtual {v0}, Lz32;->destroy()V

    .line 50
    .line 51
    .line 52
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->U1:Lsn0;

    .line 53
    .line 54
    if-eqz v0, :cond_5

    .line 55
    .line 56
    iget-object v2, v0, Lsn0;->m:LGY1;

    .line 57
    .line 58
    check-cast v2, LFY1;

    .line 59
    .line 60
    invoke-virtual {v2, v0}, LFY1;->k(LA32;)V

    .line 61
    .line 62
    .line 63
    iget-object v0, v0, Lsn0;->n:Ltn0;

    .line 64
    .line 65
    iget-object v0, v0, Ltn0;->a:Ljava/util/ArrayList;

    .line 66
    .line 67
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 68
    .line 69
    .line 70
    :cond_5
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->V1:Lfm2;

    .line 71
    .line 72
    if-eqz v0, :cond_6

    .line 73
    .line 74
    iget-object v2, v0, Lfm2;->f:Ldm2;

    .line 75
    .line 76
    invoke-virtual {v2}, LZ32;->a()V

    .line 77
    .line 78
    .line 79
    iget-object v2, v0, Lfm2;->c:LE11;

    .line 80
    .line 81
    iget-object v3, v0, Lfm2;->i:Lcm2;

    .line 82
    .line 83
    invoke-interface {v2, v3}, LE11;->a(Lorg/chromium/base/Callback;)V

    .line 84
    .line 85
    .line 86
    iget-object v2, v0, Lfm2;->d:LiD0;

    .line 87
    .line 88
    if-eqz v2, :cond_6

    .line 89
    .line 90
    iget-object v0, v0, Lfm2;->e:Lem2;

    .line 91
    .line 92
    invoke-virtual {v2, v0}, LiD0;->M(LnD0;)V

    .line 93
    .line 94
    .line 95
    :cond_6
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->T1:LyF;

    .line 96
    .line 97
    if-eqz v0, :cond_7

    .line 98
    .line 99
    invoke-virtual {v0}, LZ32;->a()V

    .line 100
    .line 101
    .line 102
    :cond_7
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->R1:LBF;

    .line 103
    .line 104
    if-eqz v0, :cond_8

    .line 105
    .line 106
    iget-object v2, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Q1:LM32;

    .line 107
    .line 108
    if-eqz v2, :cond_8

    .line 109
    .line 110
    invoke-virtual {v2, v0}, LM32;->w(LT32;)V

    .line 111
    .line 112
    .line 113
    iput-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->R1:LBF;

    .line 114
    .line 115
    :cond_8
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->L1:LWl2;

    .line 116
    .line 117
    const/4 v2, 0x0

    .line 118
    if-eqz v0, :cond_a

    .line 119
    .line 120
    iget-object v3, v0, LWl2;->m:LM32;

    .line 121
    .line 122
    invoke-virtual {v3, v2}, LM32;->i(Z)Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 123
    .line 124
    .line 125
    move-result-object v3

    .line 126
    if-eqz v3, :cond_9

    .line 127
    .line 128
    iget-object v0, v0, LWl2;->n:LTl2;

    .line 129
    .line 130
    invoke-interface {v3, v0}, LgT1;->k(LA32;)V

    .line 131
    .line 132
    .line 133
    :cond_9
    iput-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->L1:LWl2;

    .line 134
    .line 135
    :cond_a
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->w1:LjP1;

    .line 136
    .line 137
    iget-object v3, v0, LG11;->m:Ljava/lang/Object;

    .line 138
    .line 139
    check-cast v3, LiP1;

    .line 140
    .line 141
    if-eqz v3, :cond_b

    .line 142
    .line 143
    invoke-virtual {v3}, LiP1;->destroy()V

    .line 144
    .line 145
    .line 146
    :cond_b
    invoke-virtual {v0}, Lsm2;->destroy()V

    .line 147
    .line 148
    .line 149
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->B1:LT31;

    .line 150
    .line 151
    invoke-interface {v0}, LVS1;->j()Z

    .line 152
    .line 153
    .line 154
    move-result v3

    .line 155
    if-eqz v3, :cond_e

    .line 156
    .line 157
    invoke-virtual {v0}, LT31;->get()Ljava/lang/Object;

    .line 158
    .line 159
    .line 160
    move-result-object v0

    .line 161
    check-cast v0, LVS0;

    .line 162
    .line 163
    iget-object v3, v0, LVS0;->a:Ljava/util/HashMap;

    .line 164
    .line 165
    iget-object v4, v0, LVS0;->c:Lt4;

    .line 166
    .line 167
    if-nez v4, :cond_c

    .line 168
    .line 169
    goto :goto_1

    .line 170
    :cond_c
    invoke-virtual {v3}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 171
    .line 172
    .line 173
    move-result-object v4

    .line 174
    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 175
    .line 176
    .line 177
    move-result-object v4

    .line 178
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 179
    .line 180
    .line 181
    move-result v5

    .line 182
    if-eqz v5, :cond_d

    .line 183
    .line 184
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 185
    .line 186
    .line 187
    move-result-object v5

    .line 188
    check-cast v5, LRS0;

    .line 189
    .line 190
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 191
    .line 192
    .line 193
    goto :goto_0

    .line 194
    :cond_d
    invoke-virtual {v3}, Ljava/util/HashMap;->clear()V

    .line 195
    .line 196
    .line 197
    iget-object v3, v0, LVS0;->c:Lt4;

    .line 198
    .line 199
    iget-object v4, v0, LVS0;->d:LUS0;

    .line 200
    .line 201
    invoke-virtual {v3, v4}, Lt4;->d(LeE0;)V

    .line 202
    .line 203
    .line 204
    iput-object v1, v0, LVS0;->d:LUS0;

    .line 205
    .line 206
    iput-object v1, v0, LVS0;->c:Lt4;

    .line 207
    .line 208
    :cond_e
    :goto_1
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->x2:Lorg/chromium/chrome/browser/cookies/CookiesFetcher;

    .line 209
    .line 210
    if-eqz v0, :cond_f

    .line 211
    .line 212
    invoke-virtual {v0}, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->destroy()V

    .line 213
    .line 214
    .line 215
    iput-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->x2:Lorg/chromium/chrome/browser/cookies/CookiesFetcher;

    .line 216
    .line 217
    :cond_f
    invoke-static {}, LVu0;->a()LVu0;

    .line 218
    .line 219
    .line 220
    move-result-object v0

    .line 221
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->C1:LxF;

    .line 222
    .line 223
    iget-object v0, v0, LVu0;->a:Ljava/util/ArrayList;

    .line 224
    .line 225
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 226
    .line 227
    .line 228
    iget-object v0, p0, LhC;->G0:Lsx1;

    .line 229
    .line 230
    if-nez v0, :cond_10

    .line 231
    .line 232
    move-object v3, v1

    .line 233
    goto :goto_2

    .line 234
    :cond_10
    iget-object v3, v0, Lsx1;->m:Lv42;

    .line 235
    .line 236
    iget-object v3, v3, LG11;->m:Ljava/lang/Object;

    .line 237
    .line 238
    check-cast v3, Lu42;

    .line 239
    .line 240
    :goto_2
    if-eqz v3, :cond_12

    .line 241
    .line 242
    if-nez v0, :cond_11

    .line 243
    .line 244
    move-object v0, v1

    .line 245
    goto :goto_3

    .line 246
    :cond_11
    iget-object v0, v0, Lsx1;->m:Lv42;

    .line 247
    .line 248
    iget-object v0, v0, LG11;->m:Ljava/lang/Object;

    .line 249
    .line 250
    check-cast v0, Lu42;

    .line 251
    .line 252
    :goto_3
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Z1:Lorg/chromium/chrome/browser/compositor/CompositorViewHolder;

    .line 253
    .line 254
    invoke-virtual {v0, v3}, Lu42;->d(Ls42;)V

    .line 255
    .line 256
    .line 257
    :cond_12
    iget-boolean v0, p0, Lwg;->h0:Z

    .line 258
    .line 259
    if-eqz v0, :cond_14

    .line 260
    .line 261
    invoke-static {}, LLB;->a()LLB;

    .line 262
    .line 263
    .line 264
    move-result-object v0

    .line 265
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->Z1:Lorg/chromium/chrome/browser/compositor/CompositorViewHolder;

    .line 266
    .line 267
    iget-object v4, v0, LLB;->m:LL11;

    .line 268
    .line 269
    if-nez v4, :cond_13

    .line 270
    .line 271
    new-instance v4, LL11;

    .line 272
    .line 273
    invoke-direct {v4}, LL11;-><init>()V

    .line 274
    .line 275
    .line 276
    iput-object v4, v0, LLB;->m:LL11;

    .line 277
    .line 278
    :cond_13
    iget-object v0, v0, LLB;->m:LL11;

    .line 279
    .line 280
    invoke-virtual {v0, v3}, LL11;->c(Ljava/lang/Object;)Z

    .line 281
    .line 282
    .line 283
    :cond_14
    invoke-static {}, LLB;->a()LLB;

    .line 284
    .line 285
    .line 286
    move-result-object v0

    .line 287
    iget-object v3, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->M1:LYC0;

    .line 288
    .line 289
    iget-object v4, v0, LLB;->m:LL11;

    .line 290
    .line 291
    if-nez v4, :cond_15

    .line 292
    .line 293
    new-instance v4, LL11;

    .line 294
    .line 295
    invoke-direct {v4}, LL11;-><init>()V

    .line 296
    .line 297
    .line 298
    iput-object v4, v0, LLB;->m:LL11;

    .line 299
    .line 300
    :cond_15
    iget-object v0, v0, LLB;->m:LL11;

    .line 301
    .line 302
    invoke-virtual {v0, v3}, LL11;->c(Ljava/lang/Object;)Z

    .line 303
    .line 304
    .line 305
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->l2:Ln82;

    .line 306
    .line 307
    if-eqz v0, :cond_16

    .line 308
    .line 309
    iget-object v0, v0, Ln82;->B:LaV0;

    .line 310
    .line 311
    if-eqz v0, :cond_16

    .line 312
    .line 313
    iget-object v0, v0, LaV0;->s:LzX0;

    .line 314
    .line 315
    if-eqz v0, :cond_16

    .line 316
    .line 317
    iget-object v3, v0, LzX0;->b:LyX0;

    .line 318
    .line 319
    if-eqz v3, :cond_16

    .line 320
    .line 321
    iget-object v0, v0, LzX0;->a:LM32;

    .line 322
    .line 323
    invoke-virtual {v0, v3}, LM32;->w(LT32;)V

    .line 324
    .line 325
    .line 326
    :cond_16
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->J1:Ljd;

    .line 327
    .line 328
    iget-object v3, v0, Ljd;->a:Lt4;

    .line 329
    .line 330
    iget-object v4, v0, Ljd;->b:Lhd;

    .line 331
    .line 332
    invoke-virtual {v3, v4}, Lt4;->d(LeE0;)V

    .line 333
    .line 334
    .line 335
    iget-object v4, v0, Ljd;->c:Lid;

    .line 336
    .line 337
    invoke-virtual {v3, v4}, Lt4;->d(LeE0;)V

    .line 338
    .line 339
    .line 340
    iget-object v0, v0, Ljd;->i:LNu0;

    .line 341
    .line 342
    iget-object v3, v0, LNu0;->j:Lyy;

    .line 343
    .line 344
    invoke-virtual {v3}, Lyy;->a()V

    .line 345
    .line 346
    .line 347
    iget-object v3, v0, LNu0;->c:Lt4;

    .line 348
    .line 349
    iget-object v4, v0, LNu0;->i:LMu0;

    .line 350
    .line 351
    invoke-virtual {v3, v4}, Lt4;->d(LeE0;)V

    .line 352
    .line 353
    .line 354
    iget-object v3, v0, LNu0;->b:LE11;

    .line 355
    .line 356
    iget-object v0, v0, LNu0;->k:LLu0;

    .line 357
    .line 358
    invoke-interface {v3, v0}, LE11;->a(Lorg/chromium/base/Callback;)V

    .line 359
    .line 360
    .line 361
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->v2:Lp40;

    .line 362
    .line 363
    if-eqz v0, :cond_17

    .line 364
    .line 365
    iput v2, v0, Lp40;->n:I

    .line 366
    .line 367
    iput v2, v0, Lp40;->m:I

    .line 368
    .line 369
    iput v2, v0, Lp40;->q:I

    .line 370
    .line 371
    iput-boolean v2, v0, Lp40;->o:Z

    .line 372
    .line 373
    iput-boolean v2, v0, Lp40;->p:Z

    .line 374
    .line 375
    const-wide/16 v3, -0x1

    .line 376
    .line 377
    iput-wide v3, v0, Lp40;->r:J

    .line 378
    .line 379
    iput-object v1, v0, Lp40;->t:Landroid/widget/ImageView;

    .line 380
    .line 381
    iput-object v1, v0, Lp40;->s:LqD;

    .line 382
    .line 383
    :cond_17
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->h2:Lgq0;

    .line 384
    .line 385
    const/4 v3, 0x1

    .line 386
    if-eqz v0, :cond_1d

    .line 387
    .line 388
    iget-object v4, v0, Lgq0;->a:LwD0;

    .line 389
    .line 390
    iget-object v5, v0, Lgq0;->f:Lyy;

    .line 391
    .line 392
    if-eqz v5, :cond_18

    .line 393
    .line 394
    invoke-virtual {v5}, Lyy;->a()V

    .line 395
    .line 396
    .line 397
    iput-object v1, v0, Lgq0;->f:Lyy;

    .line 398
    .line 399
    :cond_18
    iget-object v5, v0, Lgq0;->g:Lnq0;

    .line 400
    .line 401
    if-eqz v5, :cond_19

    .line 402
    .line 403
    iget-object v6, v5, Lnq0;->e:LE11;

    .line 404
    .line 405
    iget-object v7, v5, Lnq0;->a:Llq0;

    .line 406
    .line 407
    invoke-interface {v6, v7}, LE11;->a(Lorg/chromium/base/Callback;)V

    .line 408
    .line 409
    .line 410
    invoke-virtual {v5}, Lnq0;->a()V

    .line 411
    .line 412
    .line 413
    iput-object v1, v0, Lgq0;->g:Lnq0;

    .line 414
    .line 415
    :cond_19
    iget-object v5, v4, LxD0;->a:Lno1;

    .line 416
    .line 417
    invoke-virtual {v5}, Lno1;->d()Z

    .line 418
    .line 419
    .line 420
    move-result v5

    .line 421
    if-eqz v5, :cond_1d

    .line 422
    .line 423
    invoke-virtual {v4}, LxD0;->b()Ljava/lang/Object;

    .line 424
    .line 425
    .line 426
    move-result-object v4

    .line 427
    check-cast v4, LUp0;

    .line 428
    .line 429
    iget-object v5, v4, LUp0;->e:LS71;

    .line 430
    .line 431
    iget-object v5, v5, LS71;->a:LG11;

    .line 432
    .line 433
    iget-object v0, v0, Lgq0;->d:Lfq0;

    .line 434
    .line 435
    invoke-virtual {v5, v0}, LG11;->a(Lorg/chromium/base/Callback;)V

    .line 436
    .line 437
    .line 438
    iget-object v0, v4, LUp0;->b:LG11;

    .line 439
    .line 440
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 441
    .line 442
    invoke-virtual {v0, v5}, LG11;->f(Ljava/lang/Object;)V

    .line 443
    .line 444
    .line 445
    iget-object v0, v4, LUp0;->e:LS71;

    .line 446
    .line 447
    iget-object v5, v0, LS71;->a:LG11;

    .line 448
    .line 449
    iget-object v6, v4, LUp0;->a:Lwo2;

    .line 450
    .line 451
    invoke-virtual {v5, v6}, LG11;->a(Lorg/chromium/base/Callback;)V

    .line 452
    .line 453
    .line 454
    iget-object v5, v0, LS71;->c:LG11;

    .line 455
    .line 456
    iget-object v6, v0, LS71;->d:LR71;

    .line 457
    .line 458
    invoke-virtual {v5, v6}, LG11;->a(Lorg/chromium/base/Callback;)V

    .line 459
    .line 460
    .line 461
    iget-object v5, v0, LS71;->e:LV71;

    .line 462
    .line 463
    iput-boolean v3, v5, LV71;->d:Z

    .line 464
    .line 465
    iget-object v0, v0, LS71;->b:Lqu1;

    .line 466
    .line 467
    invoke-virtual {v0}, Lqu1;->c()Lbt0;

    .line 468
    .line 469
    .line 470
    move-result-object v0

    .line 471
    check-cast v0, Let0;

    .line 472
    .line 473
    invoke-virtual {v0, v2}, Let0;->r(I)Lct0;

    .line 474
    .line 475
    .line 476
    move-result-object v0

    .line 477
    :cond_1a
    :goto_4
    invoke-virtual {v0}, LA;->hasNext()Z

    .line 478
    .line 479
    .line 480
    move-result v5

    .line 481
    if-eqz v5, :cond_1c

    .line 482
    .line 483
    invoke-virtual {v0}, LA;->next()Ljava/lang/Object;

    .line 484
    .line 485
    .line 486
    move-result-object v5

    .line 487
    check-cast v5, LxD0;

    .line 488
    .line 489
    if-eqz v5, :cond_1a

    .line 490
    .line 491
    iget-object v6, v5, LxD0;->a:Lno1;

    .line 492
    .line 493
    invoke-virtual {v6}, Lno1;->d()Z

    .line 494
    .line 495
    .line 496
    move-result v6

    .line 497
    if-nez v6, :cond_1b

    .line 498
    .line 499
    goto :goto_4

    .line 500
    :cond_1b
    invoke-virtual {v5}, LxD0;->b()Ljava/lang/Object;

    .line 501
    .line 502
    .line 503
    move-result-object v5

    .line 504
    check-cast v5, LN71;

    .line 505
    .line 506
    if-eqz v5, :cond_1a

    .line 507
    .line 508
    invoke-interface {v5}, LN71;->destroy()V

    .line 509
    .line 510
    .line 511
    goto :goto_4

    .line 512
    :cond_1c
    iget-object v0, v4, LUp0;->n:Lwp0;

    .line 513
    .line 514
    iget-object v5, v0, Lwp0;->d:LG11;

    .line 515
    .line 516
    iget-object v6, v0, Lwp0;->b:Lvp0;

    .line 517
    .line 518
    invoke-virtual {v5, v6}, LG11;->a(Lorg/chromium/base/Callback;)V

    .line 519
    .line 520
    .line 521
    iget-object v5, v0, Lwp0;->e:LE11;

    .line 522
    .line 523
    iget-object v0, v0, Lwp0;->c:Lvp0;

    .line 524
    .line 525
    invoke-interface {v5, v0}, LE11;->a(Lorg/chromium/base/Callback;)V

    .line 526
    .line 527
    .line 528
    invoke-virtual {v4}, LUp0;->b()V

    .line 529
    .line 530
    .line 531
    :cond_1d
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->i2:LgF;

    .line 532
    .line 533
    if-eqz v0, :cond_1e

    .line 534
    .line 535
    invoke-virtual {v0}, LgF;->run()V

    .line 536
    .line 537
    .line 538
    iput-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->i2:LgF;

    .line 539
    .line 540
    :cond_1e
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->y2:LZZ1;

    .line 541
    .line 542
    if-eqz v0, :cond_1f

    .line 543
    .line 544
    iget-object v4, v0, LZZ1;->a:LM32;

    .line 545
    .line 546
    iget-object v4, v4, LM32;->d:LKY1;

    .line 547
    .line 548
    iget-object v5, v0, LZZ1;->b:LXZ1;

    .line 549
    .line 550
    invoke-virtual {v4, v5}, LKY1;->d(LA32;)V

    .line 551
    .line 552
    .line 553
    invoke-virtual {v4, v2}, LKY1;->c(Z)LGY1;

    .line 554
    .line 555
    .line 556
    move-result-object v5

    .line 557
    iget-object v0, v0, LZZ1;->c:LYZ1;

    .line 558
    .line 559
    check-cast v5, LFY1;

    .line 560
    .line 561
    invoke-virtual {v5, v0}, LFY1;->r0(LHY1;)V

    .line 562
    .line 563
    .line 564
    invoke-virtual {v4, v3}, LKY1;->c(Z)LGY1;

    .line 565
    .line 566
    .line 567
    move-result-object v4

    .line 568
    check-cast v4, LFY1;

    .line 569
    .line 570
    invoke-virtual {v4, v0}, LFY1;->r0(LHY1;)V

    .line 571
    .line 572
    .line 573
    iput-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->y2:LZZ1;

    .line 574
    .line 575
    :cond_1f
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->s2:LK50;

    .line 576
    .line 577
    if-eqz v0, :cond_21

    .line 578
    .line 579
    iput-object v1, v0, LK50;->c:Lorg/chromium/components/regional_capabilities/RegionalCapabilitiesService;

    .line 580
    .line 581
    iget-object v4, v0, LK50;->a:LE11;

    .line 582
    .line 583
    if-eqz v4, :cond_20

    .line 584
    .line 585
    iget-object v5, v0, LK50;->b:LI50;

    .line 586
    .line 587
    if-eqz v5, :cond_20

    .line 588
    .line 589
    invoke-interface {v4, v5}, LE11;->a(Lorg/chromium/base/Callback;)V

    .line 590
    .line 591
    .line 592
    iput-object v1, v0, LK50;->b:LI50;

    .line 593
    .line 594
    iput-object v1, v0, LK50;->a:LE11;

    .line 595
    .line 596
    :cond_20
    iget-object v4, v0, LK50;->d:Lorg/chromium/components/search_engines/TemplateUrlService;

    .line 597
    .line 598
    if-eqz v4, :cond_21

    .line 599
    .line 600
    iget-object v5, v0, LK50;->e:LJ50;

    .line 601
    .line 602
    invoke-virtual {v4, v5}, Lorg/chromium/components/search_engines/TemplateUrlService;->f(Lla2;)V

    .line 603
    .line 604
    .line 605
    iput-object v1, v0, LK50;->e:LJ50;

    .line 606
    .line 607
    iput-object v1, v0, LK50;->d:Lorg/chromium/components/search_engines/TemplateUrlService;

    .line 608
    .line 609
    :cond_21
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->w2:Loy2;

    .line 610
    .line 611
    if-eqz v0, :cond_26

    .line 612
    .line 613
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 614
    .line 615
    const/16 v5, 0x22

    .line 616
    .line 617
    if-lt v4, v5, :cond_26

    .line 618
    .line 619
    iget-object v4, v0, Loy2;->d:Lky2;

    .line 620
    .line 621
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 622
    .line 623
    .line 624
    invoke-static {}, Lpy2;->a()Z

    .line 625
    .line 626
    .line 627
    move-result v5

    .line 628
    if-nez v5, :cond_22

    .line 629
    .line 630
    goto/16 :goto_7

    .line 631
    .line 632
    :cond_22
    iget-object v5, v4, Lky2;->a:LNA0;

    .line 633
    .line 634
    if-eqz v5, :cond_24

    .line 635
    .line 636
    iget-object v6, v5, LNA0;->h:LA80;

    .line 637
    .line 638
    iget-boolean v7, v5, LNA0;->l:Z

    .line 639
    .line 640
    const-string v8, "JxrPlatformAdapterAxr"

    .line 641
    .line 642
    if-eqz v7, :cond_23

    .line 643
    .line 644
    const-string v2, "Ignoring repeated disposes"

    .line 645
    .line 646
    invoke-static {v8, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 647
    .line 648
    .line 649
    goto :goto_6

    .line 650
    :cond_23
    const-string v7, "Disposing resources"

    .line 651
    .line 652
    invoke-static {v8, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 653
    .line 654
    .line 655
    iget-object v7, v5, LNA0;->e:LPN1;

    .line 656
    .line 657
    iput-object v1, v7, LPN1;->d:Ljava/lang/Float;

    .line 658
    .line 659
    iput-boolean v2, v7, LPN1;->c:Z

    .line 660
    .line 661
    iget-object v2, v7, LPN1;->h:Ljava/util/Set;

    .line 662
    .line 663
    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 664
    .line 665
    .line 666
    iget-object v2, v7, LPN1;->g:Ljava/util/Set;

    .line 667
    .line 668
    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 669
    .line 670
    .line 671
    iget-object v2, v7, LPN1;->a:Lcom/android/extensions/xr/XrExtensions;

    .line 672
    .line 673
    iget-object v9, v7, LPN1;->b:Lorg/chromium/chrome/browser/ChromeTabbedActivity;

    .line 674
    .line 675
    new-instance v10, LGA0;

    .line 676
    .line 677
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 678
    .line 679
    .line 680
    new-instance v11, LFA0;

    .line 681
    .line 682
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 683
    .line 684
    .line 685
    invoke-static {v11, v10, v2, v9}, LNN1;->e(LFA0;LGA0;Lcom/android/extensions/xr/XrExtensions;Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V

    .line 686
    .line 687
    .line 688
    iput-object v1, v7, LPN1;->b:Lorg/chromium/chrome/browser/ChromeTabbedActivity;

    .line 689
    .line 690
    iget-object v2, v5, LNA0;->c:Lcom/android/extensions/xr/XrExtensions;

    .line 691
    .line 692
    iget-object v7, v5, LNA0;->k:Lorg/chromium/chrome/browser/ChromeTabbedActivity;

    .line 693
    .line 694
    invoke-static {v2, v7}, LCA0;->h(Lcom/android/extensions/xr/XrExtensions;Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V

    .line 695
    .line 696
    .line 697
    :try_start_0
    iget-object v2, v5, LNA0;->c:Lcom/android/extensions/xr/XrExtensions;

    .line 698
    .line 699
    iget-object v7, v5, LNA0;->k:Lorg/chromium/chrome/browser/ChromeTabbedActivity;

    .line 700
    .line 701
    invoke-static {v2, v7}, LCA0;->n(Lcom/android/extensions/xr/XrExtensions;Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 702
    .line 703
    .line 704
    goto :goto_5

    .line 705
    :catch_0
    move-exception v2

    .line 706
    new-instance v7, Ljava/lang/StringBuilder;

    .line 707
    .line 708
    const-string v9, "Could not clear Scene Spatial Visibility callbacks due to error: "

    .line 709
    .line 710
    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 711
    .line 712
    .line 713
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 714
    .line 715
    .line 716
    move-result-object v2

    .line 717
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 718
    .line 719
    .line 720
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 721
    .line 722
    .line 723
    move-result-object v2

    .line 724
    invoke-static {v8, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 725
    .line 726
    .line 727
    :goto_5
    iget-object v2, v5, LNA0;->c:Lcom/android/extensions/xr/XrExtensions;

    .line 728
    .line 729
    iget-object v7, v5, LNA0;->k:Lorg/chromium/chrome/browser/ChromeTabbedActivity;

    .line 730
    .line 731
    new-instance v8, LFA0;

    .line 732
    .line 733
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 734
    .line 735
    .line 736
    new-instance v9, LGA0;

    .line 737
    .line 738
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 739
    .line 740
    .line 741
    invoke-static {v8, v9, v2, v7}, LCA0;->m(LFA0;LGA0;Lcom/android/extensions/xr/XrExtensions;Lorg/chromium/chrome/browser/ChromeTabbedActivity;)V

    .line 742
    .line 743
    .line 744
    iput-object v1, v5, LNA0;->k:Lorg/chromium/chrome/browser/ChromeTabbedActivity;

    .line 745
    .line 746
    iget-object v2, v6, LA80;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 747
    .line 748
    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 749
    .line 750
    .line 751
    move-result-object v2

    .line 752
    new-instance v7, LKA0;

    .line 753
    .line 754
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 755
    .line 756
    .line 757
    invoke-interface {v2, v7}, Ljava/lang/Iterable;->forEach(Ljava/util/function/Consumer;)V

    .line 758
    .line 759
    .line 760
    iget-object v2, v6, LA80;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 761
    .line 762
    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 763
    .line 764
    .line 765
    iget-object v2, v6, LA80;->b:Ljava/util/ArrayList;

    .line 766
    .line 767
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 768
    .line 769
    .line 770
    iput-boolean v3, v5, LNA0;->l:Z

    .line 771
    .line 772
    :goto_6
    iput-object v1, v4, Lky2;->a:LNA0;

    .line 773
    .line 774
    :cond_24
    :goto_7
    iget-object v2, v0, Loy2;->f:LiD0;

    .line 775
    .line 776
    if-eqz v2, :cond_25

    .line 777
    .line 778
    iget-object v0, v0, Loy2;->e:Lny2;

    .line 779
    .line 780
    if-eqz v0, :cond_25

    .line 781
    .line 782
    invoke-virtual {v2, v0}, LiD0;->M(LnD0;)V

    .line 783
    .line 784
    .line 785
    :cond_25
    iput-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->w2:Loy2;

    .line 786
    .line 787
    :cond_26
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->z2:LBS1;

    .line 788
    .line 789
    if-eqz v0, :cond_28

    .line 790
    .line 791
    iget-object v2, v0, LBS1;->a:Lorg/chromium/chrome/browser/tabmodel/TabModel;

    .line 792
    .line 793
    iget-object v4, v0, LBS1;->e:LyS1;

    .line 794
    .line 795
    invoke-interface {v2, v4}, LgT1;->k(LA32;)V

    .line 796
    .line 797
    .line 798
    iget-object v2, v0, LBS1;->d:LzS1;

    .line 799
    .line 800
    invoke-virtual {v2}, Ld42;->destroy()V

    .line 801
    .line 802
    .line 803
    iget-object v2, v0, LBS1;->f:LG11;

    .line 804
    .line 805
    if-eqz v2, :cond_27

    .line 806
    .line 807
    iget-object v0, v0, LBS1;->c:LxS1;

    .line 808
    .line 809
    invoke-virtual {v2, v0}, LG11;->a(Lorg/chromium/base/Callback;)V

    .line 810
    .line 811
    .line 812
    :cond_27
    iput-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->z2:LBS1;

    .line 813
    .line 814
    :cond_28
    iget-object v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->A2:LUl0;

    .line 815
    .line 816
    if-eqz v0, :cond_2a

    .line 817
    .line 818
    iget-object v2, v0, LUl0;->a:LLo1;

    .line 819
    .line 820
    invoke-virtual {v2}, LLo1;->b()V

    .line 821
    .line 822
    .line 823
    iget-object v0, v0, LUl0;->b:LXl0;

    .line 824
    .line 825
    iget-object v2, v0, LXl0;->b:Lorg/chromium/components/browser_ui/bottomsheet/BottomSheetController;

    .line 826
    .line 827
    iget-object v4, v0, LXl0;->j:LSl0;

    .line 828
    .line 829
    if-eqz v4, :cond_29

    .line 830
    .line 831
    invoke-interface {v2, v4, v3}, Lorg/chromium/components/browser_ui/bottomsheet/BottomSheetController;->e(LHv;Z)V

    .line 832
    .line 833
    .line 834
    iput-object v1, v0, LXl0;->j:LSl0;

    .line 835
    .line 836
    :cond_29
    iget-object v3, v0, LXl0;->d:Lorg/chromium/components/visited_url_ranking/url_grouping/GroupSuggestionsServiceImpl;

    .line 837
    .line 838
    iget-object v3, v3, Lorg/chromium/components/visited_url_ranking/url_grouping/GroupSuggestionsServiceImpl;->b:Lorg/chromium/components/visited_url_ranking/url_grouping/DelegateBridge;

    .line 839
    .line 840
    iget-object v3, v3, Lorg/chromium/components/visited_url_ranking/url_grouping/DelegateBridge;->a:LL11;

    .line 841
    .line 842
    invoke-virtual {v3, v0}, LL11;->c(Ljava/lang/Object;)Z

    .line 843
    .line 844
    .line 845
    iget-object v0, v0, LXl0;->i:LWl0;

    .line 846
    .line 847
    invoke-interface {v2, v0}, Lorg/chromium/components/browser_ui/bottomsheet/BottomSheetController;->g(LSv;)V

    .line 848
    .line 849
    .line 850
    iput-object v1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->A2:LUl0;

    .line 851
    .line 852
    :cond_2a
    return-void
.end method

.method public final q1()LS31;
    .locals 2

    .line 1
    new-instance v0, Ly4;

    .line 2
    .line 3
    iget-object v1, p0, Lwg;->W:Lt4;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ly4;-><init>(Lt4;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public final r2(J)V
    .locals 9

    .line 1
    const-string v0, "MobileStartup.IntentToCreationTime"

    .line 2
    .line 3
    invoke-static {p1, p2, v0}, LLs1;->o(JLjava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-wide/16 v6, 0x7530

    .line 7
    .line 8
    const/16 v8, 0x32

    .line 9
    .line 10
    const-string v1, "MobileStartup.IntentToCreationTime.TabbedMode"

    .line 11
    .line 12
    const-wide/16 v4, 0x1

    .line 13
    .line 14
    move-wide v2, p1

    .line 15
    invoke-static/range {v1 .. v8}, LLs1;->h(Ljava/lang/String;JJJI)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final v1(Landroid/content/Intent;)Z
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    iput v2, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->p2:I

    .line 7
    .line 8
    iput v2, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->q2:I

    .line 9
    .line 10
    iget-object v3, v0, Lwg;->f0:Landroid/os/Bundle;

    .line 11
    .line 12
    const-string v4, "org.chromium.chrome.browser.window_id"

    .line 13
    .line 14
    const/4 v5, -0x1

    .line 15
    invoke-static {v1, v4, v5}, LUx0;->m(Landroid/content/Intent;Ljava/lang/String;I)I

    .line 16
    .line 17
    .line 18
    move-result v6

    .line 19
    invoke-static {v1}, LUx0;->g(Landroid/content/Intent;)Z

    .line 20
    .line 21
    .line 22
    move-result v7

    .line 23
    if-eqz v7, :cond_0

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    move v6, v5

    .line 27
    :goto_0
    const-string v7, "cr_MultiInstance"

    .line 28
    .line 29
    if-eqz v3, :cond_1

    .line 30
    .line 31
    const-string v9, "window_index"

    .line 32
    .line 33
    invoke-virtual {v3, v9}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 34
    .line 35
    .line 36
    move-result v10

    .line 37
    if-eqz v10, :cond_1

    .line 38
    .line 39
    const-string v1, "Retrieved windowId from saved instance state."

    .line 40
    .line 41
    invoke-static {v7, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    .line 43
    .line 44
    invoke-virtual {v3, v9, v2}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    iput v1, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->p2:I

    .line 49
    .line 50
    goto/16 :goto_8

    .line 51
    .line 52
    :cond_1
    iget-object v3, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->K1:LfU0;

    .line 53
    .line 54
    if-eqz v3, :cond_d

    .line 55
    .line 56
    const-string v3, "com.android.chrome.prefer_new"

    .line 57
    .line 58
    invoke-static {v1, v3, v2}, LUx0;->i(Landroid/content/Intent;Ljava/lang/String;Z)Z

    .line 59
    .line 60
    .line 61
    move-result v3

    .line 62
    iget-object v9, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->K1:LfU0;

    .line 63
    .line 64
    invoke-static {v0}, Lorg/chromium/base/ApplicationStatus;->c(Landroid/app/Activity;)I

    .line 65
    .line 66
    .line 67
    move-result v10

    .line 68
    invoke-virtual {v9, v6, v10, v3}, LfU0;->j(IIZ)Landroid/util/Pair;

    .line 69
    .line 70
    .line 71
    move-result-object v3

    .line 72
    iget-object v6, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 73
    .line 74
    check-cast v6, Ljava/lang/Integer;

    .line 75
    .line 76
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 77
    .line 78
    .line 79
    move-result v6

    .line 80
    iput v6, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->p2:I

    .line 81
    .line 82
    iget-object v6, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 83
    .line 84
    check-cast v6, Ljava/lang/Integer;

    .line 85
    .line 86
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 87
    .line 88
    .line 89
    move-result v6

    .line 90
    iput v6, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->q2:I

    .line 91
    .line 92
    const-string v6, "org.chromium.chrome.browser.launched_via_chrome_launcher_activity"

    .line 93
    .line 94
    invoke-static {v1, v6, v2}, LUx0;->i(Landroid/content/Intent;Ljava/lang/String;Z)Z

    .line 95
    .line 96
    .line 97
    move-result v9

    .line 98
    invoke-virtual {v0}, Landroid/app/Activity;->getReferrer()Landroid/net/Uri;

    .line 99
    .line 100
    .line 101
    move-result-object v10

    .line 102
    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v10

    .line 106
    const-string v11, "org.chromium.chrome.browser.activity_referrer"

    .line 107
    .line 108
    invoke-static {v1, v11}, LUx0;->t(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v11

    .line 112
    const-string v12, "android.intent.category.LAUNCHER"

    .line 113
    .line 114
    invoke-virtual {v1, v12}, Landroid/content/Intent;->hasCategory(Ljava/lang/String;)Z

    .line 115
    .line 116
    .line 117
    move-result v12

    .line 118
    invoke-virtual {v1}, Landroid/content/Intent;->getFlags()I

    .line 119
    .line 120
    .line 121
    move-result v13

    .line 122
    const/high16 v14, 0x8000000

    .line 123
    .line 124
    and-int/2addr v13, v14

    .line 125
    if-eqz v13, :cond_2

    .line 126
    .line 127
    const/4 v13, 0x1

    .line 128
    goto :goto_1

    .line 129
    :cond_2
    move v13, v2

    .line 130
    :goto_1
    invoke-virtual {v1}, Landroid/content/Intent;->getFlags()I

    .line 131
    .line 132
    .line 133
    move-result v14

    .line 134
    const/high16 v15, 0x10000000

    .line 135
    .line 136
    and-int/2addr v14, v15

    .line 137
    if-eqz v14, :cond_3

    .line 138
    .line 139
    const/4 v14, 0x1

    .line 140
    goto :goto_2

    .line 141
    :cond_3
    move v14, v2

    .line 142
    :goto_2
    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    .line 143
    .line 144
    .line 145
    move-result-object v15

    .line 146
    if-nez v15, :cond_4

    .line 147
    .line 148
    const-string v15, "N/A"

    .line 149
    .line 150
    goto :goto_3

    .line 151
    :cond_4
    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    .line 152
    .line 153
    .line 154
    move-result-object v15

    .line 155
    invoke-virtual {v15}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    .line 156
    .line 157
    .line 158
    move-result-object v15

    .line 159
    :goto_3
    invoke-static {v1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 160
    .line 161
    .line 162
    move-result v8

    .line 163
    new-instance v5, Ljava/lang/StringBuilder;

    .line 164
    .line 165
    const-string v2, "Intent routed via ChromeLauncherActivity: "

    .line 166
    .line 167
    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 168
    .line 169
    .line 170
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 171
    .line 172
    .line 173
    const-string v2, "\nActivity referrer: "

    .line 174
    .line 175
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    .line 177
    .line 178
    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 179
    .line 180
    .line 181
    const-string v2, "\nIntent referrer extra: "

    .line 182
    .line 183
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    .line 185
    .line 186
    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    .line 188
    .line 189
    const-string v2, "\nIntent contains LAUNCHER category: "

    .line 190
    .line 191
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 192
    .line 193
    .line 194
    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 195
    .line 196
    .line 197
    const-string v2, "\nIntent contains FLAG_ACTIVITY_MULTIPLE_TASK: "

    .line 198
    .line 199
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    .line 201
    .line 202
    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 203
    .line 204
    .line 205
    const-string v2, "\nIntent contains FLAG_ACTIVITY_NEW_TASK: "

    .line 206
    .line 207
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    .line 209
    .line 210
    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 211
    .line 212
    .line 213
    const-string v2, "\nIntent component: "

    .line 214
    .line 215
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    .line 217
    .line 218
    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 219
    .line 220
    .line 221
    const-string v2, "\nIntent hash: "

    .line 222
    .line 223
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    .line 225
    .line 226
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 227
    .line 228
    .line 229
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 230
    .line 231
    .line 232
    move-result-object v2

    .line 233
    invoke-static {v7, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    .line 235
    .line 236
    iget-object v2, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 237
    .line 238
    check-cast v2, Ljava/lang/Integer;

    .line 239
    .line 240
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 241
    .line 242
    .line 243
    move-result v2

    .line 244
    const/4 v3, 0x5

    .line 245
    if-ne v2, v3, :cond_d

    .line 246
    .line 247
    invoke-static {}, LrU0;->m()Z

    .line 248
    .line 249
    .line 250
    move-result v2

    .line 251
    if-nez v2, :cond_5

    .line 252
    .line 253
    goto/16 :goto_8

    .line 254
    .line 255
    :cond_5
    const-string v2, "android.intent.action.VIEW"

    .line 256
    .line 257
    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 258
    .line 259
    .line 260
    move-result-object v3

    .line 261
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 262
    .line 263
    .line 264
    move-result v2

    .line 265
    if-eqz v2, :cond_d

    .line 266
    .line 267
    const/4 v2, 0x0

    .line 268
    invoke-static {v1, v6, v2}, LUx0;->i(Landroid/content/Intent;Ljava/lang/String;Z)Z

    .line 269
    .line 270
    .line 271
    move-result v3

    .line 272
    if-nez v3, :cond_d

    .line 273
    .line 274
    invoke-static {v1}, LUx0;->g(Landroid/content/Intent;)Z

    .line 275
    .line 276
    .line 277
    move-result v2

    .line 278
    if-eqz v2, :cond_6

    .line 279
    .line 280
    goto :goto_8

    .line 281
    :cond_6
    invoke-static {}, LrU0;->h()I

    .line 282
    .line 283
    .line 284
    move-result v2

    .line 285
    sget-object v3, LbU0;->M:LhU0;

    .line 286
    .line 287
    invoke-static {}, Lorg/chromium/base/ApplicationStatus;->a()Ljava/util/ArrayList;

    .line 288
    .line 289
    .line 290
    move-result-object v3

    .line 291
    new-instance v5, Landroid/util/SparseIntArray;

    .line 292
    .line 293
    invoke-direct {v5}, Landroid/util/SparseIntArray;-><init>()V

    .line 294
    .line 295
    .line 296
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 297
    .line 298
    .line 299
    move-result v6

    .line 300
    const/4 v8, 0x0

    .line 301
    :goto_4
    if-ge v8, v6, :cond_8

    .line 302
    .line 303
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 304
    .line 305
    .line 306
    move-result-object v9

    .line 307
    add-int/lit8 v8, v8, 0x1

    .line 308
    .line 309
    check-cast v9, Landroid/app/Activity;

    .line 310
    .line 311
    instance-of v10, v9, Lorg/chromium/chrome/browser/ChromeTabbedActivity;

    .line 312
    .line 313
    if-nez v10, :cond_7

    .line 314
    .line 315
    goto :goto_4

    .line 316
    :cond_7
    invoke-static {}, Ld82;->a()Lc82;

    .line 317
    .line 318
    .line 319
    move-result-object v10

    .line 320
    invoke-virtual {v10, v9}, Lc82;->c(Landroid/app/Activity;)I

    .line 321
    .line 322
    .line 323
    move-result v9

    .line 324
    invoke-virtual {v5, v9, v9}, Landroid/util/SparseIntArray;->put(II)V

    .line 325
    .line 326
    .line 327
    goto :goto_4

    .line 328
    :cond_8
    const/4 v3, 0x0

    .line 329
    const/4 v6, -0x1

    .line 330
    :goto_5
    if-ge v3, v2, :cond_b

    .line 331
    .line 332
    invoke-virtual {v5, v3}, Landroid/util/SparseIntArray;->indexOfValue(I)I

    .line 333
    .line 334
    .line 335
    move-result v8

    .line 336
    if-gez v8, :cond_9

    .line 337
    .line 338
    goto :goto_6

    .line 339
    :cond_9
    invoke-static {v3}, LrU0;->o(I)J

    .line 340
    .line 341
    .line 342
    move-result-wide v8

    .line 343
    invoke-static {v6}, LrU0;->o(I)J

    .line 344
    .line 345
    .line 346
    move-result-wide v10

    .line 347
    cmp-long v8, v8, v10

    .line 348
    .line 349
    if-lez v8, :cond_a

    .line 350
    .line 351
    move v6, v3

    .line 352
    :cond_a
    :goto_6
    add-int/lit8 v3, v3, 0x1

    .line 353
    .line 354
    goto :goto_5

    .line 355
    :cond_b
    const/4 v3, -0x1

    .line 356
    if-ne v6, v3, :cond_c

    .line 357
    .line 358
    goto :goto_8

    .line 359
    :cond_c
    invoke-virtual {v1, v4, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 360
    .line 361
    .line 362
    invoke-static {v6, v1}, LbU0;->M(ILandroid/content/Intent;)Z

    .line 363
    .line 364
    .line 365
    :goto_7
    const/16 v17, 0x0

    .line 366
    .line 367
    return v17

    .line 368
    :cond_d
    :goto_8
    iget v1, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->p2:I

    .line 369
    .line 370
    const-string v2, "Android.MultiInstance.MaxWindowLimitExceeded"

    .line 371
    .line 372
    const/4 v3, -0x1

    .line 373
    if-ne v1, v3, :cond_e

    .line 374
    .line 375
    const-string v1, "Window ID not allocated. Finishing the activity"

    .line 376
    .line 377
    const-string v3, "cr_ChromeTabbedActivity"

    .line 378
    .line 379
    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    .line 381
    .line 382
    const v1, 0x7f1408ab

    .line 383
    .line 384
    .line 385
    const/4 v3, 0x1

    .line 386
    invoke-static {v0, v1, v3}, LJd2;->b(Landroid/content/Context;II)LJd2;

    .line 387
    .line 388
    .line 389
    move-result-object v1

    .line 390
    invoke-virtual {v1}, LJd2;->d()V

    .line 391
    .line 392
    .line 393
    invoke-static {v2, v3}, LLs1;->c(Ljava/lang/String;Z)V

    .line 394
    .line 395
    .line 396
    goto :goto_7

    .line 397
    :cond_e
    sget-object v1, LyE;->a:LVA0;

    .line 398
    .line 399
    invoke-static {v1}, Lorg/chromium/base/shared_preferences/SharedPreferencesManager;->e(LVA0;)Ljava/util/HashMap;

    .line 400
    .line 401
    .line 402
    move-result-object v1

    .line 403
    iget v3, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->p2:I

    .line 404
    .line 405
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 406
    .line 407
    .line 408
    move-result-object v1

    .line 409
    new-instance v4, Ljava/lang/StringBuilder;

    .line 410
    .line 411
    const-string v5, "Window ID allocated: "

    .line 412
    .line 413
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 414
    .line 415
    .line 416
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 417
    .line 418
    .line 419
    const-string v3, ", instance-task map: "

    .line 420
    .line 421
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 422
    .line 423
    .line 424
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 425
    .line 426
    .line 427
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 428
    .line 429
    .line 430
    move-result-object v1

    .line 431
    invoke-static {v7, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    .line 433
    .line 434
    iget-object v1, v0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->K1:LfU0;

    .line 435
    .line 436
    if-eqz v1, :cond_15

    .line 437
    .line 438
    invoke-static {v0}, Lorg/chromium/base/ApplicationStatus;->c(Landroid/app/Activity;)I

    .line 439
    .line 440
    .line 441
    move-result v3

    .line 442
    iput v3, v1, LfU0;->u:I

    .line 443
    .line 444
    sget v4, LfU0;->C:I

    .line 445
    .line 446
    if-eqz v4, :cond_f

    .line 447
    .line 448
    if-eq v4, v3, :cond_f

    .line 449
    .line 450
    const/4 v3, 0x1

    .line 451
    goto :goto_9

    .line 452
    :cond_f
    const/4 v3, 0x0

    .line 453
    :goto_9
    invoke-virtual {v1}, LfU0;->r()Z

    .line 454
    .line 455
    .line 456
    move-result v4

    .line 457
    if-eqz v4, :cond_13

    .line 458
    .line 459
    sget v4, LfU0;->C:I

    .line 460
    .line 461
    if-nez v4, :cond_10

    .line 462
    .line 463
    goto :goto_b

    .line 464
    :cond_10
    iget-object v1, v1, LfU0;->o:Lorg/chromium/chrome/browser/ChromeTabbedActivity;

    .line 465
    .line 466
    const-string v4, "activity"

    .line 467
    .line 468
    invoke-virtual {v1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 469
    .line 470
    .line 471
    move-result-object v1

    .line 472
    check-cast v1, Landroid/app/ActivityManager;

    .line 473
    .line 474
    invoke-virtual {v1}, Landroid/app/ActivityManager;->getAppTasks()Ljava/util/List;

    .line 475
    .line 476
    .line 477
    move-result-object v1

    .line 478
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 479
    .line 480
    .line 481
    move-result-object v1

    .line 482
    :cond_11
    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 483
    .line 484
    .line 485
    move-result v4

    .line 486
    if-eqz v4, :cond_13

    .line 487
    .line 488
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 489
    .line 490
    .line 491
    move-result-object v4

    .line 492
    check-cast v4, Landroid/app/ActivityManager$AppTask;

    .line 493
    .line 494
    invoke-static {v4}, LN9;->c(Landroid/app/ActivityManager$AppTask;)Landroid/app/ActivityManager$RecentTaskInfo;

    .line 495
    .line 496
    .line 497
    move-result-object v4

    .line 498
    if-nez v4, :cond_12

    .line 499
    .line 500
    goto :goto_a

    .line 501
    :cond_12
    iget v4, v4, Landroid/app/ActivityManager$RecentTaskInfo;->id:I

    .line 502
    .line 503
    sget v5, LfU0;->C:I

    .line 504
    .line 505
    if-ne v4, v5, :cond_11

    .line 506
    .line 507
    const/4 v1, 0x1

    .line 508
    goto :goto_c

    .line 509
    :cond_13
    :goto_b
    const/4 v1, 0x0

    .line 510
    :goto_c
    if-eqz v3, :cond_14

    .line 511
    .line 512
    if-eqz v1, :cond_14

    .line 513
    .line 514
    const/4 v3, 0x0

    .line 515
    sput v3, LfU0;->C:I

    .line 516
    .line 517
    return v3

    .line 518
    :cond_14
    const/4 v3, 0x0

    .line 519
    if-nez v1, :cond_16

    .line 520
    .line 521
    sput v3, LfU0;->C:I

    .line 522
    .line 523
    goto :goto_d

    .line 524
    :cond_15
    const/4 v3, 0x0

    .line 525
    :cond_16
    :goto_d
    invoke-static {v2, v3}, LLs1;->c(Ljava/lang/String;Z)V

    .line 526
    .line 527
    .line 528
    const/16 v16, 0x1

    .line 529
    .line 530
    return v16
.end method

.method public w1(Landroid/content/Intent;Landroid/os/Bundle;)I
    .locals 9

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p2, :cond_0

    .line 3
    .line 4
    sget-object p2, LSg;->a:LRg;

    .line 5
    .line 6
    invoke-virtual {p2}, LRg;->b()Z

    .line 7
    .line 8
    .line 9
    move-result p2

    .line 10
    if-eqz p2, :cond_0

    .line 11
    .line 12
    goto/16 :goto_0

    .line 13
    .line 14
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    const-class v1, Lorg/chromium/chrome/browser/ChromeTabbedActivity;

    .line 19
    .line 20
    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result p2

    .line 24
    const/4 v1, 0x1

    .line 25
    if-eqz p2, :cond_3

    .line 26
    .line 27
    const-string p2, "android.intent.action.MAIN"

    .line 28
    .line 29
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result p2

    .line 37
    if-eqz p2, :cond_3

    .line 38
    .line 39
    sget-object p2, LY21;->a:Landroid/content/SharedPreferences;

    .line 40
    .line 41
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 42
    .line 43
    .line 44
    move-result-wide v2

    .line 45
    sget-object p2, LY21;->a:Landroid/content/SharedPreferences;

    .line 46
    .line 47
    const-string v4, "last_exit_timestamp"

    .line 48
    .line 49
    const-wide/16 v5, 0x0

    .line 50
    .line 51
    invoke-interface {p2, v4, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 52
    .line 53
    .line 54
    move-result-wide v4

    .line 55
    sub-long/2addr v2, v4

    .line 56
    invoke-static {}, LY21;->a()Z

    .line 57
    .line 58
    .line 59
    move-result p2

    .line 60
    const-string v4, "Omnibox JSO State"

    .line 61
    .line 62
    if-eqz p2, :cond_1

    .line 63
    .line 64
    sget-object p2, LY21;->s:LFx0;

    .line 65
    .line 66
    invoke-virtual {p2}, LFx0;->d()I

    .line 67
    .line 68
    .line 69
    move-result p2

    .line 70
    int-to-long v5, p2

    .line 71
    const-wide/32 v7, 0xea60

    .line 72
    .line 73
    .line 74
    mul-long/2addr v5, v7

    .line 75
    cmp-long p2, v2, v5

    .line 76
    .line 77
    if-ltz p2, :cond_1

    .line 78
    .line 79
    sget-object p2, LY21;->t:LFx0;

    .line 80
    .line 81
    invoke-virtual {p2}, LFx0;->d()I

    .line 82
    .line 83
    .line 84
    move-result p2

    .line 85
    int-to-long v5, p2

    .line 86
    mul-long/2addr v5, v7

    .line 87
    cmp-long p2, v2, v5

    .line 88
    .line 89
    if-gez p2, :cond_1

    .line 90
    .line 91
    const-string p1, "engaged"

    .line 92
    .line 93
    sget-object p2, LZ21;->a:Ljava/util/HashMap;

    .line 94
    .line 95
    invoke-virtual {p2, v4, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    iget-object p1, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->F1:LQB1;

    .line 99
    .line 100
    iget-object p2, p1, LQB1;->a:Landroid/content/Context;

    .line 101
    .line 102
    iget v2, p1, LQB1;->b:I

    .line 103
    .line 104
    new-instance v3, Landroid/content/Intent;

    .line 105
    .line 106
    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    .line 107
    .line 108
    .line 109
    new-instance v4, Landroid/content/ComponentName;

    .line 110
    .line 111
    const-class v5, Lorg/chromium/chrome/browser/searchwidget/SearchActivity;

    .line 112
    .line 113
    invoke-direct {v4, p2, v5}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {v3, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 117
    .line 118
    .line 119
    const-string p2, "org.chromium.chrome.browser.ui.searchactivityutils.origin"

    .line 120
    .line 121
    invoke-virtual {v3, p2, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 122
    .line 123
    .line 124
    const/high16 p2, 0x41000000    # 8.0f

    .line 125
    .line 126
    invoke-virtual {v3, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 127
    .line 128
    .line 129
    const-string p2, "org.chromium.chrome.browser.ui.searchactivityutils.search_type"

    .line 130
    .line 131
    invoke-virtual {v3, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 132
    .line 133
    .line 134
    const-string p2, "org.chromium.chrome.browser.ui.searchactivityutils.resolution_type"

    .line 135
    .line 136
    invoke-virtual {v3, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 137
    .line 138
    .line 139
    invoke-virtual {v3, p2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 140
    .line 141
    .line 142
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 143
    .line 144
    .line 145
    move-result-object p2

    .line 146
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 147
    .line 148
    .line 149
    move-result-object v2

    .line 150
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 151
    .line 152
    .line 153
    move-result-object v0

    .line 154
    filled-new-array {v2, v0}, [Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    move-result-object v0

    .line 158
    const-string v2, "org.chromium.chrome.browser.ui.searchactivityutils.ACTION_SEARCH:%d:%d"

    .line 159
    .line 160
    invoke-static {p2, v2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object p2

    .line 164
    invoke-virtual {v3, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 165
    .line 166
    .line 167
    new-instance p2, Landroid/content/Intent;

    .line 168
    .line 169
    invoke-direct {p2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 170
    .line 171
    .line 172
    invoke-static {p2}, LUx0;->a(Landroid/content/Intent;)V

    .line 173
    .line 174
    .line 175
    invoke-virtual {p1, p2}, LQB1;->a(Landroid/content/Intent;)V

    .line 176
    .line 177
    .line 178
    return v1

    .line 179
    :cond_1
    invoke-static {}, LY21;->a()Z

    .line 180
    .line 181
    .line 182
    move-result p2

    .line 183
    if-eqz p2, :cond_2

    .line 184
    .line 185
    const-string p2, "active"

    .line 186
    .line 187
    sget-object v0, LZ21;->a:Ljava/util/HashMap;

    .line 188
    .line 189
    invoke-virtual {v0, v4, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    .line 191
    .line 192
    :cond_2
    new-instance p2, LKC0;

    .line 193
    .line 194
    invoke-direct {p2, p0, p1}, LKC0;-><init>(Landroid/app/Activity;Landroid/content/Intent;)V

    .line 195
    .line 196
    .line 197
    invoke-virtual {p2}, LKC0;->c()I

    .line 198
    .line 199
    .line 200
    move-result p1

    .line 201
    return p1

    .line 202
    :cond_3
    invoke-virtual {p0, v1, p1}, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->L2(ILandroid/content/Intent;)I

    .line 203
    .line 204
    .line 205
    move-result p1

    .line 206
    if-eqz p1, :cond_4

    .line 207
    .line 208
    const-string p2, "Dispatched explicit .Main (CTA) VIEW intent to CCT."

    .line 209
    .line 210
    const-string v0, "cr_MultiInstance"

    .line 211
    .line 212
    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    .line 214
    .line 215
    return p1

    .line 216
    :cond_4
    :goto_0
    return v0
.end method

.method public final y0()Z
    .locals 4

    .line 1
    iget-boolean v0, p0, Lorg/chromium/chrome/browser/ChromeTabbedActivity;->W1:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    invoke-virtual {p0}, LhC;->X1()Lorg/chromium/chrome/browser/tab/Tab;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    if-eqz v0, :cond_2

    .line 11
    .line 12
    invoke-static {v0}, LzV1;->a(Lorg/chromium/chrome/browser/tab/Tab;)LzV1;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 17
    .line 18
    iget-object v2, v0, LzV1;->m:Ljava/util/HashMap;

    .line 19
    .line 20
    const-string v3, "isTabModalDialogShowing"

    .line 21
    .line 22
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-eqz v2, :cond_1

    .line 27
    .line 28
    invoke-virtual {v0, v3}, LzV1;->b(Ljava/lang/String;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    :cond_1
    check-cast v1, Ljava/lang/Boolean;

    .line 33
    .line 34
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    if-eqz v0, :cond_2

    .line 39
    .line 40
    :goto_0
    const/4 v0, 0x0

    .line 41
    return v0

    .line 42
    :cond_2
    invoke-super {p0}, LhC;->y0()Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    return v0
.end method

