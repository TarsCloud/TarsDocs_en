# Check JSON compatibility with Codable

Replace main.swift in the [quickstart](quickstart.md) and reuse the swiftc command. Expect `1 Tars` followed by `missing name` for the valid and incomplete samples.

```swift
import Foundation

let decoder = JSONDecoder()
let data = Data(#"{"no":1,"name":"Tars","extra":true}"#.utf8)
let value = try decoder.decode(User.self, from: data)
let saved = try JSONEncoder().encode(value)
let copy = try decoder.decode(User.self, from: saved)
precondition(copy.no == 1 && copy.name == "Tars")
print(copy.no, copy.name)

do {
    _ = try decoder.decode(User.self, from: Data(#"{"no":1}"#.utf8))
    fatalError("missing name accepted")
} catch DecodingError.keyNotFound(let key, _) {
    print("missing", key.stringValue)
}
```

The extra key is discarded when re-encoding User. Initializer defaults do not automatically supply missing nonoptional keys to the decoder. Compare fields and values independently of JSON key order.

Relays that must preserve unknown fields should keep the original payload. For binary input, identify the [field stream](codec.md) or [TUP packet](tup.md) before choosing a decoder.
