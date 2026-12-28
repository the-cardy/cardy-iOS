//
//  CardBenefitList.swift
//  cardy
//
//  Created by 김세령 on 12/28/26.
//

import SwiftUI

struct CardBenefitList: View {
    let benefits: [Card.Benefit]
    let limitBasis: String?
    let notice: String?
    var headingAndNoticeInset: CGFloat = 0

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            heading
                .padding(.horizontal, headingAndNoticeInset)

            VStack(alignment: .leading, spacing: 0) {
                ForEach(Array(benefits.enumerated()), id: \.element.id) { index, benefit in
                    let kind = benefit.display?.kind
                    let startsGroup = index == 0 || kind != benefits[index - 1].display?.kind

                    if let kind, startsGroup {
                        typeLabel(kind)
                    }

                    CardBenefitRow(benefit: benefit, showsSeparator: !startsGroup)
                }
            }

            if let notice {
                CardBenefitNotice(text: notice)
                    .padding(.horizontal, headingAndNoticeInset)
            }
        }
    }

    private var heading: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(alignment: .firstTextBaseline, spacing: 8) {
                Text("이 카드의 혜택")
                    .typography(.title2)
                    .foregroundStyle(CardyColor.Text.primary)
                    .accessibilityAddTraits(.isHeader)

                Text(benefits.count.formatted())
                    .typography(.title4)
                    .foregroundStyle(CardyColor.Text.tertiary)
                    .accessibilityLabel("혜택 \(benefits.count)개")
            }

            if let limitBasis {
                Text(limitBasis)
                    .typography(.body3)
                    .foregroundStyle(CardyColor.Text.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    private func typeLabel(_ title: String) -> some View {
        Text(title)
            .typography(.subtitle2)
            .foregroundStyle(CardyColor.Text.secondary)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 20)
            .padding(.vertical, 8)
            .background(CardyColor.Background.subtle)
            .accessibilityAddTraits(.isHeader)
    }
}
