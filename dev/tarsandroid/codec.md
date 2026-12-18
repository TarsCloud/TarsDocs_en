# Check User field bytes offline

Place the tars-codec JAR from the [offline bundle](install.md) beside [Hello.tars](../tarsc/Hello.tars). This JVM test isolates serialization from networking, permissions and proxy configuration.

Save as CodecCheck.java.

```java
import com.tars.tup.tars.TarsInputStream;
import com.tars.tup.tars.TarsOutputStream;
import prx.TestApp.User;

public class CodecCheck {
    public static void main(String[] args) {
        TarsOutputStream out = new TarsOutputStream();
        new User(1, "Tars").writeTo(out);
        byte[] data = out.toByteArray();
        User copy = new User();
        copy.readFrom(new TarsInputStream(data));
        if (copy.no != 1 || !"Tars".equals(copy.name)) throw new AssertionError();
        for (byte b : data) System.out.printf("%02x", b & 255);
        System.out.println();
    }
}
```

Run on macOS or Linux.

```sh
tarsc --android_out=gen Hello.tars
jar=tars-codec-2.0.0.jar
javac -cp "$jar" -d classes gen/prx/TestApp/User.java CodecCheck.java
java -cp "classes:$jar" CodecCheck
```

Expect `0001160454617273`. User.writeTo emits the fields directly, without an enclosing structure tag, TUP header or TCP length. Compare the same layer in [Swift](../tarsios/codec.md) and [C#](../tarscsharp/compatibility.md). Repeat with a Chinese name to check character encoding on both sides.
