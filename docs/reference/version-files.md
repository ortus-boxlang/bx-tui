---
title: Version files
order: 8
summary: Where the version-snapshot.properties and version-latest.properties files of the module live and how a tool reads them.
---

# Version files

Every build of `development` and `main` publishes a small `.properties` file with the current version of the module, like BoxLang does for itself. A tool, an installer or a script can read it to learn the newest version without scanning folders.

## Where they live

The files sit in the root of the module folder on the Ortus downloads server:

```
https://downloads.ortussolutions.com/ortussolutions/boxlang-modules/bx-tui/version-snapshot.properties
https://downloads.ortussolutions.com/ortussolutions/boxlang-modules/bx-tui/version-latest.properties
```

| File | Written by | `version` |
| --- | --- | --- |
| `version-snapshot.properties` | a push to `development` | the version of `gradle.properties` with `-snapshot` |
| `version-latest.properties` | a push to `main` (a release) | the version of `gradle.properties` |

`.github/workflows/native.yml` writes them with `bin/version-properties.sh`, after the five native builds passed, and uploads them with the S3 credentials of the repository. Without the credentials the step is skipped and the workflow stays green, like the other uploads.

## Keys

It is a Java `.properties` file with one key per line:

| Key | Meaning |
| --- | --- |
| `version` | the module version, for example `1.0.0` or `1.0.0-snapshot` |
| `buildDate` | UTC, `yyyy-MM-dd HH:mm:ss`, the format of the BoxLang file |
| `matchbox` | the [MatchBox](https://matchbox.boxlang.io) (RUST) build the module was built and started with: the `version` of the `version-snapshot.properties` that [MatchBox](https://matchbox.boxlang.io) publishes with its `snapshot` release. Left out when that file cannot be read |
| `boxlang` | `boxlangVersion` of `gradle.properties` (with `-snapshot` on `development`), the BoxLang the module is built against |

An example:

```
version=1.0.0-snapshot
buildDate=2026-12-14 09:30:12
matchbox=1.0.0-snapshot+338
boxlang=1.20.0-snapshot
```

## Read them

```bash
# the newest snapshot version
curl -fsS https://downloads.ortussolutions.com/ortussolutions/boxlang-modules/bx-tui/version-snapshot.properties \
  | grep '^version=' | cut -d= -f2

# the latest release, and the MatchBox it was built with
curl -fsS https://downloads.ortussolutions.com/ortussolutions/boxlang-modules/bx-tui/version-latest.properties
```

A key can be missing (`matchbox` for example), so a reader treats every key but `version` and `buildDate` as optional.

## Make or check one locally

```bash
bin/version-properties.sh generate snapshot build/s3/root              # writes build/s3/root/version-snapshot.properties
bin/version-properties.sh check snapshot build/s3/root/version-snapshot.properties
```

`check` fails unless the file has `version` and `buildDate`, no unknown or repeated key, the version of `gradle.properties` for that channel and a `boxlang` that matches `boxlangVersion`. The `Version files` job of `.github/workflows/pr.yml` runs both commands, and a bad file, on pull requests that change the script, `gradle.properties` or the workflow.
