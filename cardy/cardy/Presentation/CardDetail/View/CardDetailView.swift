//
//  CardDetailView.swift
//  cardy
//
//  Created by 김세령 on 12/25/26.
//

import SwiftUI

struct CardDetailView: View {
    let card: Card
    let onRequestRemoval: () -> Void
    private let contentInset: CGFloat = 20

    var body: some View {
        GeometryReader { geometry in
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    CardDetailHeader(card: card, contentInset: contentInset)
                    CardBenefitList(benefits: card.benefits, contentInset: contentInset)
                        .padding(.top, 24)

                    if let notice = card.notice {
                        CardBenefitNotice(text: notice)
                            .padding(.horizontal, contentInset)
                            .padding(.top, 20)
                    }

                    Spacer(minLength: 0)
                    removeButton
                        .padding(.horizontal, contentInset)
                        .padding(.top, 16)
                        .padding(.bottom, 25)
                }
                .foregroundStyle(CardyColor.Text.primary)
                .frame(minHeight: geometry.size.height, alignment: .top)
            }
        }
        .background(CardyColor.Background.default.ignoresSafeArea())
        .modifier(TopNavigationBar(title: "카드 혜택"))
    }

    private var removeButton: some View {
        TextButton("이 카드 삭제하기", action: onRequestRemoval)
            .frame(maxWidth: .infinity)
    }
}
