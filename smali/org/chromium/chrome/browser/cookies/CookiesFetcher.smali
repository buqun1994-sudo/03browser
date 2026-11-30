.class public Lorg/chromium/chrome/browser/cookies/CookiesFetcher;
.super Ljava/lang/Object;
.source "chromium-ChromePublic.apk-stable-720418400"

# interfaces
.implements LUX;


# instance fields
.field public final m:Lho1;

.field public final n:LbG;

.field public final o:LjO;

.field public final p:Ljava/lang/String;

# A dedicated Activity Result fetch never enters the OTR cookie file path.
.field public qCredentialRequest:Z


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    const/4 v0, 0x0
    iput-object v0, p0, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->m:Lho1;
    iput-object v0, p0, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->n:LbG;
    iput-object v0, p0, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->o:LjO;
    iput-object v0, p0, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->p:Ljava/lang/String;
    const/4 v0, 0x1
    iput-boolean v0, p0, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->qCredentialRequest:Z
    return-void
.end method

.method public final bridgeFetch(Ljava/lang/Object;)V
    .locals 1

    check-cast p1, Lorg/chromium/chrome/browser/profiles/Profile;
    const/16 v0, 0xa
    invoke-static {v0, p1, p0}, LJ/N;->VOO(ILjava/lang/Object;Ljava/lang/Object;)V
    return-void
.end method

