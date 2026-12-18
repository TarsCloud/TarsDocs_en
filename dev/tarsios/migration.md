# Migrate an existing Apple project

## Identify the current mode

Plain [Foundation models](objc.md) use models_only and ARC without TUP. Legacy objects need a matching [runtime revision](../tarsc/versions.md). Revision 0ee48ea uses JceObjectV2.h and cannot satisfy TarsObjectV2.h imports directly. Keep matching generated files if retaining the old library. The following checks use 29c605b beside [Hello.tars](../tarsc/Hello.tars). Set TARS_ROOT to the parent of tup.

```sh
headers="$TARS_ROOT/tup/tup-oc/tup/tup/Serializable"
tarsc --compat=tars2oc --arc --dir=legacy Hello.tars
clang -fsyntax-only -fobjc-arc -I"$headers" legacy/TestAppUser.m
tarsc --compat=tars2oc --dir=manual Hello.tars
clang -fsyntax-only -fno-objc-arc -I"$headers" manual/TestAppUser.m
```

Both syntax checks should succeed. Include only the matching .h and .m pair in Xcode, configure Header Search Paths and link the original runtime. Default compatibility output includes `[super dealloc]` for manual memory management. If ARC reports an explicit message send of dealloc, regenerate with `--arc`. Validate real business data separately against historical messages.

## Switch implementations

1. Save IDL, generation flags, runtime versions and sanitized requests and responses from the actual peer. Distinguish JSON, raw fields and full TUP packets.
2. For TarsObjectV2.h projects run `tarsc --compat=tars2oc --arc --dir=legacy Hello.tars` separately. Check [compatibility options](../tarsc-other-tools.md) for ARC, prefixes and namespaces. Continue linking the original runtime. Keep NSObject models out of the legacy serializer.
3. When moving to [Swift](swift.md), preserve tags, required fields and defaults. TarsKit does not process legacy TUP headers. Keep the existing decoder for messages with enums or nested structures.
4. Cross-read old and new data, including empty values, non-ASCII text and unknown fields. Replace generated directories only after verification. Revert generated files and runtime together on failure.
