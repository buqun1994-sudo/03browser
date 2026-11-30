package com.ninepointnine.browser.uicheck;

import android.accessibilityservice.AccessibilityServiceInfo;
import android.app.Activity;
import android.app.Instrumentation;
import android.app.UiAutomation;
import android.content.Intent;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.SystemClock;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityWindowInfo;

import java.util.List;

/**
 * Small fixture-only UI driver. It uses accessibility actions exclusively so
 * car-system gesture interception cannot turn a test scroll into a swipe.
 */
public final class Runner extends Instrumentation {
    private static final String TARGET_PACKAGE = "com.ninepointnine.credentialfixture";
    private static final long ROOT_TIMEOUT_MS = 5000L;
    private static final long POLL_MS = 150L;
    private static final int MAX_SCROLLS = 32;

    private Bundle arguments;

    @Override
    public void onCreate(Bundle arguments) {
        super.onCreate(arguments);
        this.arguments = arguments;
        start();
    }

    @Override
    public void onStart() {
        super.onStart();
        final Bundle arguments = this.arguments;
        final String action = arguments == null ? "dump" : valueOrDefault(arguments.getString("action"), "dump");
        final String text = arguments == null ? null : arguments.getString("text");
        final String launch = arguments == null ? null : arguments.getString("launch");

        Thread worker = new Thread(new Runnable() {
            @Override
            public void run() {
                Bundle result = new Bundle();
                result.putString("targetPackage", TARGET_PACKAGE);
                result.putString("action", action);
                if (text != null) {
                    result.putString("text", text);
                }
                try {
                    UiAutomation automation = getUiAutomation();
                    AccessibilityServiceInfo serviceInfo = automation.getServiceInfo();
                    if (serviceInfo != null) {
                        serviceInfo.flags |= AccessibilityServiceInfo.FLAG_REPORT_VIEW_IDS
                                | AccessibilityServiceInfo.FLAG_RETRIEVE_INTERACTIVE_WINDOWS;
                        automation.setServiceInfo(serviceInfo);
                    }
                    launchHost(launch);
                    AccessibilityNodeInfo root = waitForRoot(automation, ROOT_TIMEOUT_MS);
                    if (root == null) {
                        result.putString("status", "root_timeout");
                        result.putString("stream", "status=root_timeout\n");
                    } else if (!isTestWindow(root)) {
                        result.putString("status", "unexpected_window");
                        result.putString("stream", "status=unexpected_window\n");
                    } else if ("dump".equals(action)) {
                        StringBuilder dump = new StringBuilder();
                        dump.append("targetPackage=").append(TARGET_PACKAGE).append('\n');
                        dump.append("action=dump\n");
                        dumpNodes(root, dump, 0, false);
                        result.putString("status", "ok");
                        result.putString("stream", dump.toString());
                    } else if ("login-state".equals(action)) {
                        StringBuilder state = new StringBuilder();
                        for (AccessibilityWindowInfo window : automation.getWindows()) {
                            AccessibilityNodeInfo candidate = window.getRoot();
                            if (candidate == null || !isTestWindow(candidate)) continue;
                            state.append("package=").append(candidate.getPackageName())
                                    .append(" focused=").append(window.isFocused()).append(" active=").append(window.isActive()).append('\n');
                            loginState(candidate, state);
                        }
                        result.putString("stream", state.toString());
                    } else if ("close-login-tab".equals(action)) {
                        if (!"com.ninepointnine.browser".equals(stringValue(root.getPackageName())) || !hasCompletion(root)) {
                            result.putString("stream", "status=no_visible_login_tab\n");
                        } else {
                            long now = SystemClock.uptimeMillis();
                            boolean down = automation.injectInputEvent(new android.view.KeyEvent(now, now,
                                    android.view.KeyEvent.ACTION_DOWN, android.view.KeyEvent.KEYCODE_W, 0,
                                    android.view.KeyEvent.META_CTRL_ON), true);
                            boolean up = automation.injectInputEvent(new android.view.KeyEvent(now, SystemClock.uptimeMillis(),
                                    android.view.KeyEvent.ACTION_UP, android.view.KeyEvent.KEYCODE_W, 0,
                                    android.view.KeyEvent.META_CTRL_ON), true);
                            result.putString("stream", "status=close_current_login_tab key_down=" + down + " key_up=" + up + "\n");
                        }
                    } else if ("click".equals(action)) {
                        runClick(automation, root, text, result);
                    } else if ("scroll".equals(action)) {
                        runScroll(automation, root, text, result);
                    } else if ("synthetic-proof".equals(action) || "seed-proof".equals(action)) {
                        long deadline = SystemClock.uptimeMillis() + 10000;
                        String proof = "page_not_ready";
                        while (SystemClock.uptimeMillis() < deadline) {
                            for (AccessibilityWindowInfo window : automation.getWindows()) {
                                AccessibilityNodeInfo candidate = window.getRoot();
                                if (candidate == null || !"com.ninepointnine.browser".equals(stringValue(candidate.getPackageName()))) continue;
                                String url = textAtResource(candidate, "com.ninepointnine.browser:id/url_bar");
                                boolean seedProof = "seed-proof".equals(action);
                                if (url == null || !url.contains(seedProof ? "httpbin.org/response-headers" : "httpbin.org/cookies")) continue;
                                StringBuilder body = new StringBuilder();
                                collectWebText(candidate, body, false);
                                if (seedProof && body.indexOf("Set-Cookie") >= 0 && text != null && body.indexOf(text) >= 0) {
                                    proof = "synthetic_seed_ready=true";
                                    break;
                                }
                                if (!seedProof && body.indexOf("cookies") >= 0) {
                                    proof = "cookie_echo=true test_session=" + (body.indexOf("test_session") >= 0)
                                            + " test_http_only=" + (body.indexOf("test_http_only") >= 0);
                                    break;
                                }
                            }
                            if (!"page_not_ready".equals(proof)) break;
                            SystemClock.sleep(POLL_MS);
                        }
                        result.putString("stream", proof + "\n");
                    } else if ("sequence".equals(action)) {
                        runSequence(automation, text, result);
                    } else {
                        result.putString("status", "invalid_action");
                        result.putString("stream", "status=invalid_action action=" + action + "\n");
                    }
                } catch (Throwable error) {
                    result.putString("status", "error");
                    result.putString("stream", "status=error " + error.getClass().getName() + ": " + safeMessage(error) + "\n");
                }
                finish(Activity.RESULT_OK, result);
            }
        }, "browser-ui-check");
        worker.start();
    }

