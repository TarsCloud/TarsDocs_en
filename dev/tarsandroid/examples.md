# Query and display multiple users

Run the [Hello app](app.md) with the [Go server](integration.md). Save the following as `app/src/main/java/demo/Users.java`. Reuse the worker, TextView and error handling in Probe.

```java
package demo;

import com.qq.tars.android.TarsClient;
import com.qq.tars.common.support.Holder;
import prx.Demo.UserInfo;
import prx.Demo.UserServicePrx;

public final class Users {
    public static String load(String host) throws Exception {
        try (TarsClient client = new TarsClient(host, 10001,
                "TestApp.HelloServer.UserObj", 5000)) {
            Holder<UserInfo[]> result = new Holder<>();
            int code = new UserServicePrx(client).getUsers(new long[]{43, 42, 43}, result);
            if (code != 0) throw new IllegalStateException("getUsers: " + code);
            StringBuilder rows = new StringBuilder();
            for (UserInfo user : result.value) {
                rows.append(user.id).append(" ").append(user.name).append('\n');
            }
            return rows.toString();
        }
    }
}
```

Replace `HelloCall.run("10.0.2.2")` in Probe.java with `Users.load("10.0.2.2")`, then rebuild and reinstall. The Go sample preserves order and repeated IDs.

```text
43 Tars
42 Tars
43 Tars
```

Stop the server and try again. Expect `RPC failed`. This sample performs one query. For repeated refreshes, [reuse the connection](connection.md).
