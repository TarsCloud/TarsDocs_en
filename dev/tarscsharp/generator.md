# Generated files and directory layout

Save [Hello.tars](../tarsc/Hello.tars) and [UserService.tars](../tarsc/UserService.tars) in an empty directory and run this command.

```sh
tarsc --csharp_out=Generated Hello.tars UserService.tars
```

Each module has its own namespace. The example produces TestApp and Demo. These are the files in TestApp.

| File | Purpose |
| --- | --- |
| Hello.cs | User properties, field methods and interface signatures |
| TarsCodec.cs | Module-specific streams, attributes and helpers |
| HelloPrx.cs | Encodes arguments and passes them to the bound delegate |
| HelloServant.cs | Dispatches by method name to a local implementation and encodes results |

Compile each module together. Keep both copies of TarsCodec.cs in their respective namespaces and qualify `TestApp.TarsOutputStream` or `Demo.TarsOutputStream`. Avoid compiling identical types in multiple projects that reference each other.

Bind synchronous and asynchronous delegates separately. Generated files provide neither an outbound transport nor a listener. For data exchange, use [model methods](codec.md) directly. For the older Tup.Tars base class, use [compatibility mode](migration.md).
