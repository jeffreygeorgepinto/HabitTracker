import XCTest
@testable import HabitTracker

final class HabitStoreTests: XCTestCase {

    func testAddHabitAppendsToList() {
        let store = HabitStore()
        let startCount = store.habits.count

        store.addHabit(title: "Meditate", emoji: "🧘")

        XCTAssertEqual(store.habits.count, startCount + 1)
        XCTAssertEqual(store.habits.last?.title, "Meditate")
    }

    func testAddHabitIgnoresBlankTitle() {
        let store = HabitStore()
        let startCount = store.habits.count

        store.addHabit(title: "   ", emoji: "🧘")

        XCTAssertEqual(store.habits.count, startCount)
    }

    func testToggleTodayMarksAndUnmarksCompletion() {
        let store = HabitStore()
        let habit = store.habits[0]

        store.toggleToday(habit)
        XCTAssertTrue(store.habits[0].isCompletedToday)

        store.toggleToday(store.habits[0])
        XCTAssertFalse(store.habits[0].isCompletedToday)
    }

    func testDeleteRemovesHabit() {
        let store = HabitStore()
        let startCount = store.habits.count

        store.delete(at: IndexSet(integer: 0))

        XCTAssertEqual(store.habits.count, startCount - 1)
    }
}
