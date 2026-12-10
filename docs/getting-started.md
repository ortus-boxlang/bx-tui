---
title: Getting Started
order: 2
summary: Build the module, use the core types, and run the tests.
---

# Getting started

!!! note
    The `tui()` function and the engines are not built yet (see [M1](m1.md)). Today you can use the core types directly.

## Requirements

- BoxLang 1.20 or later
- JDK 21 to build with Gradle
- Optional: a MatchBox binary, to run the parity scripts

## Build the module

```bash
./gradlew shadowJar
```

This assembles the module in `build/module`. Point a BoxLang home at it so that `bxModules.bxtui` resolves:

```bash
mkdir -p /tmp/bxhome/modules
ln -s "$PWD/build/module" /tmp/bxhome/modules/bxtui
BOXLANG_HOME=/tmp/bxhome boxlang demo.bxs
```

## Draw into a buffer

```boxlang
import bxModules.bxtui.core.Buffer;
import bxModules.bxtui.core.Style;
import bxModules.bxtui.core.Color;

grid = new Buffer( 20, 3 );
grid.write( 1, 1, "Hello", new Style().bold().foreground( Color::named( "green" ) ) );

println( grid.toText( true ) );
println( grid.toAnsi() );
```

## Run the tests

```bash
src/test/install-testbox.sh
src/test/run.sh
```

See [Testing](guides/testing.md) for what each part does.
