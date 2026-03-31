import SwiftUI

@main
struct BobaChroniclesApp: App {
    var body: some Scene {
        WindowGroup {
            DiaryView()
                .preferredColorScheme(.dark)
        }
    }
}
