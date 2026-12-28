//
//  CardBenefitRow.swift
//  cardy
//
//  Created by 김세령 on 12/25/26.
//

import SwiftUI

struct CardBenefitRow: View {
    let benefit: Card.Benefit

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(benefit.title)
                .typography(.subtitle1)

            if let conditions = benefit.conditions {
                Text(conditions)
                    .typography(.caption3)
                    .foregroundStyle(Color(.tempSecondaryText))
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}
