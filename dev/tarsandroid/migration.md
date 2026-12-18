# Migrate from Agent callbacks to futures

Save the existing IDL, generated files and dependencies. Generate [new proxies](generator.md) in a separate directory and start with one read-only method.

| Existing code | Migration |
| --- | --- |
| Agent or callback | Use `new HelloPrx(client).async_hello(...)` and wait on a worker thread |
| Success and failure callbacks | Handle results, [exceptions](exception.md) and screen cancellation separately |
| Callback output object | Allocate a Holder per call and read it only after completion and a successful business code |
| Custom extends-package | Client mode lacks third-party base class support. Isolate old models from new proxies |
| Legacy TUP request | Check the server protocol. A Tars v1 direct connection cannot replace a TUP gateway automatically |

Compare [field bytes](codec.md) and business results before switching source roots and dependencies. Avoid compiling duplicate classes. If the protocol differs, restore the old sources and runtime together.
