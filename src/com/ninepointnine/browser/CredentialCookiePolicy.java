package com.ninepointnine.browser;

import java.net.URI;
import java.net.URISyntaxException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/** Pure request validation and RFC 6265 host/path matching; contains no store access. */
public final class CredentialCookiePolicy {
    public static final int MAX_NAMES = 32;
    public static final int MAX_COOKIES = 128;
    private CredentialCookiePolicy() {}

    public static final class Request {
        public final String siteUrl;
        public final String host;
        public final String path;
        public final String requestId;
        public final List<String> names;
        private final Set<String> nameSet;
        private Request(String url, String host, String path, String id, Set<String> names) {
            this.siteUrl = url;
            this.host = host;
            this.path = path;
            this.requestId = id;
            this.nameSet = Collections.unmodifiableSet(names);
            this.names = Collections.unmodifiableList(new ArrayList<String>(names));
        }
    }

    public static final class Cookie {
        public final String name, value, domain, path;
        public final boolean secure, httpOnly;
        public Cookie(String name, String value, String domain, String path,
                      boolean secure, boolean httpOnly) {
            this.name = name;
            this.value = value;
            this.domain = domain;
            this.path = path;
            this.secure = secure;
            this.httpOnly = httpOnly;
        }
    }

    static final class ValidationFailure extends IllegalArgumentException {
        ValidationFailure(String code) { super(code); }
    }

    public static Request validate(String siteUrl, Collection<?> requestedNames, String requestId) {
        if (siteUrl == null) throw new ValidationFailure("url_missing");
        if (siteUrl.isEmpty()) throw new ValidationFailure("url_empty");
        if (siteUrl.length() > 4096) throw new ValidationFailure("url_too_long");
        if (hasControl(siteUrl)) throw new ValidationFailure("url_control_character");
        final URI uri;
        try { uri = new URI(siteUrl); }
        catch (URISyntaxException e) { throw new ValidationFailure("url_parse_failed"); }
        String host = uri.getHost();
        if (!"https".equalsIgnoreCase(uri.getScheme())) throw new ValidationFailure("url_scheme_invalid");
        if (uri.isOpaque()) throw new ValidationFailure("url_opaque");
        if (host == null || host.isEmpty()) throw new ValidationFailure("url_host_missing");
        if (uri.getRawUserInfo() != null) throw new ValidationFailure("url_credentials_present");
        if (uri.getRawFragment() != null) throw new ValidationFailure("url_fragment_present");
        if (uri.getPort() == 0 || uri.getPort() > 65535) throw new ValidationFailure("url_port_invalid");
        if (host.endsWith(".") || host.indexOf('*') >= 0) throw new ValidationFailure("url_host_invalid");
        host = host.toLowerCase(Locale.US);
        if (requestedNames == null) throw new ValidationFailure("cookie_names_missing");
        if (requestedNames.isEmpty()) throw new ValidationFailure("cookie_names_empty");
        if (requestedNames.size() > MAX_NAMES) throw new ValidationFailure("cookie_names_too_many");
        LinkedHashSet<String> names = new LinkedHashSet<String>();
        for (Object item : requestedNames) {
            if (item == null) throw new ValidationFailure("cookie_name_null");
            if (!(item instanceof String)) throw new ValidationFailure("cookie_name_wrong_type");
            if (!validName((String) item)) throw new ValidationFailure("cookie_name_invalid");
            names.add((String) item);
        }
        if (requestId == null) throw new ValidationFailure("request_id_missing");
        if (requestId.isEmpty()) throw new ValidationFailure("request_id_empty");
        if (requestId.length() > 128) throw new ValidationFailure("request_id_too_long");
        if (hasControl(requestId)) throw new ValidationFailure("request_id_control_character");
        String path = uri.getRawPath();
        if (path == null || path.isEmpty()) path = "/";
        return new Request(uri.toASCIIString(), host, path, requestId, names);
    }

    private static boolean validName(String name) {
        if (name == null || name.isEmpty() || name.length() > 128) return false;
        for (int i = 0; i < name.length(); i++) {
            char c = name.charAt(i);
            if (c <= 32 || c >= 127 || "()<>@,;:\\ \"/[]?={}*".indexOf(c) >= 0) return false;
        }
        return true;
    }

    private static boolean hasControl(String s) {
        for (int i = 0; i < s.length(); i++)
            if (s.charAt(i) < 32 || s.charAt(i) == 127) return true;
        return false;
    }

