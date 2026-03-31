import SwiftUI
import SwiftData

@main
struct BobaChroniclesApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [
            DrinkEntry.self,
            EntryTopping.self,
            DrinkType.self,
            ToppingType.self,
            GarnishType.self,
            Shop.self,
            Brand.self,
        ])
    }
}
