package com.kannova.app.updates;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.os.Build;
import java.io.*;
import java.net.*;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.regex.*;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONArray;
import org.json.JSONObject;

/** A stable, universal Edition asset. No GitHub credentials or browsing data. */
final class Release {
    static final String API = "https://api.github.com/repos/ozaswei/kannova/releases/latest";
    private static final String PREFIX = "https://github.com/ozaswei/kannova/releases/download/";
    private static final Pattern NAME = Pattern.compile("Kannova-([1-9][0-9]{0,9})-edition\\.apk");
    private static final long LIMIT = 768L * 1024 * 1024;

    final int code;
    final long bytes;
    final String url, digest, notes;

    private Release(int code, long bytes, String url, String digest, String notes) {
        this.code = code;
        this.bytes = bytes;
        this.url = url;
        this.digest = digest;
        this.notes = notes;
    }

    static class Problem extends IOException {
        private static final long serialVersionUID = 1L;
        Problem(String message) { super(message); }
    }

    static Release parse(String json) throws Exception {
        JSONObject root = new JSONObject(json);
        if (root.getBoolean("draft") || root.getBoolean("prerelease")) return null;
        JSONArray assets = root.getJSONArray("assets");
        Release best = null;
        for (int i = 0; i < assets.length(); i++) {
            JSONObject item = assets.getJSONObject(i);
            String name = item.optString("name", "");
            Matcher m = NAME.matcher(name);
            if (!m.matches() || !"uploaded".equals(item.optString("state"))) continue;
            int code = Integer.parseInt(m.group(1));
            String link = item.getString("browser_download_url");
            long size = item.getLong("size");
            String digest = item.isNull("digest") ? "" : item.getString("digest");
            if (!link.startsWith(PREFIX) || !link.endsWith("/" + name)
                    || !link.substring(PREFIX.length()).matches("[a-zA-Z0-9][a-zA-Z0-9._+-]*/" + Pattern.quote(name))
                    || (!digest.isEmpty() && !digest.matches("sha256:[0-9a-f]{64}"))
                    || size <= 0 || size > LIMIT) {
                throw new Problem("The release details are invalid. No update was installed.");
            }
            String notes = root.isNull("body") ? "" : root.optString("body").trim();
            if (notes.length() > 500) notes = notes.substring(0, 499) + "…";
            if (best == null || code > best.code) best = new Release(code, size, link, digest, notes);
        }
        return best;
    }

    static boolean trusted(URL url) {
        String host = url.getHost();
        return "https".equals(url.getProtocol()) && url.getUserInfo() == null
                && (url.getPort() == -1 || url.getPort() == 443)
                && ("github.com".equals(host) || "api.github.com".equals(host)
                || "release-assets.githubusercontent.com".equals(host)
                || "objects.githubusercontent.com".equals(host)
                || "github-releases.githubusercontent.com".equals(host));
    }

    private static HttpsURLConnection connect(String url, boolean metadata) throws IOException {
        URL current = new URL(url);
        for (int i = 0; i < 5; i++) {
            if (!trusted(current)) throw new Problem("Unexpected download destination. Update stopped.");
            HttpsURLConnection c = (HttpsURLConnection)current.openConnection();
            c.setInstanceFollowRedirects(false);
            c.setUseCaches(false);
            c.setConnectTimeout(12000);
            c.setReadTimeout(metadata ? 12000 : 30000);
            c.setRequestProperty("User-Agent", "Kannova-Edition-Android-Updater");
            c.setRequestProperty("Accept", metadata ? "application/vnd.github+json" : "application/octet-stream");
            c.setRequestProperty("Accept-Encoding", "identity");
            boolean keep = false;
            try {
                int status = c.getResponseCode();
                if (status == 200 || (metadata && status == 404 && i == 0)) {
                    keep = true;
                    return c;
                }
                if (status == 403 || status == 429) throw new Problem("GitHub limited the request. Try again later.");
                String redirect = c.getHeaderField("Location");
                if (redirect == null || !(status == 301 || status == 302 || status == 303 || status == 307 || status == 308))
                    throw new Problem("GitHub returned HTTP " + status + ". Please try again later.");
                current = new URL(current, redirect);
            } finally {
                if (!keep) c.disconnect();
            }
        }
        throw new Problem("Too many redirects. Update stopped.");
    }

