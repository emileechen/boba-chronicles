import Foundation
import SwiftData

@Model
final class Shop {
    var id: UUID = UUID()
    var name: String = ""
    var colorHex: String = "#888888"
    var googlePlaceId: String?
    var address: String?
    var city: String?
    var latitude: Double?
    var longitude: Double?
    var brand: Brand?

    init(name: String, colorHex: String) {
        self.name = name
        self.colorHex = colorHex
    }
}
