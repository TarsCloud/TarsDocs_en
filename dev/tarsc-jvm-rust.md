# Sharing tarsc across Java, Kotlin and Rust (preview)

Run from the workspace with JDK 21, Bash, Rust and the pinned host compiler.

```bash
set -e
unset TARSC_EXECUTABLE TARSC_BIN
sh java/scripts/install-tarsc.sh
sh rust/scripts/install-tarsc.sh
(cd java && ./gradlew :interop:compileJava :interop:checkKotlinRpc)
(cd rust && cargo build --locked -p tars-interop)
```

## Java and Kotlin

Keep using the Gradle task `generateTarsJava`. Configure `packagePrefix` and `mode` (`all`, `client` or `servant`) in `tarsIdl`. Declare additional include directories in `includeDirs` so Gradle tracks their contents.

`checkKotlinRpc` checks synchronous, Promise and coroutine calls against TarsJava over loopback. Look for `KOTLIN_RPC_OK`. For standalone generation, pass `--kotlin_opt=coroutines=false` to disable suspend extensions.

## Rust

`examples/interop/build.rs` generates bindings in Cargo's `OUT_DIR` for all IDLs under `idl/`. Each filename stem must be a unique, valid snake_case Rust module name in this example. Changes to included files trigger a rebuild.

## Offline builds and rollback

With dependencies cached, add `--offline` to Gradle and Cargo. Unset overrides to use PATH or the shared cache. Restore the previous release for its original compiler. Interop tests involving Go still need Go.
