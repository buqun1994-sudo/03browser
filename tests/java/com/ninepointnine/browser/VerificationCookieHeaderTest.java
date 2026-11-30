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
        System.out.println("PASS 6 verification header checks; synthetic values only");
    }
    private static void same(String expected, String actual) {
        if (!java.util.Objects.equals(expected, actual)) throw new AssertionError("verification result mismatch");
    }
}
