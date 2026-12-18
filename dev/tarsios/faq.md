# iOS troubleshooting

| Symptom | What to check |
| --- | --- |
| `No such module TarsKit` | Verify Package.swift and link the product to the target compiling the files. Use [models_only](generator.md) for JSON |
| `invalid redeclaration of User` | Remove duplicate modes from Compile Sources or [split targets](modules.md) |
| JSON key or type error | Log DecodingError.codingPath and check [types](types.md) and enum values |
| Matching bytes fail to decode | Pass raw Data without hex text, enclosing tags or TUP headers |
| Missing TarsObjectV2.h | Check [runtime versions](../tarsc/versions.md), compatibility mode and include paths |
| `unrecognized selector` for a legacy category | Verify the category implementation and linker settings, then run the [argument test](tup.md) |
| Objective-C model compiles but fails to link | Check .m target membership, ARC and [duplicate symbols](objc.md) |
| Missing runtime for default proxies | Revisit [mode selection](README.md) and identify the payload expected by the existing network layer |

Include the command, minimal IDL, target architecture, runtime version and sanitized fixture when reporting issues. Specify command line, simulator or physical device.
