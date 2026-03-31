import Foundation

/// Generates a rich year of mock boba diary entries inspired by the original 196-drink 2021 dataset.
enum MockData {

    static let entries: [DrinkEntry] = generateEntries()

    // MARK: - Templates

    private struct Template {
        let drink: String
        let store: String
        let toppings: [ToppingEntry]
        let garnish: String?
        let dairy: String?
        let temp: Temperature
        let iceLevel: IceLevel
        let sweetness: Int
        let price: Double
        let rating: Int
        let size: String
    }

    private static let templates: [Template] = [
        // Frequent orders — the classics
        Template(drink: "Jasmine Milk Tea", store: "Gong Cha Beaverton", toppings: [ToppingEntry(name: "Tapioca", quantity: .regular)], garnish: nil, dairy: "Whole", temp: .iced, iceLevel: .regular, sweetness: 50, price: 5.50, rating: 4, size: "Large"),
        Template(drink: "Black Milk Tea", store: "Gong Cha Beaverton", toppings: [ToppingEntry(name: "Tapioca", quantity: .regular), ToppingEntry(name: "Pudding", quantity: .light)], garnish: nil, dairy: "Whole", temp: .iced, iceLevel: .regular, sweetness: 30, price: 6.00, rating: 5, size: "Large"),
        Template(drink: "Oolong Milk Tea", store: "Tiger Sugar Portland", toppings: [ToppingEntry(name: "Tapioca", quantity: .regular)], garnish: nil, dairy: "Whole", temp: .iced, iceLevel: .light, sweetness: 30, price: 5.75, rating: 4, size: "Medium"),
        Template(drink: "Jasmine Milk Tea", store: "Kung Fu Tea Beaverton", toppings: [ToppingEntry(name: "Tapioca", quantity: .regular)], garnish: nil, dairy: "Whole", temp: .iced, iceLevel: .regular, sweetness: 50, price: 5.25, rating: 3, size: "Large"),
        Template(drink: "Matcha Latte", store: "Boba Guys SF", toppings: [], garnish: "Cheese Foam", dairy: "Oat", temp: .iced, iceLevel: .light, sweetness: 30, price: 7.00, rating: 5, size: "Medium"),
        Template(drink: "Taro Milk Tea", store: "ShareTea Hillsboro", toppings: [ToppingEntry(name: "Tapioca", quantity: .regular)], garnish: nil, dairy: "Whole", temp: .iced, iceLevel: .regular, sweetness: 50, price: 5.50, rating: 4, size: "Large"),
        Template(drink: "Thai Tea", store: "Tiger Sugar Portland", toppings: [ToppingEntry(name: "Tapioca", quantity: .regular)], garnish: nil, dairy: "Whole", temp: .iced, iceLevel: .regular, sweetness: 70, price: 5.50, rating: 4, size: "Large"),
        Template(drink: "Black Milk Tea", store: "TP Tea Portland", toppings: [ToppingEntry(name: "Tapioca", quantity: .regular)], garnish: "Sea Salt Cheese Foam", dairy: "Whole", temp: .iced, iceLevel: .light, sweetness: 30, price: 6.50, rating: 5, size: "Large"),
        Template(drink: "Jasmine Green Tea", store: "Gong Cha Beaverton", toppings: [ToppingEntry(name: "Aloe", quantity: .regular)], garnish: nil, dairy: nil, temp: .iced, iceLevel: .regular, sweetness: 50, price: 5.00, rating: 3, size: "Large"),
        Template(drink: "Grapefruit Tea", store: "Kung Fu Tea Beaverton", toppings: [ToppingEntry(name: "Aiyu Jelly", quantity: .regular)], garnish: nil, dairy: nil, temp: .iced, iceLevel: .extra, sweetness: 50, price: 5.75, rating: 4, size: "Large"),

        // Less frequent — variety
        Template(drink: "Matcha Latte", store: "Gong Cha Beaverton", toppings: [ToppingEntry(name: "Tapioca", quantity: .regular)], garnish: nil, dairy: "Oat", temp: .iced, iceLevel: .regular, sweetness: 30, price: 6.00, rating: 4, size: "Medium"),
        Template(drink: "Fresh Milk", store: "Tiger Sugar Portland", toppings: [ToppingEntry(name: "Tapioca", quantity: .regular), ToppingEntry(name: "Grass Jelly", quantity: .light)], garnish: nil, dairy: "Whole", temp: .iced, iceLevel: .light, sweetness: 0, price: 5.50, rating: 4, size: "Medium"),
        Template(drink: "Black Tea", store: "TP Tea Portland", toppings: [], garnish: nil, dairy: nil, temp: .hot, iceLevel: .none, sweetness: 0, price: 4.00, rating: 3, size: "Medium"),
        Template(drink: "Taro Milk Tea", store: "Kung Fu Tea Beaverton", toppings: [ToppingEntry(name: "Tapioca", quantity: .regular), ToppingEntry(name: "Pudding", quantity: .regular)], garnish: nil, dairy: "Whole", temp: .iced, iceLevel: .regular, sweetness: 70, price: 6.25, rating: 4, size: "Large"),
        Template(drink: "Strawberry Cafe Latte", store: "Boba Guys SF", toppings: [ToppingEntry(name: "Lychee Jelly", quantity: .light)], garnish: "Whipped Cream", dairy: "Oat", temp: .iced, iceLevel: .regular, sweetness: 50, price: 7.50, rating: 5, size: "Medium"),
        Template(drink: "Oolong Milk Tea", store: "Gong Cha Beaverton", toppings: [ToppingEntry(name: "Grass Jelly", quantity: .regular)], garnish: nil, dairy: "Whole", temp: .iced, iceLevel: .regular, sweetness: 30, price: 5.50, rating: 4, size: "Large"),
        Template(drink: "Jasmine Milk Tea", store: "ShareTea Hillsboro", toppings: [ToppingEntry(name: "Tapioca", quantity: .regular), ToppingEntry(name: "Lychee Jelly", quantity: .light)], garnish: nil, dairy: "Soy", temp: .iced, iceLevel: .light, sweetness: 50, price: 6.00, rating: 4, size: "Large"),
        Template(drink: "Thai Tea", store: "Teaspoon Portland", toppings: [ToppingEntry(name: "Tapioca", quantity: .regular)], garnish: "Coconut Cream", dairy: "Whole", temp: .iced, iceLevel: .regular, sweetness: 50, price: 6.00, rating: 3, size: "Large"),
        Template(drink: "Black Milk Tea", store: "Tiger Sugar Portland", toppings: [ToppingEntry(name: "Tapioca", quantity: .regular)], garnish: nil, dairy: "Whole", temp: .hot, iceLevel: .none, sweetness: 30, price: 5.50, rating: 4, size: "Medium"),
        Template(drink: "Matcha Latte", store: "Kung Fu Tea Beaverton", toppings: [ToppingEntry(name: "Mango Bits", quantity: .regular)], garnish: nil, dairy: "Oat", temp: .iced, iceLevel: .regular, sweetness: 50, price: 6.00, rating: 3, size: "Medium"),
    ]

