# Separate Swift binary models by target

IDL modules and output directories do not automatically create Swift namespaces. Two User definitions in one target cause an invalid redeclaration. JSON projects can use [models_only,namespaced](../tarsc/multi-file.md). Version 1.1.0 rejects codec_only,namespaced. Version 1.1.0-dev.2 ignores namespaced here and still generates User. Put binary models with identical names in separate Swift modules for both versions.

## Prepare two inputs

Set TARS_ROOT as in the [TarsKit example](swift.md). In a new directory save Account.tars and Billing.tars respectively, with one module per file.

```cpp
module Account { struct User { 0 require int id; }; };
```

```cpp
module Billing { struct User { 0 require int id; }; };
```

Save Package.swift in the same directory. Each target compiles its own generated sources and depends on the same TarsKit product.

```swift
// swift-tools-version: 5.7
import PackageDescription
import Foundation
let root = ProcessInfo.processInfo.environment["TARS_ROOT"]!
let kit = Target.Dependency.product(name: "TarsKit", package: "tup-swift")
let package = Package(name: "Teams",
    dependencies: [.package(path: root + "/tup/tup-swift")],
    targets: [
        .target(name: "AccountAPI", dependencies: [kit]),
        .target(name: "BillingAPI", dependencies: [kit]),
        .executableTarget(name: "Join", dependencies: ["AccountAPI", "BillingAPI", kit])
    ])
```

Save this as main.swift. Both id fields are required integers with tag 0 and have matching semantics and encoding, so the two models can exchange field streams.

```swift
import AccountAPI
import BillingAPI
import TarsKit

let source = AccountAPI.User(id: -1)
let output = TarsOutputStream()
try source.writeTo(output)
var target = BillingAPI.User()
try target.readFrom(TarsInputStream(output.data))
precondition(target.id == source.id)
print(target.id)
```

```sh
mkdir -p Sources/Join
cp main.swift Sources/Join/
tarsc --swift_out=codec_only:Sources/AccountAPI Account.tars
tarsc --swift_out=codec_only:Sources/BillingAPI Billing.tars
swift run Join
```

Expect `-1`. For independent releases split the libraries into two packages with distinct target names. Link only their products in the consumer. Avoid adding generated Swift files to the application target again. For nested structures, enums or ordinary lists, check the [codec_only restrictions](swift.md).