    private void launchHost(String launch) {
        if (launch == null || launch.length() == 0) {
            return;
        }
        Intent intent;
        if ("browser".equals(launch)) {
            intent = new Intent(Intent.ACTION_MAIN);
            intent.addCategory(Intent.CATEGORY_LAUNCHER);
            intent.setClassName("com.ninepointnine.browser", "com.google.android.apps.chrome.Main");
        } else if ("seed".equals(launch)) {
            intent = new Intent(Intent.ACTION_VIEW, android.net.Uri.parse(arguments.getString("url")));
            intent.setClassName("com.ninepointnine.browser", "org.chromium.chrome.browser.ChromeTabbedActivity");
        } else if ("map".equals(launch)) {
            intent = getTargetContext().getPackageManager().getLaunchIntentForPackage("com.autonavi.amapautolite");
            if (intent == null) throw new IllegalStateException("Map launcher not found");
        } else if ("fixture".equals(launch)) {
            intent = getTargetContext().getPackageManager().getLaunchIntentForPackage(TARGET_PACKAGE);
            if (intent == null) {
                throw new IllegalStateException("Fixture launcher not found");
            }
        } else {
            throw new IllegalArgumentException("Unknown launch host");
        }
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        getTargetContext().startActivity(intent);
        SystemClock.sleep(300L);
    }

