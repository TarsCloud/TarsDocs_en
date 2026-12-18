# Prepare the .NET environment

Install the .NET 8 SDK and [tarsc](../tarsc/install.md). Check the tools in the directory where you plan to create the project. A parent global.json can select a different SDK.

```sh
dotnet --list-sdks
dotnet --version
tarsc --help
```

Choose an SDK that can create net8.0 projects. The .NET Runtime alone lacks `dotnet new`. Commands use Bash and the C# examples use implicit imports from SDK templates.

| Project | Requirements |
| --- | --- |
| [Console app](quickstart.md) | Hello.tars and Check.cs. Native generation includes TarsCodec.cs per module |
| [Shared models](projects.md) | A common class library referenced by consumers |
| [Existing TUP projects](tup.md) | Matching Tup.Tars runtime and compatibility files compiled separately |

Native examples require no network SDK or running Tars service. If nullable warnings are treated as errors, capture diagnostics in a separate console project first. See [Troubleshooting](faq.md).
