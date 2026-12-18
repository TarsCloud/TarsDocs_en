# Round-trip a legacy TUP packet with UniPacket

Use an existing `tup/tup-csharp` checkout. Create an isolated test project and copy only runtime sources. Leave out the original Program.cs, tests and native TarsCodec.cs. Set `export TARS_ROOT="$PWD"` in the Tars workspace root, then move to an empty directory.

```sh
dotnet new console --framework net8.0 --no-restore -o Old
cp -R "$TARS_ROOT/tup/tup-csharp/"{tup,tars,util} Old/
```

Replace Old/Program.cs with this code. It uses version 2. Parameter names are case-sensitive.

```csharp
using Tup;
var packet = new UniPacket { ServantName = "Demo.UserObj", FuncName = "lookup", RequestId = 7 };
packet.setVersion(2);
packet.Put("name", "Tars");
var data = packet.Encode();
var copy = new UniPacket();
copy.Decode(data);
Console.WriteLine($"{copy.RequestId} {copy.Get<string>("name")}");
```

Run `dotnet run --project Old`. Expect `7 Tars` on the last line. The servant, method and request ID are packet fields. No connection is opened. Older sources may emit nullable and analyzer warnings under modern SDKs.

`UniPacket.Encode()` includes length, request header and named arguments. Avoid passing a complete packet to native User.ReadFrom or adding a second length. For legacy structure parameters, generate [Tup.Tars-compatible classes](migration.md) and check names, types and versions against historical samples.
