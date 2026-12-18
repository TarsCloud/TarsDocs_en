# Compiler migration and rollback (preview)

Migrated SDK sources pin tarsc 1.1.1 in tarsc.lock. Preserve the old tools, lock, SDK, wheel and documentation links. In the matching compiler checkout, see docs/migration.md, CHANGELOG.md and docs/release-notes.md for command mappings, changes and test limits.

## Try one project

1. Follow the [compiler preview](tarsc.md) or use a trusted matching lock and host package in the Tars workspace. The following offline check generates a header.
2. Run the existing build in a copy with empty output. Compare public interfaces, layout and serialization. Swap clients and servers built with each generator before expanding the trial.

```bash
set -e
unset TARSC_EXECUTABLE TARSC_BIN
compiler=$(TARSC_OFFLINE=1 protoc/dist/tarsc resolve --lock protoc/dist/tarsc.lock --assets protoc/dist)
export TARSC_EXECUTABLE="$compiler"
out=$(mktemp -d)
"$compiler" --compat=tars2cpp --with-tars --dir="$out" protoc/hello.tars
test -s "$out/hello.h"
```

| Integration | Local checks and limits |
| --- | --- |
| [C++](tarscpp/tarsc.md), [Go](tarsgo/tarsc.md), [Java and Rust](tarsc-jvm-rust.md) | 16 RPC pairs and both mixed directions passed for each. C++ ABI and independent Kotlin mixed calls remain unverified |
| [Python](../hello-world/tarspython.md), [Node and TypeScript](tars.js/tars2node.md), [PHP](tarsphp/Framework/tars2php.md) | Both mixed directions and Echo in both directions with Go passed for each. PHP used TCP and TARSProtocol without Swoole |
| [Other tools](tarsc-other-tools.md) | Limit trials to verified features and retain original tools |

## Roll back

Stop rollout and save inputs and logs on verification, offline build, API or RPC failure. Run `unset TARSC_EXECUTABLE TARSC_BIN` and remove CI and build overrides. Restore the previous verified lock and package or the original tools and PATH. Configure a fresh CMake directory with the old SDK. Reinstall the old wheel if it bundled the candidate. Regenerate into an empty directory, rebuild application code and rerun the failing case and minimal two-way calls before restoring stable settings.
