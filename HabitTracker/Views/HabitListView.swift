internal import SwiftUI

struct HabitListView: View {
    // Pull the store out of the environment instead of receiving it via
    // init(). Every descendant view can do this independently — no manual
    // threading of the object down through five layers of subviews.
    @Environment(HabitStore.self) private var store
    @State private var isPresentingAddSheet = false

    var body: some View {
        // NavigationStack replaces NavigationView (deprecated). Push-based
        // navigation, and works cleanly with programmatic navigation paths
        // if you need that later.
        NavigationStack {
            List {
                if store.habits.isEmpty {
                    ContentUnavailableView(
                        "No habits yet",
                        systemImage: "checklist",
                        description: Text("Tap + to add your first habit")
                    )
                } else {
                    ForEach(store.habits) { habit in
                        HabitRowView(habit: habit)
                    }
                    .onDelete(perform: store.delete)
                }
            }
            .navigationTitle("Habits")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        isPresentingAddSheet = true
                    } label: {
                        Label("Add Habit", systemImage: "plus")
                    }
                }
            }
            .sheet(isPresented: $isPresentingAddSheet) {
                AddHabitView()
            }
        }
    }
}

#Preview {
    HabitListView()
        .environment(HabitStore())
}
