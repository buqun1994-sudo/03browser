package com.ninepointnine.browser;

import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.StringJoiner;

/** Select only the declared names from the verification WebView's HTTPS cookie header. */
final class VerificationCookieHeader {
    private VerificationCookieHeader() {}

    static final class Selection {
        final String header, failure;
        Selection(String header, String failure) { this.header = header; this.failure = failure; }
    }

    private static final class Parsed {
        final Map<String, String> found = new LinkedHashMap<>();
        String failure;

        void reject(String reason) {
            if (failure == null) failure = reason;
        }
    }

    private static Parsed read(String header, Collection<String> names) {
        Parsed parsed = new Parsed();
        if (header == null) { parsed.reject("verification_cookie_header_missing"); return parsed; }
        if (header.isEmpty()) { parsed.reject("verification_cookie_header_empty"); return parsed; }
        if (header.length() > 65536) { parsed.reject("verification_cookie_header_too_large"); return parsed; }
        for (String segment : header.split(";")) {
            int equals = segment.indexOf('=');
            if (equals <= 0) {
                if (names.contains(segment.trim())) parsed.reject("verification_cookie_assignment_missing");
                continue;
            }
            String name = segment.substring(0, equals).trim();
            if (!names.contains(name) || parsed.found.containsKey(name)) continue;
            String value = segment.substring(equals + 1).trim();
            if (value.isEmpty()) { parsed.reject("verification_cookie_value_empty"); continue; }
            if (value.length() > 16384) { parsed.reject("verification_cookie_value_too_large"); continue; }
            boolean safe = true;
            for (int i = 0; i < value.length(); i++) {
                char c = value.charAt(i);
                if (c < 33 || c >= 127 || c == ';') { safe = false; break; }
            }
            if (safe) parsed.found.put(name, value);
            else parsed.reject("verification_cookie_value_invalid");
        }
        return parsed;
    }

    static Map<String, String> parse(String header, Collection<String> names) { return read(header, names).found; }

    static Selection inspect(String header, Collection<String> names, boolean anyRequired) {
        Parsed parsed = read(header, names);
        Map<String, String> found = parsed.found;
        if (found.isEmpty() || (!anyRequired && !found.keySet().containsAll(names))) {
            String missing = found.isEmpty() ? "verification_cookie_no_required_names" : "verification_cookie_required_name_missing";
            return new Selection(null, parsed.failure == null ? missing : parsed.failure);
        }
        StringJoiner selected = new StringJoiner("; ");
        for (Map.Entry<String, String> pair : found.entrySet()) selected.add(pair.getKey() + "=" + pair.getValue());
        return new Selection(selected.toString(), null);
    }

    static String select(String header, Collection<String> names, boolean anyRequired) {
        return inspect(header, names, anyRequired).header;
    }
}
