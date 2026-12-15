---
title: "Signer"
summary: "Signs the native binaries `bxtui build --sign` makes, and notarizes the macOS ones."
tags: [api, docbox]
---

# Signer

`cli.support.Signer` &middot; Class

Signs the native binaries `bxtui build --sign` makes, and notarizes the macOS ones. It carries out the process. It carries no
certificate: every developer brings their own identity, and the identity comes from environment variables only, never from a
command line argument (the shell would keep it in its history), and it is never written to a file or to a log.

| Variable | For | Meaning |
| --- | --- | --- |
| `BXTUI_MACOS_SIGN_IDENTITY` | macOS | The signing identity: `Developer ID Application: Name (TEAMID)`, or the hash of the certificate in the keychain. |
| `BXTUI_MACOS_NOTARY_PROFILE` | macOS | The keychain profile that `xcrun notarytool store-credentials` made. The best way to give notarytool its credentials. |
| `BXTUI_MACOS_NOTARY_APPLE_ID`, `BXTUI_MACOS_NOTARY_TEAM_ID`, `BXTUI_MACOS_NOTARY_PASSWORD` | macOS | The other way: an Apple ID, its team and an app specific password. All three, or none. |
| `BXTUI_WINDOWS_CERT_FILE` | Windows | A `.pfx` certificate file. |
| `BXTUI_WINDOWS_CERT_PASSWORD` | Windows | The password of that file (leave it out when the file has none). |
| `BXTUI_WINDOWS_CERT_THUMBPRINT` | Windows | The thumbprint of a certificate in the Windows certificate store (`signtool` only). Instead of the file. |
| `BXTUI_TIMESTAMP_URL` | Windows | The RFC 3161 timestamp server. Default `http://timestamp.digicert.com`. |

What it runs, in this order, for a binary:

- macOS: `codesign --force --options runtime --timestamp --sign <identity> <binary>`, then `codesign --verify --strict`. With notarization
  credentials: `ditto -c -k --keepParent <binary> <zip>` and `xcrun notarytool submit <zip> --wait`, which must answer `Accepted`. A bare Mach-O
  program cannot be stapled (only an app, a package or a disk image can hold a ticket), so the ticket stays on Apple's servers and Gatekeeper
  asks for it online. Last, `spctl --assess --type execute` is run and its answer is printed, but it does not decide: it often says
  "does not seem to be an app" about a command line program that is signed and notarized.
- Windows: `signtool sign /fd SHA256 /td SHA256 /tr <timestamp> ...`, then `signtool verify /pa`. On a host that is not Windows, `osslsigncode`
  (`sign`, then `verify`), which needs the certificate as a file.
- Linux: nothing is signed. The message says so.

A signature changes the end of a file, and a native binary of [MatchBox](https://matchbox.boxlang.io) (RUST) finds its program by reading the
end of its own file (the last bytes are the marker `MBMODS`). So after the step that signs, `sign()` checks that the marker is still the last
thing in the file, and fails when it is not: the signed file would start and find no program. That check is a guard, not a fix. Whether a
signed MatchBox binary keeps working is something only a real run on a Mac and a Windows machine can say, and if it does not, MatchBox has
to store the program where a signature does not move it (see `docs/design/cross-target-native-builds.md`).

The tools are looked up on the PATH, so a spec puts fake programs there. A binary of an operating system whose tools this machine
does not have is refused before anything is built, and the message points at the CI recipe in `docs/guides/packaging.md`:
it never skips a signature quietly and never leaves a binary that looks signed and is not. A binary that fails to sign is deleted.
Every message goes through `redact()`, which replaces each secret and identity value with `***`.

The real tools were not run when this was written (they need a Mac and a Windows machine with certificates): the commands, their order,
the checks and the redaction are tested with fake programs.

## Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `environment` | `struct` | &mdash; | The values that replace a variable of the process (a spec gives its own, so it never touches the real environment). |
| `path` | `string` | &mdash; | The PATH to look for the tools on. Empty means the PATH of this process. |
| `hostOs` | `string` | &mdash; | The operating system of this machine: linux, macos or windows. |
| `programs` | `any` | &mdash; | The Programs that finds and runs the tools. |

<style>
.bx-filter-toolbar { display: flex; flex-wrap: wrap; align-items: center; gap: 0.5rem; margin: 1.5rem 0; }
.bx-filter-search { flex: 1 1 12rem; min-width: 8rem; padding: 0.4rem 0.75rem; border: 1px solid var(--bxsites-border); border-radius: 999px; background: var(--bxsites-bg); color: var(--bxsites-text); font-size: 0.9rem; }
.bx-filter-chip { padding: 0.35rem 0.9rem; border: 1px solid var(--bxsites-border); border-radius: 999px; background: transparent; color: var(--bxsites-muted); font-size: 0.85rem; cursor: pointer; transition: all 0.15s ease; }
.bx-filter-chip:hover { border-color: var(--bxsites-accent); color: var(--bxsites-text); }
.bx-filter-chip.bx-filter-chip-on { background: var(--bxsites-accent); border-color: var(--bxsites-accent); color: var(--bxsites-bg); }
</style>

<div class="bx-filter" x-data="{ q: '', k: 'all' }">

<div class="bx-filter-toolbar">
<input type="search" class="bx-filter-search" x-model="q" placeholder="Search...">
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='all' }" @click="k='all'">All</button>
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='constructor' }" @click="k='constructor'">Constructor</button>
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='public' }" @click="k='public'">Public</button>
<button type="button" class="bx-filter-chip" :class="{ 'bx-filter-chip-on': k==='private' }" @click="k='private'">Private</button>
</div>


<div x-show="(k==='all'||k==='constructor')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Constructor

