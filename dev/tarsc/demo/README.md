# Run the mobile and C# examples

Run Bash commands from `docs_en/dev/tarsc` on macOS or Linux. Apple examples require macOS. [Install tarsc](../install.md) on PATH or set TARSC_DEMO to an absolute executable path. The script uses a temporary build directory. By default it looks for SDKs beside docs_en. Set TARS_ROOT to the parent of the SDK directories for another layout.

## Local examples

| Command | Prerequisites and result |
| --- | --- |
| `bash demo/run.sh swift` | Swift and Foundation. [JSON round trip](main.swift) prints `1 Tars` |
| `bash demo/run.sh objc` | Apple Clang, Foundation and ARC. [Property check](main.m) prints `1 Tars` |
| `bash demo/run.sh csharp` | Mono and Roslyn csc. Set CSC_EXE to the absolute path of csc.exe when needed. [Check.cs](Check.cs) prints `1 Tars` after codec and local dispatch checks |

For .NET 8 without Mono, follow the [console guide](../../tarscsharp/quickstart.md). See the [Swift package](../../tarsios/swift.md) for binary encoding.

## Android client and server

Prepare a [matching TarsJava checkout](../versions.md) with both Android modules. Set JAVA_HOME to JDK 21. In the workspace root set `export TARS_ROOT="$PWD"`. Build the JARs and, if using the Java server, its distribution.

```sh
(cd "$TARS_ROOT/java" && ./gradlew :tars-android:jar :tars-codec:jar)
(cd "$TARS_ROOT/java" && ./gradlew :examples:tars-native-server:installDist)
```

The client defaults to both 2.0.0 JARs under the modules' build/libs directories. Override TARS_ANDROID_CP with the two absolute JAR paths separated by a colon. TARSJAVA_CP selects the Java server classpath instead of the installDist lib directory.

In terminal one choose one server. Allow it to finish starting before running the client. Stop it with Ctrl+C and wait for both ports to close before switching.

| Command | Requirements |
| --- | --- |
| `bash demo/run.sh server` | [Go server](server.go), Go and the TarsGo module under $TARS_ROOT/go or TARSGO_DIR. The first build may fetch Go dependencies |
| `bash demo/run.sh java-server` | [Java server](HelloServer.java), installed distribution above. Wait for `HelloObj 10000` |
| `bash demo/run.sh cpp-server` | [C++ server](HelloServer.cpp), C++17 and [TarsCpp libraries](../../tarscpp/tarsc.md) built for your architecture |

For C++, TARSCPP_INSTALL selects an SDK containing include and lib. Otherwise the script uses headers from cpp and libraries under cpp/build-tarsc/lib, falling back to cpp/build/lib. TARSCPP_BUILD_DIR overrides the build directory, without the final lib component. Optional SDK features may need additional linker flags.

In terminal two run `bash demo/run.sh android`. [AndroidClient.java](AndroidClient.java) calls HelloObj on 127.0.0.1:10000 and UserObj on 127.0.0.1:10001 using [Hello.tars](../Hello.tars) and [UserService.tars](../UserService.tars). Expect `Hello, Tars 42`. This runs on the JVM. For an APK see [Android setup](../../tarsandroid/app.md).