.method public constructor <init>(Lho1;LbG;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->m:Lho1;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->n:LbG;

    .line 7
    .line 8
    new-instance p2, LjO;

    .line 9
    .line 10
    invoke-direct {p2, p0}, LjO;-><init>(Lorg/chromium/chrome/browser/cookies/CookiesFetcher;)V

    .line 11
    .line 12
    .line 13
    iput-object p2, p0, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->o:LjO;

    .line 14
    .line 15
    invoke-static {p2}, Lorg/chromium/chrome/browser/profiles/ProfileManager;->a(Lco1;)V

    .line 16
    .line 17
    .line 18
    invoke-interface {p1}, Lho1;->d()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    const/16 p2, 0xb

    .line 23
    .line 24
    invoke-static {p2, p1}, LJ/N;->OO(ILjava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    check-cast p1, Ljava/lang/String;

    .line 29
    .line 30
    iput-object p1, p0, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->p:Ljava/lang/String;

    .line 31
    .line 32
    return-void
.end method

.method public static a(Ljava/lang/String;)V
    .locals 2

    .line 1
    new-instance v0, Ljava/io/File;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    if-eqz p0, :cond_0

    .line 11
    .line 12
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    if-nez p0, :cond_0

    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    const-string v0, "Failed to delete "

    .line 23
    .line 24
    const-string v1, "cr_CookiesFetcher"

    .line 25
    .line 26
    invoke-static {v0, p0, v1}, LL5;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    :cond_0
    return-void
.end method

.method public static createCookie(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJJJZZIILjava/lang/String;III)Lorg/chromium/chrome/browser/cookies/CanonicalCookie;
    .locals 21

    .line 1
    new-instance v0, Lorg/chromium/chrome/browser/cookies/CanonicalCookie;

    .line 2
    .line 3
    move-object/from16 v1, p0

    .line 4
    .line 5
    move-object/from16 v2, p1

    .line 6
    .line 7
    move-object/from16 v3, p2

    .line 8
    .line 9
    move-object/from16 v4, p3

    .line 10
    .line 11
    move-wide/from16 v5, p4

    .line 12
    .line 13
    move-wide/from16 v7, p6

    .line 14
    .line 15
    move-wide/from16 v9, p8

    .line 16
    .line 17
    move-wide/from16 v11, p10

    .line 18
    .line 19
    move/from16 v13, p12

    .line 20
    .line 21
    move/from16 v14, p13

    .line 22
    .line 23
    move/from16 v15, p14

    .line 24
    .line 25
    move/from16 v16, p15

    .line 26
    .line 27
    move-object/from16 v17, p16

    .line 28
    .line 29
    move/from16 v18, p17

    .line 30
    .line 31
    move/from16 v19, p18

    .line 32
    .line 33
    move/from16 v20, p19

    .line 34
    .line 35
    invoke-direct/range {v0 .. v20}, Lorg/chromium/chrome/browser/cookies/CanonicalCookie;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJJJZZIILjava/lang/String;III)V

    .line 36
    .line 37
    .line 38
    return-object v0
.end method

.method public static createCookiesArray(I)[Lorg/chromium/chrome/browser/cookies/CanonicalCookie;
    .locals 0

    .line 1
    new-array p0, p0, [Lorg/chromium/chrome/browser/cookies/CanonicalCookie;

    .line 2
    .line 3
    return-object p0
.end method


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 3

    .line 1
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->d()Ljava/io/File;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-nez v1, :cond_0

    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-nez v1, :cond_0

    .line 16
    .line 17
    const-string v0, "Failed to create cookie directory"

    .line 18
    .line 19
    const-string v1, "cr_CookiesFetcher"

    .line 20
    .line 21
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    const/4 v0, 0x0

    .line 25
    return-object v0

    .line 26
    :cond_0
    new-instance v1, Ljava/io/File;

    .line 27
    .line 28
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->c()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    return-object v0
.end method

.method public c()Ljava/lang/String;
    .locals 1

    .line 1
    const-string v0, "COOKIES.DAT"

    .line 2
    .line 3
    return-object v0
.end method

.method public d()Ljava/io/File;
    .locals 2

    .line 1
    new-instance v0, Ljava/io/File;

    .line 2
    .line 3
    iget-object v1, p0, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->p:Ljava/lang/String;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public final destroy()V
    .locals 2

    .line 1
    sget-object v0, Lorg/chromium/chrome/browser/profiles/ProfileManager;->a:LL11;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object v1, p0, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->o:LjO;

    .line 7
    .line 8
    invoke-virtual {v0, v1}, LL11;->c(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public e()Z
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->m:Lho1;

    .line 2
    .line 3
    invoke-interface {v0}, Lho1;->d()Lorg/chromium/chrome/browser/profiles/Profile;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-wide v0, v0, Lorg/chromium/chrome/browser/profiles/Profile;->b:J

    .line 8
    .line 9
    const/16 v2, 0x1a

    .line 10
    .line 11
    invoke-static {v2, v0, v1}, LJ/N;->ZJ(IJ)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    return v0
.end method

.method public f(Ljava/lang/Runnable;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->m:Lho1;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-interface {v0, v1}, Lho1;->a(Z)Lorg/chromium/chrome/browser/profiles/Profile;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    invoke-virtual {p0}, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->e()Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    new-instance v1, LlO;

    .line 15
    .line 16
    invoke-direct {v1, p0, v0}, LlO;-><init>(Lorg/chromium/chrome/browser/cookies/CookiesFetcher;Z)V

    .line 17
    .line 18
    .line 19
    sget-object v0, LZg;->f:LgG1;

    .line 20
    .line 21
    invoke-virtual {v1, v0}, LZg;->c(Ljava/util/concurrent/Executor;)V

    .line 22
    .line 23
    .line 24
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :cond_0
    new-instance v1, LkO;

    .line 29
    .line 30
    invoke-direct {v1, p0, v0, p1}, LkO;-><init>(Lorg/chromium/chrome/browser/cookies/CookiesFetcher;Lorg/chromium/chrome/browser/profiles/Profile;Ljava/lang/Runnable;)V

    .line 31
    .line 32
    .line 33
    sget-object p1, LZg;->f:LgG1;

    .line 34
    .line 35
    invoke-virtual {v1, p1}, LZg;->c(Ljava/util/concurrent/Executor;)V

    .line 36
    .line 37
    .line 38
    return-void
.end method

.method public final onCookieFetchFinished([Lorg/chromium/chrome/browser/cookies/CanonicalCookie;)V
    .locals 1

    iget-boolean v0, p0, Lorg/chromium/chrome/browser/cookies/CookiesFetcher;->qCredentialRequest:Z
    if-eqz v0, :credential_original_callback
    invoke-static {p0, p1}, Lcom/ninepointnine/browser/CredentialCookieBridge;->onNativeCookies(Ljava/lang/Object;[Ljava/lang/Object;)V
    return-void

    :credential_original_callback
    .line 1
    new-instance v0, LmO;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1}, LmO;-><init>(Lorg/chromium/chrome/browser/cookies/CookiesFetcher;[Lorg/chromium/chrome/browser/cookies/CanonicalCookie;)V

    .line 4
    .line 5
    .line 6
    sget-object p1, LZg;->f:LgG1;

    .line 7
    .line 8
    invoke-virtual {v0, p1}, LZg;->c(Ljava/util/concurrent/Executor;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method
