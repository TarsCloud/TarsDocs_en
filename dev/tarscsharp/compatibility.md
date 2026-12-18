# Compare the same User across languages

Use `User(1, "Tars")` from [Hello.tars](../tarsc/Hello.tars). Get raw field bytes from [Android](../tarsandroid/codec.md) or [Swift](../tarsios/codec.md). Replace App/Program.cs in the [console example](quickstart.md) with this code.

```csharp
using TestApp;

var expected = Convert.FromHexString("0001160454617273");
var row = new User();
row.ReadFrom(new TarsInputStream(expected));
if (row.No != 1 || row.Name != "Tars") throw new Exception("decode");
var output = new TarsOutputStream();
row.WriteTo(output);
if (!output.ToByteArray().SequenceEqual(expected)) throw new Exception("encode");
Console.WriteLine(Convert.ToHexString(output.ToByteArray()));
```

Run `dotnet run --project App`. Expect `0001160454617273`. The fixture has two required fields in a fixed order. For other messages choose comparisons appropriate to their semantics.

| Sample | Comparison |
| --- | --- |
| Chinese text or empty string | Compare decoded characters and UTF-8 byte length |
| Missing optional fields | Check receiver defaults and allow omission of default values |
| Lists and dictionaries | Compare lists in order and dictionaries by key and value |
| Historical TUP packet | Unpack with the [matching runtime](tup.md) before comparing field bytes |

This verifies both directions for a fixed fixture. Network connectivity, request routing and full version compatibility need separate tests.