    // MARK: - Date Generation

    /// Generates ~190 entries spread across the year with realistic patterns:
    /// - More drinks on weekends
    /// - Occasional streaks (3-5 consecutive days)
    /// - Some dry spells
    /// - Multi-drink days
    private static func generateEntries() -> [DrinkEntry] {
        var entries: [DrinkEntry] = []
        let calendar = Calendar.current
        let year = 2021

        // Use a seeded approach for reproducibility
        var rng = SeededRNG(seed: 42)

        // Generate drink days — target ~190 entries across 365 days
        var drinkDays: Set<Int> = []  // day-of-year
        var dayOfYear = 1

        while dayOfYear <= 365 {
            let date = calendar.date(from: DateComponents(year: year, day: dayOfYear))!
            let weekday = calendar.component(.weekday, from: date)
            let isWeekend = weekday == 1 || weekday == 7

            // Base probability ~55%, higher on weekends
            let prob = isWeekend ? 0.70 : 0.50

            if rng.nextDouble() < prob {
                drinkDays.insert(dayOfYear)

                // Chance of streak (3-5 more consecutive days)
                if rng.nextDouble() < 0.15 {
                    let streakLen = 2 + Int(rng.nextDouble() * 3)
                    for s in 1...streakLen {
                        if dayOfYear + s <= 365 {
                            drinkDays.insert(dayOfYear + s)
                        }
                    }
                    dayOfYear += streakLen
                }
            } else {
                // Chance of dry spell (skip 2-4 days)
                if rng.nextDouble() < 0.10 {
                    dayOfYear += Int(rng.nextDouble() * 3) + 2
                }
            }

            dayOfYear += 1
        }

        // Cap at ~196 days to match the real dataset
        let sortedDays = Array(drinkDays.sorted().prefix(196))

        for day in sortedDays {
            guard let date = calendar.date(from: DateComponents(year: year, day: day)) else { continue }

            // Pick a template (weighted toward frequent orders)
            let templateIndex: Int
            let roll = rng.nextDouble()
            if roll < 0.60 {
                // First 10 templates are the frequent ones
                templateIndex = Int(rng.nextDouble() * 10)
            } else {
                templateIndex = 10 + Int(rng.nextDouble() * 10)
            }
            let t = templates[min(templateIndex, templates.count - 1)]

            let entry = DrinkEntry(
                id: UUID(),
                date: date,
                drink: t.drink,
                specialtyName: nil,
                temp: t.temp,
                iceLevel: t.iceLevel,
                store: t.store,
                storeBrandId: nil,
                toppings: t.toppings,
                garnish: t.garnish,
                dairy: t.dairy,
                sweetness: t.sweetness,
                price: t.price,
                rating: t.rating,
                size: t.size,
                orderNotes: nil,
                notes: nil
            )
            entries.append(entry)

            // ~10% chance of multi-drink day
            if rng.nextDouble() < 0.10 {
                let t2 = templates[Int(rng.nextDouble() * Double(templates.count))]
                let entry2 = DrinkEntry(
                    id: UUID(),
                    date: date,
                    drink: t2.drink,
                    specialtyName: nil,
                    temp: t2.temp,
                    iceLevel: t2.iceLevel,
                    store: t2.store,
                    storeBrandId: nil,
                    toppings: t2.toppings,
                    garnish: t2.garnish,
                    dairy: t2.dairy,
                    sweetness: t2.sweetness,
                    price: t2.price,
                    rating: t2.rating,
                    size: t2.size,
                    orderNotes: nil,
                    notes: nil
                )
                entries.append(entry2)
            }
        }

        return entries
    }
}

// MARK: - Seeded RNG for deterministic mock data

private struct SeededRNG {
    private var state: UInt64

    init(seed: UInt64) {
        state = seed
    }

    mutating func nextDouble() -> Double {
        // xorshift64
        state ^= state << 13
        state ^= state >> 7
        state ^= state << 17
        return Double(state % 10000) / 10000.0
    }
}
