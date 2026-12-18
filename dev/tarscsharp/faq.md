# C# troubleshooting

| Symptom | What to check |
| --- | --- |
| Duplicate entry points or top-level statements | Replace the template Program.cs and check for another Check.cs inside the project |
| Duplicate TestApp.User | Check implicit compile paths and separate [legacy and native sources](migration.md) |
| Incompatible TarsInputStream | Demo, TestApp and Tup.Tars use distinct stream types |
| Missing Tup.Tars | Check generation mode. Legacy models require the [older runtime](tup.md) |
| `CS8602`, `CS8603` and similar warnings | Record SDK and generator versions. Inspect nullable diagnostics in a separate library before building with warnings as errors |
| `InvalidOperationException` about a missing binding | Bind sync and async delegates separately as in [local dispatch](projects.md). No default network connection exists |
| No output object from getUserAsync | The generated async method returns only Task<int>. Use synchronous getUser for out values |
| Unreadable bytes | Run the [fixed fixture](compatibility.md), then check for a length prefix and header |

A console run cannot establish compatibility with Unity, IL2CPP or trimmed runtimes. Check collections, reflection and async behavior on the intended target.
