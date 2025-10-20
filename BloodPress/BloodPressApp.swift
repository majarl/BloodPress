import SwiftData
import SwiftUI

@main
struct BloodPressApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }.modelContainer(for: MPoint.self)
    }
}
