package com.ninepointnine.browser;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/** Synthetic values only; JVM executable without Android or a cookie store. */
public final class CredentialCookiePolicyTest {
    private static int checks;
    public static void main(String[] args) {
        CredentialCookiePolicy.Request request = CredentialCookiePolicy.validate(
                "https://Music.Example.com/account/profile?lang=zh", Arrays.asList("sid", "session"), "test-request-1");
        ok(request.host.equals("music.example.com"), "canonical host");
        ok(CredentialCookiePolicy.domainMatches(request.host, "music.example.com"), "host cookie exact");
        ok(!CredentialCookiePolicy.domainMatches("sub.music.example.com", "music.example.com"), "host cookie not inherited");
        ok(CredentialCookiePolicy.domainMatches(request.host, ".example.com"), "domain cookie parent");
        ok(CredentialCookiePolicy.domainMatches("example.com", ".example.com"), "domain cookie base host");
        ok(!CredentialCookiePolicy.domainMatches("evil-example.com", ".example.com"), "domain label boundary");
        ok(!CredentialCookiePolicy.domainMatches("example.com.evil.test", ".example.com"), "suffix attack");
        ok(!CredentialCookiePolicy.domainMatches("other.example.net", ".example.com"), "unrelated domain");
        ok(!CredentialCookiePolicy.domainMatches("127.0.0.1", ".0.0.1"), "IP domain suffix rejected");
        ok(CredentialCookiePolicy.domainMatches("127.0.0.1", "127.0.0.1"), "IP exact");
        ok(!CredentialCookiePolicy.domainMatches(request.host, "..example.com"), "double dot rejected");
        ok(CredentialCookiePolicy.pathMatches("/account/profile", "/account"), "cookie ancestor path");
        ok(CredentialCookiePolicy.pathMatches("/account/profile", "/"), "cookie root path");
        ok(CredentialCookiePolicy.pathMatches("/account/", "/account/"), "exact path");
        ok(!CredentialCookiePolicy.pathMatches("/accounting", "/account"), "path segment boundary");
        ok(!CredentialCookiePolicy.pathMatches("/account%2fprofile", "/account/"), "encoded slash not broadened");
        ok(!CredentialCookiePolicy.pathMatches("/account", "/Account"), "path case sensitivity");
        ok(CredentialCookiePolicy.allows(request, "sid", ".example.com", "/", ""), "requested name allowed");
        ok(CredentialCookiePolicy.allows(request, "sid", ".example.com", "/", "https://music.example.com"), "same host partition allowed");
        ok(!CredentialCookiePolicy.allows(request, "sid", ".example.com", "/", "https://example.com"), "unresolved ancestor partition rejected");
        ok(CredentialCookiePolicy.allows(request, "sid", ".example.com", "/", "https://example.com", "https://example.com"), "PSL ancestor partition allowed");
        ok(!CredentialCookiePolicy.allows(request, "sid", ".example.com", "/", "https://com"), "single label partition rejected");
        ok(!CredentialCookiePolicy.allows(request, "sid", ".example.com", "/", "https://evil-example.com"), "partition suffix attack rejected");
        ok(!CredentialCookiePolicy.allows(request, "sid", ".example.com", "/", "http://example.com"), "non-HTTPS partition rejected");
        ok(!CredentialCookiePolicy.allows(request, "sid", ".example.com", "/", "https://other.example"), "cross-site partition rejected");
        ok(!CredentialCookiePolicy.allows(request, "sid", ".example.com", "/", "https://example.com:444"), "partition port mismatch rejected");
        ok(!CredentialCookiePolicy.allows(request, "sid", ".example.com", "/", "https://example.com.evil"), "partition host suffix rejected");
        ok(!CredentialCookiePolicy.allows(request, "sid", ".example.com", "/", "https://user@example.com"), "partition userinfo rejected");
        ok(!CredentialCookiePolicy.allows(request, "sid", ".example.com", "/", "https://example.com/path"), "partition path rejected");
        ok(!CredentialCookiePolicy.allows(request, "sid", ".example.com", "/", "https://example.com/?x=1"), "partition query rejected");
        CredentialCookiePolicy.Request nonDefaultPort = CredentialCookiePolicy.validate(
                "https://music.example.com:8443/account", Arrays.asList("sid"), "port-request");
        ok(CredentialCookiePolicy.allows(nonDefaultPort, "sid", ".example.com", "/", "https://music.example.com"), "partition site ignores request port");
        ok(!CredentialCookiePolicy.allows(nonDefaultPort, "sid", ".example.com", "/", "https://music.example.com:8443"), "partition explicit port rejected");
        ok(!CredentialCookiePolicy.allows(request, "SID", ".example.com", "/", ""), "name case sensitivity");
        ok(!CredentialCookiePolicy.allows(request, "unrequested", ".example.com", "/", ""), "no all cookie export");
        List<CredentialCookiePolicy.Cookie> fixture = Arrays.asList(
                c("sid", "music.example.com", "/", true), c("sid", ".example.com", "/account", false),
                c("session", ".example.com", "/", true), c("unrequested", ".example.com", "/", true),
                c("sid", "other.example.com", "/", true), c("sid", ".example.com", "/admin", true));
        List<CredentialCookiePolicy.Cookie> selected = CredentialCookiePolicy.filter(request, fixture);
        ok(selected.size() == 3, "exact requested subset");
        ok(selected.get(0).httpOnly, "HttpOnly survives filtering");
        ok(selected.get(1).path.equals("/account"), "same name variants retained");
        ok(CredentialCookiePolicy.filter(CredentialCookiePolicy.validate("https://none.test/", Arrays.asList("sid"), "none"), fixture).isEmpty(), "no cross site fallback");
        reject(null, Arrays.asList("sid"), "id", "null URL");
        reject("http://example.com/", Arrays.asList("sid"), "id", "HTTP rejected");
        reject("https://user:pass@example.com/", Arrays.asList("sid"), "id", "userinfo rejected");
        reject("https://example.com/#fragment", Arrays.asList("sid"), "id", "fragment rejected");
        reject("https://example.com:70000/", Arrays.asList("sid"), "id", "bad port rejected");
        reject("https://example.com:0/", Arrays.asList("sid"), "id", "zero port rejected");
        reject("https://example.com./", Arrays.asList("sid"), "id", "trailing dot rejected");
        reject("https://example.com/", Collections.emptyList(), "id", "empty names rejected");
        reject("https://example.com/", null, "id", "missing names rejected");
        reject("https://example.com/", Arrays.asList("*"), "id", "wildcard rejected");
        reject("https://example.com/", Arrays.asList("sid; other"), "id", "header separator rejected");
        reject("https://example.com/", Arrays.asList(7), "id", "non string rejected");
        reject("https://example.com/", Arrays.asList("sid"), "", "missing request id rejected");
        reject("https://example.com/", Arrays.asList("sid"), "id\nsecret", "control id rejected");
        ok(CredentialCookiePolicy.validate("https://xn--fsqu00a.xn--0zwm56d/", Arrays.asList("sid", "sid"), "id").names.size() == 1, "IDN ASCII and name dedup");
        ArrayList<String> tooManyNames = new ArrayList<String>();
        for (int i = 0; i < 33; i++) tooManyNames.add("cookie" + i);
        reject("https://example.com/", tooManyNames, "id", "name count bound");
        ArrayList<CredentialCookiePolicy.Cookie> huge = new ArrayList<CredentialCookiePolicy.Cookie>();
        for (int i = 0; i < 129; i++) huge.add(c("sid", ".example.com", "/", true));
        boolean bounded = false;
        try { CredentialCookiePolicy.filter(request, huge); }
        catch (IllegalArgumentException expected) { bounded = true; }
        ok(bounded, "cookie count bound");
        System.out.println("PASS " + checks + " synthetic credential filter checks; no real cookie store accessed");
    }
    private static CredentialCookiePolicy.Cookie c(String name, String domain, String path, boolean httpOnly) {
        return new CredentialCookiePolicy.Cookie(name, "synthetic-value", domain, path, true, httpOnly);
    }
    private static void ok(boolean value, String label) {
        checks++;
        if (!value) throw new AssertionError(label);
    }
    private static void reject(String url, List<?> names, String id, String label) {
        boolean rejected = false;
        try { CredentialCookiePolicy.validate(url, names, id); }
        catch (IllegalArgumentException expected) { rejected = true; }
        ok(rejected, label);
    }
}
