//
//  LegalTextLink.swift
//  cardy
//
//  Created by 김세령 on 12/25/26.
//

import SwiftUI

struct LegalTextLink: View {
    let title: String
    let destination: URL

    var body: some View {
        Link(destination: destination) {
            Text(title)
                .underline()
                .font(.system(size: 12))
                .foregroundStyle(Color(.appSecondaryText))
        }
        .buttonStyle(.plain)
    }
}
