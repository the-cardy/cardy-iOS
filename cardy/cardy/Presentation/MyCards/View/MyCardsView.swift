//
//  MyCardsView.swift
//  cardy
//
//  Created by 김세령 on 12/24/26.
//

import SwiftUI

struct MyCardsView: View {
    let cards: [Card]
    let onAddCard: () -> Void
    let onOpenCard: (Card) -> Void
    let onOpenLegalPage: (ExternalURLHandler.LegalPage) -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                header

                Text("카드 \(cards.count)장 · 누르면 혜택을 볼 수 있어요")
                    .font(.system(size: 13))
                    .foregroundStyle(CardyColor.Text.secondary)

                ForEach(cards, id: \.id) { card in
                    Button {
                        onOpenCard(card)
                    } label: {
                        MyCardRow(card: card)
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("my-card-\(card.id)")
                }
            }
            .padding(.horizontal, 22)
            .padding(.vertical, 8)
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            legalLinks
        }
        .background(CardyColor.Background.page.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
    }

    private var header: some View {
        HStack {
            Text("내 카드")
                .font(.system(size: 22, weight: .bold))
                .foregroundStyle(CardyColor.Text.primary)
                .accessibilityAddTraits(.isHeader)

            Spacer()

            Button(action: onAddCard) {
                Text("+")
                    .font(.system(size: 26))
                    .foregroundStyle(CardyColor.Icon.brand)
                    .frame(width: 44, height: 44, alignment: .trailing)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("내 카드 추가")
        }
    }

    private var legalLinks: some View {
        HStack(spacing: 20) {
            LegalTextLink(page: .privacyPolicy, onOpen: onOpenLegalPage)
            LegalTextLink(page: .terms, onOpen: onOpenLegalPage)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
        .background(CardyColor.Background.page)
    }
}
