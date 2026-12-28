import CoreText
import SwiftUI
import UIKit

struct Typography {
    static let display = Self(.bold, size: 28, lineHeight: 38, relativeTo: .largeTitle)
    static let title1 = Self(.bold, size: 26, lineHeight: 36, relativeTo: .title)
    static let title2 = Self(.bold, size: 22, lineHeight: 30, relativeTo: .title2)
    static let title3 = Self(.bold, size: 20, lineHeight: 28, relativeTo: .title3)
    static let title4 = Self(.bold, size: 18, lineHeight: 26, relativeTo: .title3)
    static let subtitle1 = Self(.semibold, size: 16, lineHeight: 24, relativeTo: .headline)
    static let subtitle2 = Self(.semibold, size: 14, lineHeight: 20, relativeTo: .subheadline)
    static let body1 = Self(.medium, size: 16, lineHeight: 24, relativeTo: .body)
    static let body2 = Self(.medium, size: 14, lineHeight: 20, relativeTo: .body)
    static let body3 = Self(.regular, size: 14, lineHeight: 20, relativeTo: .body)
    static let caption1 = Self(.medium, size: 13, lineHeight: 20, relativeTo: .caption)
    static let caption2 = Self(.regular, size: 13, lineHeight: 20, relativeTo: .caption)
    static let caption3 = Self(.medium, size: 12, lineHeight: 16, relativeTo: .caption2)

    fileprivate let fontName: String
    fileprivate let size: CGFloat
    fileprivate let lineHeight: CGFloat
    fileprivate let relativeTo: Font.TextStyle

    private init(_ weight: Weight, size: CGFloat, lineHeight: CGFloat, relativeTo: Font.TextStyle) {
        fontName = weight.rawValue
        self.size = size
        self.lineHeight = lineHeight
        self.relativeTo = relativeTo
    }

    private enum Weight: String {
        case bold = "Pretendard-Bold"
        case semibold = "Pretendard-SemiBold"
        case medium = "Pretendard-Medium"
        case regular = "Pretendard-Regular"
    }
}

extension View {
    func typography(_ style: Typography) -> some View {
        modifier(TypographyModifier(style: style))
    }
}

private struct TypographyModifier: ViewModifier {
    private let style: Typography
    @Environment(\.displayScale) private var displayScale
    @ScaledMetric private var size: CGFloat

    init(style: Typography) {
        self.style = style
        _size = ScaledMetric(wrappedValue: style.size, relativeTo: style.relativeTo)
    }

    func body(content: Content) -> some View {
        let lineHeight = style.lineHeight * size / style.size
        let text = content
            .font(.custom(style.fontName, fixedSize: size))
            .tracking(-0.02 * size)

        if #available(iOS 26.0, *) {
            text.lineHeight(.exact(points: lineHeight))
        } else {
            let font = UIFont(name: style.fontName, size: size) ?? .systemFont(ofSize: size)
            let nativeLineHeight = ceil(font.lineHeight * displayScale) / displayScale
            let extraSpacing = max(0, lineHeight - nativeLineHeight)
            // SwiftUI adds line spacing between lines. Pad the first and last line by half the difference.
            text.lineSpacing(extraSpacing)
                .padding(.vertical, extraSpacing / 2)
        }
    }
}
