# Add the Android runtime to an existing project

For a new project, check the [SDK revisions](../tarsc/versions.md) and follow [Build an APK from scratch](app.md). TarsJava 6792788 lacks both runtime modules.

Check that your TarsJava checkout contains gradlew, tars-android and tars-codec. With JDK 21, run the following in the TarsJava root. If the build checks a compiler lock, follow the [version guide](../tarsc/versions.md) first.

```sh
./gradlew :tars-android:test :tars-android:offlineZip
```

Extract the ZIP under `tars-android/build/distributions`. Copy both JARs from the same release into app/libs. Use their actual filenames in app/build.gradle.kts. This example uses 2.0.0.

```kotlin
dependencies {
    implementation(files("libs/tars-android-2.0.0.jar", "libs/tars-codec-2.0.0.jar"))
}
```

Both JARs target Java 8 bytecode. Avoid adding the full TarsJava RPC stack, tars-common-api or legacy TUP libraries alongside them. For Maven Local, run `./gradlew :tars-codec:publishToMavenLocal :tars-android:publishToMavenLocal` in TarsJava, enable `mavenLocal()` in the consumer and declare only `implementation("com.tencent.tars:tars-android:2.0.0")`.

In app/src/main/AndroidManifest.xml, put this permission inside manifest and outside application.

```xml
<uses-permission android:name="android.permission.INTERNET" />
```

Continue with the [quickstart](quickstart.md) to generate sources and build the APK.
