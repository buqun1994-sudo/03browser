package com.ninepointnine.browser;

import android.os.Handler;
import android.os.Looper;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.List;

/** Adapter for this Cromite 138 build's existing native cookie fetch callback. */
public final class CredentialCookieBridge {
    public interface Listener {
        void onCookies(List<CredentialCookiePolicy.Cookie> cookies);
        void onError(String code);
        default void onDiagnostic(String code) {}
    }
    private static final IdentityHashMap<Object, Pending> PENDING = new IdentityHashMap<Object, Pending>();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private CredentialCookieBridge() {}

    private static final class Pending {
        final CredentialCookiePolicy.Request request;
        final Listener listener;
        final boolean includeSiteCookies;
        volatile boolean canceled;
        Pending(CredentialCookiePolicy.Request request, boolean includeSiteCookies, Listener listener) {
            this.request = request;
            this.includeSiteCookies = includeSiteCookies;
            this.listener = listener;
        }
    }
    public static final class Handle {
        private final Object fetcher;
        private final Pending pending;
        private Handle(Object fetcher, Pending pending) { this.fetcher = fetcher; this.pending = pending; }
        public void cancel() {
            pending.canceled = true;
            synchronized (PENDING) { if (PENDING.get(fetcher) == pending) PENDING.remove(fetcher); }
        }
    }

    /** Only the visible Activity's explicit one-time delivery button calls this method. */
    public static Handle fetch(CredentialCookiePolicy.Request request, Listener listener) throws Exception {
        return fetchProfile(request, regularProfile(), false, listener);
    }

    static Handle fetchTemporary(CredentialCookiePolicy.Request request, Object profile,
                                 boolean includeSiteCookies, Listener listener) throws Exception {
        if (!isEphemeralProfile(profile))
            throw new IllegalArgumentException("temporary_profile_required");
        return fetchProfile(request, profile, includeSiteCookies, listener);
    }

    private static Handle fetchProfile(CredentialCookiePolicy.Request request, Object profile,
                                       boolean includeSiteCookies, Listener listener) throws Exception {
        if (Looper.myLooper() != Looper.getMainLooper()) throw new IllegalStateException("main_thread_required");
        Class<?> fetcherClass = Class.forName("org.chromium.chrome.browser.cookies.CookiesFetcher");
        Object fetcher = fetcherClass.getConstructor(Object.class).newInstance(new Object());
        Pending pending = new Pending(request, includeSiteCookies, listener);
        Handle handle = new Handle(fetcher, pending);
        synchronized (PENDING) { PENDING.put(fetcher, pending); }
        try { fetcherClass.getMethod("bridgeFetch", Object.class).invoke(fetcher, profile); }
        catch (Exception e) { handle.cancel(); throw e; }
        return handle;
    }

    static boolean isEphemeralProfile(Object profile) {
        if (profile == null) return false;
        try {
            Class<?> type = Class.forName("org.chromium.chrome.browser.profiles.Profile");
            if (!type.isInstance(profile) || type.getField("b").getLong(profile) == 0
                    || !Boolean.TRUE.equals(type.getMethod("i").invoke(profile))) return false;
            Object id = type.getField("a").get(profile);
            return id != null && ((String) id.getClass().getMethod("getProfileId").invoke(id)).startsWith("CCT:Ephemeral");
        } catch (ReflectiveOperationException | RuntimeException ignored) { return false; }
    }

    private static Object regularProfile() throws Exception {
        Class<?> manager = Class.forName("org.chromium.chrome.browser.profiles.ProfileManager");
        if (!manager.getField("b").getBoolean(null)) {
            // UC.c(false) is the existing no-UI synchronous initializer. It includes
            // pre-native configuration, TD0/WD0 loading and the full browser startup.
            Class<?> initializer = Class.forName("UC");
            Object instance = initializer.getField("d").get(null);
            initializer.getMethod("c", boolean.class).invoke(instance, false);
        }
        Object profile = manager.getMethod("b").invoke(null);
        if (profile == null || (Boolean) profile.getClass().getMethod("i").invoke(profile)
                || profile.getClass().getField("b").getLong(profile) == 0)
            throw new IllegalStateException("regular_profile_unavailable");
        return profile;
    }

