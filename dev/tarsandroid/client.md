# Connections, futures and out parameters

Each TarsClient binds a host, port and full object name. HelloObj uses 10000 and UserObj uses 10001. Reuse connections in a service layer and close them when their owner exits. Avoid retaining callbacks to destroyed views. Keep network calls and Future.get off the UI thread.

In [AndroidClient.java](../tarsc/demo/AndroidClient.java), async_hello returns `Future<String>`. The wait limit and request deadline apply independently. Discard a timed-out result, inspect the cause of ExecutionException and restore the interrupt flag on InterruptedException. Check idempotency before retrying a write because the server might have executed it.

Pass a fresh `Holder<UserInfo>` to synchronous getUser. Check for business code 0 before reading out.value. Give each concurrent request its own Holder. For [multiple modules](../tarsc/multi-file.md), generate all entry points and dependencies together and check package collisions.

## Use the Java proxy from Kotlin

For ViewModel integration see [Coroutines and UI state](kotlin.md). In a Kotlin project put KotlinCall.kt in the same package as [HelloCall.java](quickstart.md). Run it on a worker thread using the same two JARs. No additional Kotlin model generation is required. Run KotlinCallKt.main on the JVM or pass 10.0.2.2 to greet in the emulator.

```kotlin
package demo
import com.qq.tars.android.TarsClient
import prx.TestApp.HelloPrx
import java.util.concurrent.TimeUnit

fun greet(host: String): String =
    TarsClient(host, 10000, "TestApp.HelloServer.HelloObj", 5000).use {
        HelloPrx(it).async_hello(1, "Tars").get(5, TimeUnit.SECONDS)
    }

fun main() {
    println(greet("127.0.0.1"))
}
```
