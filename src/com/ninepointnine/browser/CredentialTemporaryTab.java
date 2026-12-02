package com.ninepointnine.browser;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import java.lang.ref.WeakReference;
import java.util.UUID;

/** One Chromium ephemeral Custom Tab, bound to one in-process login request. */
final class CredentialTemporaryTab implements Application.ActivityLifecycleCallbacks {
    private static final String TAB = "org.chromium.chrome.browser.customtabs.CustomTabActivity";
    private static final String MARKER = "com.ninepointnine.browser.internal.LOGIN_TAB";
    private static final String EPHEMERAL = "androidx.browser.customtabs.extra.ENABLE_EPHEMERAL_BROWSING";
    private static final String CHROMIUM = "org.chromium.";

    private final Application app;
    private final CredentialLoginSession session;
    private final String url;
    private final String marker = UUID.randomUUID().toString();
    private final Handler main = new Handler(Looper.getMainLooper());
    private WeakReference<Activity> activity = new WeakReference<>(null);
    private Object boundProfile;
    private boolean registered;
    private long deadline;

    CredentialTemporaryTab(Context context, CredentialLoginSession session, String url) {
        this.app = (Application) context.getApplicationContext();
        this.session = session;
        this.url = url;
    }

    static boolean isCustomTab(Activity activity) { return TAB.equals(activity.getClass().getName()); }
    private boolean matches(Activity candidate) {
        Intent launch = candidate.getIntent();
        return isCustomTab(candidate) && launch != null && marker.equals(launch.getStringExtra(MARKER));
    }
    boolean owns(Activity candidate) { return registered && activity.get() == candidate && matches(candidate); }

    void open() {
        Intent open = new Intent(Intent.ACTION_VIEW, Uri.parse(url));
        open.setClassName(app.getPackageName(), TAB);
        open.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_MULTIPLE_TASK | Intent.FLAG_ACTIVITY_EXCLUDE_FROM_RECENTS);
        Bundle extras = new Bundle();
        extras.putBinder("android.support.customtabs.extra.SESSION", null);
        extras.putBoolean(EPHEMERAL, true);
        extras.putString(MARKER, marker);
        open.putExtras(extras);
        app.registerActivityLifecycleCallbacks(this);
        registered = true;
        deadline = SystemClock.uptimeMillis() + 12000;
        main.postDelayed(ready, 150);
        app.startActivity(open);
    }

    private final Runnable ready = new Runnable() {
        @Override public void run() {
            if (!registered || !session.isActive()) return;
            Activity owner = activity.get();
            String pending = owner == null ? "temporary_activity_not_created" : "temporary_activity_not_ready";
            if (owner != null && owns(owner) && !owner.isFinishing() && !owner.isDestroyed()) {
                try {
                    Object tab = getTab(owner);
                    pending = "temporary_tab_not_created";
                    if (tab != null) {
                        Object profile = getProfile(tab);
                        if (profile != null && !CredentialCookieBridge.isEphemeralProfile(profile)) {
                            session.temporaryFailed("temporary_profile_required");
                            return;
                        }
                        if (profile != null && getWebContents(tab) != null) {
                            boundProfile = profile;
                            CredentialLoginFlow.attach(owner);
                            session.observe("temporary_tab_ready");
                            return;
                        }
                        pending = profile == null ? "temporary_profile_not_ready" : "temporary_contents_not_ready";
                    }
                } catch (ReflectiveOperationException | RuntimeException ignored) {
                    // Chromium might still be constructing the tab. Do not fall back to a normal profile.
                    pending = "temporary_tab_bridge_failed";
                }
            }
            if (SystemClock.uptimeMillis() < deadline) main.postDelayed(this, 150);
            else {
                session.observe(pending);
                session.temporaryFailed("temporary_tab_unavailable");
            }
        }
    };

    Object profile() throws ReflectiveOperationException {
        Activity owner = activity.get();
        if (owner == null || !owns(owner) || boundProfile == null)
            throw new IllegalStateException("temporary_profile_required");
        Object tab = getTab(owner);
        Object current = tab == null ? null : getProfile(tab);
        if (current != boundProfile || !CredentialCookieBridge.isEphemeralProfile(current)) throw new IllegalStateException("temporary_profile_required");
        return current;
    }

    private static Object getTab(Activity owner) throws ReflectiveOperationException {
        return owner.getClass().getMethod("X1").invoke(owner);
    }
    private static Object getProfile(Object tab) throws ReflectiveOperationException {
        return Class.forName(CHROMIUM + "chrome.browser.tab.Tab").getMethod("a").invoke(tab);
    }
    private static Object getWebContents(Object tab) throws ReflectiveOperationException {
        return Class.forName(CHROMIUM + "chrome.browser.tab.Tab").getMethod("g").invoke(tab);
    }

    void close() {
        main.removeCallbacks(ready);
        if (registered) app.unregisterActivityLifecycleCallbacks(this);
        registered = false;
        Activity owner = activity.get();
        activity.clear();
        boundProfile = null;
        if (owner != null && !owner.isFinishing() && !owner.isDestroyed()) owner.finish();
    }

    @Override public void onActivityCreated(Activity candidate, Bundle ignored) {
        if (registered && matches(candidate)) activity = new WeakReference<>(candidate);
    }
    @Override public void onActivityResumed(Activity candidate) {
        if (!registered || !matches(candidate)) return;
        activity = new WeakReference<>(candidate);
        if (boundProfile != null) CredentialLoginFlow.attach(candidate);
    }
    @Override public void onActivityDestroyed(Activity candidate) {
        if (activity.get() != candidate) return;
        activity.clear();
        if (registered && !candidate.isChangingConfigurations()) {
            session.observe("temporary_activity_destroyed");
            session.temporaryFailed("user_canceled");
        }
    }
    @Override public void onActivityStarted(Activity ignored) {}
    @Override public void onActivityPaused(Activity ignored) {}
    @Override public void onActivityStopped(Activity ignored) {}
    @Override public void onActivitySaveInstanceState(Activity ignored, Bundle state) {}
}
