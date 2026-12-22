# Ad protection in Kannova 4.0a Edition

The Android application bundles genuine, signed uBlock Origin and SponsorBlock packages at build time. Users decide whether to install them. The built-in guard handles native windows, redirects and some early requests, including cases that an extension cannot handle on its own.

## Enable and configure uBlock Origin

In a normal session open **Main Control → Extensions**. You can also open **Extensions** during setup or from **Guide & setup**. Choose **Install uBlock Origin**, confirm the named app dialog, review the permissions and choose Allow if acceptable. If the app offers **Retry install** after a failure, use it. An enabled extension is distinct from proof of filtering. Use Settings to check list status, then reload the page. Use only the extension's own settings to change its trusted sites. Avoid giving a webpage notification permission to view a video.

The following two files are optional user settings. They never click ads, verify challenges, or change certificate checks.

1. Append the lines in [the filter preset](ad-checks/preset/Kannova-413-My-filters.txt) to **My filters** in uBlock Origin and apply changes. These target a known popup and popunder destination, a scoped document jump and one empty layout slot.
2. Add [the rules preset](ad-checks/preset/Kannova-413-My-rules.txt) to the temporary side of **My rules**. Save, test and commit only the desired three site switches. The no-popups switch can prevent legitimate links opening in new tabs. Remove individual added lines to undo them. Leave existing personal rules alone.

The parser and switch logic from the genuine XPI accepted these entries. This is a syntax and switch check. The rules were not applied to the unmodified site-test profile. No special permissions or "automatic ad clicking" were enabled.

## Protection changes introduced in build 413

- After a top-level HTTPS navigation, when there is no active configuration yet, the independent filter checks already loaded lists for third-party top-level scripts and immediate child frames. If the request would match Balanced, it can wait up to 650 ms for actual settings. A maximum of 16 pending decisions per tab and 16 tabs is retained. Each affected tab has one timeout. Disabled protection, a closed tab, a navigation change, a mismatched origin, overflow or timeout releases the request unchanged. Ordinary media and login requests do not wait. This does not solve a request arriving before the lists themselves or after the wait expires.
- When filtering is enabled, refuse external new-window requests from WatchSeries SC, WatchSeries BAR and Miruro before showing the app's confirmation. Maximum uses this rule more widely. On other sites an extra choice can turn off external popups for that session. This may also refuse intended new windows. The observed unsolicited destination jc.oofierkouroi.qpon and its subdomains are checked for cross-host same-tab jumps. User-entered URLs and protected verification flows retain their original handling. No generic ban on the entire .qpon suffix is included.
- The real uBlock Origin installation, permission prompts and signature checks remain unchanged. The optional **Use uBlock Origin for network lists** button appears in the extension manager only when the signed package is active and Gecko reported readiness. Turning it on stops applying duplicate Kannova network lists when that signal is present. The native popup guard remains active. A private session or inactive extension falls back to the built-in layer at the selected level. The default keeps the existing network fallback because Gecko readiness alone cannot prove that the filter lists are working. Use **Restore Kannova network filtering** or disable the extension and reload to reverse the preference. An exception in one engine does not control the other.
- The build 413 protection changes left PiP, Air Remote, media logic and both upstream XPI files untouched. [The patch manifest](ad-checks/changes.tsv) records each changed or added path and both hashes against the original 413 archive. That manifest is a historical record. The current source build replaces the earlier APK comparison script and checks the packaged background.js against the checkout.

## What the tests measured

The [recorded Android checks](ad-checks/evidence/page-observations.json) cover separate emulator runs. The counts include setup steps. A passed check counts an assertion, not a blocked ad.

| Run | Checks | Observation |
| --- | ---: | --- |
| Original 413 with the signed extension | 27/27 | The app installed uBlock Origin after consent. A controlled ad script was blocked while a normal script still ran. |
| Updated popup guard | 19/19 | A controlled external window prompted under Balanced and was suppressed under Maximum. |
| Updated network selection | 40/40 | The handoff selected uBlock Origin. Removing it returned filtering to Kannova. |

The controlled HTTPS server [logged requests](ad-checks/evidence/ug2.json) before installation, with the extension active and after removal. The normal script reached the server once in each phase. The test ad script reached it once, zero times and once respectively. These counts distinguish request interception from cosmetic hiding.

There were also startup timeouts. The test needed several warm-up attempts. Only seven of 25 original public landing-page visits produced usable text without an access warning. A blank page, timeout, certificate failure or verification challenge does not count as successful blocking. Ads served by a site itself, new destinations, embedded player overlays and requests arriving before the lists load can still appear. No automatic verification, notification consent or advertising clicks are performed.

## Running the checks

Use Python 3.11+, Java 21, Node.js 24, OpenSSL, Bash, unzip and GNU tar. Run from the project root. No APK or signing credentials are needed for this suite.

```bash
python3 tools/bootstrap-toolchain.py .k39a-tools
bash ad-checks/run-local.sh
```

The first run downloads pinned upstream packages and source archives. To work offline, prepare the [verified cache](tools/edition/BUILD-EDITION.md#offline-or-cached-extensions) first. The checks verify the archives and extension payloads, run the Java navigation cases and JavaScript fixtures, parse the optional presets using uBlock Origin code and compare local replay output to recorded decisions. The final consistency checks read the earlier Android observations. They do not launch a new emulator or browse live sites.

For cosmetic browser fixtures, use a local Playwright installation and set the path of a compatible Chromium executable. The browser fixture uses local content. Use an isolated test environment.

```bash
export PLAYWRIGHT_MODULE="$(node -p "require.resolve('playwright')")"
export CHROMIUM_PATH=/path/to/chromium
bash ad-checks/run-local.sh
```

Other diagnostic checks can run independently.

```bash
export TOOLS="$PWD/.k39a-tools"
bash tests/run-secure-retry410.sh
bash tests/qa413/compile.sh "$TOOLS"
python3 tests/qa413/check-dns413.py "$TOOLS"
```

The [Android instrumentation sources](ad-checks/qa/) need a separate disposable emulator, a matching test-signed target and controlled HTTPS fixtures. Do not use a personal profile or production signing identity.

## Understanding the data

- [Early request decisions](ad-checks/evidence/compareearly.jsonl) compare 24 synthetic requests based on observed hosts. The local replay does not fetch scripts from those hosts.
- [Static request decisions](ad-checks/evidence/paired-tags.jsonl) cover 144 script and frame URLs from 16 pages. These are URL matches. The requests were not executed in the app.
- [Engine replay](ad-checks/evidence/engine.jsonl) compares the optional static rules against control destinations. The site switches are tested separately.
- [Page observations](ad-checks/evidence/page-observations.json) separate the original build, extension-enabled profiles, retries, updated builds and controls. Only compare runs with a usable page and confirmed extension state. The pipe-separated observation fields correspond to the [observer](ad-checks/qa/lab/assets/observe.js). Empty results do not establish page success.
- The optional [sampling utility](ad-checks/test/StaticTags.py) makes real web requests. It is excluded from the offline suite. Use only with an approved list of public HTTPS pages in a disposable environment.

The [build guide](tools/edition/BUILD-EDITION.md) covers the Android inputs, reproducibility checks and upstream notices.
