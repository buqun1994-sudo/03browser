package com.ninepointnine.browser;

import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.StringJoiner;

/** Select only the declared names from the verification WebView's HTTPS cookie header. */
final class VerificationCookieHeader {
    private VerificationCookieHeader() {}

    static Map<String, String> parse(String header, Collection<String> names) {
        Map<String, String> found = new LinkedHashMap<>();
        if (header == null || header.length() > 65536) return found;
        for (String segment : header.split(";")) {
            int equals = segment.indexOf('=');
            if (equals <= 0) continue;
            String name = segment.substring(0, equals).trim();
            if (!names.contains(name) || found.containsKey(name)) continue;
            String value = segment.substring(equals + 1).trim();
            if (value.isEmpty() || value.length() > 16384) continue;
            boolean safe = true;
            for (int i = 0; i < value.length(); i++) {
                char c = value.charAt(i);
                if (c < 33 || c >= 127 || c == ';') { safe = false; break; }
            }
            if (safe) found.put(name, value);
        }
        return found;
    }

    static String select(String header, Collection<String> names, boolean anyRequired) {
        Map<String, String> found = parse(header, names);
        if (found.isEmpty() || (!anyRequired && !found.keySet().containsAll(names))) return null;
        StringJoiner selected = new StringJoiner("; ");
        for (Map.Entry<String, String> pair : found.entrySet()) selected.add(pair.getKey() + "=" + pair.getValue());
        return selected.toString();
    }
}
