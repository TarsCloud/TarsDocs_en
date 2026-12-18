# Android generation

[Install tarsc](install.md) and save [Hello.tars](Hello.tars) in the project root. For direct calls prepare JDK 21 and the [Android runtime](../tarsandroid/install.md).

```sh
tarsc --android_out=client:gen/android Hello.tars
```

The default mode emits Java types and codecs only. With client enabled, add gen/android as the source root for prx/TestApp/HelloPrx.java and User.java. Link tars-android and tars-codec. Client mode does not support custom third-party extends-package. Preserve module case and check constant and proxy names for collisions.

From docs_en/dev/tarsc follow [Demo setup](demo/README.md). Run `bash demo/run.sh server` and then `bash demo/run.sh android` in another terminal. Expect `Hello, Tars 42`. Continue with the [emulator](../tarsandroid/quickstart.md), [asynchronous calls](../tarsandroid/client.md) or [full guide](../tarsandroid/README.md).

[Multiple inputs](multi-file.md) · [Versions](versions.md) · [Options](../tarsc-other-tools.md)
