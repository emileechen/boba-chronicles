import SwiftUI

struct StatsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "No stats yet",
                systemImage: "chart.bar",
                description: Text("Stats will appear once you start logging drinks.")
            )
            .navigationTitle("Stats")
        }
    }
}