    private static void runSequence(UiAutomation automation, String sequence, Bundle result) {
        if (sequence == null || sequence.length() == 0) {
            result.putString("status", "missing_text");
            result.putString("stream", "status=missing_text\n");
            return;
        }
        StringBuilder output = new StringBuilder();
        String[] steps = sequence.split("\\|", -1);
        for (int index = 0; index < steps.length; index++) {
            AccessibilityNodeInfo root = waitForRoot(automation, ROOT_TIMEOUT_MS);
            if (root == null || !isTestWindow(root)) {
                result.putString("status", "root_timeout");
                result.putString("stream", output.append("step=").append(index)
                        .append(" status=root_timeout\n").toString());
                return;
            }
            Bundle step = new Bundle();
            if ("result".equals(steps[index])) {
                long deadline = SystemClock.uptimeMillis() + 18000;
                String metadata = null;
                while (metadata == null && SystemClock.uptimeMillis() < deadline) {
                    for (AccessibilityWindowInfo window : automation.getWindows()) {
                        metadata = findResult(window.getRoot());
                        if (metadata != null) break;
                    }
                    if (metadata == null) SystemClock.sleep(POLL_MS);
                }
                output.append("result=").append(metadata == null ? "timeout" : metadata).append('\n');
                result.putString("status", metadata == null ? "result_timeout" : "result_received");
                result.putString("stream", output.toString());
                return;
            }
            boolean scroll = steps[index].startsWith("scroll:");
            if ("state".equals(steps[index])) {
                StringBuilder stateDump = new StringBuilder();
                for (AccessibilityWindowInfo window : automation.getWindows()) {
                    AccessibilityNodeInfo candidate = window.getRoot();
                    if (candidate != null && isTestWindow(candidate)) {
                        stateDump.append("window_package=").append(candidate.getPackageName())
                                .append(" chrome_root=").append(isBrowserRoot(candidate)).append('\n');
                        dumpNodes(candidate, stateDump, 0, false);
                    }
                }
                step.putString("status", "found");
                step.putString("stream", stateDump.toString());
            } else if ("browser-still".equals(steps[index])) {
                SystemClock.sleep(1000L);
                AccessibilityNodeInfo chrome = null;
                boolean finishVisible = false;
                boolean received = false;
                for (AccessibilityWindowInfo window : automation.getWindows()) {
                    AccessibilityNodeInfo candidate = window.getRoot();
                    if (isBrowserRoot(candidate)) {
                        chrome = candidate;
                        finishVisible = hasCompletion(candidate);
                    }
                    received |= findResult(candidate) != null;
                }
                boolean retained = chrome != null && finishVisible && !received;
                step.putString("status", retained ? "found" : "browser_not_retained");
                step.putString("stream", "status=" + (retained ? "found" : "browser_not_retained")
                        + " chrome_window=" + (chrome != null) + " completion_visible=" + finishVisible
                        + " result_received=" + received + "\n");
            } else if (scroll) {
                runScroll(automation, root, steps[index].substring("scroll:".length()), step);
            } else {
                runClick(automation, root, steps[index], step);
                SystemClock.sleep(300L);
            }
            output.append("step=").append(index).append(' ').append(step.getString("stream"));
            String status = step.getString("status");
            if (!"found".equals(status) && !"clicked".equals(status)) {
                result.putString("status", status);
                result.putString("stream", output.toString());
                return;
            }
        }
        result.putString("status", "sequence_complete");
        result.putString("stream", output.append("status=sequence_complete\n").toString());
    }

