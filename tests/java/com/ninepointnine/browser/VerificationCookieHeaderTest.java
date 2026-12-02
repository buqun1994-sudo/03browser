package com.ninepointnine.browser;

import java.util.Arrays;
import java.util.List;

public final class VerificationCookieHeaderTest {
    public static void main(String[] args) {
        List<String> names = Arrays.asList("fixture", "alternative");
        same("alternative=abc==", VerificationCookieHeader.select("unrelated=raw; alternative=abc==; unrelated2=raw", names, true));
        same(null, VerificationCookieHeader.select("unrelated=value; fixture=", names, true));
        same(null, VerificationCookieHeader.select("fixture=one", names, false));
        same("fixture=one; alternative=two", VerificationCookieHeader.select("fixture=one; fixture=duplicate; alternative=two", names, false));
        same(null, VerificationCookieHeader.select("fixture=value\r\nnew", names, true));
        same(null, VerificationCookieHeader.select(null, names, true));
        same("verification_cookie_header_missing", VerificationCookieHeader.inspect(null, names, true).failure);
        same("verification_cookie_header_empty", VerificationCookieHeader.inspect("", names, true).failure);
        same("verification_cookie_no_required_names", VerificationCookieHeader.inspect("unrelated=value", names, true).failure);
        same("verification_cookie_required_name_missing", VerificationCookieHeader.inspect("fixture=one", names, false).failure);
        same("verification_cookie_value_empty", VerificationCookieHeader.inspect("fixture=", names, true).failure);
        same("verification_cookie_value_invalid", VerificationCookieHeader.inspect("fixture=a\nb", names, true).failure);
        same("verification_cookie_assignment_missing", VerificationCookieHeader.inspect("fixture", names, true).failure);
        System.out.println("PASS 13 verification header checks; synthetic values only");
    }
    private static void same(String expected, String actual) {
        if (!java.util.Objects.equals(expected, actual)) throw new AssertionError("verification result mismatch");
    }
}
