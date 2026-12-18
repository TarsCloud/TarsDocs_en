# Identify TUP data in a legacy Objective-C project

This example targets `tup/tup-oc/tup/tup/Serializable` with TarsObjectV2.h. Link the corresponding implementations and NSString category in the test target. Generating Foundation models alone does not add them.

| Data | Entry point |
| --- | --- |
| Structure fields | Matching legacy serialization type |
| Named argument section | UniAttribute attributeData and fromAttributeData |
| Complete request packet | UniPacket header and attributes with the existing packet handling code |

Import `UniAttribute.h` into an ARC test target linked to the legacy library. Check a string parameter inside a test method.

```objc
UniAttribute *attrs = [UniAttribute new];
[@"Tars" setInAttributes:attrs withName:@"name"];
NSData *payload = [attrs attributeData];
UniAttribute *copy = [UniAttribute fromAttributeData:payload];
NSString *name = [NSString stringWithName:@"name" inAttributes:copy];
NSCAssert([name isEqualToString:@"Tars"], @"name mismatch");
```

Pass only the argument section to fromAttributeData. Validate packet version, method, parameter names and types against sanitized historical messages. Move deprecated UniPacket.h accessors to attributes where applicable. This test sends no request and covers only the argument section.

Some legacy implementations use manual reference counting. Check ARC settings separately for the library and generated files using the [migration guide](migration.md). Swift TarsKit cannot decode this argument section directly.

## Run the parameter test on macOS

Use the TarsObjectV2 sources above and [set TARS_ROOT](install.md). Save check.m in an empty directory and insert the five lines above at the comment.

```objc
#import "UniAttribute.h"
int main(void) {
    @autoreleasepool {
        // Insert the string parameter test here
    }
    return 0;
}
```

```sh
headers="$TARS_ROOT/tup/tup-oc/tup/tup/Serializable"
clang -fobjc-arc -I"$headers" -c check.m -o check.o
clang -framework Foundation -fno-objc-arc -I"$headers" check.o "$headers"/*.m -o check
./check && echo PASS
```

Expect `PASS`. Compile the entry point with ARC and library .m files with manual reference counting. This argument-only test does not require the .mm files for complete packets.
