# Build an Android app from scratch

Use JDK 21, Android SDK 34, Build Tools 34.0.0, Gradle 8.14.9 and Android Gradle Plugin 8.7.3. Set JAVA_HOME and ANDROID_HOME, install adb and unzip, and start an API 34 emulator. Prepare [TarsJava](../tarsc/versions.md), set TARS_ROOT to the workspace root and put tarsc on PATH. Run the commands in Bash. The first build downloads Gradle and its plugins.

## 1. Choose a dependency source

Start in an empty directory with [Hello.tars](../tarsc/Hello.tars) and [UserService.tars](../tarsc/UserService.tars). Copy the matching wrapper. Reserve the prx directory under app/src/main/java for generated code.

```sh
mkdir -p gradle/wrapper app/src/main/java/demo
cp "$TARS_ROOT/java/gradlew" .
cp "$TARS_ROOT/java/gradle/wrapper/"gradle-wrapper.* gradle/wrapper/
chmod +x gradlew
```

For the ZIP option, run the following or extract an existing matching archive. Check that both JARs appear in app/libs.

```sh
(cd "$TARS_ROOT/java" && ./gradlew :tars-android:offlineZip)
unzip -q "$TARS_ROOT/java/tars-android/build/distributions/tars-android-2.0.0.zip" 'libs/*.jar' -d app
```

Alternatively, publish to a separate local Maven repository. Keep TARS_M2 set in the same shell for subsequent builds. Run `unset TARS_M2` to switch back to the ZIP.

```sh
export TARS_M2="$PWD/m2"
(cd "$TARS_ROOT/java" && ./gradlew -Dmaven.repo.local="$TARS_M2" :tars-codec:publishToMavenLocal :tars-android:publishToMavenLocal)
```

## 2. Configure the project

Save this as settings.gradle.kts in the project root.

```kotlin
pluginManagement { repositories { google(); mavenCentral(); gradlePluginPortal() } }
dependencyResolutionManagement {
    repositories {
        System.getenv("TARS_M2")?.let { path -> maven { url = uri(path) } }
        google()
        mavenCentral()
    }
}
rootProject.name = "Handbook"
include(":app")
```

Save this as app/build.gradle.kts. The Maven POM pulls in the codec transitively. Use only one dependency source.

```kotlin
plugins { id("com.android.application") version "8.7.3" }
android {
    namespace = "demo.handbook"
    compileSdk = 34
    defaultConfig { minSdk = 26; targetSdk = 34 }
}
dependencies {
    if (System.getenv("TARS_M2") == null) {
        implementation(files("libs/tars-android-2.0.0.jar", "libs/tars-codec-2.0.0.jar"))
    } else {
        implementation("com.tencent.tars:tars-android:2.0.0")
    }
}
```

Save this as app/src/main/AndroidManifest.xml.

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <uses-permission android:name="android.permission.INTERNET" />
    <application>
        <activity android:name="demo.Probe" android:exported="true">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>
    </application>
</manifest>
```

## 3. Display the response

Put [HelloCall.java](quickstart.md) and the following Probe.java in app/src/main/java/demo. Interrupt the wait when the activity is destroyed and avoid updating a stale view. For longer-lived connections see [Client lifecycle](connection.md).

```java
package demo;
public class Probe extends android.app.Activity {
    private Thread worker;
    protected void onCreate(android.os.Bundle state) {
        super.onCreate(state);
        android.widget.TextView label = new android.widget.TextView(this);
        setContentView(label);
        worker = new Thread(() -> {
            try {
                String reply = HelloCall.run("10.0.2.2");
                runOnUiThread(() -> {
                    if (!isFinishing() && !isDestroyed()) label.setText(reply);
                });
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            } catch (Exception e) {
                android.util.Log.e("TarsProbe", "RPC failed", e);
                runOnUiThread(() -> {
                    if (!isFinishing() && !isDestroyed()) label.setText("RPC failed");
                });
            }
        });
        worker.start();
    }
    protected void onDestroy() {
        worker.interrupt();
        super.onDestroy();
    }
}
```

## 4. Run the app

In another terminal, follow [Demo setup](../tarsc/demo/README.md) and run `bash demo/run.sh server` from docs_en/dev/tarsc. In the app directory, run the generation and assembleDebug commands from the [quickstart](quickstart.md). Set ANDROID_SERIAL if several devices are connected. Use a dedicated emulator.

```sh
adb install app/build/outputs/apk/debug/app-debug.apk
adb shell am start -W -n demo.handbook/demo.Probe
```

Expect `Hello, Tars`. With the server stopped, expect `RPC failed`. Inspect `adb logcat -s TarsProbe` for details. Try the [user list](examples.md) next. Only uninstall the sample on a dedicated emulator with `adb uninstall demo.handbook`. Rebuild and reinstall after changing dependencies.
