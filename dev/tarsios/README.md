# iOS developer guide

Choose the generator mode by payload format. Swift and Objective-C share IDL but need different generated types and dependencies. Neither comes with a ready-to-use network RPC client.

| Data | Start here | Dependencies |
| --- | --- | --- |
| JSON | [Swift Codable](codable.md) | Foundation |
| Tars binary fields | [Swift package](swift.md) | Matching TarsKit for scalars and byte vectors |
| Local Objective-C objects | [Models and ARC](objc.md) | Foundation |
| Historical TUP packets | [Legacy migration](migration.md) | Matching generated files, headers and runtime |

## In this guide

- [Set up Xcode and the runtimes](install.md)
- [Run your first model locally](quickstart.md)
- [Choose a generator mode by data format](generator.md)
- [Map IDL fields to model properties](types.md)
- [Use Swift Package Manager with TarsKit](swift.md)
- [Check JSON compatibility with Codable](codable.md)
- [Inspect TarsKit field bytes](codec.md)
- [Separate Swift binary models by target](modules.md)
- [Use Objective-C models with ARC](objc.md)
- [Identify TUP data in a legacy Objective-C project](tup.md)
- [Migrate an existing Apple project](migration.md)
- [Display a local user in an iOS app](examples.md)
- [iOS troubleshooting](faq.md)
