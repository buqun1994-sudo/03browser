package com.ninepointnine.browser;

/** Identity check used by the real browser bar when Chrome replaces content during tab changes. */
final class CredentialLoginBarState {
    static boolean isAttached(Object activity, Object previousActivity, Object root,
            Object page, Object previousPage, Object pageParent, Object completionParent, Object cancelParent) {
        return activity != null && activity == previousActivity && root != null && page != null
                && page == previousPage && pageParent == root && completionParent == root && cancelParent == root;
    }
    private CredentialLoginBarState() {}
}
