# Test against Go, Java and C++ servers

Prepare the SDKs, tarsc and two Android JARs using [Demo setup](../tarsc/demo/README.md). Open two terminals in `docs_en/dev/tarsc`. Run only one server at a time.

```sh
# Terminal 1
bash demo/run.sh server
```

```sh
# Terminal 2
bash demo/run.sh android
```

The [Go server](../tarsc/demo/server.go) and [JVM client](../tarsc/demo/AndroidClient.java) share two IDLs. Only after both calls pass does the client print `Hello, Tars 42`.

| Object | Port | Check |
| --- | --- | --- |
| TestApp.HelloServer.HelloObj | 10000 | hello returns Hello, Tars |
| TestApp.HelloServer.UserObj | 10001 | getUser returns 0, id 42 and name Tars |

Stop Go, prepare the corresponding SDK and replace the first target with `java-server` or `cpp-server`. Check [server methods and results](../tarsc/demo/README.md) before reusing the client. A Hello-only server works with the [single-call app](app.md).

After the JVM test, use `10.0.2.2` on the emulator. With adb reverse, forward both ports separately. If only the second call fails, check the UserObj port, object name, output fields and business code.

## C++ server link errors

If macOS reports `found architecture 'x86_64', required architecture 'arm64'`, compare `uname -m` with `lipo -archs "$TARS_ROOT/cpp/build/lib/libtarsservant.a"` for the actual archive. Set `TARSCPP_INSTALL` to a matching installation containing include and lib, or [rebuild with CMake](../tarscpp/tarsc.md). Start the server before running the client.
