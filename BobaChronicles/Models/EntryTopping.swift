import Foundation
import SwiftData

@Model
final class EntryTopping {
    var id: UUID = UUID()
    var toppingType: ToppingType?
    var quantity: ToppingQuantity = ToppingQuantity.regular
    var sortOrder: Int = 0

    @Relationship(inverse: \DrinkEntry.toppings)
    var entry: DrinkEntry?

    init(toppingType: ToppingType, quantity: ToppingQuantity = .regular, sortOrder: Int = 0) {
        self.toppingType = toppingType
        self.quantity = quantity
        self.sortOrder = sortOrder
    }
}
