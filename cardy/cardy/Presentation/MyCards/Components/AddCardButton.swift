//
//  AddCardButton.swift
//  cardy
//
//  Created by 김세령 on 12/28/26.
//

import SwiftUI

struct AddCardButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(.addIcon)
                .renderingMode(.original)
                .resizable()
                .frame(width: 24, height: 24)
                .accessibilityHidden(true)
                .frame(width: 44, height: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("내 카드 추가")
    }
}
