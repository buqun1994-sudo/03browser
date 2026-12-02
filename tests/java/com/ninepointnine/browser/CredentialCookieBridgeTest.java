package com.ninepointnine.browser;

import android.os.Handler;
import java.util.Arrays;
import java.util.List;
import org.chromium.chrome.browser.cookies.CanonicalCookie;
import org.chromium.chrome.browser.cookies.CookiesFetcher;
import org.chromium.chrome.browser.profiles.ProfileManager;

/** Tests the actual adapter with synthetic Android/native API stand-ins only. */
public final class CredentialCookieBridgeTest {
    private static int checks;
    private static final class Reply implements CredentialCookieBridge.Listener {
        int deliveries, count; boolean httpOnly; String error;
        @Override public void onCookies(List<CredentialCookiePolicy.Cookie> cookies) {
            deliveries++; count = cookies.size();
            if (!cookies.isEmpty()) httpOnly = cookies.get(0).httpOnly;
        }
        String cause;
        @Override public void onError(String code) { error = code; }
        @Override public void onDiagnostic(String code) { cause = code; }
    }
    public static void main(String[] args) throws Exception {
        CredentialCookiePolicy.Request music = r("https://music.example.com/account", "sid");
        Reply first = new Reply();
        CredentialCookieBridge.fetch(music, first);
        ok(ProfileManager.b, "cold startup calls no UI initializer");
        ok(Class.forName("UC").getField("initializations").getInt(null) == 1, "initializes once");
        Object firstFetcher = newest();
        Object[] mixed = { c("sid", ".example.com", "/", ""), c("other", ".example.com", "/", ""),
                c("sid", "other.example.com", "/", ""), c("sid", ".example.com", "/admin", ""),
                c("sid", ".example.com", "/", "https://other.test"),
                c("sid", ".example.com", "/", "https://example.com") };
        CredentialCookieBridge.onNativeCookies(firstFetcher, mixed);
        ok(first.deliveries == 0, "result delayed to main thread");
        Handler.drain();
        ok(first.deliveries == 1 && first.count == 2 && first.httpOnly, "filtered HttpOnly and same-site partition reach caller");

        Reply uk = new Reply();
        CredentialCookieBridge.fetch(r("https://music.example.co.uk/account", "sid"), uk);
        Object ukFetcher = newest();
        CredentialCookieBridge.onNativeCookies(ukFetcher, new Object[]{
                c("sid", ".example.co.uk", "/", "https://example.co.uk"),
                c("sid", ".example.co.uk", "/", "https://co.uk")});
        Handler.drain();
        ok(uk.deliveries == 1 && uk.count == 1, "PSL multi-label registrable site selected");

        Reply privateRegistry = new Reply();
        CredentialCookieBridge.fetch(r("https://tenant.blogspot.com/account", "sid"), privateRegistry);
        Object privateFetcher = newest();
        CredentialCookieBridge.onNativeCookies(privateFetcher, new Object[]{
                c("sid", ".tenant.blogspot.com", "/", "https://tenant.blogspot.com"),
                c("sid", ".tenant.blogspot.com", "/", "https://blogspot.com")});
        Handler.drain();
        ok(privateRegistry.deliveries == 1 && privateRegistry.count == 1, "private registry site remains tenant scoped");
        CredentialCookieBridge.onNativeCookies(firstFetcher, mixed);
        Handler.drain();
        ok(first.deliveries == 1, "callback at most once");

        Reply canceled = new Reply();
        CredentialCookieBridge.Handle cancel = CredentialCookieBridge.fetch(music, canceled);
        Object cancelFetcher = newest();
        cancel.cancel();
        CredentialCookieBridge.onNativeCookies(cancelFetcher, mixed);
        Handler.drain();
        ok(canceled.deliveries == 0 && canceled.error == null, "canceled fetch ignores native callback");

        Reply delayed = new Reply();
        CredentialCookieBridge.Handle late = CredentialCookieBridge.fetch(music, delayed);
        CredentialCookieBridge.onNativeCookies(newest(), mixed);
        late.cancel();
        Handler.drain();
        ok(delayed.deliveries == 0, "cancel between native and UI drops projection");

        Reply a = new Reply(), b = new Reply();
        CredentialCookieBridge.fetch(music, a); Object fa = newest();
        CredentialCookieBridge.fetch(r("https://other.test/", "session"), b); Object fb = newest();
        CredentialCookieBridge.onNativeCookies(fb, new Object[]{c("session", "other.test", "/", "")});
        Handler.drain();
        ok(a.deliveries == 0 && b.deliveries == 1 && b.count == 1, "concurrent requests are fetcher scoped");
        CredentialCookieBridge.onNativeCookies(fa, mixed); Handler.drain();
        ok(a.deliveries == 1 && a.count == 2, "first concurrent request remains isolated");
        ok(Class.forName("UC").getField("initializations").getInt(null) == 1, "warm request reuses profile");

        Reply nullArray = new Reply(); CredentialCookieBridge.fetch(music, nullArray);
        CredentialCookieBridge.onNativeCookies(newest(), null); Handler.drain();
        ok(nullArray.deliveries == 0 && "cookie_read_failed".equals(nullArray.error)
                && "native_cookie_array_missing".equals(nullArray.cause), "null native result returns a distinct cause");
        Reply badSchema = new Reply(); CredentialCookieBridge.fetch(music, badSchema);
        CredentialCookieBridge.onNativeCookies(newest(), new Object[]{new Object()}); Handler.drain();
        ok(badSchema.deliveries == 0 && "cookie_read_failed".equals(badSchema.error)
                && "native_cookie_schema_mismatch".equals(badSchema.cause), "unknown native schema fails closed with a distinct cause");
        Reply oversize = new Reply(); CredentialCookieBridge.fetch(music, oversize);
        CanonicalCookie huge = c("sid", ".example.com", "/", "");
        char[] chars = new char[16385]; Arrays.fill(chars, 'x'); huge.b = new String(chars);
        CredentialCookieBridge.onNativeCookies(newest(), new Object[]{huge}); Handler.drain();
        ok(oversize.deliveries == 0 && "cookie_read_failed".equals(oversize.error)
                && "native_cookie_value_too_large".equals(oversize.cause), "oversized credentials never partially delivered");
        org.chromium.chrome.browser.profiles.Profile ephemeral = new org.chromium.chrome.browser.profiles.Profile();
        ok(!CredentialCookieBridge.isEphemeralProfile(ephemeral), "normal profile cannot serve a temporary request");
        ephemeral.incognito = true;
        ephemeral.a = new org.chromium.chrome.browser.profiles.Profile.OtrId("CCT:Incognito");
        ok(!CredentialCookieBridge.isEphemeralProfile(ephemeral), "other private profile cannot serve a temporary request");
        ephemeral.a = new org.chromium.chrome.browser.profiles.Profile.OtrId("CCT:Ephemeral:fixture");
        Reply temporary = new Reply();
        CredentialCookieBridge.fetchTemporary(music, ephemeral, true, temporary);
        CredentialCookieBridge.onNativeCookies(newest(), mixed);
        Handler.drain();
        ok(temporary.deliveries == 1 && temporary.count == 3, "temporary request keeps only its own site's path and partition");
        ProfileManager.profile.incognito = true;
        ok(fetchRejected(music), "incognito profile rejected");
        ProfileManager.profile.incognito = false;
        ProfileManager.profile.b = 0;
        ok(fetchRejected(music), "destroyed native profile rejected");
        System.out.println("PASS " + checks + " synthetic callback/profile checks; no real native library or cookie store accessed");
    }
    private static boolean fetchRejected(CredentialCookiePolicy.Request request) {
        try { CredentialCookieBridge.fetch(request, new Reply()); return false; }
        catch (Exception expected) { return true; }
    }
    private static Object newest() { return CookiesFetcher.instances.get(CookiesFetcher.instances.size() - 1); }
    private static CredentialCookiePolicy.Request r(String url, String name) {
        return CredentialCookiePolicy.validate(url, Arrays.asList(name), "synthetic-request");
    }
    private static CanonicalCookie c(String name, String domain, String path, String partition) {
        return new CanonicalCookie(name, domain, path, partition);
    }
    private static void ok(boolean value, String label) { checks++; if (!value) throw new AssertionError(label); }
}
