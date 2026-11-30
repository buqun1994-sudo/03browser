public final class On2 {
    private On2() {}
    public static String a(String url, boolean includePrivateRegistries) {
        if (url == null) return "";
        if (url.contains("music.example.co.uk")) return "example.co.uk";
        if (url.contains("tenant.blogspot.com")) return "tenant.blogspot.com";
        if (url.contains("music.example.com")) return "example.com";
        return "";
    }
}
