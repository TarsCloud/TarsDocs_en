# Objective-C generation

[Install tarsc](install.md), save [Hello.tars](Hello.tars) in the project root and prepare macOS, Xcode Command Line Tools and Foundation.

```sh
tarsc --objc_out=models_only:gen/objc Hello.tars
```

Compile TestAppHello.h and TestAppHello.m in an ARC project and use TestAppUser. Check for global class name collisions when module names and type names are concatenated. The default proxy is a placeholder. Existing TarsObjectV2 projects need compatibility mode.

From docs_en/dev/tarsc run `bash demo/run.sh objc` after [setup](demo/README.md). Expect `1 Tars` from the [property check](demo/main.m). See [standalone compilation](../tarsios/objc.md) and [legacy migration](../tarsios/migration.md).

[iOS guide](../tarsios/README.md) · [Multiple inputs](multi-file.md) · [Versions](versions.md)
