import Foundation
import SwiftData

struct SeedDataService {
    static func seedIfNeeded(context: ModelContext) {
        let descriptor = FetchDescriptor<DrinkType>(predicate: #Predicate { $0.isDefault })
        let existingCount = (try? context.fetchCount(descriptor)) ?? 0
        guard existingCount == 0 else { return }

        seedDrinkTypes(context: context)
        seedToppingTypes(context: context)
        seedGarnishTypes(context: context)

        try? context.save()
    }

    private static func seedDrinkTypes(context: ModelContext) {
        // (name, baseColor, classification, defaultDairy, hasMilkVariant)
        let defaults: [(String, String, Classification, Dairy, Bool)] = [
            // Tea bases — picker shows both "Jasmine Tea" and "Jasmine Milk Tea"
            ("Jasmine Tea", "#d79851", .boba, .none, true),
            ("Black Tea", "#a15123", .boba, .none, true),
            // Inherently milky — no plain variant
            ("Matcha Latte", "#86945e", .boba, .regular, false),
            ("Taro Milk Tea", "#bba8c4", .boba, .regular, false),
            ("Thai Milk Tea", "#f9a256", .boba, .regular, false),
        ]

        for (name, color, classification, dairy, milkVariant) in defaults {
            context.insert(DrinkType(
                name: name,
                colorHex: color,
                classification: classification,
                defaultDairy: dairy,
                hasMilkVariant: milkVariant,
                isDefault: true
            ))
        }
    }

    private static func seedToppingTypes(context: ModelContext) {
        let defaults: [(String, String, ToppingShape, Double)] = [
            ("Tapioca", "#6a5a49", .circle, 1.0),
            ("Mini Tapioca", "#6a5a49", .circle, 1.0),
            ("Grass Jelly", "#2d2d2d", .square, 1.0),
            ("Pudding", "#ffd97d", .square, 1.0),
            ("Aloe", "#f6edd3", .rectangle, 0.8),
            ("Aiyu Jelly", "#fff3a1", .square, 0.5),
            ("Lychee Jelly", "#f5f1e5", .rectangle, 0.5),
        ]

        for (name, color, shape, opacity) in defaults {
            context.insert(ToppingType(name: name, colorHex: color, shape: shape, opacity: opacity, isDefault: true))
        }
    }

    private static func seedGarnishTypes(context: ModelContext) {
        let defaults: [(String, String)] = [
            ("Cheese Foam", "#f6efe2"),
        ]

        for (name, color) in defaults {
            context.insert(GarnishType(name: name, colorHex: color, isDefault: true))
        }
    }
}
