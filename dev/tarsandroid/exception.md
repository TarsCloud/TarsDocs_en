# Distinguish timeouts, failed calls and business errors

`async_hello` returns a Future. Handle errors both when submitting the call and when waiting for its result.

| Symptom | Meaning | Action |
| --- | --- | --- |
| `RejectedExecutionException` | In-flight limit reached | Coalesce or queue requests without a tight retry loop |
| `IllegalStateException: Client closed` | Client already closed | Check ownership |
| `TimeoutException` from Future.get | Caller stopped waiting | Cancel the Future if the result is no longer needed |
| `ExecutionException` | Asynchronous task failed | Inspect the cause for SocketTimeoutException on deadline expiry or IOException on disconnect |
| `InterruptedException` | Waiting thread interrupted | Cancel the wait, restore the interrupt flag and return |
| `CancellationException` | Task cancelled | Suppress failure notices when leaving the screen |
| Nonzero getUser result | Business error in the sample | Follow the contract and skip the out value |

With a 5000 ms client timeout, `get(2, TimeUnit.SECONDS)` can expire first. If both limits are five seconds, do not rely on their order. Log method, duration, business code and exception type without logging user payloads.

A timeout or cancellation leaves the remote outcome uncertain. Check write status or use a server-supported idempotency mechanism before retrying.
