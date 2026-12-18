# Mobile and C# generator modes

[Install tarsc](install.md), save [Hello.tars](Hello.tars) in an empty directory and choose a command. Keep handwritten files outside generated directories.

| Target | Command | Output |
| --- | --- | --- |
| [Android](android.md) | `tarsc --android_out=client:gen/android Hello.tars` | Java models, field codecs and direct client proxy. Omit client: for models and codecs only |
| [C#](csharp.md) | `tarsc --csharp_out=gen/cs Hello.tars` | Field codec, proxy and local dispatch |
| [Swift](swift.md) | `tarsc --swift_out=models_only:gen/swift Hello.tars` | Codable models. For binary fields select codec_only and link TarsKit |
| [Objective-C](objc.md) | `tarsc --objc_out=models_only:gen/objc Hello.tars` | Foundation models for ARC |

[Run examples](demo/README.md) · [Multiple inputs](multi-file.md) · [Type mapping](types.md) · [Other compiler targets](../tarsc.md)

## Mobile and C# development

Check [runtime versions](versions.md) before choosing a generator mode. A generated proxy can require a separate network implementation.

| Guide | Models and codecs | Network RPC client | RPC server |
| --- | --- | --- | --- |
| [Android](../tarsandroid/README.md) | Java models and field codecs usable from Kotlin | Direct Tars v1 TCP | None |
| [iOS · Swift](../tarsios/README.md) | Codable models and TarsKit for scalars and byte vectors | None bundled | None |
| [iOS · Objective-C](../tarsios/objc.md) | Foundation models and a separate legacy TUP runtime | Default proxies are placeholders | None |
| [C#](../tarscsharp/README.md) | .NET models and field codecs with separate legacy TUP support | None bundled. Examples use local dispatch | None |
