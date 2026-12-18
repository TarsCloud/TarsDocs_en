# Types, properties and defaults

[UserService.tars](../tarsc/UserService.tars) generates `Demo.UserInfo`. Native generation capitalizes property names. Wire encoding still uses field tags.

| IDL | C# property | Initial value |
| --- | --- | --- |
| `0 require long id` | `long Id` | 0 |
| `1 require string name` | `string Name` | Empty string |
| `2 optional UserStatus status` | `UserStatus Status` | UserStatus.NORMAL |
| `3 optional vector<string> tags` | `List<string> Tags` | Empty list |
| `4 optional map<string, string> attrs` | `Dictionary<string, string> Attrs` | Empty dictionary |

In [Hello.tars](../tarsc/Hello.tars), `int no` becomes `int No`. Check the 32-bit range before converting UserInfo.Id to User.No with `checked((int)info.Id)`. Matching tags alone do not guarantee equivalent meaning.

Optional fields can be absent on the wire without generating nullable properties. Missing status decodes as NORMAL, so the result alone cannot distinguish omission from explicit NORMAL. WriteTo also writes the list and dictionary. Avoid assigning null. Test empty and populated collections with the [container example](examples.md).

## Output parameters

For this IDL, the synchronous signature is `int getUser(long id, out UserInfo user)`. The asynchronous signature is `Task<int> getUserAsync(long id)`. It exposes the result code only. The same distinction applies to getUsers with its list of output records. See [local dispatch](projects.md).
