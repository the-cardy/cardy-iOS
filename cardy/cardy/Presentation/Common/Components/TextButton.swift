//
//  TextButton.swift
//  cardy
//
//  Created by 김세령 on 12/28/26.
//

import SwiftUI

struct TextButton: View {
    private let title: String
    private let action: () -> Void

    init(_ title: String, action: @escaping () -> Void) {
        self.title = title
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            Text(title)
                .underline()
                .typography(.body2)
                .foregroundStyle(CardyColor.Text.tertiary)
                .multilineTextAlignment(.center)
                .padding(.vertical, 12)
                .frame(minHeight: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
