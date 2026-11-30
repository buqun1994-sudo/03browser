package org.chromium.chrome.browser.cookies;
import java.util.ArrayList;
public final class CookiesFetcher {
    public static final ArrayList<CookiesFetcher> instances = new ArrayList<CookiesFetcher>();
    public static int calls;
    public CookiesFetcher(Object marker) { instances.add(this); }
    public void bridgeFetch(Object profile) { calls++; }
}
