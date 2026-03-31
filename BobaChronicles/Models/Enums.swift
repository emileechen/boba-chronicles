import Foundation

enum Temperature: String, Codable, CaseIterable {
    case cold
    case hot
}

enum IceLevel: String, Codable, CaseIterable {
    case none
    case light
    case regular
    case extra
}

enum Dairy: String, Codable, CaseIterable {
    case none
    case regular
    case soy
    case oat
    case almond
    case coconut
    case cream
}

enum DrinkSize: String, Codable, CaseIterable {
    case oneSize
    case small
    case medium
    case large
}

enum Classification: String, Codable, CaseIterable {
    case boba
    case coffee
}

enum ToppingShape: String, Codable, CaseIterable {
    case circle
    case square
    case rectangle
}

enum ToppingQuantity: String, Codable, CaseIterable {
    case regular
    case light
}
