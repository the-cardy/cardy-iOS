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
        HStack(spacing: 14) {
            CardArtwork(issuerName: card.issuer.name)
                .frame(width: 64, height: 40)

            VStack(alignment: .leading, spacing: 2) {
                Text(card.name)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(CardyColor.Text.primary)
                    .lineLimit(1)

                if let type = card.type {
                    cardCaption(type)
                }
                if let summary = card.summary {
                    cardCaption(summary)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Text(">")
                .font(.system(size: 16))
                .foregroundStyle(CardyColor.Icon.default)
                .accessibilityHidden(true)
        }
        .padding(14)
        .frame(minHeight: 80)
        .background(CardyColor.Background.default, in: RoundedRectangle(cornerRadius: 14))
        .overlay {
            RoundedRectangle(cornerRadius: 14)
                .strokeBorder(CardyColor.Border.default, lineWidth: 1)
        }
        .contentShape(Rectangle())
    }

    private func cardCaption(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 12))
            .foregroundStyle(CardyColor.Text.secondary)
            .lineLimit(1)
    }
}
