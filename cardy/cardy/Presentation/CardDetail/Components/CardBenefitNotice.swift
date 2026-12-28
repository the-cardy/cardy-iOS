//
//  CardBenefitNotice.swift
//  cardy
//
//  Created by 김세령 on 12/28/26.
//

import SwiftUI

struct CardBenefitNotice: View {
    let text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let endOfSource = text.range(of: ". ") {
                Text(String(text[..<endOfSource.upperBound]).trimmingCharacters(in: .whitespaces))
                Text(String(text[endOfSource.upperBound...]))
            } else {
                Text(text)
            }
        }
        .typography(.body3)
        .foregroundStyle(CardyColor.Text.secondary)
        .fixedSize(horizontal: false, vertical: true)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(CardyColor.Background.subtle, in: RoundedRectangle(cornerRadius: 15))
    }
}
