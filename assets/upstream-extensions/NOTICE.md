# Optional original upstream extensions
This application packages the unmodified Mozilla Add-ons releases. Neither
extension is installed automatically, modified, nor represented as a Kannova
implementation. Gecko verifies signature, compatibility and blocklist policy
at installation; packaging pins verify identity and bytes.

* uBlock Origin 1.77.4 — Raymond Hill and contributors, GPL-3.0-only.
  Official source: https://github.com/gorhill/uBlock/tree/1.77.4
  AMO download: https://addons.mozilla.org/firefox/downloads/file/5316374/ublock_origin-1.77.4.xpi
  SHA256: 5ffd52b863d5a02a639423e90252f7a7f8866c5599e360970f4d1f69dfc4b74a
* SponsorBlock 6.1.7 — Ajay Ramachandran and contributors, LGPL-3.0-only.
  Official source: https://github.com/ajayyy/SponsorBlock
  AMO download: https://addons.mozilla.org/firefox/downloads/file/4897574/sponsorblock-6.1.7.xpi
  SHA256: 0d50e1632c6f15ee15a543e670e1c572974605a5c02622916e08e026803df83f

Package source archives and included licenses must accompany any authorized
public redistribution in accordance with upstream licensing obligations.
SponsorBlock uses community-provided segment data; unavailable data cannot be
inferred. Its optional view-count telemetry may disclose video/segment
identifiers. Disable it in the original extension's settings if desired.
Kannova's independent bounded network filter remains user-controlled even
with the genuine uBlock Origin enabled. It is not a claim every ad is blocked.
