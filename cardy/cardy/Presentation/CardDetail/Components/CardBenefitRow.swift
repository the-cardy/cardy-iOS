//
//  CardBenefitRow.swift
//  cardy
//
//  Created by 김세령 on 12/25/26.
//

import SwiftUI

struct CardBenefitRow: View {
    let benefit: Card.Benefit
    let showsSeparator: Bool

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        let display = benefit.display
        let description = display == nil ? benefit.conditions : display?.description
        let stacksContent = dynamicTypeSize.isAccessibilitySize
        let layout = stacksContent
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 8))
            : AnyLayout(HStackLayout(spacing: 8))

        layout {
            VStack(alignment: .leading, spacing: 4) {
                Text(display?.name ?? benefit.title)
                    .typography(.subtitle1)
                    .foregroundStyle(CardyColor.Text.primary)
                    .fixedSize(horizontal: false, vertical: true)

                if let description {
                    supportingText(description)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            if let display {
                VStack(alignment: stacksContent ? .leading : .trailing, spacing: 3) {
                    Text(display.value)
                        .typography(.title4)
                        .foregroundStyle(CardyColor.Text.brand)
                        .fixedSize(horizontal: false, vertical: true)

                    if let limit = display.limit {
                        supportingText(limit)
                    }
                }
                .multilineTextAlignment(stacksContent ? .leading : .trailing)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background(CardyColor.Background.default)
        .overlay(alignment: .top) {
            if showsSeparator {
                Rectangle()
                    .fill(CardyColor.Background.page)
                    .frame(height: 1)
            }
        }
    }

    private func supportingText(_ text: String) -> some View {
        Text(text)
            .typography(.body3)
            .foregroundStyle(CardyColor.Text.secondary)
            .fixedSize(horizontal: false, vertical: true)
    }
}