    private static void runClick(UiAutomation automation, AccessibilityNodeInfo root, String text, Bundle result) {
        boolean browserOnly = text != null && text.startsWith("browser:");
        if (browserOnly) text = text.substring("browser:".length());
        if (text == null || text.length() == 0) {
            result.putString("status", "missing_text");
            result.putString("stream", "status=missing_text\n");
            return;
        }
        AccessibilityNodeInfo match = !browserOnly || isBrowserRoot(root) ? findExactText(root, text) : null;
        long deadline = SystemClock.uptimeMillis() + ROOT_TIMEOUT_MS;
        while (match == null && SystemClock.uptimeMillis() < deadline) {
            for (AccessibilityWindowInfo window : automation.getWindows()) {
                AccessibilityNodeInfo candidate = window.getRoot();
                if (candidate != null && isTestWindow(candidate) && (!browserOnly || isBrowserRoot(candidate))) {
                    match = findExactText(candidate, text);
                    if (match != null) break;
                }
            }
            if (match != null) break;
            SystemClock.sleep(POLL_MS);
            root = waitForRoot(automation, POLL_MS);
            match = !browserOnly || isBrowserRoot(root) ? findExactText(root, text) : null;
        }
        if (match == null) {
            result.putString("status", "not_found");
            result.putString("stream", "status=not_found text=" + text + "\n");
            return;
        }
        AccessibilityNodeInfo clickable = findClickableAncestor(match);
        if (clickable == null) {
            result.putString("status", "not_clickable");
            result.putString("stream", "status=not_clickable text=" + text + "\n");
            return;
        }
        boolean accepted = clickable.performAction(AccessibilityNodeInfo.ACTION_CLICK);
        result.putString("status", accepted ? "clicked" : "click_rejected");
        result.putString("stream", "status=" + (accepted ? "clicked" : "click_rejected") + " text=" + text
                + (browserOnly ? " chrome_window=true" : "") + "\n");
    }

    private static void loginState(AccessibilityNodeInfo node, StringBuilder output) {
        if (node == null || isWebContent(node) || node.isPassword() || node.isEditable()) return;
        String text = stringValue(node.getText());
        if (text.startsWith("完成登录并返回") || text.equals("取消登录") || text.equals("交付站点凭据")
                || text.equals("继续在浏览器完成登录") || text.startsWith("正在读取本次请求")
                || text.startsWith("尚未检测到登录") || text.startsWith("正在验证 Apple Music")
                || text.startsWith("Apple Music 登录验证") || text.startsWith("Apple Music 未接受")
                || text.startsWith("已连接") || text.startsWith("已登录") || text.equals("未连接") || text.equals("歌词设置")
                || text.equals("断开") || text.equals("登录") || text.equals("取消") || text.equals("验证中")
                || text.equals("未收到有效的 Apple Music 登录凭据，请重新登录并交付")) {
            Rect bounds = new Rect(); node.getBoundsInScreen(bounds);
            output.append(text).append(" visible=").append(node.isVisibleToUser())
                    .append(" enabled=").append(node.isEnabled()).append(" clickable=").append(node.isClickable())
                    .append(" bounds=").append(bounds.left).append(',').append(bounds.top).append(',')
                    .append(bounds.right).append(',').append(bounds.bottom).append('\n');
        }
        for (int i = 0; i < node.getChildCount(); i++) loginState(node.getChild(i), output);
    }

    private static boolean hasCompletion(AccessibilityNodeInfo root) {
        if (root == null || isWebContent(root) || root.isEditable() || root.isPassword()) return false;
        if (root.isVisibleToUser() && root.getText() != null
                && root.getText().toString().startsWith("完成登录并返回")) return true;
        for (int i = 0; i < root.getChildCount(); i++) if (hasCompletion(root.getChild(i))) return true;
        return false;
    }

    private static boolean isBrowserRoot(AccessibilityNodeInfo root) {
        return root != null
                && "com.ninepointnine.browser".equals(stringValue(root.getPackageName()))
                && textAtResource(root, "com.ninepointnine.browser:id/url_bar") != null;
    }

