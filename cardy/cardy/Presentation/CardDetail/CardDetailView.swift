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

    var body: some View {
        GeometryReader { geometry in
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    cardHeader
                    benefits
                    Spacer(minLength: 0)
                    removeButton
                }
                .foregroundStyle(Color(.appText))
                .padding(.horizontal, 22)
                .padding(.top, 4)
                .frame(minHeight: geometry.size.height, alignment: .top)
            }
        }
        .background(Color(.appCanvas).ignoresSafeArea())
        .navigationTitle("카드 혜택")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.visible, for: .navigationBar)
        .toolbarBackground(Color(.appCanvas), for: .navigationBar)
    }

    private var benefits: some View {
        VStack(alignment: .leading, spacing: 14) {
            VStack(alignment: .leading, spacing: 4) {
                Text("이 카드의 혜택")
                    .font(.system(size: 17, weight: .bold))
                    .accessibilityAddTraits(.isHeader)
                if let limitBasis = card.limitBasis {
                    supportingText(limitBasis)
                }
            }

            ForEach(card.benefits, id: \.id) { benefit in
                CardBenefitRow(benefit: benefit)
            }

            if let notice = card.notice {
                supportingText(notice)
                    .lineSpacing(4)
            }
        }
    }

    private var removeButton: some View {
        Button(action: onRequestRemoval) {
            Text("이 카드 삭제하기")
                .font(.system(size: 12))
                .underline()
                .foregroundStyle(Color(.appSecondaryText))
                .padding(.horizontal, 8)
                .frame(minHeight: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .frame(maxWidth: .infinity)
    }

    private var cardHeader: some View {
        VStack(spacing: 8) {
            CardArtwork(issuerName: card.issuer.name)
                .frame(width: 150, height: 94)

            Text(card.name)
                .font(.system(size: 17, weight: .bold))
                .accessibilityAddTraits(.isHeader)

            if let type = card.type {
                supportingText(type)
            }
            if let baseline = card.baseline {
                supportingText(baseline)
            }
        }
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity)
    }

    private func supportingText(_ label: String) -> some View {
        Text(label)
            .font(.system(size: 12))
            .foregroundStyle(Color(.appSecondaryText))
            .fixedSize(horizontal: false, vertical: true)
    }
}
