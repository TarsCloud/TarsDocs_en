# Appendix – custom transport requirements

The C# generator supplies no network RPC runtime. This appendix describes integration points for projects that have their own transport. For field access alone, run the [codec example](codec.md).

In [Check.cs](../tarsc/demo/Check.cs), Service derives from HelloServant. The proxy passes a method name and encoded arguments to a delegate. Dispatch decodes by method, invokes the implementation and encodes the result. Bind each path separately.

| Registration | Delegate | Local implementation |
| --- | --- | --- |
| SetInvokeFunc | `Func<string, byte[], byte[]>` | service.Dispatch |
| SetInvokeAsyncFunc | `Func<string, byte[], Task<byte[]>>` | Task.FromResult around the result of Dispatch |

An unbound path throws InvalidOperationException. Task.FromResult executes the local call first. Supply real asynchronous I/O for networking. On a UI thread use await and handle deadlines and disconnects.

For Tars v1 the adapter puts argument bytes in `sBuffer` of the [request packet](../../base/tars-protocol.md#221-request-package), fills in servant, method, request ID and timeout, and frames the packet for TCP with a four-byte big-endian length including the prefix. Match the [response](../../base/tars-protocol.md#222-response-package) by request ID and check `iRet` before returning its `sBuffer`. Check the outcome of non-idempotent calls before resubmitting after a timeout.

Use synchronous getUser for the out object and check the business code first. getUserAsync returns only `Task<int>`. See [output parameters](types.md#output-parameters) and the [shared library and batch example](projects.md).
