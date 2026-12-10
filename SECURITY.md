# Security Policy

## Supported versions

| Version | Supported |
|---|---|
| Latest release | Yes |
| Older releases | No — update to the latest release |

Only the latest published release is supported. Download APKs **only** from this
repository's [Releases page](https://github.com/nay76064/skilltest-app-releases/releases).

Every release APK is signed with the same certificate; verify it against this
SHA-256 digest:

`a2a6550506f95d141993c0b54665cd4442d51002047524aa27bf986b41785c32`

```bash
apksigner verify --print-certs __APK_BASENAME__-<version>.apk
sha256sum -c __APK_BASENAME__-<version>.apk.sha256
```

## Reporting a vulnerability

The source code is not public. Please report security problems privately.

**Preferred:** use GitHub's private vulnerability reporting — open the
**Security** tab of this repository and choose *Report a vulnerability*
(enable it under Settings → Security → *Private vulnerability reporting*).

**Alternative:** email **nay76064@gmail.com**

Include, when possible:

- the affected version (`vX.Y.Z`) and Android version,
- steps to reproduce or a proof of concept,
- impact (data exposure, code execution, denial of service, ...),
- any suggested fix.

Do not open a public issue for security problems.

## What to expect

- Acknowledgement of the report as soon as possible.
- An assessment and, if valid, a fix in a subsequent release.
- Credit in the release notes unless you prefer to stay anonymous.

Please allow reasonable time for a fix before public disclosure.

## Scope

In scope: the app (Android APK), the release pipeline, and this repository's
configuration.

Out of scope: vulnerabilities in third-party dependencies that are already
reported upstream (report those to the upstream project), and issues that
require a compromised device or root access.

## Secrets

This project does not ship credentials in the repository; signing keys live
outside version control. If you find a credential exposed in the repository or
in a release artifact, report it privately through the same channel.
