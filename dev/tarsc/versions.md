# Compiler and runtime revisions

Set `TARS_ROOT` to the directory containing the SDK checkouts, such as java, go and tup. When using a standalone docs checkout, set this explicitly. The examples accept a separate compiler through TARSC_DEMO. SDK builds follow their own tarsc.lock. A matching version string alone cannot confirm the archive and executable SHA-256 checksums.

| Target | Required files and example revisions | If unavailable |
| --- | --- | --- |
| Android | TarsJava fd90621 with tarsc.lock 1.1.0 provides tars-android and tars-codec 2.0.0 | TarsJava 6792788 lacks both modules. Obtain a matching [ZIP or Maven Local build](../tarsandroid/install.md) |
| Swift | TarsTup 29c605b includes tup-swift/Package.swift and Sources/TarsKit | TarsTup 0ee48ea lacks the package. [Codable](../tarsios/codable.md) needs just Foundation |
| Objective-C | TarsTup 29c605b supplies TarsObjectV2.h for compatibility output | 0ee48ea uses JceObjectV2.h. Keep matching old sources or generate [Foundation models](../tarsios/objc.md) |
| C# | Native code includes the codec. Legacy TUP needs tup/tup-csharp | Keep the two [generation modes](../tarscsharp/migration.md) separate |

These are reference combinations. Verify the files in your checkout before running a platform build. For TarsJava, run `sh scripts/install-tarsc.sh --resolve` from java to locate the verified compiler after installation. On upgrade, regenerate into a clean directory, repeat the [sample checks](demo/README.md) and retain the previous generated code and runtime together for rollback.
