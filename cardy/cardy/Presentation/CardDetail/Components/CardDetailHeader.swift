//
//  CardDetailHeader.swift
//  cardy
//
//  Created by 김세령 on 12/28/26.
//

import SwiftUI

struct CardDetailHeader: View {
    let card: Card
    var contentInset: CGFloat = 0

    var body: some View {
        VStack(spacing: 20) {
            CardArtwork(card: card, orientation: .landscape)
                .frame(width: 180, height: 114)

            VStack(spacing: 12) {
                VStack(spacing: 2) {
                    Text(card.name)
                        .typography(.title2)
                        .foregroundStyle(CardyColor.Text.primary)
                        .accessibilityAddTraits(.isHeader)

                    if let type = card.type {
                        supportingText(type)
                    }
                }

                if let baseline = card.baseline {
                    supportingText(baseline)
                }
            }
        }
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity)
        .padding(.horizontal, contentInset)
        .padding(.vertical, 24)
        .background {
            LinearGradient(
                colors: [CardyColor.Action.accent.opacity(0.04), CardyColor.Action.accent.opacity(0.16)],
                startPoint: .top,
                endPoint: .bottom
            )
            .background(CardyColor.Background.default)
        }
    }

    private func supportingText(_ text: String) -> some View {
        Text(text)
            .typography(.body3)
            .foregroundStyle(CardyColor.Text.secondary)
            .fixedSize(horizontal: false, vertical: true)
    }
}
