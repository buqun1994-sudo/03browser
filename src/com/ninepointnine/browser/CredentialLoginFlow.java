package com.ninepointnine.browser;

import android.app.Activity;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;
import android.view.ViewTreeObserver;
import android.os.Handler;
import android.os.Looper;
import java.lang.ref.WeakReference;

/** One shared in-process browser bar for both Activity Result and no-display sessions. */
public final class CredentialLoginFlow {
    interface Owner {
        boolean isActive();
        default boolean accepts(Activity activity) { return !CredentialTemporaryTab.isCustomTab(activity); }
        String completionLabel();
        void returnFromLogin();
        void cancelFromLogin();
    }
    private static final class ActivityOwner implements Owner {
        final WeakReference<CredentialRequestActivity> activity;
        ActivityOwner(CredentialRequestActivity activity) { this.activity = new WeakReference<CredentialRequestActivity>(activity); }
        @Override public boolean isActive() {
            CredentialRequestActivity current = activity.get();
            return current != null && !current.isFinishing() && !current.isDestroyed();
        }
        @Override public String completionLabel() { return activity.get().completionLabel(); }
        @Override public void returnFromLogin() { CredentialRequestActivity current = activity.get(); if (current != null) current.returnFromLogin(); }
        @Override public void cancelFromLogin() { CredentialRequestActivity current = activity.get(); if (current != null) current.cancelFromLogin(); }
    }
    // Strong only for an application-scoped session. The legacy adapter holds its Activity weakly.
    private static Owner owner;
    private static final Handler main = new Handler(Looper.getMainLooper());
    private static WeakReference<Activity> knownBrowser = new WeakReference<Activity>(null);
    private static WeakReference<View> watchedDecor = new WeakReference<View>(null);
    private static ViewTreeObserver.OnGlobalLayoutListener layoutListener;
    private static WeakReference<Activity> browser = new WeakReference<Activity>(null);
    private static WeakReference<View> reserved = new WeakReference<View>(null);
    private static WeakReference<Button> button = new WeakReference<Button>(null);
    private static WeakReference<Button> cancelButton = new WeakReference<Button>(null);
    private static int originalBottom;
    private CredentialLoginFlow() {}

    public static boolean begin(CredentialRequestActivity activity) {
        if (isOwner(activity)) return true;
        return begin(new ActivityOwner(activity));
    }
    static boolean begin(Owner candidate) {
        if (owner != null && owner != candidate && owner.isActive()) {
            if (!(owner instanceof CredentialLoginSession) || !(candidate instanceof CredentialLoginSession)
                    || !((CredentialLoginSession) owner).abandonFor((CredentialLoginSession) candidate)) return false;
        }
        clearButton();
        owner = candidate;
        Activity activity = knownBrowser.get();
        if (activity != null && !activity.isFinishing() && !activity.isDestroyed()) attach(activity);
        return true;
    }
    private static boolean isOwner(CredentialRequestActivity activity) {
        return owner instanceof ActivityOwner && ((ActivityOwner) owner).activity.get() == activity;
    }

