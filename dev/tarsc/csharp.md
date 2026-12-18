# C# generation

[Install tarsc](install.md) and save [Hello.tars](Hello.tars) in the project root. Use the [.NET 8 SDK](../tarscsharp/quickstart.md) or [Mono and Roslyn](demo/README.md) to run the in-process example.

```sh
tarsc --csharp_out=gen/cs Hello.tars
```

Compile Hello.cs, TarsCodec.cs, HelloPrx.cs and HelloServant.cs together under TestApp. Fields no and name become No and Name. The hello method retains its spelling. Bind the asynchronous delegate separately. Only synchronous calls return out values. Qualify identical names across modules.

From docs_en/dev/tarsc with Mono and Roslyn run `bash demo/run.sh csharp` or run [Check.cs](demo/Check.cs) using the [.NET console project](../tarscsharp/quickstart.md). Expect `1 Tars`. Check [field bytes](../tarscsharp/codec.md) first. Network calls require a [custom transport](../tarscsharp/transport.md).

[Developer guide](../tarscsharp/README.md) · [Shared library and batch queries](../tarscsharp/projects.md) · [Multiple inputs](multi-file.md) · [Versions](versions.md)
