# Release checklist

Repeat the [sample APK](app.md) checks with your release configuration. Record device API, variant, compiler and both runtime versions.

1. **Dependencies.** Run `./gradlew :app:dependencies --configuration debugRuntimeClasspath` and inspect app/libs. Check for duplicate classes from Maven, local JARs and legacy TUP libraries.
2. **Protocol.** Run the [offline check](codec.md) and [integration tests](integration.md) for object names and output parameters. Assign fresh tags to new fields and retain historical samples.
3. **Lifecycle.** Rotate the device, navigate away and reopen the screen during requests. Confirm the old screen receives no callbacks and the shared client still works.
4. **Poor connectivity.** Test an unavailable server, mid-call disconnects and repeated taps. Watch for repeated writes and unbounded retries.
5. **Release builds.** Repeat with R8 enabled if applicable. Use stack traces and mappings to identify specific types to keep before adding broad keep rules.

The sample uses local plaintext TCP. Review access, authentication and transport protection before deployment. JVM checks do not cover device network transitions, signing or shrinking.
