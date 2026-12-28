//
//  CardyColor.swift
//  cardy
//
//  Created by Seoyoung Lee on 12/28/26.
//

import SwiftUI

enum CardyColor {
    enum Action {
        static let primary = Primary.blue500
        static let pressed = Primary.blue600
        static let disabled = Neutral.gray50
        static let accent = Primary.blue300
    }

    enum Text {
        static let primary = Neutral.gray900
        static let secondary = Neutral.gray500
        static let tertiary = Neutral.gray400
        static let disabled = Neutral.gray200
        static let brand = Primary.blue500
        static let inverse = Base.white
    }

    enum Background {
        static let page = Base.background
        static let `default` = Base.white
        static let subtle = Neutral.gray10
        static let muted = Neutral.gray30
        static let brand = Primary.blue900
        static let selected = Primary.blue300.opacity(0.15)
        static let scrim = Neutral.gray900.opacity(0.5)
    }

    enum Border {
        static let subtle = Neutral.gray50
        static let `default` = Neutral.gray70
        static let strong = Neutral.gray300
        static let focus = Primary.blue500
    }

    enum Icon {
        static let `default` = Neutral.gray600
        static let subtle = Neutral.gray300
        static let brand = Primary.blue500
        static let inverse = Base.white
    }

    private enum Base {
        static let white = color(0xFFFFFF)
        static let black = color(0x000000)
        static let background = color(0xF4F5F9)
    }

    private enum Primary {
        static let blue300 = color(0x7C92FF)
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
