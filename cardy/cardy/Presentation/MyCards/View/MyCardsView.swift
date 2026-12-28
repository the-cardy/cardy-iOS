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
            VStack(alignment: .leading, spacing: 30) {
                header
                cardList
            }
            .padding(.horizontal, 20)
            .padding(.top, 33)
            .padding(.bottom, 8)
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            legalLinks
        }
        .background(CardyColor.Background.page.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 1) {
            Text("내 카드")
                .typography(.title1)
                .foregroundStyle(CardyColor.Text.primary)
                .accessibilityAddTraits(.isHeader)
                .padding(.trailing, 48)
                .frame(maxWidth: .infinity, alignment: .leading)
                .overlay(alignment: .trailing) {
                    AddCardButton(action: onAddCard)
                        .padding(.trailing, 2)
                        .offset(y: -1)
                }

            Text("카드 \(cards.count)장을 사용하고 있어요")
                .typography(.caption2)
                .foregroundStyle(CardyColor.Text.tertiary)
        }
    }

    private var cardList: some View {
        VStack(spacing: 10) {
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
    }

    private var legalLinks: some View {
        HStack(spacing: 24) {
            LegalTextLink(
                page: .privacyPolicy,
                onOpen: onOpenLegalPage,
                textColor: CardyColor.Text.tertiary
            )
            LegalTextLink(
                page: .terms,
                onOpen: onOpenLegalPage,
                textColor: CardyColor.Text.tertiary
            )
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 8)
        .padding(.bottom, 16)
        .background(CardyColor.Background.page)
    }
}
