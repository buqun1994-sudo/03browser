package org.chromium.chrome.browser.profiles;
public final class Profile {
    public long b = 123;
    public OtrId a;
    public boolean incognito;
    public static final class OtrId {
        final String id;
        public OtrId(String id) { this.id = id; }
        public String getProfileId() { return id; }
    }
    public boolean i() { return incognito; }
}
