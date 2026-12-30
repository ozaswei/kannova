# Kannova for Android

Kannova opens a website in a full-screen GeckoView browser on an Android TV, tablet or phone. Choose a start page, switch sites with bookmarks and control a TV, tablet or phone from a paired phone or tablet. The floating **⋮** button keeps the browser controls within reach while leaving the page in view.

**4.0e Edition · build 419 · Android 8.0+ · ARM64, ARMv7 and x86_64**

[Getting started](#getting-started) · [Updates](#updates) · [Air Remote](#air-remote) · [Ad protection](#ad-protection) · [Media](#media) · [Troubleshooting](#troubleshooting) · [Build and test](#build-and-test)

> [Download the signed 4.0e APK](https://github.com/ozaswei/kannova/releases/download/v4.0e-419/Kannova-419-edition.apk) or open **Main Control → Updates** in an existing Edition installation. Install over 4.0d to keep bookmarks, settings and paired devices. To stop automatically visiting a site at launch, choose **Settings → On startup → Bookmark home**. [Build from a clean checkout](#build-and-test) with `./build.sh`. No previous Kannova APK is required. The Android package is `com.kannova.app.edition`. It can coexist with the original Kannova app. Each app has its own settings, browsing data and saved pairings.

## Getting started

On first launch, select **Extensions** to review uBlock Origin and SponsorBlock. You can install either, both or neither. **Take the tour** explains the controls. **Not now** continues without installing anything. Returning users can revisit this screen through **Main Control → Guide & setup**.

1. On a device with Kannova installed, select **⋮** to open **Main Control**. A TV remote, mouse, touch or paired phone can operate the menu.
2. Enter a website address and choose **Go**. Choose **Set start page** to save it and switch to **Startup website**. **Reload** refreshes the current page.
3. Choose **+ Add bookmark** to save the current page. **Already bookmarked** indicates that the page has been saved. The first six saved links appear under **Top 6 bookmarks** in the order you set. Choose **View all & manage** for the complete list, bookmark settings, renaming, reordering, removal and undo. Move a link into the first six to put it on Main Control.
4. Use **Back** in a settings panel to return to the previous menu. **×** dismisses Main Control. **Close app** exits Kannova.

### Main Control

| Control | What you can do |
| --- | --- |
| Picture-in-picture, Download video, Download library | Float a compatible video, save a supported file and manage offline media. |
| Air Remote | Receive control on a TV, phone or tablet. Use a phone or tablet as the remote. |
| Advanced Display | Choose an [app and website theme](#themes-and-image-contrast), adjust zoom and desktop layout per site, or change brightness. |
| Cursor & input | Choose Automatic, Remote cursor, Focus navigation or touch. Adjust cursor size, speed and colour, controller settings, orientation, and floating menu position and opacity. |
| Privacy | Set protection strength, manage the original extensions, control third-party cookies and tracking parameters, review site compatibility and clear browsing data. |
| Tabs & history | Switch between up to eight lightweight tabs, reopen a recent page or open a private window on Android 9+. Private browsing disables history and bookmarking. |
| Page tools | Find text on a page, share a URL or use system voice input when available. |
| Settings | Choose a performance profile, set automatic or manual brightness, keep the screen awake, restore sessions, manage history, transfer settings and run diagnostics. |
| Guide & setup | Reopen the extension prompt, take the tour or review remote shortcuts. |
| Extensions | Install, enable or manage uBlock Origin and SponsorBlock. |
| Ad blocking | Open advanced protection settings and site exceptions. |
| Playback | Review the player and media preferences. |
| Diagnostics | Inspect device and connection information. |
| Updates | Check the installed build, review release notes and choose manual or automatic updates. |

## Bookmark home and automatic visits

In **Main Control → Settings → On startup**, choose one of these options.

| Choice | What opens on a fresh launch |
| --- | --- |
| Bookmark home | A local grid of your saved websites with shortcuts to Main Control, bookmark management and startup settings. Selecting a tile opens that site. |
| Startup website | The address saved with **Set start page**. |
| Last page | The last eligible page, falling back to the saved website when available. |

New installations start on Bookmark home after setup. An existing saved startup website stays configured on upgrade. Choosing Bookmark home retains that address and makes **Home** open the grid. To browse the grid once without changing startup, select **Settings → Open bookmark home**. Links opened explicitly and private sessions keep their separate behavior.

The grid uses existing bookmark icons and makes no preview requests to saved sites. Enabled update checks and extensions can still access the network. Repeated activation of the same pending address is suppressed. When Kannova recognizes a top-level HTTPS refusal such as HTTP 403 or 429, or certain explicit access-denied messages, it can pause automatic visits to that startup host and show Bookmark home instead. This keeps your bookmarks, cookies, and filter settings. A failed image or an unrelated request does not pause a site. Some websites use custom block messages that Kannova cannot recognize.

If a site has blocked access, use its support process. When access is restored, select **Startup website** or **Last page** again to resume automatic visits. This feature cannot lift a site block or complete a verification challenge.

### Approximate location

Location requests are off by default. For a site that needs your area, turn on **Main Control → Privacy → Ask before sharing approximate location** and reload the site. Check the HTTPS origin on the prompt. Choose **Allow once** only if you recognize it, then grant Android approximate location if prompted. A previous Android permission does not approve a new website prompt. Kannova rejects requests in private browsing and from third-party origins. It requests neither precise nor background location. Turn the switch off and reload to end active sharing. If location services are unavailable, use a manual city or postal code where offered.

## Themes and image contrast

1. Open **Main Control → Advanced Display → App & website theme**. Pick Soft Light, Midnight Dark, AMOLED Black or a matte color. Automatic uses local time. The menu, text, address field and floating button follow your choice. The current page updates without a reload.
2. Choosing a shared theme clears the override on the current site. To change just one website, choose **Theme for this site**. Overrides on other sites stay in place. For an independent menu color, open **More display options → Menu color only**.
3. For an unchanged page, choose **Original website**. This is the default. Use this option for a site that draws its own interface, or if a complex background makes text hard to read.

On a paired TV you can point at the rendering strategy or site theme with Air Remote. Select **Use app theme** at the top of the site list to clear the override. YouTube uses a lighter stylesheet around the player. Sign-in and verification screens may retain their original colours.

**Automatic (adaptive)** adjusts colors for readable text and checks visible images on changed backgrounds. On a dark page, a transparent black logo can disappear. When the theme detects that contrast loss, it puts a light background behind the logo. The reverse applies to pale logos. The effect is removable and preserves the image file, dimensions and transparency.

The renderer uses small samples in idle batches and a bounded cache. It makes no extra image requests. For images whose pixels the website does not allow Kannova to read, the fallback uses hints such as a logo label and size. It can miss unlabeled images. Photos, video, complex illustrations and mixed backgrounds may need a site override. These protections apply to the adaptive renderer. The optional Dark Reader engine uses its own rendering rules.

## Updates

Install a signed universal Edition APK once. On a TV, copy it to a USB drive, open the file with your file manager and choose **Install**. If Android asks for permission, allow that file manager to install apps. Keep the existing Edition installed to preserve its data when upgrading with a matching signature.

Open **⋮ → Main Control → Updates**. Kannova checks [the latest stable GitHub release](https://github.com/ozaswei/kannova/releases/latest) in the background each time the app opens. A new build number appears on the Updates tile when one is available. **Check now** repeats the check. Browsing can continue if GitHub is offline.

- Choose **Update** to download the new version. The first time, Android may ask you to allow installs from Kannova. Return from Settings and approve the installer if prompted.
- **Auto-update** is off by default. Turn it on to download and request installation over an unmetered connection on launch. Android can still require confirmation. If the download finishes while Kannova is in the background, return to the app to approve installation. If Android could not open the installer, choose **Confirm** in Updates to retry.
- Major builds for device testing are distributed through [GitHub Releases](https://github.com/ozaswei/kannova/releases). The app needs a newer signed universal Edition APK in the latest regular release. These builds can include features still under test. Routine code changes and unsigned workflow artifacts do not trigger updates. See the [release guide](tools/edition/BUILD-EDITION.md#publish-an-edition-update).
- Kannova verifies the download size, SHA-256 digest when supplied by GitHub, package name, build number and signing certificate. If verification fails, keep the installed version. A build signed by a different developer cannot replace it.

During an update, Kannova locks its controls and shows the download percentage. At 100% the popup changes to **Updating…** with a spinner. Android may display its own approval screen. After you approve, wait for the installation to finish. Cancelling in Android or a failed installation restores the controls. The background is blurred where supported, with a dark backdrop if the device cannot show blur. Checking for updates alone never blocks browsing.

If Android closes Kannova after installation, open it again from your apps and check the installed version under **Updates**.

## Air Remote

### Choose the receiver and the remote

The receiver is the screen you want to control. The remote is the device in your hand. Open **Main Control → Air Remote** in a regular session on both devices on the same local network.

| What you want to do | Receiver | Remote |
| --- | --- | --- |
| Control a TV from your phone | On the TV, open Air Remote. The code appears automatically. | On the phone, choose **Use as remote**. |
| Control a tablet from your phone | On the tablet, choose **Receive control**. | On the phone, choose **Use as remote**. |
| Control a phone from your tablet | On the phone, choose **Receive control**. | On the tablet, choose **Use as remote**. |

TVs always receive control. They cannot scan a pairing code, join as a controller or act as Bluetooth mice. Phones and tablets offer both Wi-Fi roles. To switch before pairing, choose **Change role** on the receiver. After pairing, disconnect first.

1. Select **Scan pairing code** on the remote and scan the receiver’s two-minute code. Alternatively, choose **Show pairing link** on the receiver, transfer the link privately and choose **Paste a pairing link** on the remote. Only use a code or link from your own screen.
2. Compare the four digits on both devices. Approve on the receiver with **Allow this session** or **Pair & remember**. The remote shows the controls. Open Air Remote on the receiver to view or disconnect the controller.
3. To reconnect, keep the receiver open in a regular Kannova session. On the remote choose **Use as remote → Reconnect saved device**. A device can remember one remote and one receiver independently. Pairing another device replaces the saved pairing for that role.
4. Use **Unpair saved remote** on the receiver and **Unpair saved device** on the controller to remove both ends of a remembered connection.

**Disconnect** ends the current connection. Choose **Use as Bluetooth mouse** to control a compatible tablet, computer or other host with standard mouse input. The phone must support the Bluetooth HID device profile. This mode sends relative movement and wheel events. The Wi-Fi remote adds Kannova-specific controls such as page jumps, text transfer and phone microphone.

**Recenter in Bluetooth mode** opens a guided reset. Select **Pause motion**, use the touchpad to move the host pointer to the middle, aim your phone at the middle and select **Set aim**. Choose **Calibrate** for a five-point setup. Calibration is saved separately for each identifiable Bluetooth host. A standard mouse cannot read the host cursor position.

### Touchpad and buttons

| Gesture | Action |
| --- | --- |
| Slide one finger, tap or double-tap | Move the pointer, click or double-click |
| Hold and drag | Drag an item or select text |
| Slide two fingers | Scroll horizontally or vertically over the panel under the pointer |
| Tap with two fingers, or pinch | Right-click, or adjust zoom |
| Swipe three fingers right or left | Navigate back or forward |
| Swipe three fingers up or down | Open Main Control or dismiss it |
| Tap with three fingers | Play or pause |
| Tap with four fingers | Toggle video fullscreen |
| Swipe four fingers up | Open Tabs & history |

The remote also has direction keys, click buttons, Back, Home, **↻ Reload website**, Main Control, volume, scrolling, **Top**, **Bottom**, **−10s**, **+10s**, playback and fullscreen. Gesture support varies by phone and remote mode.

- **Motion** starts locked. Enable motion, aim at the screen and use **Recenter**. Use five-point calibration if the pointer drifts near the edges. Adjust sensitivity, tremor reduction, idle lock and cursor timeout in remote settings. Lock motion before putting the phone down.
- **Scrolling** starts under the pointer. Continue scrolling to stay on that panel or page even when content passes under the pointer, including with Motion on. Pause briefly or move the pointer deliberately to select another pane. Tap **Top** or **Bottom** beside the touchpad for a page jump. Hold one to jump within a panel. A modal keeps its own focus. Set sensitivity to **Fine**, **Balanced** or **Fast** and adjust the distance per tap.
- **Type** opens the phone editor. Focus a supported field on the receiver first. Use **Apply to field** for text edits or **Send URL to device** to fill the address field, then choose **Go** on the receiver. Protected fields and sensitive addresses are excluded from remote readback.

**Reload website** refreshes the current page on a paired Kannova display. Close any open dialog first. In Wi-Fi mode, pointer drawing follows the display frame cycle. TV websites receive fewer hover events during rapid movement, including the final position. Click, drag and scroll commands remain separate.

## Ad protection

Kannova includes built-in network and cosmetic filters, tracking protection, popup controls and redirect-loop detection. The optional **uBlock Origin 1.77.4** and **SponsorBlock 6.1.7** packages are the original Mozilla-signed extensions. The build verifies their pinned bytes. Installation in a browsing profile requires your approval.

### Enable uBlock Origin

1. Open **Main Control → Extensions** in a regular session.
2. Choose **Install uBlock Origin → Continue**. Review the permissions and choose **Allow** if you agree. If already installed, check that it is enabled.
3. Open **Settings → Filter lists**, allow the lists to initialize and reload the site. An enabled indicator confirms startup. To check a specific request, use the uBlock Origin logger where available.
4. When the extension is ready, select **Use uBlock Origin for network lists** to avoid applying two network lists to the same requests. Kannova keeps its popup guard. Private sessions and an inactive extension use the built-in fallback at the selected protection level. Choose **Restore Kannova network filtering** to undo the selection.

### Reduce unwanted windows and redirects

Start with **Balanced**. Use **Maximum** for sites that repeatedly open external windows. If a link prompt appears, **Block external popups here this session** can silence further requests. Stronger blocking can also prevent legitimate sign-in or payment windows. Use site controls to narrow an exception.

The patch checks some early scripts and frames while settings arrive, suppresses repeated external-window prompts on selected sites and blocks a known unsolicited redirect destination. [Ad protection and test evidence](AD-PROTECTION.md) explains the limits. Optional [My filters](ad-checks/preset/Kannova-413-My-filters.txt) and [My rules](ad-checks/preset/Kannova-413-My-rules.txt) entries are provided for manual review. They are never imported automatically.

### SponsorBlock

Open **Main Control → Extensions → Install SponsorBlock**. Review the permissions and confirm if you agree. Choose segment categories in its settings. SponsorBlock can send video identifiers to its service. Skipping depends on a supported player and community-submitted timestamps. Review its reporting options before use. Kannova also has an optional creator-segment setting. If playback skips twice, keep only one segment handler enabled.

## Media

- **Picture-in-picture** floats an eligible playing video on supported devices. Allow picture-in-picture in Android settings. Select the floating player to return.
- **Download video** discovers direct media a page exposes. Choose an available file or enter a direct URL when offered. Open **Download library** to manage saved files. Only save media you have permission to download. Encrypted players, live streams and segmented media may have no direct file.
- **Voice and audio** require Android and site permission. Use **Settings → Troubleshooting → Device and voice check** for microphone and speaker tests. Available audio routes depend on the Android version and device.

### Use your phone as a Discord input

1. Update both devices. Connect a saved Wi-Fi Air Remote, open a Discord channel on the TV and choose **Main Control → Air Remote → Pair phone microphone**. Approve on the TV. **Paired** means the phone is trusted and does not mean the microphone is recording.
2. Tap **Microphone** on the phone. Grant Android microphone access if asked. Tap again after granting permission and confirm the TV the first time. Saved pairings remember the approval. A one-time connection needs fresh consent after a disconnect.
3. Within a minute, open Discord's **Voice & Video → Input Device** and select the phone model ending in **(Kannova)**. **Default** keeps the TV microphone. If the browser or Discord cannot list or accept the offered input, the TV input remains available. This feature is experimental.
4. Tap **Mute mic** to send silence while capture remains active. Hold the microphone button to stop. Leaving the page, backgrounding Kannova, disconnecting or reaching ten minutes also ends the stream. Tap **Paired** on the TV to revoke microphone access while keeping Air Remote connected.

For sound, use **Air Remote → TV audio output** and pick an available Android route. Some TVs use their own **Speakers** or **Audio system** setting. **Resume Discord audio** retries paused call audio streams. The Discord browser interface may still show its desktop-only output notice.

## Troubleshooting

| Symptom | What to check |
| --- | --- |
| The TV interface is too large | Adjust **Advanced Display → Page size for this site** and desktop layout. Check **Cursor & input** for the current cursor mode. |
| The remote cannot find the receiver | Check that both devices can reach each other on the LAN, the receiver is open in Kannova and the saved pairing is current. Guest Wi-Fi can isolate devices. |
| Video repeatedly pauses to load | **Main Control → Diagnostics** can identify a continuous 12-second wait or three recoveries from short stalls within a minute. Embedded players may hide events. Try Auto or a lower quality in the player. |
| YouTube stops after a seek | A supported decode or network error immediately after a timeline jump can trigger one retry at the requested time. Ordinary buffering does not trigger a reload. |
| The player ignores seek or fullscreen | Try the player's own button. Embedded players can restrict browser access to video controls. |
| An extension fails to start | Open a normal session, refresh the extension inventory and use **Retry verified bundled install** if offered. Review list status before handing over network filtering. |
| A certificate warning appears | Open **Main Control → Diagnostics** before navigating away. Check the device clock, failed host and certificate dates when available. **Check & retry secure connection** tests Android trust and retries the same URL only after a successful check. Gecko still verifies the certificate. A different device or network can see a different certificate. |
| A site asks for verification | Complete a legitimate site challenge directly. Never allow notifications or install a file just to dismiss a suspicious prompt. |

## Build and test

### On GitHub

Open [Build Android APK](https://github.com/ozaswei/kannova/actions/workflows/android.yml), choose **Run workflow**, select `main` and confirm. When the run finishes, open its summary and download the **Kannova-unsigned** artifact. Extract it to find the universal APK, the x86_64 emulator APK and `SHA256SUMS`. Both APKs still require [local signing](tools/edition/BUILD-EDITION.md#sign-and-install). The manual workflow uses read-only repository access and needs no signing secrets.

### On your computer

From Linux x86_64 or Ubuntu on WSL2, use Git, Bash, OpenJDK 21, Python 3.11+ and unzip. The first build downloads the pinned Android SDK, browser engine, libraries and signed extensions. No Android Studio project, previous APK or private key is needed to compile the app.

```bash
git clone https://github.com/ozaswei/kannova.git
cd kannova
./build.sh
```

The universal package is `build/Kannova-419-edition-unsigned-aligned.apk`. Use the [build and signing guide](tools/edition/BUILD-EDITION.md) before installing it. The build also produces a smaller x86_64 emulator package. Both are unsigned. An in-place update needs the signing key of the installed Edition.

The [Android project inputs](android/) include the manifest, app resources and stable resource IDs. The build assembles the reconstructed [smali application source](smali-39/), compiles runtime dependencies with D8 and includes the [browser bridge and filters](assets/). When editing [Java helpers](helpers/), regenerate their matching smali to include the changes.

### Check the controls and browser

After a build, run `python3 tests/test_controls415.py` from this directory. This checks the actual Java menu and remote callbacks with simulated Android controls. Run `TOOLS="${KANNOVA_TOOLS:-$PWD/.k39a-tools}" python3 tests/test_legacy_dialogs39a2.py` for modal ownership, shortcuts and local-only consent checks.

Run `bash tests/run-apk-web-tests.sh path/to/Kannova.apk` to test the packaged web assets. Set `PLAYWRIGHT_MODULE` and `CHROMIUM_PATH` for the browser cases. These cover continuous scrolling across moving panels, deliberate retargeting, page jumps, rotation, header fitting, text contrast, PNG, WebP and SVG logos, image cache reuse and theme restoration. A simulated phone or browser cannot verify physical sensors, room audio or third-party voice acceptance.

### Check the phone input in Firefox

Run `python3 tests/FirefoxPhoneInput417.py --firefox /path/to/firefox --driver /path/to/geckodriver --asset assets/kannova-extension/voice-source.js --report /tmp/phone-input.json` with OpenSSL and NSS certutil available. This test installs a temporary extension in an isolated desktop profile, substitutes a local HTTPS origin in the test copy and passes a silent frame. It checks named input selection, a live track, termination and restoration of native device methods across extension boundaries. It does not join a call.

### Run the ad-protection checks without an APK

With the tools above installed, run `bash ad-checks/run-local.sh`. The first run restores the verified upstream files. The fixture tests themselves use local data. See the [test instructions](AD-PROTECTION.md#running-the-checks) for the optional browser tests and the offline cache.

The [recorded Android runs](ad-checks/evidence/page-observations.json) cover extension installation, popup handling and network-filter fallback. They include a controlled request that was blocked only while uBlock Origin was active. They do not establish universal ad removal, video playback on every site or physical TV performance.

### Third-party components

See the [extension notices](assets/upstream-extensions/NOTICE.md), [source revisions](upstream-source/SOURCE-MANIFEST.md), [EasyList and EasyPrivacy licence](assets/easylist-license.html), [Dark Reader licence](assets/darkreader-license.txt) and [ZXing licence](assets/zxing-license.txt). The original licences and authorship of those components remain in effect.
