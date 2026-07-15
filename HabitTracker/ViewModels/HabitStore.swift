import Foundation
import Observation
internal import SwiftUI

// @Observable (Swift 5.9+/iOS 17+) replaces the old ObservableObject +
// @Published pattern you may remember. Differences that matter:
//
// 1. No @Published needed on every property — the macro instruments the
//    whole class. Every stored property is observable by default.
// 2. Views only redraw when a property they actually READ changes —
//    fine-grained tracking, not "any @Published change redraws every
//    subscriber" like the old ObservableObject/@Published combo.
// 3. In views you use plain @State (for ownership, as in the App file) or
//    @Environment (for injected access) instead of @StateObject/@ObservedObject.
@Observable
final class HabitStore {
    private(set) var habits: [Habit] = [
        Habit(title: "Drink water", emoji: "💧"),
        Habit(title: "Read 10 pages", emoji: "📖"),
        Habit(title: "Stretch", emoji: "🧘")
    ]

    func addHabit(title: String, emoji: String) {
        guard !title.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        habits.append(Habit(title: title, emoji: emoji))
    }

    func toggleToday(_ habit: Habit) {
        guard let index = habits.firstIndex(where: { $0.id == habit.id }) else { return }
        let today = DateOnly.today
        if habits[index].completedDates.contains(today) {
            habits[index].completedDates.remove(today)
        } else {
            habits[index].completedDates.insert(today)
        }
    }

    func delete(at offsets: IndexSet) {
        habits.remove(atOffsets: offsets)
    }
}