    private static String chromiumPartitionSite(String siteUrl) {
        try {
            Class<?> utilities = Class.forName("On2");
            String registry = (String) utilities.getMethod("a", String.class, boolean.class)
                    .invoke(null, siteUrl, true);
            if (registry == null || registry.isEmpty()) return null;
            return "https://" + registry;
        } catch (Exception ignored) {
            return null;
        }
    }

    /** Smali calls only for dedicated fetchers; this method never logs or persists cookies. */
    public static void onNativeCookies(Object fetcher, Object[] nativeCookies) {
        final Pending pending;
        synchronized (PENDING) { pending = PENDING.remove(fetcher); }
        if (pending == null || pending.canceled) return;
        final ArrayList<CredentialCookiePolicy.Cookie> selected = new ArrayList<CredentialCookiePolicy.Cookie>();
        String failure = null;
        String diagnostic = null;
        try {
            if (nativeCookies == null) throw new CookieReadFailure("native_cookie_array_missing");
            Field name = null, value = null, domain = null, path = null, secure = null, httpOnly = null, partition = null;
            int characters = 0;
            String expectedPartitionSite = null;
            boolean partitionSiteResolved = false;
            for (Object cookie : nativeCookies) {
                if (pending.canceled) return;
                if (cookie == null) continue;
                if (name == null) {
                    Class<?> type = cookie.getClass();
                    if (!"org.chromium.chrome.browser.cookies.CanonicalCookie".equals(type.getName()))
                        throw new CookieReadFailure("native_cookie_schema_mismatch");
                    name = type.getField("a"); value = type.getField("b"); domain = type.getField("c");
                    path = type.getField("d"); secure = type.getField("i"); httpOnly = type.getField("j");
                    partition = type.getField("m");
                }
                String n = (String) name.get(cookie), d = (String) domain.get(cookie), p = (String) path.get(cookie);
                String pk = (String) partition.get(cookie);
                if (pk != null && !pk.isEmpty() && !partitionSiteResolved) {
                    expectedPartitionSite = chromiumPartitionSite(pending.request.siteUrl);
                    partitionSiteResolved = true;
                }
                boolean allowed = pending.includeSiteCookies
                        ? CredentialCookiePolicy.allowsSite(pending.request, n, d, p, pk, expectedPartitionSite)
                        : CredentialCookiePolicy.allows(pending.request, n, d, p, pk, expectedPartitionSite);
                if (!allowed) continue;
                String v = (String) value.get(cookie);
                if (v == null) throw new CookieReadFailure("native_cookie_value_missing");
                if (v.length() > 16384) throw new CookieReadFailure("native_cookie_value_too_large");
                if (selected.size() >= CredentialCookiePolicy.MAX_COOKIES) throw new CookieReadFailure("native_cookie_count_exceeded");
                if (v.isEmpty() || v.indexOf(';') >= 0 || v.indexOf('\r') >= 0 || v.indexOf('\n') >= 0 || v.indexOf(0) >= 0) continue;
                characters += n.length() + v.length() + d.length() + p.length();
                if (characters > 65536) throw new CookieReadFailure("native_cookie_payload_too_large");
                selected.add(new CredentialCookiePolicy.Cookie(n, v, d, p, secure.getBoolean(cookie), httpOnly.getBoolean(cookie)));
            }
        } catch (Exception error) {
            if (error instanceof CookieReadFailure) diagnostic = error.getMessage();
            else if (error instanceof NoSuchFieldException) diagnostic = "native_cookie_field_missing";
            else if (error instanceof IllegalAccessException || error instanceof SecurityException) diagnostic = "native_cookie_field_access_denied";
            else if (error instanceof IllegalArgumentException || error instanceof ClassCastException) diagnostic = "native_cookie_field_type_invalid";
            else diagnostic = "native_cookie_projection_failed";
            failure = "cookie_read_failed";
            selected.clear();
        }
        final String error = failure;
        final String cause = diagnostic;
        MAIN.post(new Runnable() {
            @Override public void run() {
                if (pending.canceled) { selected.clear(); return; }
                if (error != null) {
                    pending.listener.onDiagnostic(cause);
                    pending.listener.onError(error);
                }
                else pending.listener.onCookies(selected);
                selected.clear();
            }
        });
    }

    private static final class CookieReadFailure extends RuntimeException {
        CookieReadFailure(String code) { super(code); }
    }
}
