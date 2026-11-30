public final class UC {
    public static final UC d = new UC();
    public static int initializations;
    public void c(boolean incognito) {
        if (incognito) throw new AssertionError("must use regular profile");
        initializations++;
        org.chromium.chrome.browser.profiles.ProfileManager.b = true;
    }
}