    private static void runScroll(UiAutomation automation, AccessibilityNodeInfo firstRoot, String text, Bundle result) {
        if (text == null || text.length() == 0) {
            result.putString("status", "missing_text");
            result.putString("stream", "status=missing_text\n");
            return;
        }
        long deadline = SystemClock.uptimeMillis() + ROOT_TIMEOUT_MS;
        boolean fixtureOnly = text.startsWith("fixture:");
        if (fixtureOnly) text = text.substring("fixture:".length());
        AccessibilityNodeInfo root = firstRoot;
        int scrolls = 0;
        while (SystemClock.uptimeMillis() <= deadline && scrolls <= MAX_SCROLLS) {
            if (fixtureOnly) {
                root = null;
                for (AccessibilityWindowInfo window : automation.getWindows()) {
                    AccessibilityNodeInfo candidate = window.getRoot();
                    if (candidate != null && TARGET_PACKAGE.equals(stringValue(candidate.getPackageName()))) { root = candidate; break; }
                }
                if (root == null) { SystemClock.sleep(POLL_MS); continue; }
            }
            AccessibilityNodeInfo match = findExactText(root, text);
            if (match != null) {
                result.putString("status", "found");
                result.putInt("scrolls", scrolls);
                result.putString("stream", "status=found text=" + text + " scrolls=" + scrolls + "\n");
                return;
            }
            if (!performScrollForward(root)) {
                result.putString("status", "no_scrollable_node");
                result.putInt("scrolls", scrolls);
                result.putString("stream", "status=no_scrollable_node text=" + text + " scrolls=" + scrolls + "\n");
                return;
            }
            scrolls++;
            SystemClock.sleep(POLL_MS);
            root = waitForRoot(automation, Math.min(POLL_MS * 2L, Math.max(1L, deadline - SystemClock.uptimeMillis())));
            if (root == null) {
                break;
            }
        }
        result.putString("status", "not_found");
        result.putInt("scrolls", scrolls);
        result.putString("stream", "status=not_found text=" + text + " scrolls=" + scrolls + "\n");
    }

    private static AccessibilityNodeInfo waitForRoot(UiAutomation automation, long timeoutMs) {
        if (automation == null) {
            return null;
        }
        long deadline = SystemClock.uptimeMillis() + timeoutMs;
        AccessibilityNodeInfo root;
        AccessibilityNodeInfo fallback = null;
        do {
            root = automation.getRootInActiveWindow();
            if (root != null && isTestWindow(root)) {
                return root;
            }
            fallback = root;
            AccessibilityNodeInfo selected = null;
            int selectedLayer = Integer.MIN_VALUE;
            List<AccessibilityWindowInfo> windows = automation.getWindows();
            for (AccessibilityWindowInfo window : windows) {
                AccessibilityNodeInfo candidate = window.getRoot();
                if (candidate != null && isTestWindow(candidate) && candidate.isVisibleToUser()
                        && (selected == null || window.getLayer() > selectedLayer)) {
                    selected = candidate;
                    selectedLayer = window.getLayer();
                }
            }
            if (selected != null) {
                return selected;
            }
            long remaining = deadline - SystemClock.uptimeMillis();
            if (remaining <= 0L) {
                break;
            }
            SystemClock.sleep(Math.min(POLL_MS, remaining));
        } while (SystemClock.uptimeMillis() < deadline);
        return fallback;
    }

    private static boolean isTestWindow(AccessibilityNodeInfo node) {
        String packageName = stringValue(node.getPackageName());
        return TARGET_PACKAGE.equals(packageName) || "com.ninepointnine.browser".equals(packageName)
                || "com.autonavi.amapautolite".equals(packageName);
    }

    private static boolean isWebContent(AccessibilityNodeInfo node) {
        String className = stringValue(node.getClassName());
        return className.contains("WebView") || className.contains("WebContents");
    }

    private static AccessibilityNodeInfo findExactText(AccessibilityNodeInfo node, String text) {
        if (node == null || isWebContent(node) || node.isPassword() || node.isEditable()) {
            return null;
        }
        CharSequence nodeText = node.getText();
        CharSequence description = node.getContentDescription();
        String resourceId = node.getViewIdResourceName();
        if (node.isVisibleToUser()
                && ((nodeText != null && text.equalsIgnoreCase(nodeText.toString()))
                || (description != null && text.equals(description.toString()))
                || (resourceId != null && text.equals(resourceId)))) {
            return node;
        }
        for (int index = 0; index < node.getChildCount(); index++) {
            AccessibilityNodeInfo match = findExactText(node.getChild(index), text);
            if (match != null) {
                return match;
            }
        }
        return null;
    }

