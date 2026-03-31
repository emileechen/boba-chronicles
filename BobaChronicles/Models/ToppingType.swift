import Foundation
import SwiftData

@Model
final class ToppingType {
    var id: UUID = UUID()
    var name: String = ""
    var colorHex: String = "#888888"
    var shape: ToppingShape = ToppingShape.circle
    var opacity: Double = 1.0
    var isDefault: Bool = false
    var isArchived: Bool = false

    init(name: String, colorHex: String, shape: ToppingShape, opacity: Double = 1.0, isDefault: Bool = false) {
        self.name = name
        self.colorHex = colorHex
        self.shape = shape
        self.opacity = opacity
        self.isDefault = isDefault
    }
}
