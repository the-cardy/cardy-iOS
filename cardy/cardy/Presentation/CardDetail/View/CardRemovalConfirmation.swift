//
//  CardRemovalConfirmation.swift
//  cardy
//
//  Created by 김세령 on 12/25/26.
//

import SwiftUI

struct CardRemovalConfirmation: View {
    let isRemoving: Bool
    let onCancel: () -> Void
    let onRemove: () -> Void

    var body: some View {
        ZStack {
            Color.black.opacity(0.4)
                .ignoresSafeArea()
                .accessibilityHidden(true)

            VStack(spacing: 20) {
                Text("내 카드에서 삭제할까요?")
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(CardyColor.Text.primary)
                    .accessibilityAddTraits(.isHeader)

                HStack(spacing: 8) {
                    Button(role: .cancel, action: onCancel) {
                        actionLabel("취소", foreground: CardyColor.Text.primary, background: CardyColor.Background.muted)
                    }

                    Button(role: .destructive, action: onRemove) {
                        actionLabel("삭제", foreground: CardyColor.Text.inverse, background: CardyColor.Action.primary)
                    }
                }
                .buttonStyle(.plain)
                .disabled(isRemoving)
            }
            .padding(.top, 24)
            .padding([.horizontal, .bottom], 16)
            .frame(maxWidth: 295)
            .background(CardyColor.Background.default, in: RoundedRectangle(cornerRadius: 16))
            .padding(.horizontal, 24)
            .accessibilityElement(children: .contain)
        }
    }

    private func actionLabel(_ title: String, foreground: Color, background: Color) -> some View {
        Text(title)
            .font(.system(size: 15, weight: .medium))
            .foregroundStyle(foreground)
            .frame(maxWidth: .infinity, minHeight: 44)
            .background(background, in: RoundedRectangle(cornerRadius: 10))
    }
}
