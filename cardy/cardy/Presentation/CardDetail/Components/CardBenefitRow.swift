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
        let showsLimitUnderName = benefit.id == "WR-001-05" && display?.description == nil
        let description = if let display {
            showsLimitUnderName ? display.limit : display.description
        } else {
            benefit.conditions
        }
        let limit = showsLimitUnderName ? nil : display?.limit
        let stacksContent = dynamicTypeSize.isAccessibilitySize
        let alignsColumnsAtTop = description != nil && limit != nil
        let layout = stacksContent
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 8))
            : AnyLayout(HStackLayout(alignment: alignsColumnsAtTop ? .top : .center, spacing: 8))

        layout {
            VStack(alignment: .leading, spacing: 4) {
                Text(display?.name ?? benefit.title)
                    .typography(.subtitle1)
                    .foregroundStyle(CardyColor.Text.primary)
                    .fixedSize(horizontal: false, vertical: true)

                if let description {
                    supportingText(formattedDescription(description))
                        .accessibilityLabel(description)
                }
            }
            .padding(.top, stacksContent ? 0 : 1)
            .frame(maxWidth: .infinity, alignment: .leading)

            if let display {
                VStack(alignment: stacksContent ? .leading : .trailing, spacing: 3) {
                    Text(display.value)
                        .typography(.title4)
                        .foregroundStyle(CardyColor.Text.brand)
                        .fixedSize(horizontal: false, vertical: true)

                    if let limit {
                        supportingText(limit)
                    }
                }
                .multilineTextAlignment(stacksContent ? .leading : .trailing)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 15)
        .padding(.bottom, 16)
        .background(CardyColor.Background.default)
        .overlay(alignment: .top) {
            if showsSeparator {
                Rectangle()
                    .fill(CardyColor.Background.page)
                    .frame(height: 1)
            }
        }
    }

    private func formattedDescription(_ description: String) -> String {
        guard benefit.id == "SH-001-03",
              !dynamicTypeSize.isAccessibilitySize,
              let separator = description.range(of: ", ") else { return description }
        return description.replacingCharacters(in: separator, with: "\n")
    }

    private func supportingText(_ text: String) -> some View {
        Text(text)
            .typography(.body3)
            .foregroundStyle(CardyColor.Text.secondary)
            .fixedSize(horizontal: false, vertical: true)
    }
}
