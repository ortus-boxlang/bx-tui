---
title: Contributing
order: 5
summary: The standing rules for changes to bx-tui.
---

# Contributing

1. **Parity first.** BoxLang on the JVM is the reference. Fix [MatchBox](https://matchbox.boxlang.io) (RUST) to match unless the feature is JVM only.
2. **Document everything** with DocBox: classes, properties, public and private functions. See [Documenting code](../guides/documenting.md).
3. **Test with TestBox.** A behavior needs a spec in `src/test/bx/specs`, plus a short parity script in `src/test/bx/parity` when [MatchBox](https://matchbox.boxlang.io) must match. See [Testing](../guides/testing.md).
4. **Shape before code.** Agree the API in an issue or plan first.
5. **No new [MatchBox](https://matchbox.boxlang.io) PRs to `master`.** [MatchBox](https://matchbox.boxlang.io) changes go to `develop`.

## Build the docs

```bash
bx-module install bx-sites bx-docbox bx-image
bxSites docbox
bxSites serve
```
