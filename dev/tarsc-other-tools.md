# C#, Swift, Objective-C and independent tools (preview)

Run at the protoc repository root with a verified P6 or newer host executable. Use separate empty directories for each mode to keep stale proxies out of the build.

```bash
export TARSC_EXECUTABLE=/absolute/path/to/tarsc
idl=test/compat/p6/Sample.tars
"$TARSC_EXECUTABLE" --csharp_out=gen/cs "$idl"
"$TARSC_EXECUTABLE" --swift_out=models_only:gen/swift "$idl"
"$TARSC_EXECUTABLE" --objc_out=models_only:gen/objc "$idl"
```

| Target | Output and local checks | Compatibility limits |
| --- | --- | --- |
| C# | Demo contains Sample.cs, TarsCodec.cs, EchoPrx.cs and EchoServant.cs. Mono 6.13.0 and Roslyn 3.7.0 passed codec and in-process sync and async calls. Sync supports out parameters. Async exposes the return value only | Native mode requires invocation delegates and supplies no network RPC runtime. See the [C# guide](tarscsharp/README.md). `--compat=tars2cs --dir=gen` emits per-type Com/QQ/Demo/*.cs with original property names for Tup.Tars. Supports --base-package and accepts --with-servant without emitting RPC |
| Swift | Demo/DemoTypes.swift uses Foundation and Codable. Apple Swift 6.2.4 passed a JSON round trip | No legacy C++ equivalent. Use [codec_only with TarsKit](tarsios/swift.md) for scalars and byte vectors. Default RPC output needs a separate runtime |
| Objective-C | DemoSample.h and DemoSample.m use NSObject. Object creation and property access passed with Apple Clang 17, ARC and Foundation | Default proxies are placeholders. See [Objective-C integration](tarsios/objc.md). Use `--compat=tars2oc --dir=gen` for per-type DemoMsg.h and DemoMsg.m using TarsObjectV2.h. Supports --arc, --nonamespace and --with-namespace=ZZ |

Apple models_only emits data models only. These four compatibility commands generate types and codecs only. Installed aliases can also be invoked directly.

```bash
for tool in tars2c tars2cs tars2oc tars2android; do
  "$TARSC_EXECUTABLE" --compat="$tool" --dir="gen/$tool" "$idl"
done
```

## Replay

From the protoc root run `bash test/compat/p6/run.sh cs` or `bash test/compat/p6/run.sh apple`. C# needs mono and Roslyn csc. Alternatively set CSC_EXE to the absolute path of csc.exe. Apple checks require swiftc, clang and the macOS SDK. The script builds and runs Sample.tars in a temporary directory and checks test/example.tars.

Run `bash test/compat/p6/run.sh all` to compare encoded Msg bytes. Requires sibling cpp and tup repositories and a C compiler. Set LEGACY_BIN to the directory containing tarsmerge and tars2case. Set ANDROID_TEST_CP to test Android codecs through the TarsJava adapter.

## Android codecs

For a direct TCP client use `tarsc --android_out=client:gen Sample.tars` with [both Android runtime JARs](tarsandroid/install.md). The commands below cover codec-only generation.

`tarsc --android_out=gen Sample.tars` and `tarsc --compat=tars2android --dir=gen Sample.tars` use the same generator. The installed tars2android alias also works. Interfaces produce no Agent, callback or server code. The default preserves module case and uses com.tars.tup.tars. Pass included files as inputs to generate their types. Start in an empty directory since existing Agents are left untouched.

Options include `--base-package=org.example`, `--extends-package=com.tars`, `--not-force-array`, `--check-default=true`, `--with-JavaBeanRule` and `--include`. Vectors default to arrays. In list mode vector<byte> still maps to byte[]. Native CLI example: `--android_opt=base-package=org.example,not-force-array=true`. Set the charset on the streams. Legacy comparison, cloning and hash helpers are outside the codec scope.

## TarsCpp

Follow the [TarsCpp build guide](tarscpp/tarsc.md) to install the pinned host compiler and set PATH. Run these commands in the directory containing `Hello.tars`.

```bash
tarsc --cpp_out=gen --manifest_out=gen/files.json Hello.tars
tarsc --cpp_out=os=true:models Hello.tars
tarsc --descriptor_set_out=hello.json --include_imports Hello.tars
```

The first command writes `gen/Hello.h` and a file manifest. The second generates types only for applications that need codecs. The third exports a JSON descriptor set including imported definitions.

Use `tarsc case --json Hello.tars` or `tarsc case --web Hello.tars` for RPC test data and `tarsc merge --out=merged.tars Hello.tars` to merge imports. Run `tarsc --list-langs` for other targets, such as `--c_out` for C and `--node_out` for Node.js.

For `.proto` files, configure TarsCpp with `-DTARS_PROTOBUF=ON` and invoke the `pb2tarscpp` plugin through Google `protoc`.

[Protobuf build instructions](tarscpp/tars-protobuf.md)
