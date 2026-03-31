import Foundation
import SwiftData

@Model
final class DrinkType {
    var id: UUID = UUID()
    var name: String = ""
    var colorHex: String = "#888888"
    var classification: Classification = Classification.boba
    var defaultDairy: Dairy = Dairy.none
    var hasMilkVariant: Bool = false
    var isDefault: Bool = false
    var isArchived: Bool = false

    /// Display name for the milk variant (e.g. "Jasmine Tea" → "Jasmine Milk Tea")
    var milkVariantName: String {
        if let range = name.range(of: " Tea", options: .backwards) {
            return name.replacingCharacters(in: range, with: " Milk Tea")
        }
        return "\(name) with Milk"
    }

    init(
        name: String,
        colorHex: String,
        classification: Classification = .boba,
        defaultDairy: Dairy = .none,
        hasMilkVariant: Bool = false,
        isDefault: Bool = false
    ) {
        self.name = name
        self.colorHex = colorHex
        self.classification = classification
        self.defaultDairy = defaultDairy
        self.hasMilkVariant = hasMilkVariant
        self.isDefault = isDefault
    }
}
