package com.ninepointnine.browser;

/** Tests the production bar reuse rule against real lifecycle identity transitions. */
public final class CredentialLoginBarStateTest {
    private static int checks;
    public static void main(String[] args) {
        Object activity = new Object(), root = new Object(), page = new Object();
        ok(CredentialLoginBarState.isAttached(activity, activity, root, page, page, root, root, root),
                "same live content with both attached buttons can reuse one bar");
        ok(!CredentialLoginBarState.isAttached(activity, activity, root, page, page, root, null, root),
                "completion removed by closing tab must be rebuilt");
        ok(!CredentialLoginBarState.isAttached(activity, activity, root, page, page, root, root, null),
                "cancel removed by Chrome cannot leave only half the bar");
        Object oldRoot = new Object(), oldPage = new Object();
        ok(!CredentialLoginBarState.isAttached(activity, activity, root, page, oldPage, root, oldRoot, oldRoot),
                "same Activity with replacement content cannot reuse buttons on old root");
        ok(!CredentialLoginBarState.isAttached(activity, activity, root, page, page, oldRoot, root, root),
                "removed page margin owner cannot be reused");
        ok(!CredentialLoginBarState.isAttached(activity, new Object(), root, page, page, root, root, root),
                "recreated Chrome requires fresh bar");
        ok(!CredentialLoginBarState.isAttached(activity, activity, root, page, null, root, root, root),
                "owner change that cleared margin state requires rebuilding");
        ok(!CredentialLoginBarState.isAttached(activity, activity, null, null, null, null, null, null),
                "cold content not ready is retried rather than treated as attached");
        ok(!CredentialLoginBarState.isAttached(null, null, root, page, page, root, root, root),
                "missing Activity cannot reuse detached controls");
        System.out.println("PASS " + checks + " warm browser/content replacement checks; no device accessed");
    }
    private static void ok(boolean value, String reason) { checks++; if (!value) throw new AssertionError(reason); }
}
