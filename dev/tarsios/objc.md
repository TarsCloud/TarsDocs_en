# Use Objective-C models with ARC

Save [Hello.tars](../tarsc/Hello.tars) and [main.m](../tarsc/demo/main.m) in an empty directory. Install Xcode Command Line Tools and run on macOS.

```sh
tarsc --objc_out=models_only:gen/objc Hello.tars
clang -fobjc-arc -framework Foundation -Igen/objc gen/objc/*.m main.m -o app
./app
```

Expect `1 Tars`. In Xcode add TestAppHello.h and .m, include the implementation in the app's Target Membership and compile it exactly once in Compile Sources. Enable ARC and link Foundation. If the app has a main entry point, copy only the object operations. Import TestAppHello.h and access no and name on [TestAppUser](../tarsc/objc.md).

For missing OBJC_CLASS symbols check the implementation target. If multiple static libraries define the same model, compile it once in a shared library and import only the header elsewhere. models_only has no TUP codec and the default proxy remains a placeholder. See [legacy TUP](tup.md) for named arguments and [migration](migration.md) for existing network layers. Pass `--arc` for compatibility classes in ARC projects. Default manual memory management output cannot compile unchanged under ARC.
