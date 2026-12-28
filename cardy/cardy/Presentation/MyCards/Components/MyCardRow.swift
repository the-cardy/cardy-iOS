//
//  MyCardRow.swift
//  cardy
//
//  Created by 김세령 on 12/25/26.
//

import SwiftUI

struct MyCardRow: View {
    let card: Card

    var body: some View {
        HStack(spacing: 13) {
            CardArtwork(card: card, orientation: .portrait)
                .frame(width: 36, height: 57)

            VStack(alignment: .leading, spacing: 2) {
                Text(card.name)
                    .typography(.subtitle1)
                    .foregroundStyle(CardyColor.Text.primary)
                    .lineLimit(1)

                if let type = card.type {
                    Text(type)
                        .typography(.body2)
                        .foregroundStyle(CardyColor.Text.tertiary)
                        .lineLimit(1)
                }
                if let summary = card.summary {
                    Text(summary)
                        .typography(.caption1)
                        .foregroundStyle(CardyColor.Text.brand)
                        .lineLimit(1)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Image(.navigationNext)
                .renderingMode(.original)
                .resizable()
                .frame(width: 24, height: 24)
                .flipsForRightToLeftLayoutDirection(true)
                .accessibilityHidden(true)
        }
        .padding(.vertical, 12)
        .padding(.leading, 19)
        .padding(.trailing, 9)
        .frame(minHeight: 95)
        .background(CardyColor.Background.default, in: RoundedRectangle(cornerRadius: 15))
        .contentShape(Rectangle())
    }
}
