# Set up Xcode and the runtimes

Install [tarsc](../tarsc/install.md) and Xcode Command Line Tools on macOS. Command-line models use Foundation. For iOS builds install Xcode with the iOS SDK and select a simulator or a device configured for signing.

```sh
command -v tarsc
xcrun swiftc --version
xcrun clang --version
xcrun --sdk iphonesimulator --show-sdk-path
```

If the last command cannot find the SDK, start with the [macOS examples](quickstart.md). For binary data, obtain the matching [TarsTup revision](../tarsc/versions.md). Run these checks from the workspace containing tup.

```sh
export TARS_ROOT="$PWD"
test -f tup/tup-swift/Package.swift && swift test --package-path tup/tup-swift
test -f tup/tup-oc/tup/tup/Serializable/TarsObjectV2.h && echo "V2 header found"
```

- Swift binary mode requires Swift 5.7 or later. Add `tup/tup-swift` as a local package in Xcode and link TarsKit to the target compiling the generated files.
- Objective-C models_only requires Foundation and ARC. The header check applies to legacy TUP objects. Link the corresponding implementations as well.
- TarsTup 0ee48ea lacks the Swift package and uses JceObjectV2.h. Start with models if the matching sources are unavailable. Renaming headers cannot resolve runtime differences.
