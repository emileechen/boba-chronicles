import SwiftUI
import SwiftData

struct ConfigView: View {
    @Query(sort: \DrinkType.name) private var drinkTypes: [DrinkType]
    @Query(sort: \ToppingType.name) private var toppingTypes: [ToppingType]
    @Query(sort: \GarnishType.name) private var garnishTypes: [GarnishType]

    var body: some View {
        NavigationStack {
            List {
                Section("Drinks") {
                    ForEach(drinkTypes) { drink in
                        ConfigRow(name: drink.name, colorHex: drink.colorHex)
                    }
                }

                Section("Toppings") {
                    ForEach(toppingTypes) { topping in
                        ConfigRow(name: topping.name, colorHex: topping.colorHex)
                    }
                }

                Section("Garnishes") {
                    ForEach(garnishTypes) { garnish in
                        ConfigRow(name: garnish.name, colorHex: garnish.colorHex)
                    }
                }
            }
            .navigationTitle("Config")
        }
    }
}

private struct ConfigRow: View {
    let name: String
    let colorHex: String

    var body: some View {
        HStack {
            Circle()
                .fill(Color(hex: colorHex))
                .frame(width: 24, height: 24)
            Text(name)
        }
    }
}
