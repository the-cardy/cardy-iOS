//
//  ConfirmationDialog.swift
//  cardy
//
//  Created by 김세령 on 12/25/26.
//

import SwiftUI

struct ConfirmationDialog: View {
    let title: String
    var cancelTitle = "취소"
    let confirmTitle: String
    var confirmRole: ButtonRole? = nil
    var isProcessing = false
    let onCancel: () -> Void
    let onConfirm: () -> Void

    var body: some View {
        ZStack {
            CardyColor.Background.scrim
                .ignoresSafeArea()
                .accessibilityHidden(true)

            VStack(spacing: 30) {
                Text(title)
                    .typography(.title4)
                    .foregroundStyle(CardyColor.Text.primary)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityAddTraits(.isHeader)

                HStack(spacing: 8) {
                    Button(role: .cancel, action: onCancel) {
                        actionLabel(
                            cancelTitle,
                            foreground: CardyColor.Text.secondary,
                            background: CardyColor.Background.muted
                        )
                    }

                    Button(role: confirmRole, action: onConfirm) {
                        actionLabel(
                            confirmTitle,
                            foreground: CardyColor.Text.inverse,
                            background: CardyColor.Action.primary
                        )
                    }
                }
                .buttonStyle(.plain)
                .disabled(isProcessing)
            }
            .padding(.top, 28)
            .padding([.horizontal, .bottom], 16)
            .frame(maxWidth: 303)
            .background(CardyColor.Background.default, in: RoundedRectangle(cornerRadius: 20))
            .padding(.horizontal, 24)
            .accessibilityElement(children: .contain)
        }
    }

    private func actionLabel(_ title: String, foreground: Color, background: Color) -> some View {
        Text(title)
            .typography(.subtitle1)
            .foregroundStyle(foreground)
            .multilineTextAlignment(.center)
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity, minHeight: 48)
            .background(background, in: RoundedRectangle(cornerRadius: 14))
    }
}
