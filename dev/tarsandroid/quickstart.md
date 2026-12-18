# Run Hello on the JVM and Android emulator

For local model access, skip networking and try the [offline codec](codec.md). For a new app, check the [SDK revisions](../tarsc/versions.md) and [build an APK](app.md). TarsJava 6792788 lacks the two required modules.

Prepare Go and both JARs as described in [Demo setup](../tarsc/demo/README.md). From `docs_en/dev/tarsc`, run `bash demo/run.sh server`. In another terminal in the same directory run `bash demo/run.sh android`. Expect `Hello, Tars 42`. This runs [AndroidClient.java](../tarsc/demo/AndroidClient.java) on the JVM.

## Call Hello from an app

[Install the runtime](install.md) and put [Hello.tars](../tarsc/Hello.tars) and [UserService.tars](../tarsc/UserService.tars) in the project root. Reserve app/src/main/java/prx for generated sources. Isolate any existing files first. Use a project with a Gradle Wrapper. The example uses JDK 21, Gradle 8.14.9, Android Gradle Plugin 8.7.3, compileSdk 34 and minSdk 26.

```sh
tarsc --android_out=client:app/src/main/java Hello.tars UserService.tars
./gradlew :app:assembleDebug
```

Save HelloCall.java in app/src/main/java/demo. Call `HelloCall.run("10.0.2.2")` on a worker thread and display the result on the UI thread. Rebuild after adding the file and leave the Go server running.

```java
package demo;

import com.qq.tars.android.TarsClient;
import prx.TestApp.HelloPrx;
import java.util.concurrent.TimeUnit;

public final class HelloCall {
    public static String run(String host) throws Exception {
        try (TarsClient client = new TarsClient(host, 10000, "TestApp.HelloServer.HelloObj", 5000)) {
            return new HelloPrx(client).async_hello(1, "Tars").get(5, TimeUnit.SECONDS);
        }
    }
}
```

Expect `Hello, Tars`. The call has been tested on an Android 14 (API 34) emulator. Check networking and lifecycle behavior separately on physical devices. The standard emulator maps 10.0.2.2 to the host loopback address. For a USB device, run `adb reverse tcp:10000 tcp:10000`, use 127.0.0.1 and remove the mapping with `adb reverse --remove tcp:10000` afterwards. Also forward 10001 for UserObj. See [Troubleshooting](faq.md).
