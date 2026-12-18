# Share proxies and models in a class library

Run the [.NET 8 quickstart](quickstart.md) first. Save [Hello.tars](../tarsc/Hello.tars) and [UserService.tars](../tarsc/UserService.tars) in another empty directory. Generate both modules into one library and reference it from the consumer to avoid compiling the same TarsCodec.cs twice.

```sh
dotnet new classlib --framework net8.0 --no-restore -o Contracts
dotnet new console --framework net8.0 --no-restore -o Client
dotnet add Client/Client.csproj reference Contracts/Contracts.csproj
tarsc --csharp_out=Contracts/Generated Hello.tars UserService.tars
```

Save this as Client/Program.cs. An in-process adapter passes the method name and request bytes to Dispatch. Use qualified names for the two modules. Application code maps between their user types.

```csharp
var proxy = new Demo.UserServicePrx();
var adapter = new LocalAdapter(new DirectoryService());
proxy.SetInvokeFunc(adapter.Send);
var input = new TestApp.User { No = 42, Name = "Tars" };
if (proxy.getUser(input.No, out var user) != 0 ||
    user.Id != input.No || user.Name != input.Name)
    throw new Exception("getUser failed");
if (proxy.getUsers(new List<long> { 43, 42, 43 }, out var batch) != 0 ||
    !batch.Select(u => u.Id).SequenceEqual(new long[] { 43, 42, 43 }))
    throw new Exception("unexpected batch");
try {
    await proxy.getUserAsync(42);
    throw new Exception("missing binding went unnoticed");
} catch (InvalidOperationException) {
    Console.WriteLine("async binding required");
}
proxy.SetInvokeAsyncFunc(adapter.SendAsync);
if (await proxy.getUserAsync(42) != 0) throw new Exception("async failed");
Console.WriteLine($"{user.Id} {user.Name} {batch.Count}");

sealed class LocalAdapter(Demo.UserServiceServant service) {
    public byte[] Send(string method, byte[] data) => service.Dispatch(method, data);
    public Task<byte[]> SendAsync(string method, byte[] data) =>
        Task.FromResult(Send(method, data));
}

sealed class DirectoryService : Demo.UserServiceServant {
    static Demo.UserInfo Find(long id) => new() { Id = id, Name = "Tars" };
    public override int getUser(long id, out Demo.UserInfo user) {
        user = Find(id);
        return 0;
    }
    public override int getUsers(List<long> ids, out List<Demo.UserInfo> users) {
        users = ids.Select(Find).ToList();
        return 0;
    }
    public override int updateUser(Demo.UserInfo user) => throw new NotSupportedException();
}
```

Run from the parent directory of both projects.

```sh
dotnet run --project Client
```

Expect `async binding required` followed by `42 Tars 3`. Binding a synchronous delegate does not bind the asynchronous one. Use the synchronous call for out objects. Task.FromResult wraps an already completed local dispatch. For network use, supply an adapter following the [transport contract](transport.md). This example implements neither persistence nor updateUser.
