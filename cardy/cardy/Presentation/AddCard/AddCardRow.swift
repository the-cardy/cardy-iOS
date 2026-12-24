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
                    .foregroundStyle(status == .registered ? Color(.appSecondaryText) : Color(.appText))
                    .lineLimit(1)

                if let type = card.type {
                    Text(type)
                        .font(.system(size: 12))
                        .foregroundStyle(status == .registered ? Color(.appMutedText) : Color(.appSecondaryText))
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            statusIndicator
        }
        .padding(.leading, 13)
        .padding(.trailing, 15)
        .frame(minHeight: status == .selected ? 62 : 60)
        .background(Color(.appCanvas), in: RoundedRectangle(cornerRadius: 12))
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
                .foregroundStyle(Color(.appSecondaryText))
        } else {
            Image(status == .selected ? .cardSelectionOn : .cardSelectionOff)
                .resizable()
                .frame(width: 22, height: 22)
                .accessibilityHidden(true)
        }
    }

    private var borderColor: Color {
        switch status {
        case .available: Color(.cardOutline)
        case .selected: Color(.cardOutlineSelected)
        case .registered: Color(.cardOutlineRegistered)
        }
    }
}
