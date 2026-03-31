import Foundation
import SwiftData

@Model
final class GarnishType {
    var id: UUID = UUID()
    var name: String = ""
    var colorHex: String = "#888888"
    var isDefault: Bool = false
    var isArchived: Bool = false

    init(name: String, colorHex: String, isDefault: Bool = false) {
        self.name = name
        self.colorHex = colorHex
        self.isDefault = isDefault
    }
}