    public static boolean domainMatches(String host, String domain) {
        if (host == null || domain == null || domain.isEmpty()) return false;
        host = host.toLowerCase(Locale.US);
        String d = domain.toLowerCase(Locale.US);
        boolean domainCookie = d.charAt(0) == '.';
        if (domainCookie) d = d.substring(1);
        if (d.isEmpty() || d.charAt(0) == '.' || d.endsWith(".") || hasControl(d)) return false;
        if (host.equals(d)) return true;
        if (!domainCookie || isIp(host)) return false;
        return host.endsWith("." + d);
    }

    private static boolean isIp(String host) {
        if (host.indexOf(':') >= 0) return true;
        for (int i = 0; i < host.length(); i++) {
            char c = host.charAt(i);
            if ((c < '0' || c > '9') && c != '.') return false;
        }
        return true;
    }

    public static boolean pathMatches(String requestPath, String cookiePath) {
        if (requestPath == null || cookiePath == null || !cookiePath.startsWith("/")) return false;
        if (requestPath.equals(cookiePath)) return true;
        if (!requestPath.startsWith(cookiePath)) return false;
        return cookiePath.endsWith("/") ||
                (requestPath.length() > cookiePath.length() && requestPath.charAt(cookiePath.length()) == '/');
    }

    public static boolean allows(Request request, String name, String domain, String path,
                                 String partitionKey) {
        return allows(request, name, domain, path, partitionKey, null);
    }

    /** Variant used by the native bridge after resolving Chromium's PSL site. */
    public static boolean allows(Request request, String name, String domain, String path,
                                 String partitionKey, String expectedPartitionSite) {
        return request.nameSet.contains(name) && allowsSite(request, name, domain, path, partitionKey, expectedPartitionSite);
    }

    /** An isolated session may return the HTTP cookie header for its one requested site. */
    static boolean allowsSite(Request request, String name, String domain, String path,
                              String partitionKey, String expectedPartitionSite) {
        return validName(name) && domainMatches(request.host, domain) && pathMatches(request.path, path)
                && partitionMatches(request, partitionKey, expectedPartitionSite);
    }

    /**
     * Cromite serializes its all-cookie partition as a schemeful top-level site.
     * The bridge supplies the exact PSL-derived site when Chromium's URL utility
     * is available; the pure fallback permits only the requested host itself.
     */
    public static boolean partitionMatches(Request request, String partitionKey) {
        return partitionMatches(request, partitionKey, null);
    }

    public static boolean partitionMatches(Request request, String partitionKey,
                                           String expectedPartitionSite) {
        if (partitionKey == null || partitionKey.isEmpty()) return true;
        final URI partition;
        try { partition = new URI(partitionKey); }
        catch (URISyntaxException e) { return false; }
        String partitionHost = partition.getHost();
        String rawPath = partition.getRawPath();
        if (!"https".equalsIgnoreCase(partition.getScheme()) || partitionHost == null
                || partitionHost.isEmpty() || partition.isOpaque()
                || partition.getRawUserInfo() != null || partition.getRawFragment() != null
                || partition.getRawQuery() != null
                || (rawPath != null && !rawPath.isEmpty() && !"/".equals(rawPath))
                || partition.getPort() == 0 || partition.getPort() > 65535
                || hasControl(partitionKey)) return false;
        partitionHost = partitionHost.toLowerCase(Locale.US);
        String expectedHost = request.host;
        int expectedPort = 443;
        if (expectedPartitionSite != null && !expectedPartitionSite.isEmpty()) {
            try {
                URI expected = new URI(expectedPartitionSite);
                if (!"https".equalsIgnoreCase(expected.getScheme()) || expected.getHost() == null
                        || expected.getRawUserInfo() != null || expected.getRawFragment() != null
                        || expected.getRawQuery() != null || expected.isOpaque()) return false;
                expectedHost = expected.getHost().toLowerCase(Locale.US);
                expectedPort = effectivePort(expected.getPort());
            } catch (URISyntaxException e) { return false; }
        }
        return partitionHost.equals(expectedHost)
                && effectivePort(partition.getPort()) == expectedPort;
    }

    private static int effectivePort(int port) { return port < 0 ? 443 : port; }

    private static int effectivePort(String siteUrl) {
        try { return effectivePort(new URI(siteUrl).getPort()); }
        catch (URISyntaxException e) { return -1; }
    }

    public static List<Cookie> filter(Request request, Collection<Cookie> cookies) {
        ArrayList<Cookie> selected = new ArrayList<Cookie>();
        for (Cookie cookie : cookies) {
            if (cookie != null && allows(request, cookie.name, cookie.domain, cookie.path, "")) {
                if (selected.size() >= MAX_COOKIES) throw new IllegalArgumentException("result_too_large");
                selected.add(cookie);
            }
        }
        return selected;
    }
}
