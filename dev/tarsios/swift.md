# Use Swift Package Manager with TarsKit

In Xcode, choose Add Local Package and select tup-swift in TarsTup. Link TarsKit to the app target. Check for Package.swift and Sources/TarsKit. For older checkouts see [Runtime versions](../tarsc/versions.md). Use Swift 5.7 or later. JSON-only projects can use [Codable](codable.md) alone.

## Verify on the command line

Place [Hello.tars](../tarsc/Hello.tars) in an empty directory. Set TARS_ROOT to the parent of tup. Save the two files below. The example reads object fields without a TUP header or network frame.

Package.swift

```swift
// swift-tools-version: 5.7
import PackageDescription
import Foundation
let root = ProcessInfo.processInfo.environment["TARS_ROOT"]!
let package = Package(name: "Probe",
    dependencies: [.package(path: root + "/tup/tup-swift")],
    targets: [.executableTarget(name: "Probe", dependencies: [
        .product(name: "TarsKit", package: "tup-swift")
    ])])
```

main.swift

```swift
import Foundation
import TarsKit
let stream = TarsOutputStream()
try User(no: 1, name: "Tars").writeTo(stream)
var copy = User()
try copy.readFrom(TarsInputStream(stream.data))
precondition(copy.no == 1 && copy.name == "Tars")
print(stream.data.map { String(format: "%02x", $0) }.joined())
```

```sh
mkdir -p Sources/Probe
cp main.swift Sources/Probe/
tarsc --swift_out=codec_only:Sources/Probe Hello.tars
swift run Probe
```

Expect `0001160454617273`. In Xcode add Sources/Probe/TestApp/HelloTypes.swift to the app target and leave out the command-line main.swift. Verify the read path with a [fixed fixture](codec.md). Create a new stream per message and handle decoding errors. For the C runtime, compare the raw bytes after writing the two User fields in tag order. Compare the same fields with [Android](../tarsandroid/codec.md) and [C#](../tarscsharp/codec.md).

`codec_only` supports scalars and `vector<byte>`. Check the schema before using nested structures, ordinary lists or enum fields. JSON cannot replace binary Tars data. Default RPC files require additional runtime support. This example checks models and serialization only. See [Swift modes](../tarsc/swift.md) and [isolating duplicate names](modules.md).
