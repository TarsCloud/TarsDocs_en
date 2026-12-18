# Migrate from tars2cs

Identify whether production models use `Tup.Tars.TarsStruct` or native generated types. Generate [Hello.tars](../tarsc/Hello.tars) into isolated directories.

```sh
tarsc --compat=tars2cs --dir=legacy Hello.tars
tarsc --csharp_out=native Hello.tars
```

| Check | legacy | native |
| --- | --- | --- |
| Model file | Com/QQ/TestApp/User.cs | TestApp/Hello.cs |
| Type name | TestApp.User | TestApp.User |
| Properties | no, name | No, Name |
| Streams | Tup.Tars | TestApp |
| Named arguments | Existing UniPacket | Separate packet handling required |

The two directories contain identical fully qualified type names. Keep them out of the same SDK project's default compile scope. Use separate console apps with shared sanitized fixtures for comparisons.

1. Save generation commands, runtime versions, IDL and reproducible request and response samples.
2. When changing only the compiler, use compatibility mode and retain the runtime and [packet format](tup.md). The compatibility flag `--with-servant` adds no network RPC support.
3. For native models, migrate each property access and identify the structure boundaries within old packets before [cross-reading](compatibility.md).
4. Compare empty collections, non-ASCII text, optional fields and business codes. Keep old code and dependencies together until differences are resolved.
