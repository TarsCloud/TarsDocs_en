# Android troubleshooting

| Symptom | First checks |
| --- | --- |
| HelloPrx missing | Check the [client option](generator.md) and set the source root one level above prx |
| Holder or TarsClient missing | Verify both JARs and versions. The codec alone is insufficient |
| Duplicate class | Check the dependency tree, legacy TUP, repeated sources and overlapping local and Maven dependencies |
| JVM works but device fails | Check INTERNET, emulator address or adb reverse, and listening ports |
| Timeout or disconnect | Verify object, port and signatures. Record the cause and follow [exception handling](exception.md) |
| Legacy callbacks missing | [Migrate to futures](migration.md) in a clean directory before removing old Agent references |
