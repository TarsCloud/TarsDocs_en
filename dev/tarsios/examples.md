# Display a local user in an iOS app

Create a SwiftUI app in Xcode and retain its App entry point. Generate [Swift models_only](generator.md) and add only TestAppTypes.swift to the application target. Replace ContentView.swift with the following.

```swift
import SwiftUI
import Foundation

struct ContentView: View {
    @State private var text = "Ready"

    var body: some View {
        VStack {
            Text(text)
            Button("Read user") {
                do {
                    let bytes = Data(#"{"no":1,"name":"Tars"}"#.utf8)
                    let user = try JSONDecoder().decode(User.self, from: bytes)
                    text = "\(user.no) \(user.name)"
                } catch {
                    text = "Invalid user data"
                }
            }
        }
    }
}
```

Run on an iOS simulator. Tap **Read user** to see `1 Tars`. Remove the name key from the input and rerun to see the error message. Decoding is local and requires no network access or server.

For a mixed project using Objective-C models, add `#import "TestAppHello.h"` to the app bridging header and include its .m in the same target. In Swift create `let item = TestAppUser()` and set `item.no = 1` and `item.name = "Tars"`. To use Codable, copy the properties into `User(no: item.no, name: item.name)`. Avoid also linking a legacy TestAppUser with the same name.