<div class="bx-filter-item" data-n="Any init( struct environment = {}, string path, string hostOs = &quot;linux&quot;, any programs )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Any init( struct environment = {}, string path, string hostOs = "linux", any programs )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `environment` | `struct` | no | `{}` | Values of the variables to use instead of the environment of the process. |
| `path` | `string` | no | &mdash; | The PATH to search for the tools. |
| `hostOs` | `string` | no | `linux` | The operating system of this machine. |
| `programs` | `any` | no | &mdash; | A Programs. |


</div>



</div>


<div x-show="(k==='all'||k==='public')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Public methods

<div class="bx-filter-item" data-n="Array check( required array targets )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array check( required array targets )`

Checks that every binary can be signed on this machine, before anything is built.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `targets` | `array` | yes | &mdash; | The pairs that will be built (from Platforms). |

- **Returns** The problems, one sentence each. Empty means all of them can be signed.


</div>


<div class="bx-filter-item" data-n="Array notes( required array targets )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array notes( required array targets )`

The notes about what `--sign` does not do for the targets: Linux binaries are not signed.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `targets` | `array` | yes | &mdash; | The pairs that will be built. |

- **Returns** One sentence per operating system that is not signed. Empty when every target is signed.


</div>


<div class="bx-filter-item" data-n="Array describe( required struct target, required string file )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array describe( required struct target, required string file )`

What would run for a target, with every secret hidden. A dry run prints it.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `target` | `struct` | yes | &mdash; | A pair. |
| `file` | `string` | yes | &mdash; | The path of the binary. |

- **Returns** The lines: one command per step, as the command line a person would type.


</div>


<div class="bx-filter-item" data-n="Struct sign( required struct target, required string file, required string work )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct sign( required struct target, required string file, required string work )`

Signs one binary.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `target` | `struct` | yes | &mdash; | A pair { os, arch }. |
| `file` | `string` | yes | &mdash; | The path of the binary. |
| `work` | `string` | yes | &mdash; | A folder to work in, for the zip the notarization needs. It is cleaned up. |

- **Returns** { ok, lines, message }. lines say what ran and what each tool answered (every secret hidden). ok is false when a step failed, and then the binary has been deleted.


</div>


<div class="bx-filter-item" data-n="String redact( required string text )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String redact( required string text )`

Replaces every secret and identity value in a text with `***`.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `text` | `string` | yes | &mdash; | Anything that is about to be shown. |

- **Returns** The text without them.


</div>


<div class="bx-filter-item" data-n="Struct variableNames()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct variableNames()`

- **Returns** The names of the variables, as { key : name }


</div>


<div class="bx-filter-item" data-n="Struct variableNames()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct variableNames()`

- **Returns** The names of the variables, as { key : name }


</div>



</div>


<div x-show="(k==='all'||k==='private')&&(!q||Array.from($el.querySelectorAll('.bx-filter-item')).some(el=>el.dataset.n.toLowerCase().includes(q.toLowerCase())))">


## Private methods

<div class="bx-filter-item" data-n="Array checkMacos()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array checkMacos()`

- **Returns** The problems that stop macOS binaries from being signed here


</div>


<div class="bx-filter-item" data-n="Array checkWindows()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array checkWindows()`

- **Returns** The problems that stop Windows binaries from being signed here


</div>


<div class="bx-filter-item" data-n="String windowsCertificate()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String windowsCertificate()`

- **Returns** The certificate file as an absolute path, so the tools find it from the folder they run in


</div>


<div class="bx-filter-item" data-n="String windowsTool()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String windowsTool()`

- **Returns** signtool on Windows when it is there, else osslsigncode, else an empty string


</div>


<div class="bx-filter-item" data-n="Boolean notarizing()" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean notarizing()`

- **Returns** Whether notarization credentials are set (a profile, or the Apple ID, team and password)


</div>


<div class="bx-filter-item" data-n="Array steps( required struct target, required string file, required string zip )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Array steps( required struct target, required string file, required string zip )`

The steps for a target, in the order they run.

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `target` | `struct` | yes | &mdash; | A pair. |
| `file` | `string` | yes | &mdash; | The binary. |
| `zip` | `string` | yes | &mdash; | The zip that holds it for notarization. |

- **Returns** An array of { name, command, optional, informational, signs, expect, expectLabel }. signs is true for the step that changes the file, and replaces names the file it writes that takes the place of the binary.


</div>


<div class="bx-filter-item" data-n="Boolean endsWithPayload( required string file )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Boolean endsWithPayload( required string file )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `file` | `string` | yes | &mdash; | A file. |

- **Returns** Whether the last bytes of the file are the marker of a MatchBox program (`MBMODS`, a zero and a version byte)


</div>


<div class="bx-filter-item" data-n="Struct failed( required string file, required array lines, required string reason )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `Struct failed( required string file, required array lines, required string reason )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `file` | `string` | yes | &mdash; | The binary that failed. |
| `lines` | `array` | yes | &mdash; | What ran so far. |
| `reason` | `string` | yes | &mdash; | Why it stopped. |

- **Returns** The failed result. The binary is deleted, so an unsigned file is not shipped by mistake.


</div>


<div class="bx-filter-item" data-n="String finishLine( required struct target )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String finishLine( required struct target )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `target` | `struct` | yes | &mdash; | A pair. |

- **Returns** What to tell the person when every step passed


</div>


<div class="bx-filter-item" data-n="String variable( required string key )" x-show="!q||$el.dataset.n.toLowerCase().includes(q.toLowerCase())">


### `String variable( required string key )`

| Parameter | Type | Required | Default | Description |
|---|---|---|---|---|
| `key` | `string` | yes | &mdash; | A key of the variables. |

- **Returns** Its value from the given environment, else from the process, else an empty string


</div>



</div>


</div>

