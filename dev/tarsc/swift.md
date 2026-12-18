# Swift generation

[Install tarsc](install.md) and save [Hello.tars](Hello.tars) in the project root. Swift and Foundation suffice for JSON.

```sh
tarsc --swift_out=models_only:gen/swift Hello.tars
```

Use TestApp/TestAppTypes.swift for Codable. Choose [models_only,namespaced](multi-file.md) for duplicate type names across modules. For field bytes use codec_only, compile TestApp/HelloTypes.swift and link TarsKit. The two modes are mutually exclusive. Include a single User definition per target.

From docs_en/dev/tarsc run `bash demo/run.sh swift` after [setup](demo/README.md). Expect `1 Tars` from [main.swift](demo/main.swift). For binary fields use the [Swift package example](../tarsios/swift.md). TarsKit supplies no network RPC implementation.

[iOS guide](../tarsios/README.md) · [Isolate binary models](../tarsios/modules.md) · [Versions](versions.md)
