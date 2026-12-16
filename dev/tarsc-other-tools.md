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
| C# | Demo contains Sample.cs, TarsCodec.cs, EchoPrx.cs and EchoServant.cs. Mono 6.13.0 and Roslyn 3.7.0 passed codec and in-process sync and async calls. Sync supports out parameters. Async exposes the return value only | Native mode requires invocation functions. Network RPC is untested. `--compat=tars2cs --dir=gen` emits per-type Com/QQ/Demo/*.cs with original property names for Tup.Tars. Supports --base-package and accepts --with-servant without emitting RPC |
| Swift | Demo/DemoTypes.swift uses Foundation and Codable. Apple Swift 6.2.4 passed a JSON round trip | No legacy C++ equivalent. Omitting models_only generates clients, servers and serialization with TarsKit. This workspace lacks a verified TarsKit version |
| Objective-C | DemoSample.h and DemoSample.m use NSObject. Object creation and property access passed with Apple Clang 17, ARC and Foundation | Default proxies are placeholders. Use `--compat=tars2oc --dir=gen` for per-type DemoMsg.h and DemoMsg.m using TarsObjectV2.h. Supports --arc, --nonamespace and --with-namespace=ZZ |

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

`tarsc --android_out=gen Sample.tars` and `tarsc --compat=tars2android --dir=gen Sample.tars` use the same generator. The installed tars2android alias also works. Interfaces produce no Agent, callback or server code. The default preserves module case and uses com.tars.tup.tars. Pass included files as inputs to generate their types. Start in an empty directory since existing Agents are left untouched.

Options include `--base-package=org.example`, `--extends-package=com.tars`, `--not-force-array`, `--check-default=true`, `--with-JavaBeanRule` and `--include`. Vectors default to arrays. In list mode vector<byte> still maps to byte[]. Native CLI example: `--android_opt=base-package=org.example,not-force-array=true`. Set the charset on the streams. Legacy comparison, cloning and hash helpers are outside the codec scope.

## C++ compatibility tools

The sources from TarsCpp 7dc4f29 now live in [protoc/compat/cpp](https://github.com/TarsCloud/protoc/tree/main/compat/cpp/). TarsCpp ships a source archive. CMake checks its SHA-256 and extracts it into the build tree. Command names, flags, runtimes and install locations are preserved. Installing the Go tarsc binary alone does not install the C++ tools.

To build separately, point CMake at an installed TarsCpp SDK. Match the SDK version for comments in generated files. Use `-DTARSC_REGENERATE_PARSER=OFF` for the bundled parser. For the plugin add `-DTARS_PROTOBUF=ON` and provide Protobuf and libprotoc.

```bash
cmake -S compat/cpp -B build/compat -DCMAKE_PREFIX_PATH=/path/to/TarsCpp -DTARS_VERSION=3.0.24
cmake --build build/compat --parallel 3
cmake --install build/compat --prefix "$PWD/build/sdk"
bash test/compat/p6/compare.sh /path/to/old/tools build/compat/bin
```

| Legacy command | Scope |
| --- | --- |
| `tars2c --dir=gen Sample.tars` | Go `tarsc --c_out=gen Sample.tars` emits Sample.c and Sample.h for Tars_c.h and Tars_c.c. Supports --header, --include and --check-default=false |
| `tars2android --dir=gen Sample.tars` | Go tarsc emits Android Java structs, enums, constants and TUP codecs under prx.Demo. Keep an older SDK for Android RPC |
| `tars2case --json Sample.tars` or `tars2case --web Sample.tars` | Retain the legacy generator. Default .case, JSON and Web generation checked |
| `tarsmerge --out=merged.tars Box.tars` | P10 uses `tarsc merge --out=merged.tars Box.tars` with the same command alias |
| `tars2cs` and `tars2oc` | Go tarsc generates per-type codecs for Tup.Tars and TarsObjectV2.h respectively. Both omit RPC |
| `tools/tars2php` | The old C++ tool and pure PHP runtime were removed. Both Composer and standalone output use phptars `TARS_Struct`. Standalone files include the interface and proxy. Set the servant name in the client configuration |
| `pb2tarscpp` | Protobuf plugin for existing .proto workflows |
| `tars2cpp`, `tars2node` | Unified compiler aliases |
| `tools/tars2python` | The C++ generator was removed. The Python wheel still provides `tars2py` and `tars2python` for tars.kernel. Keep an older SDK for tars.__rpc or --base-package |

[Sample IDL](https://github.com/TarsCloud/protoc/blob/main/test/compat/p6/Sample.tars) · [Replay script](https://github.com/TarsCloud/protoc/blob/main/test/compat/p6/run.sh)
