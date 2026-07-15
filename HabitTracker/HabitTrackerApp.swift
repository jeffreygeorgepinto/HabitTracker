internal import SwiftUI

@main
struct HabitTrackerApp: App {
    // @State here, not a class property with lazy init — SwiftUI owns this
    // object's lifecycle for the whole app run.
    @State private var store = HabitStore()

    var body: some Scene {
        WindowGroup {
            HabitListView()
                // .environment injects the store into the view hierarchy.
                // Any child view can pull it out with @Environment(HabitStore.self)
                // instead of it being passed down initializer by initializer.
                .environment(store)
        }
    }
}
