package com.ninepointnine.browser;

import android.app.Activity;
import android.app.ActivityOptions;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Point;
import android.graphics.Rect;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.WindowManager;
import android.widget.Toast;

/** Reuses the vehicle's ordinary-UID freeform launch-bounds contract. */
public final class WindowMode {
    public static final int MENU_ID = 0x6e990101;
    private static final int SETTINGS_ID = 0x7f0107b0;
    private static final int EXIT_ID = 0x7f0103f4;
    private static final String PREFS = "trial_window_mode";
    private WindowMode() {}

    private static Point displaySize(Activity activity) {
        Point result = new Point();
        activity.getWindowManager().getDefaultDisplay().getRealSize(result);
        return result;
    }
    public static boolean isFullscreen(Activity activity) {
        if (activity == null || activity.getWindow() == null) return false;
        View decor = activity.getWindow().getDecorView();
        Point screen = displaySize(activity);
        return decor.getWidth() >= screen.x * 0.9f && decor.getHeight() >= screen.y * 0.9f;
    }
    private static SharedPreferences preferences(Activity activity) {
        return activity.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }
    public static void toggle(Activity activity) {
        if (activity == null || activity.getWindow() == null) return;
        final boolean fullscreen = !isFullscreen(activity);
        final Point screen = displaySize(activity);
        SharedPreferences preferences = preferences(activity);
        Rect bounds;
        if (fullscreen) {
            View decor = activity.getWindow().getDecorView();
            int[] location = new int[2];
            decor.getLocationOnScreen(location);
            preferences.edit().putInt("left", location[0]).putInt("top", location[1])
                    .putInt("width", decor.getWidth()).putInt("height", decor.getHeight()).apply();
            bounds = new Rect(0, 0, screen.x, screen.y);
        } else {
            int left = preferences.getInt("left", Math.round(screen.x * 660f / 1920f));
            int top = preferences.getInt("top", Math.round(screen.y * 90f / 1080f));
            int width = preferences.getInt("width", Math.round(screen.x * 1230f / 1920f));
            int height = preferences.getInt("height", Math.round(screen.y * 810f / 1080f));
            bounds = new Rect(left, top, left + width, top + height);
        }
        try {
            ActivityOptions options = ActivityOptions.makeBasic();
            options.setLaunchDisplayId(0);
            options.setLaunchBounds(bounds);
            android.os.Bundle launch = options.toBundle();
            launch.putInt("android.activity.windowingMode", 5);
            Intent intent = new Intent(Intent.ACTION_MAIN);
            intent.setClassName(activity.getPackageName(), "com.google.android.apps.chrome.Main");
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_SINGLE_TOP);
            activity.startActivity(intent, launch);
            preferences.edit().putBoolean("fullscreen", fullscreen).apply();
            applySystemBars(activity, fullscreen);
            activity.getWindow().getDecorView().postDelayed(new Runnable() {
                @Override public void run() {
                    applySystemBars(activity, fullscreen);
                    activity.setTaskDescription(new android.app.ActivityManager.TaskDescription("03浏览器"));
                }
            }, 350);
        } catch (Exception error) {
            Toast.makeText(activity, "窗口切换失败，请重试", Toast.LENGTH_SHORT).show();
        }
    }
    /** Chrome retains the running task and tabs; do not launch another Activity on resume. */
    public static void restore(Activity activity) {
        if (activity == null || activity.getWindow() == null) return;
        if (preferences(activity).contains("fullscreen"))
            applySystemBars(activity, preferences(activity).getBoolean("fullscreen", false));
    }
    private static void applySystemBars(Activity activity, boolean fullscreen) {
        if (activity == null || activity.getWindow() == null) return;
        if (fullscreen) {
            activity.getWindow().addFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);
            activity.getWindow().getDecorView().setSystemUiVisibility(
                    View.SYSTEM_UI_FLAG_FULLSCREEN | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                    | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                    | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION | View.SYSTEM_UI_FLAG_LAYOUT_STABLE);
        } else {
            activity.getWindow().clearFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);
            activity.getWindow().getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_LAYOUT_STABLE);
        }
    }

    public static void prepareMenu(Activity activity, Menu menu) {
        if (activity == null || menu == null) return;
        MenuItem settings = null, exit = null;
        for (int i = 0; i < menu.size(); i++) {
            MenuItem candidate = menu.getItem(i);
            if (!candidate.isVisible()) continue;
            if (candidate.getItemId() == SETTINGS_ID) settings = candidate;
            if (candidate.getItemId() == EXIT_ID) exit = candidate;
        }
        if (settings == null) return;
        MenuItem anchor = exit == null ? settings : exit;
        MenuItem item = menu.findItem(MENU_ID);
        if (item == null) item = menu.add(anchor.getGroupId(), MENU_ID, anchor.getOrder(), "全屏");
        boolean fullscreen = isFullscreen(activity);
        item.setTitle(fullscreen ? "窗口" : "全屏");
        item.setTitleCondensed(item.getTitle());
        item.setIcon(fullscreen ? 0x7f090240 : 0x7f09023f);
        item.setEnabled(true); item.setVisible(true);
        item.setShowAsAction(MenuItem.SHOW_AS_ACTION_NEVER);
    }
    public static MenuItem menuItemAt(Menu menu, int index) {
        int windowIndex = -1, exitIndex = -1;
        for (int i = 0; i < menu.size(); i++) {
            int id = menu.getItem(i).getItemId();
            if (id == MENU_ID) windowIndex = i;
            else if (id == EXIT_ID && menu.getItem(i).isVisible()) exitIndex = i;
        }
        if (exitIndex >= 0 && windowIndex > exitIndex) {
            if (index == exitIndex) return menu.getItem(windowIndex);
            if (index > exitIndex && index <= windowIndex) return menu.getItem(index - 1);
        }
        return menu.getItem(index);
    }
}
