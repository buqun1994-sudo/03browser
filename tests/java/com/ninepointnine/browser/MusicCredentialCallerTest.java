package com.ninepointnine.browser;

/** Regression: accept both current 03 Music packages without depending on APK signing keys. */
public final class MusicCredentialCallerTest {
    private static final String TEST = "com.ninepointnine.music.test";
    private static final String RELEASE = "com.ninepointnine.music";

    public static void main(String[] args) {
        check(MusicCredentialCaller.allowed(TEST), "the exact test package is accepted");
        check(MusicCredentialCaller.allowed(RELEASE), "the exact release package is accepted");
        String[] rejected = {null, "", "dev.egoist.music", RELEASE + ".debug", TEST + ".other"};
        for (String creator : rejected) {
            check(!MusicCredentialCaller.allowed(creator), "unexpectedly accepted: " + creator);
        }
        System.out.println("PASS " + (2 + rejected.length) + " v2 music package checks");
    }

    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }
}
