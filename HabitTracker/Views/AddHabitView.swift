internal import SwiftUI

struct AddHabitView: View {
    @Environment(HabitStore.self) private var store
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var emoji = "✅"

    private let emojiOptions = ["✅", "💧", "📖", "🏃", "🧘", "🍎", "😴", "💪"]

    var body: some View {
        NavigationStack {
            Form {
                Section("Habit") {
                    TextField("Title", text: $title)
                }
                Section("Icon") {
                    // A simple grid picker — good early example of LazyVGrid.
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4)) {
                        ForEach(emojiOptions, id: \.self) { option in
                            Text(option)
                                .font(.largeTitle)
                                .padding(8)
                                .background(
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(option == emoji ? Color.accentColor.opacity(0.2) : .clear)
                                )
                                .onTapGesture { emoji = option }
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("New Habit")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        store.addHabit(title: title, emoji: emoji)
                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}

#Preview {
    AddHabitView()
        .environment(HabitStore())
}
