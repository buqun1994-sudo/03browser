package com.ninepointnine.browser;

import android.app.Activity;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.os.ResultReceiver;
import android.widget.Toast;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/** Application-scoped, memory-only login request. Never retains a launch Activity or a result payload. */
final class CredentialLoginSession implements CredentialLoginFlow.Owner {
    static final String EXTRA_RESULT_CALLBACK = "result_callback";
    static final String EXTRA_RETURN_CALLBACK = "return_callback";
    private static final String EXTRA_DIAGNOSTICS = "diagnostics_callback";
    private final Context context;
    private final CredentialCookiePolicy.Request request;
    private final String loginUrl, label;
    private final int protocol;
    private final boolean includeSiteCookies;
    private String document;
    private final List<String> required;
    private final boolean anyRequired;
    private CredentialTemporaryTab temporary;
    private Messenger verificationControl;
    private final PendingIntent resultCallback, returnCallback;
    private final ResultReceiver diagnostics;
    private final CredentialLoginSessionState state;
    private final Handler main = new Handler(Looper.getMainLooper());
    private CredentialCookieBridge.Handle handle;
    private boolean sent;
    private final Runnable timeout = () -> fail("cookie_fetch_timeout");
    private final Runnable loginTimeout = () -> fail("login_timeout");
    private final Runnable verificationLeaseTimeout = this::releaseVerification;

    private CredentialLoginSession(Context context, CredentialCookiePolicy.Request request, String loginUrl,
            List<String> required, String label, PendingIntent resultCallback, PendingIntent returnCallback,
            int protocol, boolean includeSiteCookies, boolean anyRequired, String document, ResultReceiver diagnostics) {
        this.context = context.getApplicationContext();
        this.request = request; this.loginUrl = loginUrl; this.label = label;
        this.resultCallback = resultCallback; this.returnCallback = returnCallback;
        this.diagnostics = diagnostics;
        this.protocol = protocol;
        this.includeSiteCookies = includeSiteCookies;
        this.document = document;
        this.required = required;
        this.anyRequired = anyRequired;
        this.state = new CredentialLoginSessionState(required, anyRequired);
    }

    private static final class LaunchFailure extends IllegalArgumentException {
        LaunchFailure(String code) { super(code); }
    }

    static CredentialLoginSession create(Context context, Intent input) {
        if (input == null) throw new LaunchFailure("login_intent_missing");
        if (!CredentialRequestActivity.ACTION_REQUEST.equals(input.getAction())) throw new LaunchFailure("login_action_invalid");
        if (!input.getBooleanExtra(CredentialRequestActivity.EXTRA_LOGIN_FLOW, false)) throw new LaunchFailure("login_flow_not_requested");
        Object rawResult = input.getExtras() == null ? null : input.getExtras().get(EXTRA_RESULT_CALLBACK);
        Object rawReturn = input.getExtras() == null ? null : input.getExtras().get(EXTRA_RETURN_CALLBACK);
        if (!(rawResult instanceof PendingIntent)) throw new LaunchFailure("login_result_callback_invalid");
        if (!(rawReturn instanceof PendingIntent)) throw new LaunchFailure("login_return_callback_invalid");
        PendingIntent result = (PendingIntent) rawResult, back = (PendingIntent) rawReturn;
        String creator = result.getCreatorPackage();
        if (creator == null || creator.isEmpty() || !creator.equals(back.getCreatorPackage()))
            throw new LaunchFailure("login_callback_creator_mismatch");
        String actualLabel;
        try {
            ApplicationInfo info = context.getPackageManager().getApplicationInfo(creator, 0);
            actualLabel = context.getPackageManager().getApplicationLabel(info).toString();
        } catch (android.content.pm.PackageManager.NameNotFoundException ignored) {
            throw new LaunchFailure("login_callback_creator_unavailable");
        } catch (SecurityException ignored) { throw new LaunchFailure("login_callback_creator_denied"); }
        int protocol = input.getIntExtra("protocol_version", 1);
        if (protocol != 1 && protocol != 2) throw new LaunchFailure("unsupported_login_protocol");
        if (protocol == 2 && !MusicCredentialCaller.allowed(creator)) throw new LaunchFailure("login_caller_not_allowed");
        Collection<?> names = names(input.getExtras().get(CredentialRequestActivity.EXTRA_COOKIE_NAMES), "site_");
        CredentialCookiePolicy.Request request = validate("site_",
                input.getStringExtra(CredentialRequestActivity.EXTRA_SITE_URL), names,
                input.getStringExtra(CredentialRequestActivity.EXTRA_REQUEST_ID));
        String url = input.getStringExtra(CredentialRequestActivity.EXTRA_LOGIN_URL);
        if (url == null) url = request.siteUrl;
        CredentialCookiePolicy.Request login = validate("login_", url, names, request.requestId);
        java.net.URI site = java.net.URI.create(request.siteUrl), destination = java.net.URI.create(url);
        boolean sameOrigin = request.host.equals(login.host) && port(site) == port(destination);
        String document = protocol == 2 ? input.getStringExtra("bootstrap_html") : null;
        if (protocol == 1 && !sameOrigin || document != null && !sameOrigin)
            throw new LaunchFailure("login_origin_mismatch");
        if (document != null) {
            if (document.isEmpty()) throw new LaunchFailure("login_document_empty");
            if (document.length() > 300000) throw new LaunchFailure("login_document_too_large");
            if (!site.getRawPath().equals("/")) throw new LaunchFailure("login_document_site_path_invalid");
        }
        Object rawRequired = input.getExtras().get(CredentialRequestActivity.EXTRA_REQUIRED_COOKIE_NAMES);
        List<String> required = validate("required_", request.siteUrl,
                rawRequired == null ? names : names(rawRequired, "required_"), request.requestId).names;
        if (!request.names.containsAll(required)) throw new LaunchFailure("required_cookie_not_requested");
        String destinationLabel = safeName(input.getStringExtra("caller_display_name"));
        if (destinationLabel == null) destinationLabel = safeName(actualLabel);
        if (destinationLabel == null) destinationLabel = creator;
        return new CredentialLoginSession(context, request, url, required,
                "完成登录并返回" + destinationLabel, result, back, protocol,
                protocol == 2 && input.getBooleanExtra("include_site_cookies", false),
                protocol == 2 && input.getBooleanExtra("match_any_required_cookie", false), document,
                diagnosticCallback(input, creator, protocol));
    }
    static CredentialLoginSession acceptVerification(Context context, Intent input) {
        CredentialLoginSession session = create(context, input);
        if (session.document == null) throw new LaunchFailure("login_document_missing");
        return session;
    }

