# Run Hello locally with .NET 8

This example checks field serialization and in-process calls. For legacy named arguments see the [TUP example](tup.md).

Save [Hello.tars](../tarsc/Hello.tars) and [Check.cs](../tarsc/demo/Check.cs) in an empty directory. Install the .NET 8 SDK and put tarsc on PATH. In PowerShell replace the Bash cp line with `Copy-Item Check.cs App/Program.cs`.

```sh
dotnet new console --framework net8.0 --no-restore -o App
cp Check.cs App/Program.cs
tarsc --csharp_out=App/Generated Hello.tars
dotnet run --project App
```

Expect `1 Tars`. SDK-style projects include .cs files in subdirectories automatically. Keep a single entry point. In an existing app, generate into Generated and integrate the calls without overwriting Program.cs. Review generated nullable annotations if warnings fail the build.

The example checks structure encoding and decoding, synchronous hello and asynchronous helloAsync. Service dispatches in the same process without a listening port. Mono and Roslyn users can run `bash demo/run.sh csharp` from docs_en/dev/tarsc. See [Demo setup](../tarsc/demo/README.md) and [custom transport requirements](transport.md).
