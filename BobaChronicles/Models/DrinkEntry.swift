import Foundation
import SwiftData

@Model
final class DrinkEntry {
    var id: UUID = UUID()
    var date: Date = Date()
    var drink: DrinkType?
    var specialtyName: String?
    var temp: Temperature = Temperature.cold
    var isBlended: Bool = false
    var iceLevel: IceLevel = IceLevel.regular
    var shop: Shop?
    var toppings: [EntryTopping]? = []
    var garnish: GarnishType?
    var dairy: Dairy = Dairy.none
    var sweetness: Int = 100
    var price: Double?
    var rating: Int?
    var size: DrinkSize = DrinkSize.medium
    var orderNotes: String = ""
    var notes: String = ""
    var createdAt: Date = Date()
    var updatedAt: Date = Date()

    init(date: Date = Date(), drink: DrinkType? = nil) {
        self.date = date
        self.drink = drink
    }
}