    private static ResultReceiver diagnosticCallback(Intent input, String creator, int protocol) {
        if (protocol != 2 || !MusicCredentialCaller.allowed(creator)) return null;
        try {
            Object value = input.getExtras().get(EXTRA_DIAGNOSTICS);
            return value instanceof ResultReceiver ? (ResultReceiver) value : null;
        } catch (RuntimeException ignored) { return null; }
    }

    private static void emit(ResultReceiver callback, String code, Integer status) {
        if (callback == null) return;
        try {
            Bundle data = new Bundle();
            data.putString("code", code);
            if (status != null) data.putInt("status", status);
            callback.send(1, data);
        } catch (RuntimeException ignored) { /* Observing a login never owns its outcome. */ }
    }

    boolean observing() { return diagnostics != null; }
    void observe(String code) { emit(diagnostics, code, null); }
    void observe(String code, int status) { emit(diagnostics, code, status); }

    static void rejectLaunch(Context context, Intent input, RuntimeException failure) {
        try {
            if (input == null || input.getExtras() == null) return;
            Object rawResult = input.getExtras().get(EXTRA_RESULT_CALLBACK);
            Object rawReturn = input.getExtras().get(EXTRA_RETURN_CALLBACK);
            if (!(rawResult instanceof PendingIntent) || !(rawReturn instanceof PendingIntent)) return;
            PendingIntent result = (PendingIntent) rawResult, back = (PendingIntent) rawReturn;
            String creator = result.getCreatorPackage();
            if (creator == null || !creator.equals(back.getCreatorPackage())) return;
            int protocol = input.getIntExtra("protocol_version", 1);
            ResultReceiver diagnostics = diagnosticCallback(input, creator, protocol);
            emit(diagnostics, failure instanceof LaunchFailure ? failure.getMessage() : "login_intent_read_failed", null);
            context.getPackageManager().getApplicationInfo(creator, 0);
            Intent error = new Intent().putExtra("error_code", "invalid_request").putExtra("status", "canceled")
                    .putExtra("protocol_version", protocol)
                    .putExtra(CredentialRequestActivity.EXTRA_SITE_URL, input.getStringExtra(CredentialRequestActivity.EXTRA_SITE_URL))
                    .putExtra("result_code", Activity.RESULT_CANCELED)
                    .putExtra(CredentialRequestActivity.EXTRA_REQUEST_ID, input.getStringExtra(CredentialRequestActivity.EXTRA_REQUEST_ID));
            deliver(context, result, back, Activity.RESULT_CANCELED, error, diagnostics);
        } catch (Exception ignored) { /* Invalid or vanished callers never open a waiting page. */ }
    }

