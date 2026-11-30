package org.chromium.chrome.browser.profiles;
public final class ProfileManager {
    public static boolean b;
    public static Profile profile = new Profile();
    public static Profile b() {
        if (!b) throw new IllegalStateException("synthetic not initialized");
        return profile;
    }
}
