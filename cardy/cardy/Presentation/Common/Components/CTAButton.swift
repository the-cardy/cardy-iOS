//
//  CTAButton.swift
//  cardy
//
//  Created by 김세령 on 12/25/26.
//

import SwiftUI

struct CTAButton: View {
    private let title: String
    private let action: () -> Void

    init(_ title: String, action: @escaping () -> Void) {
        self.title = title
        self.action = action
    }

    var body: some View {
        Button(title, action: action)
            .buttonStyle(CTAButtonStyle())
    }
}

private struct CTAButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .typography(.subtitle1)
            .foregroundStyle(isEnabled ? CardyColor.Text.inverse : CardyColor.Text.disabled)
            .multilineTextAlignment(.center)
            .padding(.horizontal, 16)
            .padding(.vertical, 16)
            .frame(maxWidth: .infinity, minHeight: 56)
            .background(
                backgroundColor(isPressed: configuration.isPressed),
                in: RoundedRectangle(cornerRadius: 16)
            )
    }

    private func backgroundColor(isPressed: Bool) -> Color {
        guard isEnabled else { return CardyColor.Action.disabled }
        return isPressed ? CardyColor.Action.pressed : CardyColor.Action.primary
    }
}
