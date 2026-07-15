internal import SwiftUI

struct HabitRowView: View {
    @Environment(HabitStore.self) private var store
    let habit: Habit

    var body: some View {
        HStack {
            Text(habit.emoji)
                .font(.title2)

            VStack(alignment: .leading, spacing: 2) {
                Text(habit.title)
                    .font(.body)
                if habit.currentStreak > 0 {
                    Text("\(habit.currentStreak) day streak")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()

            Button {
                // Withanimation wraps the state mutation so the checkmark
                // transitions instead of snapping.
                withAnimation(.snappy) {
                    store.toggleToday(habit)
                }
            } label: {
                Image(systemName: habit.isCompletedToday ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundStyle(habit.isCompletedToday ? .green : .secondary)
            }
            .buttonStyle(.plain) // prevents the whole row from acting as one giant button
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    List {
        HabitRowView(habit: Habit(title: "Drink water", emoji: "💧"))
    }
    .environment(HabitStore())
}
