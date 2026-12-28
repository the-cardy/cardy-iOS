//
//  CardBenefitList.swift
//  cardy
//
//  Created by 김세령 on 12/28/26.
//

import SwiftUI

struct CardBenefitList: View {
    let benefits: [Card.Benefit]
    let contentInset: CGFloat

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            heading
                .padding(.horizontal, contentInset)

            benefitGroups
        }
    }

    private var heading: some View {
        HStack(alignment: .bottom, spacing: 8) {
            Text("이 카드의 혜택")
                .typography(.title2)
                .foregroundStyle(CardyColor.Text.primary)
                .accessibilityAddTraits(.isHeader)

            Text(benefits.count.formatted())
                .typography(.title4)
                .foregroundStyle(CardyColor.Text.tertiary)
                .accessibilityLabel("혜택 \(benefits.count)개")
        }
    }

    private var benefitGroups: some View {
        let groups = Dictionary(grouping: benefits) { $0.display?.kind }
        var seenKinds = Set<String?>()
        let kinds = benefits.map { $0.display?.kind }.filter { seenKinds.insert($0).inserted }
        let orderedKinds = kinds.filter { $0 != "추가 할인" } + kinds.filter { $0 == "추가 할인" }

        return VStack(alignment: .leading, spacing: 0) {
            ForEach(orderedKinds, id: \.self) { kind in
                if let kind {
                    typeLabel(kind)
                }

                if let rows = groups[kind] {
                    ForEach(rows, id: \.id) { benefit in
                        CardBenefitRow(benefit: benefit, showsSeparator: benefit.id != rows.first?.id)
                    }
                }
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
