package com.ninepointnine.browser;

import java.util.Collection;
import java.util.HashSet;
import java.util.Set;

/** The no-display session's exactly-once command state; contains no credential values. */
final class CredentialLoginSessionState {
    enum Reply { IGNORE, RETRY, DELIVER, FOREGROUND_LOST }
    private enum Phase { WAITING, FETCHING, FINISHED }
    private final Set<String> required;
    private final boolean anyRequired;
    private Phase phase = Phase.WAITING;
    CredentialLoginSessionState(Collection<String> required) { this(required, false); }
    CredentialLoginSessionState(Collection<String> required, boolean anyRequired) {
        this.required = new HashSet<String>(required);
        this.anyRequired = anyRequired;
    }
    boolean isActive() { return phase != Phase.FINISHED; }
    boolean beginFetch(boolean ready) {
        if (!ready || phase != Phase.WAITING) return false;
        phase = Phase.FETCHING;
        return true;
    }
    Reply cookies(Collection<String> found, boolean ready) {
        if (phase != Phase.FETCHING) return Reply.IGNORE;
        if (!ready) { phase = Phase.FINISHED; return Reply.FOREGROUND_LOST; }
        boolean readyToDeliver = anyRequired ? !java.util.Collections.disjoint(found, required)
                : new HashSet<String>(found).containsAll(required);
        if (!readyToDeliver) { phase = Phase.WAITING; return Reply.RETRY; }
        phase = Phase.FINISHED;
        return Reply.DELIVER;
    }
    boolean cancel(boolean ready) {
        if (!ready || !isActive()) return false;
        phase = Phase.FINISHED;
        return true;
    }
    boolean supersede(String previousCreator, String nextCreator) {
        if (previousCreator == null || previousCreator.isEmpty() || !previousCreator.equals(nextCreator)) return false;
        phase = Phase.FINISHED;
        return true;
    }
    void finish() { phase = Phase.FINISHED; }
}
