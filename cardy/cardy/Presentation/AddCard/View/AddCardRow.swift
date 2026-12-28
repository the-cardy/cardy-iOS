//
//  AddCardRow.swift
//  cardy
//
//  Created by 김세령 on 12/25/26.
//

import SwiftUI

struct AddCardRow: View {
    enum Status {
        case available
        case selected
        case registered
    }

    let card: Card
    let status: Status

    var body: some View {
        HStack(spacing: 12) {
            CardArtwork(issuerName: card.issuer.name)
                .frame(width: 52, height: 34)
                .opacity(status == .registered ? 0.45 : 1)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 2) {
                Text(card.name)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(status == .registered ? CardyColor.Text.disabled : CardyColor.Text.primary)
                    .lineLimit(1)

                if let type = card.type {
                    Text(type)
                        .font(.system(size: 12))
                        .foregroundStyle(status == .registered ? CardyColor.Text.disabled : CardyColor.Text.secondary)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            statusIndicator
        }
        .padding(.leading, 13)
        .padding(.trailing, 15)
        .frame(minHeight: status == .selected ? 62 : 60)
        .background {
            let shape = RoundedRectangle(cornerRadius: 12)
            shape.fill(CardyColor.Background.default)
                .overlay {
                    if status == .selected {
                        shape.fill(CardyColor.Background.selected)
                    }
                }
        }
        .overlay {
            RoundedRectangle(cornerRadius: 12)
                .strokeBorder(borderColor, lineWidth: status == .selected ? 2 : 1)
        }
        .contentShape(Rectangle())
    }

    @ViewBuilder
    private var statusIndicator: some View {
        if status == .registered {
            Text("추가됨")
                .font(.system(size: 12))
                .foregroundStyle(CardyColor.Text.secondary)
        } else {
            Image(status == .selected ? .cardSelectionOn : .cardSelectionOff)
                .renderingMode(.template)
                .resizable()
                .foregroundStyle(status == .selected ? CardyColor.Icon.brand : CardyColor.Border.strong)
                .frame(width: 22, height: 22)
                .accessibilityHidden(true)
        }
    }

    private var borderColor: Color {
        switch status {
        case .available: CardyColor.Border.default
        case .selected: CardyColor.Border.focus
        case .registered: CardyColor.Border.subtle
        }
    }
}
