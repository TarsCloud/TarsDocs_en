# Generate Java models and proxies

Put [Hello.tars](../tarsc/Hello.tars) and [UserService.tars](../tarsc/UserService.tars) in the project root. Generate into clean directories before selecting a mode.

```sh
tarsc --android_out=gen/model Hello.tars
tarsc --android_out=client:gen/client Hello.tars UserService.tars
```

| Mode | Output | Runtime |
| --- | --- | --- |
| Default | `prx/TestApp/User.java` with fields, accessors and codec methods | tars-codec |
| `client:` | The model plus HelloPrx in TestApp and UserStatus, UserInfo and UserServicePrx in Demo | tars-android and tars-codec |

Use `gen/client` as the source root. Preserve prx and module capitalization. Compile only one output tree because both contain User. Kotlin can import `prx.TestApp.HelloPrx` directly. The module determines the package. The server configuration determines the object name.

For the [sample app](app.md), change the output root to `app/src/main/java`. When upgrading, regenerate into an empty directory and compare file lists before removing obsolete generated files. Keep handwritten code separate. See [Legacy migration](migration.md).
