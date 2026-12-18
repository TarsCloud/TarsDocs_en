# Encode and decode a structure

Use the [console app](quickstart.md). Edit the compiled App/Program.cs. Inside Main, add this check immediately after `src.WriteTo(stream)`.

```csharp
var bytes = stream.ToByteArray();
if (BitConverter.ToString(bytes) != "00-01-16-04-54-61-72-73")
    throw new Exception("Unexpected User encoding");
```

From the parent of App run `dotnet run --project App`. Expect `1 Tars`. Editing the original Check.cs will not change the copied entry point.

Here no is 1 and name is a four-byte UTF-8 string, Tars. The output contains only these two fields. Read into a fresh object using ReadFrom with a new TarsInputStream and compare values. When [checking against other languages](compatibility.md) such as [Swift](../tarsios/swift.md), distinguish hex display from raw byte[] data.

Generate multi-file projects together and compile shared models once. Update TarsCodec.cs with the generator. Test [lists, enums and empty collections](examples.md). Check [integer precision](../tarsc/types.md) for long identifiers crossing JavaScript boundaries.
