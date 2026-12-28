import SwiftUI

enum CardyColor {
    private enum Base {
        static let white = color(0xFFFFFF)
        static let black = color(0x000000)
        static let background = color(0xF4F5F9)
    }

    private enum Primary {
        static let blue300 = color(0x7C92FF)
        // Share the color asset with the app's native control tint.
        static let blue500 = Color(.brandBlue500)
        static let blue600 = color(0x2A4AED)
        static let blue900 = color(0x141E55)
    }

    private enum Neutral {
        static let gray10 = color(0xF4F5F8)
        static let gray30 = color(0xEEF0F6)
        static let gray50 = color(0xE3E5EC)
        static let gray70 = color(0xD8DAE0)
        static let gray100 = color(0xC5C7CD)
        static let gray200 = color(0xA9ABB5)
        static let gray300 = color(0x8C8F9C)
        static let gray400 = color(0x6F7383)
        static let gray500 = color(0x52576A)
        static let gray600 = color(0x444958)
        static let gray700 = color(0x373A47)
        static let gray800 = color(0x292C35)
        static let gray900 = color(0x1B1D23)
    }

    private static func color(_ rgb: UInt32) -> Color {
        Color(
            .sRGB,
            red: Double((rgb >> 16) & 0xFF) / 255,
            green: Double((rgb >> 8) & 0xFF) / 255,
            blue: Double(rgb & 0xFF) / 255
        )
    }
}