    public static void attach(final Activity activity) {
        if (activity == null || activity.isFinishing() || activity.isDestroyed()) return;
        if (!CredentialTemporaryTab.isCustomTab(activity)) knownBrowser = new WeakReference<Activity>(activity);
        final Owner current = owner;
        if (current == null || !current.isActive()) { owner = null; stopWatchingLayout(); clearButton(); return; }
        if (!current.accepts(activity)) return;
        watchLayout(activity);
        View root = activity.findViewById(android.R.id.content);
        View page = root instanceof FrameLayout && ((FrameLayout) root).getChildCount() > 0
                ? ((FrameLayout) root).getChildAt(0) : null;
        Button finishControl = button.get(), cancelControl = cancelButton.get();
        if (CredentialLoginBarState.isAttached(activity, browser.get(), root, page, reserved.get(),
                page == null ? null : page.getParent(), finishControl == null ? null : finishControl.getParent(),
                cancelControl == null ? null : cancelControl.getParent())) return;
        clearButton();
        if (!(root instanceof FrameLayout)) return;
        FrameLayout content = (FrameLayout) root;
        if (content.getChildCount() == 0) return;
        page = content.getChildAt(0);
        if (!(page.getLayoutParams() instanceof FrameLayout.LayoutParams)) return;
        int height = Math.round(56 * activity.getResources().getDisplayMetrics().density);
        FrameLayout.LayoutParams pageParams = (FrameLayout.LayoutParams) page.getLayoutParams();
        originalBottom = pageParams.bottomMargin;
        pageParams.bottomMargin += height;
        page.setLayoutParams(pageParams);
        reserved = new WeakReference<View>(page);
        Button finish = new Button(activity);
        finish.setText(current.completionLabel());
        finish.setContentDescription(current.completionLabel());
        finish.setMaxLines(1);
        finish.setEllipsize(android.text.TextUtils.TruncateAt.END);
        finish.setMaxWidth(Math.max(1, activity.getResources().getDisplayMetrics().widthPixels - 16));
        finish.setTextSize(16);
        final WeakReference<Owner> session = new WeakReference<Owner>(current);
        finish.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View view) {
                Owner target = session.get();
                if (target != null && owner == target && target.isActive()) target.returnFromLogin();
                else clearButton();
            }
        });
        int margin = Math.round(4 * activity.getResources().getDisplayMetrics().density);
        FrameLayout.LayoutParams params = new FrameLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, height - margin * 2, Gravity.BOTTOM | Gravity.END);
        params.rightMargin = margin;
        params.bottomMargin = margin;
        Button cancel = new Button(activity);
        cancel.setText("取消登录");
        cancel.setContentDescription("取消登录");
        cancel.setTextSize(16);
        cancel.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View view) {
                Owner target = session.get();
                if (target != null && owner == target && target.isActive()) target.cancelFromLogin();
                else clearButton();
            }
        });
        FrameLayout.LayoutParams cancelParams = new FrameLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, height - margin * 2, Gravity.BOTTOM | Gravity.START);
        cancelParams.leftMargin = margin;
        cancelParams.bottomMargin = margin;
        content.addView(cancel, cancelParams);
        int cancelWidth = Math.round(112 * activity.getResources().getDisplayMetrics().density);
        cancelParams.width = cancelWidth;
        cancel.setLayoutParams(cancelParams);
        finish.setMaxWidth(Math.max(1, activity.getResources().getDisplayMetrics().widthPixels - cancelWidth - margin * 4));
        content.addView(finish, params);
        browser = new WeakReference<Activity>(activity);
        cancelButton = new WeakReference<Button>(cancel);
        button = new WeakReference<Button>(finish);
    }

    /** A warm singleTask may only receive onNewIntent, with no intervening resume. */
    public static void onNewIntent(Activity activity) {
        if (activity == null || activity.isFinishing() || activity.isDestroyed()) return;
        knownBrowser = new WeakReference<Activity>(activity);
        final WeakReference<Activity> target = new WeakReference<Activity>(activity);
        final WeakReference<Owner> expected = new WeakReference<Owner>(owner);
        Runnable restore = new Runnable() {
            @Override public void run() {
                Activity current = target.get();
                Owner session = expected.get();
                if (current != null && session != null && owner == session && session.isActive()) attach(current);
            }
        };
        main.post(restore);
        main.postDelayed(restore, 100);
        main.postDelayed(restore, 350);
    }
    private static void watchLayout(Activity activity) {
        View decor = activity.getWindow().getDecorView();
        if (decor == watchedDecor.get() && layoutListener != null) return;
        stopWatchingLayout();
        final WeakReference<Activity> target = new WeakReference<Activity>(activity);
        layoutListener = new ViewTreeObserver.OnGlobalLayoutListener() {
            @Override public void onGlobalLayout() {
                Activity current = target.get();
                if (current != null && owner != null && owner.isActive()) attach(current);
            }
        };
        watchedDecor = new WeakReference<View>(decor);
        decor.getViewTreeObserver().addOnGlobalLayoutListener(layoutListener);
    }
    private static void stopWatchingLayout() {
        View decor = watchedDecor.get();
        if (decor != null && layoutListener != null && decor.getViewTreeObserver().isAlive())
            decor.getViewTreeObserver().removeOnGlobalLayoutListener(layoutListener);
        watchedDecor.clear();
        layoutListener = null;
    }

    public static boolean isBrowserReady(CredentialRequestActivity activity) {
        return isOwner(activity) && browserReady();
    }
    static boolean isBrowserReady(Owner current) {
        Activity activity = browser.get();
        return owner == current && activity != null && current.accepts(activity) && browserReady();
    }
    private static boolean browserReady() {
        Activity current = browser.get();
        Button control = button.get();
        return current != null && !current.isFinishing() && !current.isDestroyed() && current.hasWindowFocus()
                && control != null && control.isShown() && control.getWindowToken() != null;
    }
    static void setFetching(Owner current, boolean fetching) {
        Button control = button.get();
        if (owner == current && control != null) control.setEnabled(!fetching);
    }
    public static void resumeBrowser(CredentialRequestActivity activity) {
        Activity current = browser.get();
        if (!isOwner(activity) || current == null || current.isFinishing() || current.isDestroyed()) return;
        android.content.Intent intent = new android.content.Intent(android.content.Intent.ACTION_MAIN);
        intent.addCategory(android.content.Intent.CATEGORY_LAUNCHER);
        intent.setClassName(current.getPackageName(), "com.google.android.apps.chrome.Main");
        intent.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK | android.content.Intent.FLAG_ACTIVITY_SINGLE_TOP);
        try { current.startActivity(intent); } catch (RuntimeException ignored) { }
    }
    public static void showRetry(CredentialRequestActivity activity) {
        if (isOwner(activity)) showRetry(owner);
    }
    static void showRetry(Owner current) {
        Activity activity = browser.get();
        if (activity == null || owner != current) return;
        android.widget.Toast.makeText(activity, "尚未检测到登录，请完成登录后重试", android.widget.Toast.LENGTH_LONG).show();
    }
    public static void end(CredentialRequestActivity activity) {
        if (isOwner(activity)) end(owner);
    }
    static void end(Owner current) {
        if (owner == current) { owner = null; stopWatchingLayout(); clearButton(); }
    }
    private static void clearButton() {
        Button control = button.get();
        if (control != null && control.getParent() instanceof ViewGroup) ((ViewGroup) control.getParent()).removeView(control);
        View page = reserved.get();
        if (page != null && page.getLayoutParams() instanceof FrameLayout.LayoutParams) {
            FrameLayout.LayoutParams params = (FrameLayout.LayoutParams) page.getLayoutParams();
            params.bottomMargin = originalBottom;
            page.setLayoutParams(params);
        }
        Button cancel = cancelButton.get();
        if (cancel != null && cancel.getParent() instanceof ViewGroup) ((ViewGroup) cancel.getParent()).removeView(cancel);
        cancelButton.clear(); button.clear(); reserved.clear(); browser.clear();
    }
}
