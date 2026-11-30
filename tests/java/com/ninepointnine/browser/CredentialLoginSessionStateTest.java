package com.ninepointnine.browser;

import java.util.Arrays;
import java.util.Collections;

/** Real no-display session state with synthetic name sets; no Android, credentials or device. */
public final class CredentialLoginSessionStateTest {
    private static int checks;
    public static void main(String[] args) {
        CredentialLoginSessionState state = new CredentialLoginSessionState(Arrays.asList("media-user-token"));
        ok(state.isActive(), "waiting remains active without an Activity");
        ok(!state.beginFetch(false), "unfocused or hidden completion cannot read");
        ok(state.beginFetch(true), "explicit focused completion starts read");
        ok(!state.beginFetch(true), "double completion does not start a second native fetch");
        ok(state.cookies(Collections.<String>emptyList(), true) == CredentialLoginSessionState.Reply.RETRY,
                "missing required cookie leaves session available and sends no result");
        ok(state.isActive() && state.beginFetch(true), "user can explicitly retry same session");
        ok(state.cookies(Arrays.asList("itua"), true) == CredentialLoginSessionState.Reply.RETRY,
                "optional cookie does not substitute required token");
        ok(state.beginFetch(true), "second missing attempt remains retryable");
        ok(state.cookies(Arrays.asList("media-user-token"), true) == CredentialLoginSessionState.Reply.DELIVER,
                "required token is sufficient without optional storefront");
        ok(!state.isActive() && !state.beginFetch(true), "successful session finishes exactly once");
        ok(state.cookies(Arrays.asList("media-user-token"), true) == CredentialLoginSessionState.Reply.IGNORE,
                "duplicate native result after finish is ignored");
        CredentialLoginSessionState cancel = new CredentialLoginSessionState(Arrays.asList("token"));
        ok(!cancel.cancel(false), "cancel still requires current focused visible browser");
        ok(cancel.beginFetch(true) && cancel.cancel(true), "cancel can stop a pending native read");
        ok(cancel.cookies(Arrays.asList("token"), true) == CredentialLoginSessionState.Reply.IGNORE,
                "late native token after cancellation cannot deliver");
        ok(!cancel.cancel(true), "duplicate cancel cannot send another callback");
        CredentialLoginSessionState background = new CredentialLoginSessionState(Arrays.asList("token"));
        ok(background.isActive(), "idle background does not end browsing session");
        ok(background.beginFetch(true), "foreground explicit click enters native read");
        ok(background.cookies(Arrays.asList("token"), false) == CredentialLoginSessionState.Reply.FOREGROUND_LOST,
                "lost foreground during native callback does not hand off token");
        CredentialLoginSessionState gone = new CredentialLoginSessionState(Arrays.asList("token"));
        gone.finish();
        ok(!gone.isActive() && !gone.beginFetch(true), "timeout or vanished callback closes session");
        CredentialLoginSessionState restart = new CredentialLoginSessionState(Arrays.asList("token"));
        ok(!restart.supersede("map", "other"), "different caller cannot silently replace active session");
        ok(restart.isActive() && restart.beginFetch(true), "different caller leaves original read intact");
        ok(restart.supersede("map", "map"), "same creator restart supersedes a pending read");
        ok(restart.cookies(Arrays.asList("token"), true) == CredentialLoginSessionState.Reply.IGNORE,
                "superseded native callback cannot send old result or return command");
        ok(!restart.isActive() && !restart.cancel(true), "abandoned session cannot later cancel or deliver");
        CredentialLoginSessionState idleRestart = new CredentialLoginSessionState(Arrays.asList("token"));
        ok(idleRestart.supersede("map", "map") && !idleRestart.isActive(), "map cancellation or process recreation can replace idle session");
        ok(!new CredentialLoginSessionState(Arrays.asList("token")).supersede(null, "map"),
                "missing creator does not imply same caller");
        CredentialLoginSessionState alternative = new CredentialLoginSessionState(Arrays.asList("sid", "sid_secure"), true);
        ok(alternative.beginFetch(true), "any-of request starts");
        ok(alternative.cookies(Arrays.asList("optional"), true) == CredentialLoginSessionState.Reply.RETRY,
                "optional cookies do not satisfy the alternative");
        ok(alternative.beginFetch(true), "alternative can retry without a new session");
        ok(alternative.cookies(Arrays.asList("sid_secure"), true) == CredentialLoginSessionState.Reply.DELIVER,
                "either named cookie can complete a login");
        System.out.println("PASS " + checks + " no-display session checks; no credentials or device accessed");
    }
    private static void ok(boolean value, String reason) { checks++; if (!value) throw new AssertionError(reason); }
}
