# SkillTest

SkillTest is a minimal, offline Android app used to test first installs and
in-place updates. It has no accounts, analytics, ads or network backend.

**Download the signed APK from the [latest release](https://github.com/nay76064/skilltest-app-releases/releases/latest).**

## Features

- Minimal empty-activity Android app.
- Local-only installation and update testing.

## Install

1. Download `__APK_BASENAME__-<version>.apk` from the
   [Releases page](https://github.com/nay76064/skilltest-app-releases/releases).
2. Open the file on your Android device and allow installation from that source
   when prompted (sideload).
3. Requires **Android 26** or newer.

Every build is signed with the same certificate, so updates install in place —
no uninstall, no data loss.

### Verify your download

- **Signing certificate** — every release APK must present this SHA-256 digest:

  `a2a6550506f95d141993c0b54665cd4442d51002047524aa27bf986b41785c32`

  ```bash
  apksigner verify --print-certs __APK_BASENAME__-<version>.apk
  ```

- **File checksum** — each release ships a `.sha256` asset next to the APK,
  and the release notes repeat the digest:

  ```bash
  sha256sum -c __APK_BASENAME__-<version>.apk.sha256
  ```

## App info

| | |
|---|---|
| Android package | `com.example.skilltest` |
| Current version | see the [Releases page](https://github.com/nay76064/skilltest-app-releases/releases/latest) |
| Platform | Android 26 or newer; `versionCode` increments on every release |
| Source code | Not published — this repository distributes binaries only |
| License | Proprietary — see [LICENSE](LICENSE) |
| Privacy | [PRIVACY.md](PRIVACY.md) |
| Changelog | [CHANGELOG.md](CHANGELOG.md) |

## Cutting a release (maintainers)

Releases are built from the private source repository
(`nay76064/skilltest-app`); this repository publishes them.

```bash
RELEASES_DIR=../skilltest-app-releases ANDROID_DIR=. ANDROID_GRADLE=app/build.gradle.kts scripts/release.sh --tag vX.Y.Z
```

`--resume` continues an interrupted run.

Manual order (identical, and every doc uses it):

1. **Source repo** — bump `versionCode`/`versionName`, build, verify the signer
   fingerprint, commit on `main`.
2. **This repo** — add a non-empty `## [X.Y.Z] - YYYY-MM-DD` section to
   [CHANGELOG.md](CHANGELOG.md), commit and push.
3. **Source repo** — tag and push, then wait for the preflight to pass.
4. **This repo** — tag and push. The [release workflow](.github/workflows/release.yml)
   creates or updates a **draft** Release from that CHANGELOG section.
5. **Attach and publish** — upload the APK and `.sha256` to the draft (by
   release id), verify both assets, then publish.

If the workflow fails, nothing is published and `/releases/latest` does not
move. Fix the cause on `main`, delete any leftover draft, temporarily disable
the *Release tags are immutable* ruleset (Settings → Rules), delete and
re-create the tag, then re-enable the ruleset.

Keystores, signing passwords and other credentials never leave the
maintainer's machine and are never committed here. APKs are attached to GitHub
Releases, never committed to git.

## Security

Report a vulnerability privately — see [SECURITY.md](SECURITY.md).

## License

Proprietary software. Free to download and use personally; the source code is
not published, and redistribution or modification is not permitted. See
[LICENSE](LICENSE) for the full terms.