    private static AccessibilityNodeInfo findClickableAncestor(AccessibilityNodeInfo node) {
        AccessibilityNodeInfo current = node;
        while (current != null) {
            if (current.isVisibleToUser() && current.isEnabled() && current.isClickable()) {
                return current;
            }
            current = current.getParent();
        }
        return null;
    }

    private static String textAtResource(AccessibilityNodeInfo node, String id) {
        if (node == null) return null;
        if (id.equals(node.getViewIdResourceName())) return stringValue(node.getText());
        for (int i = 0; i < node.getChildCount(); i++) {
            String found = textAtResource(node.getChild(i), id);
            if (found != null) return found;
        }
        return null;
    }
    private static void collectWebText(AccessibilityNodeInfo node, StringBuilder body, boolean web) {
        if (node == null || node.isPassword() || body.length() > 32000) return;
        web |= isWebContent(node);
        if (web && !node.isEditable() && node.getText() != null) body.append(node.getText()).append('\n');
        for (int i = 0; i < node.getChildCount(); i++) collectWebText(node.getChild(i), body, web);
    }

    private static String findResult(AccessibilityNodeInfo node) {
        if (node == null || !TARGET_PACKAGE.equals(stringValue(node.getPackageName()))
                || node.isEditable() || node.isPassword()) return null;
        CharSequence text = node.getText();
        if (text != null && text.toString().startsWith("RESULT_")) return text.toString();
        for (int i = 0; i < node.getChildCount(); i++) {
            String found = findResult(node.getChild(i));
            if (found != null) return found;
        }
        return null;
    }

    private static boolean performScrollForward(AccessibilityNodeInfo node) {
        if (node == null || isWebContent(node) || !isTestWindow(node)) {
            return false;
        }
        if (node.isScrollable() && node.isVisibleToUser() && node.isEnabled()
                && node.performAction(AccessibilityNodeInfo.ACTION_SCROLL_FORWARD)) {
            return true;
        }
        for (int index = 0; index < node.getChildCount(); index++) {
            if (performScrollForward(node.getChild(index))) {
                return true;
            }
        }
        return false;
    }

    private static void dumpNodes(AccessibilityNodeInfo node, StringBuilder output, int depth, boolean underWebContent) {
        if (node == null || output.length() >= 64000 || depth > 64) {
            return;
        }
        String className = stringValue(node.getClassName());
        boolean webContent = underWebContent || isWebContent(node);
        boolean redact = webContent || node.isEditable() || node.isPassword() || !isTestWindow(node);
        appendIndent(output, depth);
        output.append("class=").append(className);
        output.append(" text=").append(redact ? "<redacted>" : quoted(node.getText()));
        output.append(" desc=").append(redact ? "<redacted>" : quoted(node.getContentDescription()));
        output.append(" resource=").append(stringValue(node.getViewIdResourceName()));
        Rect bounds = new Rect();
        node.getBoundsInScreen(bounds);
        output.append(" bounds=").append(bounds.left).append(',').append(bounds.top).append('-')
                .append(bounds.right).append(',').append(bounds.bottom);
        output.append(" clickable=").append(node.isClickable());
        output.append(" visible=").append(node.isVisibleToUser());
        output.append(" scrollable=").append(node.isScrollable()).append('\n');
        for (int index = 0; index < node.getChildCount(); index++) {
            dumpNodes(node.getChild(index), output, depth + 1, webContent);
        }
    }

    private static void appendIndent(StringBuilder output, int depth) {
        for (int index = 0; index < depth; index++) {
            output.append("  ");
        }
    }

    private static String valueOrDefault(String value, String fallback) {
        return value == null || value.length() == 0 ? fallback : value;
    }

    private static String stringValue(CharSequence value) {
        return value == null ? "" : value.toString();
    }

    private static String quoted(CharSequence value) {
        if (value == null) {
            return "";
        }
        return "\"" + value.toString().replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", "\\n") + "\"";
    }

    private static String safeMessage(Throwable error) {
        String message = error.getMessage();
        return message == null ? "" : message.replace('\n', ' ');
    }
}
