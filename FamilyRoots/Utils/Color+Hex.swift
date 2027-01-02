import SwiftUI

extension Color {
    static let primaryGreen = Color(hex: "#4CAF50")
    static let accentBrown = Color(hex: "#795548")
    static let gradientTop = Color(hex: "#355E3B")
    static let gradientBottom = Color(hex: "#D9D2C5")

    init(hex: String) {
        let normalized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "#", with: "")

        var rgb: UInt64 = 0
        Scanner(string: normalized).scanHexInt64(&rgb)

        let red = Double((rgb >> 16) & 0xFF) / 255.0
        let green = Double((rgb >> 8) & 0xFF) / 255.0
        let blue = Double(rgb & 0xFF) / 255.0

        self.init(red: red, green: green, blue: blue)
    }
}
