import SwiftUI
import SwiftData

struct LogListView: View {
    @Query(sort: \DrinkEntry.date, order: .reverse) private var entries: [DrinkEntry]

    var body: some View {
        NavigationStack {
            Group {
                if entries.isEmpty {
                    ContentUnavailableView(
                        "No drinks logged",
                        systemImage: "list.bullet",
                        description: Text("Tap + to log your first boba.")
                    )
                } else {
                    List(entries) { entry in
                        Text(entry.drink?.name ?? "Unknown drink")
                    }
                }
            }
            .navigationTitle("Log")
        }
    }
}