    private static int port(java.net.URI uri) { return uri.getPort() < 0 ? 443 : uri.getPort(); }
    private static CredentialCookiePolicy.Request validate(String prefix, String url, Collection<?> names, String id) {
        try { return CredentialCookiePolicy.validate(url, names, id); }
        catch (CredentialCookiePolicy.ValidationFailure failure) { throw new LaunchFailure(prefix + failure.getMessage()); }
    }

    private static Collection<?> names(Object value, String prefix) {
        if (value instanceof String[]) return Arrays.asList((String[]) value);
        if (value instanceof ArrayList<?>) return (ArrayList<?>) value;
        throw new LaunchFailure(prefix + (value == null ? "cookie_names_missing" : "cookie_names_wrong_type"));
    }
    private static String safeName(String value) {
        if (value == null) return null;
        StringBuilder result = new StringBuilder();
        for (int i = 0; i < value.length() && result.codePointCount(0, result.length()) < 32;) {
            int point = value.codePointAt(i); i += Character.charCount(point);
            if (!Character.isISOControl(point) && Character.getType(point) != Character.FORMAT) result.appendCodePoint(point);
        }
        String clean = result.toString().trim();
        return clean.isEmpty() ? null : clean;
    }

    boolean abandonFor(CredentialLoginSession replacement) {
        if (!state.supersede(resultCallback.getCreatorPackage(), replacement.resultCallback.getCreatorPackage())) return false;
        observe("browser_request_superseded");
        retire();
        return true;
    }

