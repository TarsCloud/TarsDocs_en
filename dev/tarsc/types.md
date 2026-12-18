# Type mapping across the examples

[Hello.tars](Hello.tars) uses a signed 32-bit integer and a string. The [fixed fixture](../tarscsharp/compatibility.md) compares the field stream across Java, Swift and C#. For UserService, check [C# collections](../tarscsharp/types.md) and [Swift Codable properties](../tarsios/types.md) separately. Support for a model type does not guarantee a binary codec for it.

Keep long identifiers in 64-bit integer types. When passing values through JavaScript, integers outside the safe range from −9007199254740991 to 9007199254740991 can lose precision as Number. Agree on a lossless representation, such as decimal strings at a JSON boundary, and test both directions.

Preserve tags and required fields. Compare list order, dictionary contents and defaults for missing optional fields. See [protocol encoding](../../base/tars-protocol.md#main-chapter-2).
