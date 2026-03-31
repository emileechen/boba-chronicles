import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext

    var body: some View {
        TabView {
            DiaryView()
                .tabItem {
                    Label("Diary", systemImage: "calendar")
                }

            StatsView()
                .tabItem {
                    Label("Stats", systemImage: "chart.bar")
                }

            LogListView()
                .tabItem {
                    Label("Log", systemImage: "list.bullet")
                }

            ConfigView()
                .tabItem {
                    Label("Config", systemImage: "gearshape")
                }
        }
        .onAppear {
            SeedDataService.seedIfNeeded(context: modelContext)
        }
    }
}
