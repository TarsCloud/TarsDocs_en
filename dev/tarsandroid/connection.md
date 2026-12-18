# Manage connections and lifecycle

`TarsClient(host, port, servant, timeoutMillis)` connects on demand after submission. Multiple calls can share an instance bound to one full object name. HelloObj and UserObj use different ports and need separate instances, as shown in [AndroidClient.java](../tarsc/demo/AndroidClient.java).

| Event | Client behavior | Application action |
| --- | --- | --- |
| First request | Opens TCP and matches responses by request ID | Use a worker thread |
| Concurrent calls | Defaults to 32 outstanding requests. The fifth constructor argument changes the limit | Coalesce refreshes and allocate a Holder per request |
| Disconnect | Fails outstanding calls on that connection without replay | Submit a new request after recovery and assess retry safety |
| New host or object | Existing instance retains its binding | Create a new client and close the old one once calls finish |
| `close()` | Cancels pending calls, releases the connection and rejects new work | Drop the reference and create a fresh instance next time |

Use try-with-resources for short, screen-owned tasks. Let the service layer own shared clients. When a screen closes, cancel only its futures and detach UI updates. Returning a Future from a try-with-resources block may close the client before completion.

Leave the client open, stop the local server, observe the failure, restart it and submit a fresh query. This checks reconnection separately from [deadline handling](exception.md).
