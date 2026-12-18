# Map IDL fields to model properties

[Hello.tars](../tarsc/Hello.tars) declares two required fields. In model mode the same record has these representations.

| IDL | Swift User | Objective-C TestAppUser | JSON value |
| --- | --- | --- | --- |
| `0 require int no` | `Int32` | `int32_t` | `1` |
| `1 require string name` | `String` | `NSString *` | `"Tars"` |

For [UserService.tars](../tarsc/UserService.tars), run `tarsc --swift_out=models_only:gen UserService.tars` and inspect UserInfo in `gen/Demo/DemoTypes.swift`.

| IDL field | Swift Codable property | Decoding behavior |
| --- | --- | --- |
| long id | Int64 | Avoid intermediate floating-point conversions |
| string name | String | A missing required key fails decoding |
| optional UserStatus status | UserStatus? | Absence yields nil. Unknown enum values fail decoding |
| optional vector<string> tags | [String]? | Missing and empty arrays are distinct |
| optional map<string, string> attrs | [String: String]? | Look up keys without assuming iteration order |

These containers and enums work in Codable models. [TarsKit field streams](codec.md) cannot handle the entire UserInfo schema. Check original IDL tags and types independently when changing Swift properties or JSON keys.
