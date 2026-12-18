# Inspect TarsKit field bytes

Run the [Swift package example](swift.md) and split `0001160454617273` into two fields. Calling User.writeTo directly adds no outer header.

| Bytes | Interpretation |
| --- | --- |
| `00 01` | Tag 0, integer 1 stored in one byte |
| `16 04` | Tag 1, short string with four UTF-8 bytes |
| `54 61 72 73` | Tars |

Append this to main.swift and rerun `swift run Probe`. The fixed [Android fixture](../tarsandroid/codec.md) checks the read path independently.

```swift
let fixture = Data([0x00, 0x01, 0x16, 0x04, 0x54, 0x61, 0x72, 0x73])
precondition(stream.data == fixture)
var received = User()
try received.readFrom(TarsInputStream(fixture))
precondition(received.no == 1 && received.name == "Tars")
```

The runtime supports integers, booleans, floating-point values, UTF-8 strings and SIMPLE_LIST byte vectors. Read in ascending tag order. Optional scalars equal to their defaults may be omitted. Start a fresh stream per message and discard partially decoded objects after errors.

General containers, nested structures and enums are outside this implementation. Test empty strings, non-ASCII text, omitted optional fields and truncated input. Unknown fields can only be skipped if the runtime understands their wire type.
