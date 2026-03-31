import SwiftUI
import SwiftData

struct DiaryView: View {
    @Query(sort: \DrinkEntry.date, order: .reverse) private var entries: [DrinkEntry]
    @State private var showingLogForm = false

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                if entries.isEmpty {
                    ContentUnavailableView(
                        "Log your first drink",
                        systemImage: "cup.and.saucer",
                        description: Text("Your year in boba starts here.")
                    )
                } else {
                    // Placeholder until calendar grid is built
                    List(entries) { entry in
                        HStack {
                            Circle()
                                .fill(Color(hex: entry.drink?.colorHex ?? "#888888"))
                                .frame(width: 24, height: 24)
                            VStack(alignment: .leading) {
                                Text(entry.drink?.name ?? "Unknown")
                                    .font(.headline)
                                Text(entry.date, style: .date)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }

                Button {
                    showingLogForm = true
                } label: {
                    Image(systemName: "plus")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .frame(width: 56, height: 56)
                        .background(Color.accentColor)
                        .clipShape(Circle())
                        .shadow(radius: 4, y: 2)
                }
                .padding(24)
            }
            .navigationTitle("Diary")
            .sheet(isPresented: $showingLogForm) {
                LogEntryForm()
            }
        }
    }
}
