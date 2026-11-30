package com.ninepointnine.browser;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.LinkedHashSet;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/** Exported only by the host Manifest; result routing is exclusively Android Activity Result. */
public final class CredentialRequestActivity extends Activity {
    public static final String ACTION_REQUEST = "com.ninepointnine.browser.action.REQUEST_SITE_CREDENTIAL";
    public static final String EXTRA_SITE_URL = "site_url";
    public static final String EXTRA_COOKIE_NAMES = "cookie_names";
    public static final String EXTRA_REQUEST_ID = "request_id";
    public static final String EXTRA_CREDENTIALS_JSON = "credentials_json";
    public static final String EXTRA_LOGIN_FLOW = "login_flow";
    public static final String EXTRA_LOGIN_URL = "login_url";
    public static final String EXTRA_REQUIRED_COOKIE_NAMES = "required_cookie_names";
    private final Handler main = new Handler(Looper.getMainLooper());
    private CredentialCookiePolicy.Request request;
    private CredentialCookieBridge.Handle handle;
    private ComponentName caller;
    private Button deliver;
    private TextView status;
    private boolean resumed, fetching, finished, deliveredOnce;
    private boolean loginFlow, loginOpened, browserDelivery, openingLogin, pendingCancel;
    private String pendingResult, pendingStatus;
    private String loginUrl;
    private List<String> requiredNames;
    private String completionLabel;
    private final Runnable timeout = new Runnable() {
        @Override public void run() { finishError("cookie_fetch_timeout"); }
    };

    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        setResult(RESULT_CANCELED);
        caller = getCallingActivity();
        if (caller == null) { finishError("activity_result_caller_required"); return; }
        try {
            Intent input = getIntent();
            if (input == null || !ACTION_REQUEST.equals(input.getAction()))
                throw new IllegalArgumentException("invalid_action");
            Bundle extras = input.getExtras();
            Object rawNames = extras == null ? null : extras.get(EXTRA_COOKIE_NAMES);
            Collection<?> names;
            if (rawNames instanceof String[]) names = Arrays.asList((String[]) rawNames);
            else if (rawNames instanceof ArrayList<?>) names = (ArrayList<?>) rawNames;
            else throw new IllegalArgumentException("cookie_names_required");
            request = CredentialCookiePolicy.validate(input.getStringExtra(EXTRA_SITE_URL), names,
                    input.getStringExtra(EXTRA_REQUEST_ID));
            loginFlow = input.getBooleanExtra(EXTRA_LOGIN_FLOW, false);
            if (loginFlow) {
                loginUrl = input.getStringExtra(EXTRA_LOGIN_URL);
                if (loginUrl == null) loginUrl = request.siteUrl;
                CredentialCookiePolicy.Request login = CredentialCookiePolicy.validate(loginUrl, names, request.requestId);
                java.net.URI site = java.net.URI.create(request.siteUrl), destination = java.net.URI.create(loginUrl);
                if (!request.host.equals(login.host) || effectivePort(site) != effectivePort(destination))
                    throw new IllegalArgumentException("login_origin_mismatch");
                Object rawRequired = extras.get(EXTRA_REQUIRED_COOKIE_NAMES);
                Collection<?> required = rawRequired instanceof String[] ? Arrays.asList((String[]) rawRequired)
                        : rawRequired instanceof ArrayList<?> ? (ArrayList<?>) rawRequired : rawRequired == null ? names : null;
                if (required == null) throw new IllegalArgumentException("invalid_required_cookie_names");
                requiredNames = CredentialCookiePolicy.validate(request.siteUrl, required, request.requestId).names;
                if (!request.names.containsAll(requiredNames)) throw new IllegalArgumentException("required_cookie_not_requested");
            }
        } catch (RuntimeException e) { finishError("invalid_request"); return; }
        // Recreated activities must require a fresh deliberate click; no credentials in saved state.
        showConsent();
        setResult(RESULT_CANCELED, baseResult("canceled"));
        if (loginFlow && !CredentialLoginFlow.begin(this)) { finishError("login_flow_busy"); return; }
    }

    private void showConsent() {
        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        int padding = dp(24);
        content.setPadding(padding, padding, padding, padding);
        addText(content, "交付站点凭据", 25);
        addText(content, "来源应用：" + callerLabel() + "\n" + caller.getPackageName(), 18);
        addText(content, "请求站点：\n" + request.siteUrl, 18);
        StringBuilder names = new StringBuilder();
        for (String name : request.names) { if (names.length() != 0) names.append("\n"); names.append(name); }
        addText(content, "请求的 Cookie：\n" + names, 18);
        addText(content, "仅在点击下方按钮后读取普通浏览资料中的以上 Cookie，并通过本次活动结果交给来源应用。该应用将能使用这些登录凭据访问你的账号。", 16);
        status = addText(content, "可以先在浏览器登录此站点，再返回这里交付。", 16);
        Button login = new Button(this);
        login.setText("打开站点登录");
        login.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View view) {
                if (fetching || finished) return;
                Intent open = new Intent(Intent.ACTION_VIEW, Uri.parse(loginFlow ? loginUrl : request.siteUrl));
                open.setClassName(getPackageName(), "org.chromium.chrome.browser.ChromeTabbedActivity");
                if (loginFlow) open.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_SINGLE_TOP);
                try { startActivity(open); loginOpened = true; }
                catch (RuntimeException ignored) { status.setText("站点页面暂时无法打开。"); }
            }
        });
        content.addView(login, new LinearLayout.LayoutParams(-1, -2));
        deliver = new Button(this);
        deliver.setText(loginFlow ? "继续在浏览器完成登录" : "仅交付这一次");
        deliver.setFilterTouchesWhenObscured(true);
        deliver.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View view) {
                if (loginFlow) CredentialLoginFlow.resumeBrowser(CredentialRequestActivity.this);
                else deliverOnce();
            }
        });
        content.addView(deliver, new LinearLayout.LayoutParams(-1, -2));
        Button cancel = new Button(this);
        cancel.setText("取消");
        cancel.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View view) { finishError("user_canceled"); }
        });
        content.addView(cancel, new LinearLayout.LayoutParams(-1, -2));
        ScrollView scroll = new ScrollView(this);
        scroll.addView(content);
        setContentView(scroll);
    }

    private TextView addText(LinearLayout parent, String text, int size) {
        TextView label = new TextView(this);
        label.setText(text);
        label.setTextSize(size);
        label.setGravity(Gravity.START);
        label.setPadding(0, 0, 0, dp(16));
        parent.addView(label, new LinearLayout.LayoutParams(-1, -2));
        return label;
    }
    private int dp(int value) { return Math.round(value * getResources().getDisplayMetrics().density); }
    private static int effectivePort(java.net.URI uri) { return uri.getPort() < 0 ? 443 : uri.getPort(); }
    private String callerLabel() {
        try {
            ApplicationInfo info = getPackageManager().getApplicationInfo(caller.getPackageName(), 0);
            return getPackageManager().getApplicationLabel(info).toString();
        } catch (Exception ignored) { return caller.getPackageName(); }
    }

    String completionLabel() {
        if (completionLabel != null) return completionLabel;
        String hint = getIntent().getStringExtra("caller_display_name");
        String destination = safeDisplayName(hint);
        if (destination == null) destination = safeDisplayName(callerLabel());
        completionLabel = "完成登录并返回" + (destination == null ? "调用应用" : destination);
        return completionLabel;
    }
    private static String safeDisplayName(String value) {
        if (value == null) return null;
        StringBuilder clean = new StringBuilder();
        for (int i = 0; i < value.length();) {
            int point = value.codePointAt(i);
            i += Character.charCount(point);
            if (Character.isISOControl(point) || Character.getType(point) == Character.FORMAT) continue;
            if (clean.codePointCount(0, clean.length()) == 32) break;
            clean.appendCodePoint(point);
        }
        String text = clean.toString().trim();
        return text.isEmpty() ? null : text;
    }

    private void deliverOnce() {
        if ((!loginFlow && !resumed) || finished || fetching || deliveredOnce || openingLogin || request == null
                || !caller.equals(getCallingActivity())
                || (loginFlow && (!browserDelivery || !CredentialLoginFlow.isBrowserReady(this)))) return;
        deliveredOnce = true;
        fetching = true;
        deliver.setEnabled(false);
        status.setText("正在读取本次请求的站点凭据…");
        main.postDelayed(timeout, 15000);
        try {
            handle = CredentialCookieBridge.fetch(request, new CredentialCookieBridge.Listener() {
                @Override public void onCookies(List<CredentialCookiePolicy.Cookie> cookies) {
                    returnCookies(cookies);
                }
                @Override public void onError(String code) { finishError(code); }
            });
        } catch (Exception ignored) { finishError("cookie_store_unavailable"); }
    }

    private void returnCookies(List<CredentialCookiePolicy.Cookie> cookies) {
        if (finished || !fetching) return;
        if ((!loginFlow && !resumed) || !caller.equals(getCallingActivity())
                || (loginFlow && (!browserDelivery || !CredentialLoginFlow.isBrowserReady(this)))) {
            finishError("request_left_foreground");
            return;
        }
        try {
            JSONArray array = new JSONArray();
            LinkedHashSet<String> found = new LinkedHashSet<String>();
            for (CredentialCookiePolicy.Cookie cookie : cookies) {
                // Defense in depth at the only outgoing result boundary.
                if (!CredentialCookiePolicy.allows(request, cookie.name, cookie.domain, cookie.path, "")) continue;
                JSONObject item = new JSONObject();
                item.put("name", cookie.name); item.put("value", cookie.value);
                item.put("domain", cookie.domain); item.put("path", cookie.path);
                item.put("secure", cookie.secure); item.put("http_only", cookie.httpOnly);
                array.put(item); found.add(cookie.name);
            }
            if (loginFlow && !found.containsAll(requiredNames)) {
                dispose();
                deliveredOnce = false;
                deliver.setEnabled(true);
                status.setText("尚未检测到登录，请完成登录后重试");
                CredentialLoginFlow.showRetry(this);
                return;
            }
            JSONArray missing = new JSONArray();
            for (String name : request.names) if (!found.contains(name)) missing.put(name);
            String statusCode = array.length() == 0 ? "no_matching_cookies" :
                    missing.length() == 0 ? "complete" : "partial";
            JSONObject json = new JSONObject();
            json.put("protocol_version", 1); json.put("site_url", request.siteUrl);
            json.put("request_id", request.requestId); json.put("status", statusCode);
            json.put("cookies", array); json.put("missing_names", missing);
            String resultJson = json.toString();
            if (resultJson.length() > 131072) { finishError("result_too_large"); return; }
            if (loginFlow) {
                dispose();
                pendingResult = resultJson;
                pendingStatus = statusCode;
                main.postDelayed(timeout, 15000);
                Intent back = new Intent(this, CredentialRequestActivity.class);
                back.addFlags(Intent.FLAG_ACTIVITY_REORDER_TO_FRONT | Intent.FLAG_ACTIVITY_SINGLE_TOP);
                try { startActivity(back); }
                catch (RuntimeException ignored) { finishError("login_return_failed"); }
            } else {
                finishSuccess(statusCode, resultJson);
            }
        } catch (Exception ignored) { finishError("result_encoding_failed"); }
    }

    private void finishSuccess(String statusCode, String resultJson) {
        if (finished) return;
        finished = true;
        dispose();
        CredentialLoginFlow.end(this);
        setResult(RESULT_OK, baseResult(statusCode).putExtra(EXTRA_CREDENTIALS_JSON, resultJson));
        finish();
    }


    private Intent baseResult(String statusCode) {
        Intent result = new Intent();
        result.putExtra("protocol_version", 1);
        result.putExtra("status", statusCode);
        if (request != null) {
            result.putExtra(EXTRA_SITE_URL, request.siteUrl);
            result.putExtra(EXTRA_REQUEST_ID, request.requestId);
        }
        return result;
    }
    private void finishError(String code) {
        if (finished) return;
        finished = true;
        dispose();
        CredentialLoginFlow.end(this);
        setResult(RESULT_CANCELED, baseResult("canceled").putExtra("error_code", code));
        finish();
    }
    private void dispose() {
        fetching = false;
        browserDelivery = false;
        pendingCancel = false;
        pendingResult = null;
        pendingStatus = null;
        main.removeCallbacks(timeout);
        if (handle != null) { handle.cancel(); handle = null; }
    }
    void returnFromLogin() {
        if (finished || fetching || !loginFlow || !CredentialLoginFlow.isBrowserReady(this)) return;
        browserDelivery = true;
        deliverOnce();
    }
    void cancelFromLogin() {
        if (finished || !loginFlow || !CredentialLoginFlow.isBrowserReady(this)) return;
        dispose();
        pendingCancel = true;
        main.postDelayed(timeout, 15000);
        Intent back = new Intent(this, CredentialRequestActivity.class);
        back.addFlags(Intent.FLAG_ACTIVITY_REORDER_TO_FRONT | Intent.FLAG_ACTIVITY_SINGLE_TOP);
        try { startActivity(back); }
        catch (RuntimeException ignored) { finishError("user_canceled"); }
    }
    @Override protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        // Preserve the original validated request and its Activity Result caller.
    }
    @Override protected void onResume() {
        super.onResume();
        resumed = true;
        if (pendingCancel) {
            pendingCancel = false;
            finishError("user_canceled");
            return;
        }
        if (pendingResult != null) {
            String result = pendingResult;
            String statusCode = pendingStatus;
            pendingResult = null;
            pendingStatus = null;
            finishSuccess(statusCode, result);
            return;
        }
        if (loginFlow && loginOpened && !fetching && !openingLogin) deliver.setEnabled(true);
        if (loginFlow && !loginOpened) {
            loginOpened = true;
            openingLogin = true;
            deliver.setEnabled(false);
            main.post(new Runnable() {
                @Override public void run() {
                    if (!resumed || finished) { openingLogin = false; return; }
                    Intent open = new Intent(Intent.ACTION_VIEW, Uri.parse(loginUrl));
                    open.setClassName(getPackageName(), "org.chromium.chrome.browser.ChromeTabbedActivity");
                    open.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_SINGLE_TOP);
                    try { startActivity(open); }
                    catch (RuntimeException ignored) {
                        openingLogin = false;
                        deliver.setEnabled(true);
                        status.setText("站点页面暂时无法打开。");
                    }
                }
            });
        }
    }
    @Override protected void onPause() {
        resumed = false;
        openingLogin = false;
        if (fetching && !finished && (!loginFlow || !CredentialLoginFlow.isBrowserReady(this))) finishError("request_left_foreground");
        super.onPause();
    }
    @Override protected void onDestroy() { dispose(); CredentialLoginFlow.end(this); super.onDestroy(); }
}
