package com.ninepointnine.browser;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.Messenger;
import android.os.ResultReceiver;
import android.view.View;
import android.webkit.CookieManager;
import android.webkit.RenderProcessGoneDetail;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/** The scripted login runs in a private system WebView profile, with ordinary HTTPS navigation. */
public final class CredentialVerificationActivity extends Activity {
    static final int READY = 7;
    static final int STOP = 8;
    static final int CLOSED = 9;
    static final String LIFECYCLE = "verification_lifecycle";
    static final String CONTROL = "control";
    private static final long TIMEOUT_MS = 238000;
    private static final int PAGE_DIAGNOSTIC_LIMIT = 40;
    private static final long PAGE_DIAGNOSTIC_DRAIN_MS = 200;
    private static boolean configured;

    private final Handler ui = new Handler(Looper.getMainLooper());
    private final Runnable timeout = () -> finishRequest("login_timeout", null);
    private final Runnable diagnostics = this::pollPageDiagnostics;
    private final Runnable endDrain = this::expireDiagnosticsDrain;
    private Runnable pendingResult;
    private ResultReceiver lifecycle;
    private CredentialLoginSession session;
    private WebView page, popup;
    private FrameLayout pages;
    private Button done;
    private TextView caption;
    private String address, site, origin, document;
    private ArrayList<String> names;
    private boolean anyRequired, finished, bootstrapped;
    private int pageDiagnosticsRead;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        lifecycle = getIntent().getParcelableExtra(LIFECYCLE);
        try {
            session = CredentialLoginSession.acceptVerification(this, getIntent());
        } catch (RuntimeException failure) {
            try { CredentialLoginSession.rejectLaunch(this, getIntent(), failure); }
            finally { if (beginFinish()) close(); }
            return;
        }
        session.observe("verification_window_created");
        if (state != null || Build.VERSION.SDK_INT < 28) {
            session.observe(state != null ? "verification_activity_restored" : "verification_sdk_unsupported");
            finishRequest("verification_unavailable", null);
            return;
        }
        if (!configured) {
            try { WebView.setDataDirectorySuffix("site_verification"); }
            catch (RuntimeException unavailable) {
                session.observe("verification_profile_setup_failed");
                finishRequest("verification_unavailable", null);
                return;
            }
            configured = true;
        }
        try {
            begin();
        } catch (RuntimeException unavailable) {
            session.observe("verification_start_failed");
            finishRequest("verification_unavailable", null);
        }
    }

    private void begin() {
        Intent input = getIntent();
        address = input.getStringExtra(CredentialRequestActivity.EXTRA_LOGIN_URL);
        site = input.getStringExtra(CredentialRequestActivity.EXTRA_SITE_URL);
        document = input.getStringExtra("bootstrap_html");
        names = input.getStringArrayListExtra(CredentialRequestActivity.EXTRA_REQUIRED_COOKIE_NAMES);
        anyRequired = input.getBooleanExtra("match_any_required_cookie", false);
        origin = "https://" + Uri.parse(address).getEncodedAuthority();
        createLayout(input.getStringExtra("completion_label"));
        if (lifecycle != null) {
            Bundle ready = new Bundle();
            ready.putParcelable(CONTROL, new Messenger(new Handler(Looper.getMainLooper(), message -> {
                if (message.what == STOP && beginFinish()) {
                    session.observe("verification_stopped_by_owner");
                    close();
                }
                return true;
            })));
            lifecycle.send(READY, ready);
        }
        ui.postDelayed(timeout, TIMEOUT_MS);
        // This process has its own directory. Delete only data left by another interrupted verification.
        android.webkit.WebStorage.getInstance().deleteAllData();
        CookieManager.getInstance().removeAllCookies(ignored -> {
            if (!finished) {
                try {
                    page = newPage();
                    pages.addView(page, new FrameLayout.LayoutParams(-1, -1));
                } catch (RuntimeException unavailable) {
                    session.observe("verification_webview_create_failed");
                    finishRequest("verification_unavailable", null);
                    return;
                }
                try {
                    page.loadUrl(address);
                    session.observe("verification_navigation_started");
                } catch (RuntimeException unavailable) {
                    session.observe("verification_navigation_failed");
                    finishRequest("verification_load_failed", null);
                }
            }
        });
    }

    private void createLayout(String label) {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        caption = new TextView(this);
        caption.setText("03 浏览器 · 正在打开安全验证");
        caption.setPadding(dp(16), dp(10), dp(16), dp(10));
        root.addView(caption, new LinearLayout.LayoutParams(-1, -2));
        pages = new FrameLayout(this);
        root.addView(pages, new LinearLayout.LayoutParams(-1, 0, 1));
        LinearLayout bar = new LinearLayout(this);
        bar.setPadding(dp(6), dp(2), dp(6), dp(2));
        Button cancel = new Button(this);
        cancel.setText("取消登录");
        cancel.setOnClickListener(v -> {
            if (finished) return;
            session.observe("verification_cancel_pressed");
            finishRequest("user_canceled", null);
        });
        bar.addView(cancel, new LinearLayout.LayoutParams(-2, dp(52)));
        done = new Button(this);
        done.setText(label == null ? "完成并返回" : label);
        done.setEnabled(false);
        done.setOnClickListener(v -> complete());
        bar.addView(done, new LinearLayout.LayoutParams(0, dp(52), 1));
        root.addView(bar, new LinearLayout.LayoutParams(-1, -2));
        setContentView(root);
    }

    private int dp(int value) { return Math.round(value * getResources().getDisplayMetrics().density); }

    private WebView newPage() {
        WebView view = new WebView(this);
        view.getSettings().setJavaScriptEnabled(true);
        view.getSettings().setDomStorageEnabled(true);
        view.getSettings().setAllowFileAccess(false);
        view.getSettings().setAllowContentAccess(false);
        view.getSettings().setSupportMultipleWindows(true);
        view.getSettings().setMixedContentMode(android.webkit.WebSettings.MIXED_CONTENT_NEVER_ALLOW);
        view.setWebViewClient(new WebViewClient() {
            @Override public boolean shouldOverrideUrlLoading(WebView w, WebResourceRequest request) {
                Uri url = request.getUrl();
                String reason = !"https".equals(url.getScheme()) ? "verification_navigation_scheme_invalid"
                        : url.getHost() == null ? "verification_navigation_host_missing"
                        : url.getUserInfo() != null ? "verification_navigation_credentials" : null;
                if (reason != null && !finished && request.isForMainFrame()) session.observe(reason);
                return reason != null;
            }
            @Override public void onPageFinished(WebView w, String url) {
                if (w == page && address.equals(url) && !bootstrapped && !finished) loadDocument(w);
            }
            @Override public void onReceivedError(WebView w, WebResourceRequest request, WebResourceError error) {
                if (finished || !request.isForMainFrame()) return;
                session.observe(w == page ? "verification_mainframe_network_error" : "verification_popup_network_error", error.getErrorCode());
                if (w == page) finishRequest("verification_load_failed", null);
            }
            @Override public void onReceivedHttpError(WebView w, WebResourceRequest request, WebResourceResponse error) {
                if (!finished && request.isForMainFrame())
                    session.observe(w == page ? "verification_mainframe_http_error" : "verification_popup_http_error", error.getStatusCode());
            }
            @Override public boolean onRenderProcessGone(WebView w, RenderProcessGoneDetail detail) {
                // The default WebView handler would terminate the entire verification activity process.
                if (!finished) session.observe(detail.didCrash() ? "verification_renderer_crashed" : "verification_renderer_killed");
                finishRequest("verification_renderer_lost", null);
                return true;
            }
        });
        view.setWebChromeClient(new WebChromeClient() {
            @Override public boolean onCreateWindow(WebView opener, boolean dialog, boolean userGesture, Message message) {
                if (finished || popup != null || !userGesture) return false;
                popup = newPage();
                pages.addView(popup, new FrameLayout.LayoutParams(-1, -1));
                session.observe("verification_popup_opened");
                done.setEnabled(false);
                ((WebView.WebViewTransport) message.obj).setWebView(popup);
                message.sendToTarget();
                return true;
            }
            @Override public void onCloseWindow(WebView window) {
                if (window == popup) closePopup();
            }
        });
        return view;
    }

    private void loadDocument(WebView view) {
        // The outer document was fetched normally. Checking location in the page guards against a navigation race.
        String script = "(function(){if(location.origin!==" + JSONObject.quote(origin)
                + "||location.href!==" + JSONObject.quote(address) + ")return false;"
                + "document.open();" + (session.observing() ? "window.__mygoLoginDiagnosticsEnabled=true;" : "")
                + "document.write(" + JSONObject.quote(document) + ");document.close();return true;})()";
        bootstrapped = true;
        document = null;
        view.evaluateJavascript(script, result -> {
            if (finished) return;
            if (!"true".equals(result)) {
                session.observe("false".equals(result) ? "verification_document_location_changed" : "verification_document_script_failed");
                finishRequest("verification_load_failed", null);
                return;
            }
            session.observe("verification_document_injected");
            if (session.observing()) ui.post(diagnostics);
            caption.setText("03 浏览器 · 站点安全验证");
            done.setEnabled(popup == null);
        });
    }

    private boolean canReadPageDiagnostics() {
        return bootstrapped && page != null && session != null && session.observing()
                && pageDiagnosticsRead < PAGE_DIAGNOSTIC_LIMIT;
    }

    private void pollPageDiagnostics() {
        if (finished || !canReadPageDiagnostics()) return;
        readPageDiagnostics(result -> {
            if (finished) return;
            observePageDiagnostics(result);
            if (canReadPageDiagnostics()) ui.postDelayed(diagnostics, 650);
        });
    }

    private void readPageDiagnostics(ValueCallback<String> callback) {
        // The page can supply only code/number pairs. Music independently checks
        // the allowlist; never read page messages, URLs, QR content, or cookies.
        try {
            page.evaluateJavascript("(function(){if(location.origin!==" + JSONObject.quote(origin)
                    + ")return null;const a=window.__mygoLoginDiagnostics;return Array.isArray(a)?a.slice(0," + PAGE_DIAGNOSTIC_LIMIT
                    + ").map(x=>Array.isArray(x)?[typeof x[0]==='string'?x[0].slice(0,48):'',Number.isSafeInteger(x[1])?x[1]:null]:[]):null;})()", callback);
        } catch (RuntimeException ignored) {
            session.observe("verification_page_diagnostics_unavailable");
            callback.onReceiveValue(null);
        }
    }

    private void observePageDiagnostics(String result) {
        if (result == null || "null".equals(result)) return;
        try {
            if (result.length() > 3000 || !result.startsWith("[")) throw new JSONException("invalid diagnostic snapshot");
            JSONArray events = new JSONArray(result);
            for (; pageDiagnosticsRead < events.length() && pageDiagnosticsRead < PAGE_DIAGNOSTIC_LIMIT; pageDiagnosticsRead++) {
                JSONArray event = events.optJSONArray(pageDiagnosticsRead);
                if (event == null) continue;
                String code = event.optString(0, "");
                if (!code.matches("qishui_[a-z0-9_]{1,41}")) continue;
                Object number = event.opt(1);
                if (number instanceof Integer) session.observe(code, (Integer) number);
                else if (number == JSONObject.NULL) session.observe(code);
            }
        } catch (JSONException ignored) {
            session.observe("verification_page_diagnostics_invalid");
        }
    }

    private void complete() {
        if (!bootstrapped || finished || popup != null || !hasWindowFocus() || !done.isShown()) return;
        done.setEnabled(false);
        session.observe("verification_completion_pressed");
        page.evaluateJavascript("location.origin!==" + JSONObject.quote(origin)
                + "?0:!window.__mygoLoginState?1:window.__mygoLoginState.status==='complete'?3:2", verified -> {
            if (finished) return;
            done.setEnabled(popup == null);
            if (!hasWindowFocus() || popup != null || !"3".equals(verified)) {
                if (!hasWindowFocus()) session.observe("verification_completion_focus_lost");
                else if (popup != null) session.observe("verification_completion_popup_open");
                else if ("0".equals(verified)) session.observe("verification_completion_origin_changed");
                else if ("1".equals(verified)) session.observe("verification_completion_state_missing");
                else if ("2".equals(verified)) session.observe("verification_completion_pending");
                else session.observe("verification_completion_check_failed");
                caption.setText("请先完成网页中的验证，再返回 MyGo Music");
                return;
            }
            String header;
            try { header = CookieManager.getInstance().getCookie(site); }
            catch (RuntimeException unavailable) {
                session.observe("verification_cookie_read_failed");
                caption.setText("等待汽水确认本次登录，可以稍后再点完成");
                return;
            }
            VerificationCookieHeader.Selection selection = VerificationCookieHeader.inspect(header, names, anyRequired);
            if (selection.header == null) {
                session.observe(selection.failure);
                caption.setText("等待汽水确认本次登录，可以稍后再点完成");
                return;
            }
            session.observe("verification_cookie_ready");
            finishRequest(null, selection.header);
        });
    }

    private void closePopup() {
        if (popup == null) return;
        pages.removeView(popup);
        popup.destroy();
        popup = null;
        if (!finished) session.observe("verification_popup_closed");
        done.setEnabled(bootstrapped && !finished);
    }

    @Override public void onBackPressed() {
        if (popup != null) { closePopup(); return; }
        if (!finished) session.observe("verification_back_pressed");
        finishRequest("user_canceled", null);
    }

    private void finishRequest(String error, String header) {
        if (!beginFinish()) return;
        pendingResult = () -> {
            try {
                if (session != null) session.finishVerification(error, header);
            } finally {
                close();
            }
        };
        if (!canReadPageDiagnostics() || "verification_renderer_lost".equals(error)) {
            endDiagnosticsDrain();
            return;
        }
        // The last page event may have arrived after the previous poll. A stalled
        // renderer must not delay the credential result beyond this small window.
        ui.postDelayed(endDrain, PAGE_DIAGNOSTIC_DRAIN_MS);
        readPageDiagnostics(result -> {
            if (pendingResult == null) return;
            observePageDiagnostics(result);
            endDiagnosticsDrain();
        });
    }

    private void endDiagnosticsDrain() {
        Runnable deliver = pendingResult;
        if (deliver == null) return;
        pendingResult = null;
        ui.removeCallbacks(endDrain);
        deliver.run();
    }

    private void expireDiagnosticsDrain() {
        if (pendingResult == null) return;
        session.observe("verification_page_diagnostics_deadline");
        endDiagnosticsDrain();
    }

    private boolean beginFinish() {
        if (finished) return false;
        finished = true;
        ui.removeCallbacks(timeout);
        ui.removeCallbacks(diagnostics);
        return true;
    }

    private void close() {
        session = null;
        if (lifecycle != null) {
            lifecycle.send(CLOSED, Bundle.EMPTY);
            lifecycle = null;
        }
        finish();
    }

    @Override protected void onDestroy() {
        if (!finished) {
            if (session != null) session.observe("verification_activity_destroyed");
            finishRequest("user_canceled", null);
        }
        endDiagnosticsDrain();
        if (popup != null) closePopup();
        if (page != null) {
            pages.removeView(page);
            page.destroy();
            page = null;
        }
        if (configured) {
            android.webkit.WebStorage.getInstance().deleteAllData();
            CookieManager.getInstance().removeAllCookies(ignored -> CookieManager.getInstance().flush());
        }
        super.onDestroy();
    }
}
