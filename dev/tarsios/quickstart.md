# Run your first model locally

From `docs_en/dev/tarsc` with `tarsc` on PATH, choose the command for your project. Neither requires a server.

```sh
bash demo/run.sh swift
bash demo/run.sh objc
```

Both print `1 Tars`. Each verifies a different operation.

| Example | Operation | Troubleshooting |
| --- | --- | --- |
| [main.swift](../tarsc/demo/main.swift) | Encode User as JSON, decode and compare | [Codable fields](codable.md) |
| [main.m](../tarsc/demo/main.m) | Initialize TestAppUser and check properties | [ARC and targets](objc.md) |

For standalone Swift, save [Hello.tars](../tarsc/Hello.tars) and main.swift in an empty directory and run the commands below. See [Objective-C setup](objc.md) for the equivalent steps.

```sh
tarsc --swift_out=models_only:gen Hello.tars
swiftc gen/TestApp/TestAppTypes.swift main.swift -o probe
./probe
```

For Tars field bytes, use the [Swift package](swift.md). For simulator display, follow the [app example](examples.md). The macOS checks cover local models only.
