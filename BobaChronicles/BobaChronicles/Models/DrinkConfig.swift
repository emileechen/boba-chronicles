import SwiftUI

struct DrinkConfig {
    let name: String
    let color: Color
    let hex: String
    let classification: DrinkClassification

    var uiColor: UIColor {
        UIColor(color)
    }
}

enum DrinkClassification: String {
    case boba = "Boba"
    case coffee = "Coffee"
}

struct ToppingConfig {
    let name: String
    let color: Color
    let shape: ToppingShape
    let opacity: Double
}

enum ToppingShape: String {
    case circle
    case square
    case rectangle
}

struct GarnishConfig {
    let name: String
    let color: Color
}

struct StoreConfig {
    let name: String
    let color: Color
    let brandId: String?
}

// MARK: - Default Configurations

enum Drinks {
    static let all: [DrinkConfig] = [
        DrinkConfig(name: "Jasmine Milk Tea", color: Color(hex: "f1d2a5"), hex: "f1d2a5", classification: .boba),
        DrinkConfig(name: "Jasmine Green Tea", color: Color(hex: "d79851"), hex: "d79851", classification: .boba),
        DrinkConfig(name: "Black Milk Tea", color: Color(hex: "b8896d"), hex: "b8896d", classification: .boba),
        DrinkConfig(name: "Black Tea", color: Color(hex: "a15123"), hex: "a15123", classification: .boba),
        DrinkConfig(name: "Oolong Milk Tea", color: Color(hex: "a16223"), hex: "a16223", classification: .boba),
        DrinkConfig(name: "Matcha Latte", color: Color(hex: "86945e"), hex: "86945e", classification: .boba),
        DrinkConfig(name: "Taro Milk Tea", color: Color(hex: "bba8c4"), hex: "bba8c4", classification: .boba),
        DrinkConfig(name: "Thai Tea", color: Color(hex: "f9a256"), hex: "f9a256", classification: .boba),
        DrinkConfig(name: "Fresh Milk", color: Color(hex: "fefcf6"), hex: "fefcf6", classification: .boba),
        DrinkConfig(name: "Grapefruit Tea", color: Color(hex: "ff9f7b"), hex: "ff9f7b", classification: .boba),
        DrinkConfig(name: "Strawberry Cafe Latte", color: Color(hex: "d59a96"), hex: "d59a96", classification: .coffee),
    ]

    static func config(for name: String) -> DrinkConfig? {
        all.first { $0.name == name }
    }

    static func color(for name: String) -> Color {
        config(for: name)?.color ?? Color(hex: "c4a882")
    }
}

enum Toppings {
    static let all: [ToppingConfig] = [
        ToppingConfig(name: "Tapioca", color: Color(hex: "6a5a49"), shape: .circle, opacity: 1.0),
        ToppingConfig(name: "Mini Tapioca", color: Color(hex: "6a5a49"), shape: .circle, opacity: 1.0),
        ToppingConfig(name: "Grass Jelly", color: Color(hex: "2d2d2d"), shape: .square, opacity: 1.0),
        ToppingConfig(name: "Pudding", color: Color(hex: "ffd97d"), shape: .square, opacity: 0.9),
        ToppingConfig(name: "Aloe", color: Color(hex: "f6edd3"), shape: .rectangle, opacity: 0.6),
        ToppingConfig(name: "Aiyu Jelly", color: Color(hex: "fff3a1"), shape: .square, opacity: 0.5),
        ToppingConfig(name: "Lychee Jelly", color: Color(hex: "f5f1e5"), shape: .rectangle, opacity: 0.5),
        ToppingConfig(name: "Mango Bits", color: Color(hex: "ffc052"), shape: .square, opacity: 1.0),
        ToppingConfig(name: "Dragonfruit", color: Color(hex: "c43377"), shape: .square, opacity: 0.8),
        ToppingConfig(name: "Lychee", color: Color(hex: "f5f1e5"), shape: .circle, opacity: 0.8),
    ]

    static func config(for name: String) -> ToppingConfig? {
        all.first { $0.name == name }
    }
}

enum Garnishes {
    static let all: [GarnishConfig] = [
        GarnishConfig(name: "Cheese Foam", color: Color(hex: "f6efe2")),
        GarnishConfig(name: "Sea Salt Cheese Foam", color: Color(hex: "f6efe2")),
        GarnishConfig(name: "Tea Shot", color: Color(hex: "d79851")),
        GarnishConfig(name: "Cinnamon", color: Color(hex: "d07d31")),
        GarnishConfig(name: "Strawberry", color: Color(hex: "b5232a")),
        GarnishConfig(name: "Coconut Cream", color: Color(hex: "f6efe2")),
        GarnishConfig(name: "Sea Salt Cream", color: Color(hex: "f6efe2")),
        GarnishConfig(name: "Whipped Cream", color: Color(hex: "fefcf6")),
    ]

    static func config(for name: String) -> GarnishConfig? {
        all.first { $0.name == name }
    }
}

enum Stores {
    static let all: [StoreConfig] = [
        StoreConfig(name: "Gong Cha", color: Color(hex: "8B0000"), brandId: "brand-gong-cha"),
        StoreConfig(name: "Tiger Sugar", color: Color(hex: "F5A623"), brandId: "brand-tiger-sugar"),
        StoreConfig(name: "Kung Fu Tea", color: Color(hex: "2D5DA1"), brandId: "brand-kung-fu-tea"),
        StoreConfig(name: "ShareTea", color: Color(hex: "7B68EE"), brandId: "brand-sharetea"),
        StoreConfig(name: "Happy Lemon", color: Color(hex: "FFD700"), brandId: "brand-happy-lemon"),
        StoreConfig(name: "TP Tea", color: Color(hex: "4A7C59"), brandId: "brand-tp-tea"),
        StoreConfig(name: "Boba Guys", color: Color(hex: "E8927C"), brandId: "brand-boba-guys"),
        StoreConfig(name: "Teaspoon", color: Color(hex: "C4A882"), brandId: "brand-teaspoon"),
    ]

    static func config(for name: String) -> StoreConfig? {
        all.first { name.contains($0.name) }
    }

    static func color(for storeName: String) -> Color {
        config(for: storeName)?.color ?? Color(hex: "3B3B3B")
    }
}

// MARK: - Color Extension

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
