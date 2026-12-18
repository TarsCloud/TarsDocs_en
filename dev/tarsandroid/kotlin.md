# Call a Java proxy from a Kotlin coroutine

Use the [generated Java proxy](generator.md) in an existing Kotlin application. This example requires kotlinx-coroutines-core, kotlinx-coroutines-android and AndroidX Lifecycle with `viewModelScope`. For Kotlin standard library projects see the [worker thread example](client.md).

```kotlin
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.qq.tars.android.TarsClient
import kotlinx.coroutines.*
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.asStateFlow
import prx.TestApp.HelloPrx
import java.util.concurrent.TimeUnit

class HelloModel : ViewModel() {
    private val client = TarsClient("10.0.2.2", 10000, "TestApp.HelloServer.HelloObj", 5000)
    private val text = MutableStateFlow("")
    val message = text.asStateFlow()
    private var job: Job? = null

    fun refresh() {
        job?.cancel()
        job = viewModelScope.launch {
            text.value = "Loading"
            try {
                val future = HelloPrx(client).async_hello(1, "Tars")
                try {
                    text.value = runInterruptible(Dispatchers.IO) {
                        future.get(5, TimeUnit.SECONDS)
                    }
                } finally {
                    if (!future.isDone) future.cancel(true)
                }
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                ensureActive()
                text.value = "Query failed"
            }
        }
    }

    override fun onCleared() {
        client.close()
    }
}
```

Call `refresh()` on the main thread and collect `message` while the screen is visible. With the [test server](integration.md) running, expect `Hello, Tars`. Cancelling a local wait during navigation or refresh cannot undo work already performed by the server. If the client belongs to the application, let its shared owner close it so one screen cannot disrupt other requests.
