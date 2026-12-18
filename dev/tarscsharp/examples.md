# Round-trip users with lists and dictionaries

Start with the [console project](quickstart.md). Place [UserService.tars](../tarsc/UserService.tars) in the parent of App and run `tarsc --csharp_out=App/Generated UserService.tars`. Replace App/Program.cs with the following code.

```csharp
using Demo;

var user = new UserInfo {
    Id = 42, Name = "小林", Status = UserStatus.DISABLED,
    Tags = new List<string> { "reader", "editor" },
    Attrs = new Dictionary<string, string> { ["lang"] = "zh" }
};
foreach (var src in new[] { user, new UserInfo { Id = 43, Name = "Tars" } }) {
    var stream = new TarsOutputStream();
    src.WriteTo(stream);
    var copy = new UserInfo();
    copy.ReadFrom(new TarsInputStream(stream.ToByteArray()));
    if (copy.Id != src.Id || copy.Name != src.Name || copy.Status != src.Status ||
        !copy.Tags.SequenceEqual(src.Tags) || copy.Attrs.Count != src.Attrs.Count ||
        src.Attrs.Any(pair => !copy.Attrs.TryGetValue(pair.Key, out var v) || v != pair.Value))
        throw new Exception("UserInfo mismatch");
    Console.WriteLine($"{copy.Id} {copy.Name} {copy.Status} {copy.Tags.Count} {copy.Attrs.Count}");
}
```

Run `dotnet run --project App`. The first name deliberately tests UTF-8 text. Expect these lines.

```text
42 小林 DISABLED 2 1
43 Tars NORMAL 0 0
```

The second record checks empty collections and the default enum. Use a new stream and destination for each record to avoid stale fields. Continue with the [shared library example](projects.md) for local batch queries.
