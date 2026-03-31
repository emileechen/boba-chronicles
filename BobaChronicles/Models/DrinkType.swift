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

    /// Display name for the milk variant in pickers (e.g. "Jasmine Milk Tea")
    var milkVariantName: String {
        "\(name) Milk Tea"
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
