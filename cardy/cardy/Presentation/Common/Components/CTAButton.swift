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
            .font(.system(size: 16, weight: .bold))
            .foregroundStyle(isEnabled ? .white : Color(.tempSecondaryText))
            .frame(maxWidth: .infinity, minHeight: 51)
            .background(
                isEnabled ? Color.accentColor : Color(.tempSurface),
                in: RoundedRectangle(cornerRadius: 12)
            )
            .opacity(configuration.isPressed ? 0.85 : 1)
    }
}
