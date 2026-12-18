# C# serialization and protocol guide

New .NET projects can use the generated models and field codecs directly. Existing Tup.Tars projects should start with [migration](migration.md). The two modes use different base classes, property names and packet handling.

There is no bundled C# network RPC client or server runtime. The [console example](quickstart.md) binds a proxy to Dispatch in the same process without opening a connection. The [transport appendix](transport.md) is for applications with an existing network layer.

## In this guide

- [Prepare the .NET environment](install.md)
- [Run Hello locally with .NET 8](quickstart.md)
- [Generated files and directory layout](generator.md)
- [Types, properties and defaults](types.md)
- [Encode and decode a structure](codec.md)
- [Round-trip a legacy TUP packet with UniPacket](tup.md)
- [Share proxies and models in a class library](projects.md)
- [Compare the same User across languages](compatibility.md)
- [Migrate from tars2cs](migration.md)
- [Round-trip users with lists and dictionaries](examples.md)
- [C# troubleshooting](faq.md)
- [Appendix – custom transport requirements](transport.md)
