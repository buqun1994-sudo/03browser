package com.ninepointnine.credentialfixture;

import android.app.Activity;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Parcel;
import android.os.ResultReceiver;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.view.View;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.UUID;
import org.json.JSONArray;
import org.json.JSONObject;

/** Separate caller app. Shows result metadata only; never logs, displays, or saves cookie values. */
public final class CredentialConsumerActivity extends Activity {
    private static final int REQUEST = 41;
    private static final String ACTION = "com.ninepointnine.browser.action.REQUEST_SITE_CREDENTIAL";
    private static final String ORIGIN = "https://example.com/";
    private static final String RETURN_ACTION = "com.ninepointnine.music.BROWSER_LOGIN_RETURN";
    private static final String RESULT_ACTION = "com.ninepointnine.music.BROWSER_LOGIN_RESULT";
    private static final String[] REQUIRED = {"sessionid", "sessionid_ss"};
    private static WeakReference<CredentialConsumerActivity> verificationOwner = new WeakReference<>(null);
    private TextView result;
    private EditText site, names;
    private String expectedSite, expectedId;
    private HashSet<String> expectedNames;
    private String verificationId, verificationStatus;
    private int verificationReplies, verificationReturns;
    private final HashSet<String> verificationEvidence = new HashSet<>();
    private boolean checkDiagnostics;
    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        if (getIntent().getBooleanExtra("verification_fixture", false)) {
            checkDiagnostics = getIntent().getBooleanExtra("verification_diagnostics", false);
            result = new TextView(this);
            setContentView(result);
            result.post(this::requestVerification);
            return;
        }
        LinearLayout column = new LinearLayout(this);
        column.setOrientation(LinearLayout.VERTICAL);
        column.setPadding(24, 24, 24, 24);
        TextView title = new TextView(this);
        title.setText("凭据 Activity Result 接收测试（仅显示元数据）");
        column.addView(title);
        site = new EditText(this); site.setSingleLine(true); site.setText("https://httpbin.org/");
        column.addView(site);
        names = new EditText(this); names.setSingleLine(true); names.setText("test_http_only,test_session");
        column.addView(names);
        addButton(column, "请求指定 Cookie", 0);
        addButton(column, "测试登录后返回", 10);
        addButton(column, "测试未登录保留页面", 11);
        addButton(column, "测试登录异源拒绝", 12);
        addButton(column, "测试空名称拒绝", 1);
        addButton(column, "测试 HTTP 拒绝", 2);
        addButton(column, "测试跨站点无结果", 3);
        addButton(column, "测试路径不匹配", 4);
        addButton(column, "测试指定路径可接收", 5);
        addButton(column, "测试不存在名称", 6);
        addButton(column, "测试部分命中", 7);
        addButton(column, "测试子域同站分区", 8);
        addButton(column, "核对父域种子", 9);
        result = new TextView(this);
        result.setText("未发起请求。成功结果不显示 Cookie 值。");
        column.addView(result);
        android.widget.ScrollView scroll = new android.widget.ScrollView(this);
        scroll.addView(column);
        setContentView(scroll);
    }

    private void requestVerification() {
        verificationOwner = new WeakReference<>(this);
        verificationId = UUID.randomUUID().toString().replace("-", "");
        verificationStatus = "pending";
        showVerificationStatus();
        Intent replyIntent = new Intent(this, VerificationReceiver.class).setAction(RESULT_ACTION)
                .setData(Uri.parse("mygo-browser-callback://result/" + verificationId))
                .putExtra("originating_request_id", verificationId);
        int mutable = Build.VERSION.SDK_INT >= 31 ? PendingIntent.FLAG_MUTABLE : 0;
        PendingIntent reply = PendingIntent.getBroadcast(this, 0, replyIntent, PendingIntent.FLAG_ONE_SHOT | mutable);
        Intent backIntent = new Intent(this, CredentialConsumerActivity.class).setAction(RETURN_ACTION)
                .setData(Uri.parse("mygo-browser-callback://return/" + verificationId))
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP | Intent.FLAG_ACTIVITY_SINGLE_TOP);
        PendingIntent back = PendingIntent.getActivity(this, 0, backIntent, PendingIntent.FLAG_ONE_SHOT | PendingIntent.FLAG_IMMUTABLE);
        String document = "<!doctype html><meta name='viewport' content='width=device-width'><title>Verification fixture</title>"
                + "<script>if(window.__mygoLoginDiagnosticsEnabled===true)window.__mygoLoginDiagnostics="
                + "[['qishui_qr_poll_http_error',403],['qishui_qr_poll_http_error',503]];</script>"
                + "<button style='position:fixed;left:0;top:0;width:100%;height:100%'"
                + " onclick=\"document.cookie='sessionid=fixture-value; Path=/; Secure';"
                + "document.cookie='ignored=fixture-value; Path=/; Secure';window.__mygoLoginState={get status(){"
                + "if(window.__mygoLoginDiagnostics)window.__mygoLoginDiagnostics.push(['qishui_resume_accepted']);"
                + "return 'complete'}};"
                + "this.textContent='Verified fixture'\">Verify fixture</button>";
        Intent open = new Intent(ACTION)
                .setClassName("com.ninepointnine.browser", "com.ninepointnine.browser.CredentialLoginLaunchActivity")
                .putExtra("login_flow", true).putExtra("protocol_version", 2).putExtra("include_site_cookies", true)
                .putExtra("match_any_required_cookie", true).putExtra("site_url", ORIGIN).putExtra("login_url", ORIGIN)
                .putExtra("request_id", verificationId).putExtra("cookie_names", REQUIRED)
                .putExtra("required_cookie_names", REQUIRED).putExtra("caller_display_name", "Fixture")
                .putExtra("bootstrap_html", document).putExtra("result_callback", reply).putExtra("return_callback", back);
        if (checkDiagnostics) open.putExtra("diagnostics_callback", verificationDiagnostics());
        startActivity(open);
    }

    private ResultReceiver verificationDiagnostics() {
        ResultReceiver local = new ResultReceiver(new Handler(Looper.getMainLooper())) {
            @Override protected void onReceiveResult(int result, Bundle data) {
                if (result != 1 || data == null || !data.containsKey("code") || data.size() < 1 || data.size() > 2) return;
                String code = data.getString("code");
                if ("qishui_qr_poll_http_error".equals(code)) {
                    int status = data.getInt("status", -1);
                    if (status == 403 || status == 503) verificationEvidence.add(code + "_" + status);
                } else if (data.size() == 1) {
                    verificationEvidence.add(code);
                }
                showVerificationStatus();
            }
        };
        Parcel parcel = Parcel.obtain();
        try {
            local.writeToParcel(parcel, 0);
            parcel.setDataPosition(0);
            return ResultReceiver.CREATOR.createFromParcel(parcel);
        } finally { parcel.recycle(); }
    }

    @Override protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        if (verificationId != null && RETURN_ACTION.equals(intent.getAction()) && intent.getData() != null
                && verificationId.equals(intent.getData().getLastPathSegment())) {
            verificationReturns++;
            showVerificationStatus();
        }
    }

    private void showVerificationStatus() {
        String report = "verification=" + verificationStatus + " replies=" + verificationReplies + " returns=" + verificationReturns;
        if (checkDiagnostics) {
            boolean page = verificationEvidence.contains("qishui_qr_poll_http_error_403") && verificationEvidence.contains("qishui_qr_poll_http_error_503");
            boolean delivered = verificationEvidence.contains("verification_document_injected")
                    && verificationEvidence.contains("browser_result_dispatched") && verificationEvidence.contains("browser_return_dispatched");
            boolean verdict = "canceled".equals(verificationStatus) ? verificationEvidence.contains("verification_cancel_pressed")
                    : "success".equals(verificationStatus) && verificationEvidence.contains("verification_cookie_ready")
                            && verificationEvidence.contains("qishui_resume_accepted");
            report += " diagnostics=" + (page && delivered && verdict ? "confirmed" : "pending");
        }
        result.setText(report);
    }

    private void receiveVerification(Intent intent) {
        verificationReplies++;
        verificationStatus = "invalid";
        try {
            if (!RESULT_ACTION.equals(intent.getAction()) || intent.getData() == null
                    || !verificationId.equals(intent.getData().getLastPathSegment())
                    || !verificationId.equals(intent.getStringExtra("originating_request_id"))
                    || !verificationId.equals(intent.getStringExtra("request_id"))
                    || !ORIGIN.equals(intent.getStringExtra("site_url"))
                    || intent.getIntExtra("protocol_version", 0) != 2) return;
            int code = intent.getIntExtra("result_code", Integer.MIN_VALUE);
            if (code == RESULT_CANCELED && !intent.hasExtra("credentials_json")) {
                String error = intent.getStringExtra("error_code");
                if ("user_canceled".equals(error)) verificationStatus = "canceled";
                if ("invalid_request".equals(error)) verificationStatus = "rejected";
            } else if (code == RESULT_OK) {
                JSONObject json = new JSONObject(intent.getStringExtra("credentials_json"));
                JSONArray cookies = json.getJSONArray("cookies"), missing = json.getJSONArray("missing_names");
                JSONObject cookie = cookies.getJSONObject(0);
                if (json.getInt("protocol_version") == 2 && verificationId.equals(json.getString("request_id"))
                        && ORIGIN.equals(json.getString("site_url")) && "partial".equals(json.getString("status"))
                        && cookies.length() == 1 && "sessionid".equals(cookie.getString("name"))
                        && "fixture-value".equals(cookie.getString("value")) && "example.com".equals(cookie.getString("domain"))
                        && "/".equals(cookie.getString("path")) && cookie.getBoolean("secure") && !cookie.has("http_only")
                        && missing.length() == 1 && "sessionid_ss".equals(missing.getString(0))) verificationStatus = "success";
            }
        } catch (Exception ignored) {
            // This fixture reports only protocol state, never a payload or an exception message.
        } finally {
            showVerificationStatus();
        }
    }

    public static final class VerificationReceiver extends BroadcastReceiver {
        @Override public void onReceive(Context context, Intent intent) {
            CredentialConsumerActivity owner = verificationOwner.get();
            if (owner != null && !owner.isDestroyed()) owner.receiveVerification(intent);
        }
    }

    private void addButton(LinearLayout column, String label, final int mode) {
        Button button = new Button(this); button.setText(label);
        button.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { request(mode); }
        });
        column.addView(button);
    }
    private void request(int mode) {
        expectedSite = site.getText().toString().trim();
        if (mode == 2 && expectedSite.startsWith("https://")) expectedSite = "http://" + expectedSite.substring(8);
        if (mode == 3) expectedSite = "https://example.com/";
        if (mode == 4) expectedSite = "https://httpbin.org/";
        if (mode == 5) expectedSite = "https://httpbin.org/restricted/test";
        if (mode == 8) expectedSite = "https://music.httpbin.org/";
        ArrayList<String> requested = new ArrayList<String>();
        if (mode == 8 || mode == 9) requested.add("test_domain");
        else if (mode == 4 || mode == 5) requested.add("test_restricted");
        else if (mode == 6) requested.add("test_missing_03browser");
        else if (mode != 1) for (String item : names.getText().toString().split(",")) requested.add(item.trim());
        if (mode == 7 || mode == 11) requested.add("test_missing_03browser");
        expectedNames = new HashSet<String>(requested);
        expectedId = "fixture-" + System.nanoTime();
        Intent input = new Intent(ACTION);
        input.setComponent(new ComponentName("com.ninepointnine.browser", "com.ninepointnine.browser.CredentialRequestActivity"));
        input.putExtra("site_url", expectedSite);
        input.putStringArrayListExtra("cookie_names", requested);
        input.putExtra("request_id", expectedId);
        if (mode >= 10) {
            input.putExtra("login_flow", true);
            input.putExtra("login_url", mode == 12 ? "https://example.com/login" : "https://httpbin.org/cookies");
            if (mode == 11) input.putStringArrayListExtra("required_cookie_names", new ArrayList<String>(Arrays.asList("test_missing_03browser")));
            else input.putExtra("required_cookie_names", new String[]{"test_http_only"});
        }
        try { startActivityForResult(input, REQUEST); }
        catch (RuntimeException ignored) { result.setText("无法启动浏览器凭据 Activity。"); }
    }
    @Override protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode != REQUEST) return;
        if (data == null) { result.setText("RESULT_CANCELED；没有结果数据。"); return; }
        if (resultCode != RESULT_OK) {
            if (data.hasExtra("credentials_json")) { result.setText("失败结果意外含凭据载荷"); return; }
            String code = data.getStringExtra("error_code");
            result.setText("RESULT_CANCELED；错误=" + (code == null ? "user_back" : code));
            return;
        }
        try {
            JSONObject json = new JSONObject(data.getStringExtra("credentials_json"));
            if (!expectedId.equals(json.getString("request_id")) || !expectedSite.equals(json.getString("site_url")))
                throw new IllegalArgumentException();
            JSONArray cookies = json.getJSONArray("cookies");
            StringBuilder summary = new StringBuilder("RESULT_OK\n站点／request_id匹配\n数量：" + cookies.length());
            for (int i = 0; i < cookies.length(); i++) {
                JSONObject cookie = cookies.getJSONObject(i);
                String name = cookie.getString("name");
                if (!expectedNames.contains(name) || !cookie.has("value")) throw new IllegalArgumentException();
                if (name.startsWith("test_") && !"03-browser-fixture".equals(cookie.getString("value")))
                    throw new IllegalArgumentException();
                summary.append("\n").append(name).append("；合成值匹配=true；HttpOnly=").append(cookie.getBoolean("http_only"));
                if ("test_domain".equals(name)) summary.append("；父域作用域=").append(".httpbin.org".equals(cookie.getString("domain")));
            }
            summary.append("\n状态：").append(json.getString("status"));
            summary.append("\n缺失名称：").append(json.getJSONArray("missing_names").toString());
            result.setText(summary.toString());
            data.removeExtra("credentials_json");
        } catch (Exception ignored) { result.setText("收到结果但协议核对失败（未输出凭据）。"); }
    }
}