    static Release latest() throws Exception {
        HttpsURLConnection c = connect(API, true);
        try {
            if (c.getResponseCode() == 404) return null;
            try (InputStream in = c.getInputStream()) {
                ByteArrayOutputStream data = new ByteArrayOutputStream();
                byte[] chunk = new byte[8192];
                for (int n; (n = in.read(chunk)) != -1;) {
                    if (data.size() + n > 1024 * 1024) throw new IOException("Metadata too large");
                    data.write(chunk, 0, n);
                }
                return parse(data.toString("UTF-8"));
            }
        } finally { c.disconnect(); }
    }

    interface Progress { void update(int percent) throws IOException; }

    void fetch(File target, Progress progress) throws Exception {
        HttpsURLConnection c = connect(url, false);
        try (InputStream in = c.getInputStream(); OutputStream out = new FileOutputStream(target)) {
            copy(in, out, progress);
        } finally { c.disconnect(); }
    }

    void copy(InputStream in, OutputStream out, Progress progress) throws Exception {
        MessageDigest hash = MessageDigest.getInstance("SHA-256");
        byte[] chunk = new byte[131072];
        long count = 0;
        int previous = -1;
        for (int n; (n = in.read(chunk)) != -1;) {
            count += n;
            if (count > bytes) throw new Problem("Unexpected file size. Update stopped.");
            hash.update(chunk, 0, n);
            out.write(chunk, 0, n);
            int pct = (int)(100 * count / bytes);
            if (pct != previous) { progress.update(pct); previous = pct; }
        }
        if (count != bytes) throw new Problem("Download incomplete. Please retry.");
        if (!digest.isEmpty()) {
            StringBuilder checksum = new StringBuilder("sha256:");
            for (byte b : hash.digest()) checksum.append(Integer.toHexString(256 + (b & 255)).substring(1));
            if (!digest.equals(checksum.toString())) throw new Problem("Checksum mismatch. Update stopped.");
        }
    }

    @SuppressWarnings("deprecation")
    static long build(PackageInfo info) {
        return Build.VERSION.SDK_INT >= 28 ? info.getLongVersionCode() : info.versionCode;
    }

    @SuppressWarnings("deprecation")
    private static Signature[] signers(PackageInfo info) {
        if (Build.VERSION.SDK_INT < 28) return info.signatures;
        return info.signingInfo == null ? null : info.signingInfo.getApkContentsSigners();
    }

    @SuppressWarnings("deprecation")
    void checkPackage(Context context, File apk) throws Exception {
        PackageManager pm = context.getPackageManager();
        // Android 9 needs GET_SIGNATURES to collect certificates when parsing
        // an archive. Compare the current signers on all API 28+ versions.
        int flags = PackageManager.GET_SIGNATURES;
        if (Build.VERSION.SDK_INT >= 28) flags |= PackageManager.GET_SIGNING_CERTIFICATES;
        PackageInfo installed = pm.getPackageInfo(context.getPackageName(), flags);
        PackageInfo incoming = pm.getPackageArchiveInfo(apk.getPath(), flags);
        if (incoming == null || !installed.packageName.equals(incoming.packageName)
                || build(incoming) != code || code <= build(installed)) {
            throw new Problem("This APK is not a newer matching Kannova build.");
        }
        Signature[] expected = signers(installed);
        if (expected == null || expected.length != 1 || !Arrays.equals(expected, signers(incoming)))
            throw new Problem("The signing certificate does not match this installation.");
    }
}
