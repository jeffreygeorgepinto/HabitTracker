import Foundation

// Plain struct, not a class. SwiftUI's diffing works best with value types —
// when a Habit changes, SwiftUI compares old vs new struct values to decide
// what to redraw. Classes (reference types) break that unless you opt into
// Observation manually per-property, which is more ceremony for no benefit here.
struct Habit: Identifiable, Codable, Equatable {
    let id: UUID
    var title: String
    var emoji: String
    var completedDates: Set<DateOnly>

    init(id: UUID = UUID(), title: String, emoji: String = "✅", completedDates: Set<DateOnly> = []) {
        self.id = id
        self.title = title
        self.emoji = emoji
        self.completedDates = completedDates
    }

    var isCompletedToday: Bool {
        completedDates.contains(DateOnly.today)
    }

    var currentStreak: Int {
        var streak = 0
        var day = DateOnly.today
        while completedDates.contains(day) {
            streak += 1
            day = day.addingDays(-1)
        }
        return streak
    }
}

// A day-precision date, so "completed today" comparisons don't get tripped
// up by Date's embedded time-of-day component. Hashable + Codable so it can
// live in a Set and be persisted later (Stage 3).
struct DateOnly: Hashable, Codable, Comparable {
    let year: Int
    let month: Int
    let day: Int

    static var today: DateOnly {
        let comps = Calendar.current.dateComponents([.year, .month, .day], from: Date())
        return DateOnly(year: comps.year!, month: comps.month!, day: comps.day!)
    }

    func addingDays(_ delta: Int) -> DateOnly {
        var comps = DateComponents()
        comps.year = year; comps.month = month; comps.day = day + delta
        let date = Calendar.current.date(from: comps)!
        let newComps = Calendar.current.dateComponents([.year, .month, .day], from: date)
        return DateOnly(year: newComps.year!, month: newComps.month!, day: newComps.day!)
    }

    static func < (lhs: DateOnly, rhs: DateOnly) -> Bool {
        (lhs.year, lhs.month, lhs.day) < (rhs.year, rhs.month, rhs.day)
    }
}
