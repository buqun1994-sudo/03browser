package com.ninepointnine.browser;

/** Exact Android package names allowed to use the v2 login flow. */
final class MusicCredentialCaller {
    static boolean allowed(String creator) {
        return MusicCallerConfig.DEBUG_PACKAGE.equals(creator)
                || MusicCallerConfig.RELEASE_PACKAGE.equals(creator);
    }
}
