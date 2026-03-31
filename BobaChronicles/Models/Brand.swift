import Foundation
import SwiftData

@Model
final class Brand {
    var id: UUID = UUID()
    var name: String = ""
    var colorHex: String = "#888888"

    @Relationship(inverse: \Shop.brand)
    var shops: [Shop]? = []

    init(name: String, colorHex: String) {
        self.name = name
        self.colorHex = colorHex
    }
}
