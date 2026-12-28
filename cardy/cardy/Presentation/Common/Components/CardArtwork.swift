//
//  CardArtwork.swift
//  cardy
//
//  Created by 김세령 on 12/25/26.
//

import SwiftUI

struct CardArtwork: View {
    let issuerName: String

    var body: some View {
        RoundedRectangle(cornerRadius: 6)
            .fill(CardyColor.Background.brand)
            .overlay {
                Text(issuerName)
                    .font(.caption2.bold())
                    .foregroundStyle(CardyColor.Text.inverse)
            }
    }
}
