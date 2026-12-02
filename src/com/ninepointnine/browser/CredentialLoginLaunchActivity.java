package com.ninepointnine.browser;

import android.app.Activity;
import android.os.Bundle;
import android.widget.Toast;

/** Theme.NoDisplay launch command. Always finishes during onCreate; never owns a waiting window. */
public final class CredentialLoginLaunchActivity extends Activity {
    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        try {
            CredentialLoginSession.create(getApplicationContext(), getIntent()).launch();
        } catch (RuntimeException failure) {
            CredentialLoginSession.rejectLaunch(getApplicationContext(), getIntent(), failure);
            Toast.makeText(getApplicationContext(), "登录请求无法打开，请回到来源应用重试", Toast.LENGTH_LONG).show();
        } finally {
            finish();
        }
    }
}
