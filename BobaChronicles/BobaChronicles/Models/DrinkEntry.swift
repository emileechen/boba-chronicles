import Foundation
import SwiftUI

struct ToppingEntry: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let quantity: ToppingQuantity
}

enum ToppingQuantity: String, CaseIterable {
    case regular = "Regular"
    case light = "Light"
}

enum Temperature: String, CaseIterable {
    case iced = "Iced"
    case hot = "Hot"
}

enum IceLevel: String, CaseIterable {
    case none = "No Ice"
    case light = "Light Ice"
    case regular = "Regular Ice"
    case extra = "Extra Ice"
}

struct DrinkEntry: Identifiable, Hashable {
    let id: UUID
    let date: Date
    let drink: String
    let specialtyName: String?
    let temp: Temperature
    let iceLevel: IceLevel
    let store: String
    let storeBrandId: String?
    let toppings: [ToppingEntry]
    let garnish: String?
    let dairy: String?
    let sweetness: Int?
    let price: Double?
    let rating: Int?
    let size: String?
    let orderNotes: String?
    let notes: String?

    static func == (lhs: DrinkEntry, rhs: DrinkEntry) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
