.class public final LFm;
.super Ljava/lang/Object;
.source "chromium-ChromePublic.apk-stable-720418400"

# interfaces
.implements LNi0;


# instance fields
.field public final synthetic m:LHm;


# direct methods
.method public constructor <init>(LHm;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LFm;->m:LHm;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final j(Lorg/chromium/chrome/browser/tab/TabImpl;LOi0;)V
    .locals 1

    .line 1
    iget-object p1, p0, LFm;->m:LHm;

    .line 2
    .line 3
    iget-object p2, p1, LHm;->e:Llh2;

    .line 4
    .line 5
    iget-object v0, p1, LHm;->h:Lp60;

    .line 6
    .line 7
    invoke-interface {p2, v0}, Llh2;->h(Lkh2;)V

    .line 8
    .line 9
    .line 10
    iget-object p2, p1, LHm;->c:Landroid/view/View;

    .line 11
    .line 12
    const/16 v0, 0x8

    .line 13
    .line 14
    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 15
    .line 16
    .line 17
    const/4 p2, 0x1

    .line 18
    iput-boolean p2, p1, LHm;->k:Z

    .line 19
    .line 20
    iget-object p1, p1, LHm;->h:Lp60;

    .line 21
    .line 22
    iput-boolean p2, p1, Lp60;->q:Z

    .line 23
    .line 24
    return-void
.end method

.method public final o(Lorg/chromium/chrome/browser/tab/Tab;)V
    .locals 2

    .line 1
    iget-object p1, p0, LFm;->m:LHm;

    .line 2
    .line 3
    iget-object v0, p1, LHm;->g:Landroidx/appcompat/widget/Toolbar;

    .line 4
    .line 5
    const/16 v1, 0x8

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 8
    .line 9
    .line 10
    iget-object v0, p1, LHm;->b:Landroid/os/Handler;

    .line 11
    .line 12
    iget-object v1, p1, LHm;->a:LDm;

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 15
    .line 16
    .line 17
    iget-object v0, p1, LHm;->e:Llh2;

    .line 18
    .line 19
    iget-object v1, p1, LHm;->h:Lp60;

    .line 20
    .line 21
    invoke-interface {v0, v1}, Llh2;->c(Lkh2;)V

    .line 22
    .line 23
    .line 24
    iget-object v0, p1, LHm;->c:Landroid/view/View;

    .line 25
    .line 26
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v1, 0x0
    .line 28
    .line 29
    .line 30
    iput-boolean v1, p1, LHm;->k:Z

    .line 31
    .line 32
    return-void
.end method
