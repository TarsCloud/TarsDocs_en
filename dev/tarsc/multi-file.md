# Generate shared IDL files

Place [Hello.tars](Hello.tars) and [UserService.tars](UserService.tars) together. Supply all entry points and included files whose types you need to generate. Run one command per output tree.

```sh
tarsc --android_out=client:gen/android Hello.tars UserService.tars
tarsc --csharp_out=gen/cs Hello.tars UserService.tars
tarsc --swift_out=models_only,namespaced:gen/swift Hello.tars UserService.tars
```

Preserve case in Android package names. Compile the two C# namespaces in a [single shared library](../tarscsharp/projects.md). For Swift binary mode use [separate targets](../tarsios/modules.md) for duplicate type names. Check Objective-C class names across all linked libraries.

Pin [compiler and runtime versions](versions.md) before sharing generated files. Regenerate into a clean directory to catch deleted types and compare public signatures before updating consumers.
