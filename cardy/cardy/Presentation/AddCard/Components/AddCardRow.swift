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
        HStack(spacing: 15) {
            CardArtwork(card: card, orientation: .portrait)
                .frame(width: 36, height: 57)
                .opacity(status == .registered ? 0.45 : 1)

            VStack(alignment: .leading, spacing: 2) {
                Text(card.name)
                    .typography(.subtitle1)
                    .foregroundStyle(CardyColor.Text.primary)
                    .lineLimit(1)

                if let type = card.type {
                    Text(type)
                        .typography(.body2)
                        .foregroundStyle(CardyColor.Text.tertiary)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .opacity(status == .registered ? 0.45 : 1)

            statusIndicator
        }
        .padding(.leading, 11)
        .padding(.trailing, 13)
        .frame(minHeight: 80)
        .background {
            let shape = RoundedRectangle(cornerRadius: 15)
            shape.fill(CardyColor.Background.default)
                .overlay {
                    if status == .selected {
                        shape.fill(CardyColor.Background.selected)
                    }
                }
        }
        .contentShape(Rectangle())
    }

    private var statusIndicator: some View {
        ZStack(alignment: .trailing) {
            Text("추가됨")
                .typography(.body2)
                .foregroundStyle(CardyColor.Text.tertiary)
                .fixedSize(horizontal: true, vertical: false)
                .padding(.trailing, 1)
                .opacity(status == .registered ? 1 : 0)
                .accessibilityHidden(status != .registered)

            Image(status == .selected ? .cardSelectionOn : .cardSelectionOff)
                .renderingMode(.original)
                .resizable()
                .frame(width: 24, height: 24)
                .opacity(status == .registered ? 0 : 1)
                .accessibilityHidden(true)
        }
    }
}
