# Choose a generator mode by data format

Run the desired commands beside [Hello.tars](../tarsc/Hello.tars). Keep each output separate so one target never compiles two User definitions.

```sh
tarsc --swift_out=models_only:gen/json Hello.tars
tarsc --swift_out=codec_only:gen/binary Hello.tars
tarsc --objc_out=models_only:gen/objc Hello.tars
tarsc --compat=tars2oc --arc --dir=gen/legacy Hello.tars
```

| Directory | Files to add | Use |
| --- | --- | --- |
| gen/json | TestApp/TestAppTypes.swift | Foundation Codable |
| gen/binary | TestApp/HelloTypes.swift | TarsKit field streams |
| gen/objc | TestAppHello.h and .m | NSObject properties |
| gen/legacy | TestAppUser.h and .m | Legacy TarsObjectV2 runtime with ARC in this example |

Swift models_only and codec_only are mutually exclusive. For multiple modules defining User, choose namespaced for JSON or [separate targets](modules.md) for binary models. Objective-C models and compatibility classes can also share a global class name.

Default [Swift](../tarsc/swift.md) invocation code needs an additional runtime. The supplied TarsKit implements field encoding and decoding only. Default [Objective-C](../tarsc/objc.md) proxies are placeholders. Specify model mode explicitly to avoid building unused proxies.
