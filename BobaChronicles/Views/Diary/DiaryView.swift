import SwiftUI

struct DiaryView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Log your first drink",
                systemImage: "cup.and.saucer",
                description: Text("Your year in boba starts here.")
            )
            .navigationTitle("Diary")
        }
    }
}
