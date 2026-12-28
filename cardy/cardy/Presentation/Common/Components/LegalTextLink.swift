//
//  LegalTextLink.swift
//  cardy
//
//  Created by 김세령 on 12/25/26.
//

import SwiftUI

struct LegalTextLink: View {
    let page: ExternalURLHandler.LegalPage
    let onOpen: (ExternalURLHandler.LegalPage) -> Void

    var body: some View {
        Button {
            onOpen(page)
        } label: {
            Text(page.title)
                .underline()
                .typography(.caption3)
                .foregroundStyle(CardyColor.Text.secondary)
        }
        .buttonStyle(.plain)
    }
}