    void launch() {
        observe("browser_request_accepted");
        if (!CredentialLoginFlow.begin(this)) { fail("login_flow_busy"); return; }
        main.post(new Runnable() {
            @Override public void run() {
                // NoDisplay has finished before this command runs; a superseded request must not reopen a tab.
                if (!isActive()) return;
                if (protocol == 2) {
                    try {
                        if (document == null) {
                            main.postDelayed(loginTimeout, 240000);
                            temporary = new CredentialTemporaryTab(context, CredentialLoginSession.this, loginUrl);
                            temporary.open();
                            observe("temporary_tab_dispatched");
                        } else {
                            openVerification();
                            observe("verification_window_dispatched");
                        }
                    } catch (android.content.ActivityNotFoundException ignored) {
                        observe(temporary != null ? "temporary_tab_component_missing" : "verification_component_missing");
                        fail("login_open_failed");
                    } catch (SecurityException ignored) {
                        observe(temporary != null ? "temporary_tab_open_denied" : "verification_window_open_denied");
                        fail("login_open_failed");
                    } catch (RuntimeException ignored) {
                        observe(temporary != null ? "temporary_tab_open_failed" : "verification_window_open_failed");
                        fail("login_open_failed");
                    }
                    return;
                }
                Intent open = new Intent(Intent.ACTION_VIEW, Uri.parse(loginUrl));
                open.setClassName(context.getPackageName(), "org.chromium.chrome.browser.ChromeTabbedActivity");
                open.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_SINGLE_TOP);
                open.putExtra(android.provider.Browser.EXTRA_CREATE_NEW_TAB, true);
                open.putExtra(android.provider.Browser.EXTRA_APPLICATION_ID, context.getPackageName());
                open.putExtra("com.google.android.apps.chrome.EXTRA_OPEN_NEW_INCOGNITO_TAB", false);
                try { context.startActivity(open); }
                catch (RuntimeException ignored) { fail("login_open_failed"); }
            }
        });
    }
    private void openVerification() {
        // The main process keeps only a flow reservation; it can be reclaimed while WebView is visible.
        ResultReceiver lifecycle = new ResultReceiver(main) {
            @Override protected void onReceiveResult(int code, Bundle data) {
                if (code == CredentialVerificationActivity.READY && data != null) {
                    Messenger control = data.getParcelable(CredentialVerificationActivity.CONTROL);
                    if (isActive()) verificationControl = control;
                    else stopVerification(control);
                } else if (code == CredentialVerificationActivity.CLOSED) {
                    releaseVerification();
                }
            }
        };
        Intent open = new Intent(context, CredentialVerificationActivity.class)
                .setAction(CredentialRequestActivity.ACTION_REQUEST)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP | Intent.FLAG_ACTIVITY_EXCLUDE_FROM_RECENTS)
                .putExtra(CredentialVerificationActivity.LIFECYCLE, lifecycle)
                .putExtra(EXTRA_RESULT_CALLBACK, resultCallback).putExtra(EXTRA_RETURN_CALLBACK, returnCallback)
                .putExtra(CredentialRequestActivity.EXTRA_LOGIN_FLOW, true).putExtra("protocol_version", protocol)
                .putExtra(CredentialRequestActivity.EXTRA_LOGIN_URL, loginUrl)
                .putExtra(CredentialRequestActivity.EXTRA_SITE_URL, request.siteUrl)
                .putExtra(CredentialRequestActivity.EXTRA_REQUEST_ID, request.requestId)
                .putStringArrayListExtra(CredentialRequestActivity.EXTRA_COOKIE_NAMES, new ArrayList<>(request.names))
                .putStringArrayListExtra(CredentialRequestActivity.EXTRA_REQUIRED_COOKIE_NAMES, new ArrayList<>(required))
                .putExtra("include_site_cookies", includeSiteCookies).putExtra("match_any_required_cookie", anyRequired)
                .putExtra("completion_label", label).putExtra("bootstrap_html", document);
        if (diagnostics != null) open.putExtra(EXTRA_DIAGNOSTICS, diagnostics);
        document = null;
        context.startActivity(open);
        main.postDelayed(verificationLeaseTimeout, 250000);
    }

    private void releaseVerification() {
        verificationControl = null;
        retire();
    }

    void finishVerification(String error, String header) {
        if (error != null) { fail(error); return; }
        if (!state.beginFetch(true)) return;
        List<CredentialCookiePolicy.Cookie> cookies = new ArrayList<>();
        for (Map.Entry<String, String> entry : VerificationCookieHeader.parse(header, required).entrySet()) {
            cookies.add(new CredentialCookiePolicy.Cookie(entry.getKey(), entry.getValue(),
                    request.host, request.path, true, false));
        }
        received(cookies, true);
    }

    private static void stopVerification(Messenger control) {
        if (control == null) return;
        try { control.send(Message.obtain(null, CredentialVerificationActivity.STOP)); }
        catch (RemoteException ignored) { }
    }

    @Override public boolean isActive() { return state.isActive(); }
    @Override public boolean accepts(Activity activity) {
        return protocol == 1 ? CredentialLoginFlow.Owner.super.accepts(activity)
                : temporary != null && temporary.owns(activity);
    }
    void temporaryFailed(String code) { fail(code); }
    @Override public String completionLabel() { return label; }
    @Override public void returnFromLogin() {
        if (!state.beginFetch(CredentialLoginFlow.isBrowserReady(this))) return;
        observe("cookie_fetch_started");
        CredentialLoginFlow.setFetching(this, true);
        main.postDelayed(timeout, 15000);
        try {
            CredentialCookieBridge.Listener listener = new CredentialCookieBridge.Listener() {
                @Override public void onCookies(List<CredentialCookiePolicy.Cookie> cookies) { received(cookies); }
                @Override public void onError(String code) { fail(code); }
                @Override public void onDiagnostic(String code) { observe(code); }
            };
            handle = protocol == 1 ? CredentialCookieBridge.fetch(request, listener)
                    : CredentialCookieBridge.fetchTemporary(request, temporary.profile(), includeSiteCookies, listener);
        } catch (ReflectiveOperationException ignored) {
            observe("cookie_fetch_bridge_failed"); fail("cookie_store_unavailable");
        } catch (IllegalStateException ignored) {
            observe("cookie_fetch_profile_unavailable"); fail("cookie_store_unavailable");
        } catch (SecurityException ignored) {
            observe("cookie_fetch_denied"); fail("cookie_store_unavailable");
        } catch (Exception ignored) { observe("cookie_fetch_start_failed"); fail("cookie_store_unavailable"); }
    }
    private void received(List<CredentialCookiePolicy.Cookie> cookies) { received(cookies, false); }

    private void received(List<CredentialCookiePolicy.Cookie> cookies, boolean webView) {
        if (sent || !state.isActive()) return;
        try {
            JSONArray array = new JSONArray();
            LinkedHashSet<String> found = new LinkedHashSet<String>();
            for (CredentialCookiePolicy.Cookie cookie : cookies) {
                // The bridge has applied the partition check against the Chromium PSL.
                if (!(includeSiteCookies
                        ? CredentialCookiePolicy.allowsSite(request, cookie.name, cookie.domain, cookie.path, "", null)
                        : CredentialCookiePolicy.allows(request, cookie.name, cookie.domain, cookie.path, ""))) continue;
                JSONObject item = new JSONObject();
                item.put("name", cookie.name); item.put("value", cookie.value);
                item.put("domain", cookie.domain); item.put("path", cookie.path);
                item.put("secure", cookie.secure);
                if (!webView) item.put("http_only", cookie.httpOnly);
                array.put(item); found.add(cookie.name);
            }
            CredentialLoginSessionState.Reply reply = state.cookies(found, webView || CredentialLoginFlow.isBrowserReady(this));
            if (reply == CredentialLoginSessionState.Reply.IGNORE) return;
            if (reply == CredentialLoginSessionState.Reply.FOREGROUND_LOST) { fail("request_left_foreground"); return; }
            disposeFetch();
            if (reply == CredentialLoginSessionState.Reply.RETRY) {
                if (webView) { fail("verification_incomplete"); return; }
                observe(found.isEmpty() ? "cookie_fetch_no_site_cookies" : "cookie_fetch_required_cookie_missing");
                CredentialLoginFlow.setFetching(this, false);
                CredentialLoginFlow.showRetry(this);
                return;
            }
            JSONArray missing = new JSONArray();
            for (String name : request.names) if (!found.contains(name)) missing.put(name);
            String status = missing.length() == 0 ? "complete" : "partial";
            JSONObject json = new JSONObject();
            json.put("protocol_version", protocol); json.put("site_url", request.siteUrl);
            json.put("request_id", request.requestId); json.put("status", status);
            json.put("cookies", array); json.put("missing_names", missing);
            String payload = json.toString();
            if (payload.length() > 131072) { fail("result_too_large"); return; }
            observe("browser_credentials_ready");
            send(Activity.RESULT_OK, base(status).putExtra(CredentialRequestActivity.EXTRA_CREDENTIALS_JSON, payload));
        } catch (Exception ignored) { fail("result_encoding_failed"); }
    }
    @Override public void cancelFromLogin() {
        if (state.cancel(CredentialLoginFlow.isBrowserReady(this))) {
            observe("browser_cancel_pressed");
            fail("user_canceled");
        }
    }
    private Intent base(String status) {
        return new Intent().putExtra("protocol_version", protocol).putExtra("status", status)
                .putExtra(CredentialRequestActivity.EXTRA_SITE_URL, request.siteUrl)
                .putExtra(CredentialRequestActivity.EXTRA_REQUEST_ID, request.requestId);
    }
    private void fail(String code) {
        if (sent) return;
        observe(code);
        send(Activity.RESULT_CANCELED, base("canceled").putExtra("error_code", code));
    }
    private void send(int resultCode, Intent result) {
        if (sent) return;
        retire();
        result.putExtra("result_code", resultCode);
        String failure = deliver(context, resultCallback, returnCallback, resultCode, result, diagnostics);
        if (failure != null) toast(failure);
    }

    private static String deliver(Context context, PendingIntent resultCallback, PendingIntent returnCallback,
            int resultCode, Intent result, ResultReceiver diagnostics) {
        try { resultCallback.send(context, resultCode, result); }
        catch (PendingIntent.CanceledException ignored) {
            emit(diagnostics, "browser_result_callback_cancelled", null);
            return "来源应用已结束本次登录，请回到应用重新登录";
        } catch (SecurityException ignored) {
            emit(diagnostics, "browser_result_callback_denied", null);
            return "登录结果暂时无法交付，请回到来源应用重试";
        } catch (RuntimeException ignored) {
            emit(diagnostics, "browser_result_callback_failed", null);
            return "登录结果暂时无法交付，请回到来源应用重试";
        }
        emit(diagnostics, "browser_result_dispatched", null);
        try { returnCallback.send(); }
        catch (PendingIntent.CanceledException ignored) {
            emit(diagnostics, "browser_return_callback_cancelled", null);
            return "登录结果已交付，请手动返回来源应用";
        } catch (SecurityException ignored) {
            emit(diagnostics, "browser_return_callback_denied", null);
            return "请手动返回来源应用查看登录结果";
        } catch (RuntimeException ignored) {
            emit(diagnostics, "browser_return_callback_failed", null);
            return "请手动返回来源应用查看登录结果";
        }
        emit(diagnostics, "browser_return_dispatched", null);
        return null;
    }
    private void retire() {
        sent = true;
        state.finish();
        dispose();
    }
    private void dispose() {
        main.removeCallbacks(loginTimeout);
        main.removeCallbacks(verificationLeaseTimeout);
        disposeFetch();
        CredentialLoginFlow.end(this);
        if (temporary != null) { temporary.close(); temporary = null; }
        stopVerification(verificationControl);
        verificationControl = null;
        document = null;
    }
    private void disposeFetch() {
        main.removeCallbacks(timeout);
        if (handle != null) { handle.cancel(); handle = null; }
    }
    private void toast(String message) { Toast.makeText(context, message, Toast.LENGTH_LONG).show(); }
}
