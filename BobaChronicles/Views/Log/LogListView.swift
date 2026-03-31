import SwiftUI
import SwiftData

struct LogListView: View {
    @Query(sort: \DrinkEntry.date, order: .reverse) private var entries: [DrinkEntry]
    @State private var showingLogForm = false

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
                        LogRowView(entry: entry)
                    }
                }
            }
            .navigationTitle("Log")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showingLogForm = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingLogForm) {
                LogEntryForm()
            }
        }
    }
}

private struct LogRowView: View {
    let entry: DrinkEntry

    var body: some View {
        HStack {
            Circle()
                .fill(Color(hex: entry.drink?.colorHex ?? "#888888"))
                .frame(width: 32, height: 32)

            VStack(alignment: .leading, spacing: 2) {
                Text(displayName)
                    .font(.headline)
                HStack {
                    if let shop = entry.shop {
                        Text(shop.name)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    Text(entry.date, style: .date)
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                }
            }

            Spacer()

            if let rating = entry.rating {
                HStack(spacing: 1) {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                        .font(.caption)
                    Text("\(rating)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }

    private var displayName: String {
        if let specialty = entry.specialtyName, !specialty.isEmpty {
            return specialty
        }
        return entry.drink?.name ?? "Unknown drink"
    }
}
