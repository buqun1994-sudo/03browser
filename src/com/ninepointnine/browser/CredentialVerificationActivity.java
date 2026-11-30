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
import android.webkit.WebChromeClient;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.ArrayList;
import org.json.JSONObject;

/** The scripted login runs in a private system WebView profile, with ordinary HTTPS navigation. */
public final class CredentialVerificationActivity extends Activity {
    static final int READY = 7;
    static final int STOP = 8;
    static final int CLOSED = 9;
    static final String LIFECYCLE = "verification_lifecycle";
    static final String CONTROL = "control";
    private static final long TIMEOUT_MS = 238000;
    private static boolean configured;

    private final Handler ui = new Handler(Looper.getMainLooper());
    private final Runnable timeout = () -> finishRequest("login_timeout", null);
    private ResultReceiver lifecycle;
    private CredentialLoginSession session;
    private WebView page, popup;
    private FrameLayout pages;
    private Button done;
    private TextView caption;
    private String address, site, origin, document;
    private ArrayList<String> names;
    private boolean anyRequired, finished, bootstrapped;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        lifecycle = getIntent().getParcelableExtra(LIFECYCLE);
        try {
            session = CredentialLoginSession.acceptVerification(this, getIntent());
            if (state != null || Build.VERSION.SDK_INT < 28) {
                finishRequest("verification_unavailable", null);
                return;
            }
            if (!configured) {
                WebView.setDataDirectorySuffix("site_verification");
                configured = true;
            }
            begin();
        } catch (RuntimeException unavailable) {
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
                if (message.what == STOP && beginFinish()) close();
                return true;
            })));
            lifecycle.send(READY, ready);
        }
        ui.postDelayed(timeout, TIMEOUT_MS);
        // This process has its own directory. Delete only data left by another interrupted verification.
        android.webkit.WebStorage.getInstance().deleteAllData();
        CookieManager.getInstance().removeAllCookies(ignored -> {
            if (!finished) {
                page = newPage();
                pages.addView(page, new FrameLayout.LayoutParams(-1, -1));
                page.loadUrl(address);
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
        cancel.setOnClickListener(v -> finishRequest("user_canceled", null));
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
                return !"https".equals(url.getScheme()) || url.getHost() == null || url.getUserInfo() != null;
            }
            @Override public void onPageFinished(WebView w, String url) {
                if (w == page && address.equals(url) && !bootstrapped && !finished) loadDocument(w);
            }
            @Override public void onReceivedError(WebView w, WebResourceRequest request, WebResourceError error) {
                if (w == page && request.isForMainFrame()) finishRequest("verification_load_failed", null);
            }
            @Override public boolean onRenderProcessGone(WebView w, RenderProcessGoneDetail detail) {
                // The default WebView handler would terminate the entire verification activity process.
                finishRequest("verification_renderer_lost", null);
                return true;
            }
        });
        view.setWebChromeClient(new WebChromeClient() {
            @Override public boolean onCreateWindow(WebView opener, boolean dialog, boolean userGesture, Message message) {
                if (finished || popup != null || !userGesture) return false;
                popup = newPage();
                pages.addView(popup, new FrameLayout.LayoutParams(-1, -1));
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
                + "document.open();document.write(" + JSONObject.quote(document) + ");document.close();return true;})()";
        bootstrapped = true;
        document = null;
        view.evaluateJavascript(script, result -> {
            if (finished) return;
            if (!"true".equals(result)) { finishRequest("verification_load_failed", null); return; }
            caption.setText("03 浏览器 · 站点安全验证");
            done.setEnabled(popup == null);
        });
    }

    private void complete() {
        if (!bootstrapped || finished || popup != null || !hasWindowFocus() || !done.isShown()) return;
        done.setEnabled(false);
        page.evaluateJavascript("location.origin===" + JSONObject.quote(origin)
                + "&&!!window.__mygoLoginState&&window.__mygoLoginState.status==='complete'", verified -> {
            if (finished) return;
            done.setEnabled(popup == null);
            if (!hasWindowFocus() || popup != null || !"true".equals(verified)) {
                caption.setText("请先完成网页中的验证，再返回 MyGo Music");
                return;
            }
            String header = CookieManager.getInstance().getCookie(site);
            String selected = VerificationCookieHeader.select(header, names, anyRequired);
            if (selected == null) {
                caption.setText("等待汽水确认本次登录，可以稍后再点完成");
                return;
            }
            finishRequest(null, selected);
        });
    }

    private void closePopup() {
        if (popup == null) return;
        pages.removeView(popup);
        popup.destroy();
        popup = null;
        done.setEnabled(bootstrapped && !finished);
    }

    @Override public void onBackPressed() {
        if (popup != null) { closePopup(); return; }
        finishRequest("user_canceled", null);
    }

    private void finishRequest(String error, String header) {
        if (!beginFinish()) return;
        try {
            if (session != null) session.finishVerification(error, header);
        } finally {
            close();
        }
    }

    private boolean beginFinish() {
        if (finished) return false;
        finished = true;
        ui.removeCallbacks(timeout);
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
        if (!finished) finishRequest("user_canceled", null);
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
