package com.kannova.app.updates;

import java.io.*;
import java.net.URL;
import org.json.JSONObject;
import org.json.JSONArray;

/** Run on Android, using platform JSON and the app's production DEX. */
public final class ReleaseTest {
    private static int assertions;

    private static void require(boolean condition) {
        if (!condition) throw new AssertionError("Failed check " + (assertions + 1));
        assertions++;
    }

    private static void reject(Release r, String content) throws Exception {
        try {
            r.copy(new ByteArrayInputStream(content.getBytes("UTF-8")), new ByteArrayOutputStream(), pct -> {});
            throw new AssertionError("Accepted invalid file");
        } catch (Release.Problem expected) { assertions++; }
    }

    public static void main(String[] args) throws Exception {
        String name = "Kannova-415-edition.apk";
        String url = "https://github.com/ozaswei/kannova/releases/download/test/" + name;
        JSONObject asset = new JSONObject().put("name", name).put("state", "uploaded")
                .put("size", 3).put("browser_download_url", url)
                .put("digest", "sha256:ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad");
        JSONObject root = new JSONObject().put("draft", false).put("prerelease", false)
                .put("assets", new JSONArray().put(asset));
        Release release = Release.parse(root.toString());
        require(release.code == 415);
        require(release.url.equals(url));
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        release.copy(new ByteArrayInputStream("abc".getBytes("UTF-8")), out, pct -> require(pct == 100));
        require(out.toString("UTF-8").equals("abc"));
        reject(release, "a");
        reject(release, "abcd");
        reject(release, "bad");
        require(Release.parse(root.put("draft", true).toString()) == null);
        root.put("draft", false);
        require(Release.parse(root.put("prerelease", true).toString()) == null);
        root.put("prerelease", false);
        for (String wrong : new String[]{"Kannova-415-edition-unsigned-aligned.apk",
                "Kannova-415-edition-x86.apk", "Kannova-415.apk", "info.txt"}) {
            asset.put("name", wrong);
            require(Release.parse(root.toString()) == null);
        }
        asset.put("name", name).put("state", "starter");
        require(Release.parse(root.toString()) == null);
        asset.put("state", "uploaded").put("browser_download_url", url.replace("ozaswei", "different"));
        try { Release.parse(root.toString()); throw new AssertionError("Accepted wrong repository"); }
        catch (Release.Problem expected) { assertions++; }
        for (String wrong : new String[]{"http://github.com/", "https://github.com.invalid/",
                "https://user@github.com/", "https://github.com:8080/"}) require(!Release.trusted(new URL(wrong)));
        require(Release.trusted(new URL("https://release-assets.githubusercontent.com/payload")));
        require(Release.trusted(new URL(url)));
        System.out.println("Passed " + assertions + " release checks");
    }
}
