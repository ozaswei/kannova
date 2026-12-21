# Corresponding upstream source retrieval record
The [lock file](../tools/extensions-lock.json) pins the official Mozilla Add-ons packages, tagged repositories and submodules by URL, size and SHA-256. The build retrieves the signed XPI files. To restore the corresponding source archives as well, run the following from the project root.

```bash
python3 tools/fetch-extensions.py --sources
(cd upstream-source && sha256sum -c SHA256SUMS)
```

The source archives and signed packages are downloaded dependencies, excluded from Git. Their digests identify the inputs used for the tests. No bit-for-bit reconstruction of the Mozilla release packages from upstream source is claimed.

| Repository | Tag or submodule path | Exact revision |
| --- | --- | --- |
| gorhill/uBlock | 1.77.4 | 107ff911f2c091fb38ef9b3d3c7e84e2d0eb18fa |
| gorhill/codemirror-ubol | platform/mv3/extension/lib/codemirror/codemirror-ubol | a9762d064abb81c24a83de7f36507b7c0f2cbb70 |
| gorhill/s14e-serializer | platform/mv3/extension/lib/s14e-serializer | 1f028eb315c14bb11f23f0ef6c4bf6c339d3b0b1 |
| gorhill/publish-extension | publish-extension | e45c4c9b9deff033ceabf5b6717967ebca2dce67 |
| ajayyy/SponsorBlock | 6.1.7 | 0a51a4981045b66007f88ab5e8909777c725ba43 |
| ajayyy/ExtensionTranslations | public/_locales | 166548e90223a11c57713439080c1903b8853bd6 |
| ajayyy/maze-utils | maze-utils | 5e594994506ebfef5e474ef0622017961d5316a8 |

Official GitHub archive URL pattern:
`https://codeload.github.com/{repository}/tar.gz/{revision}`
Tag and submodule hashes independently resolved from official GitHub
Git-ref and recursive tree APIs. Downloaded source trees contain original
upstream license files and build scripts. Precise submodule revisions
are preserved separately. Restore into the exact paths above.
Review upstream and dependency-specific licenses, asset revisions,
complete build instructions and corresponding-source requirements before
public redistribution. No upstream build signing keys are present or needed
to install unmodified Mozilla-signed binaries.
