//
//  TopNavigationBar.swift
//  cardy
//
//  Created by 김세령 on 12/25/26.
//

import SwiftUI

struct TopNavigationBar: ViewModifier {
    @Environment(\.dismiss) private var dismiss

    var title = ""

    func body(content: Content) -> some View {
        content
            .navigationBarBackButtonHidden()
            .toolbar(.hidden, for: .navigationBar)
            .safeAreaInset(edge: .top, spacing: 0) {
                ZStack {
                    if !title.isEmpty {
                        Text(title)
                            .typography(.subtitle1)
                            .foregroundStyle(CardyColor.Text.primary)
                            .lineLimit(1)
                            .padding(.horizontal, 56)
                            .accessibilityAddTraits(.isHeader)
                    }
                }
                .frame(maxWidth: .infinity, minHeight: 44)
                .overlay(alignment: .leading) {
                    BackButton(action: { dismiss() })
                        .padding(.leading, 6)
                }
                .background {
                    CardyColor.Background.default.ignoresSafeArea(edges: .top)
                }
            }
            .simultaneousGesture(
                DragGesture(minimumDistance: 20)
                    .onEnded { drag in
                        let distance = drag.translation.width
                        guard drag.startLocation.x <= 20,
                              distance >= 64,
                              abs(drag.translation.height) < distance / 2 else { return }
                        dismiss()
                    }
            )
    }

    private struct BackButton: View {
        let action: () -> Void

        var body: some View {
            Button(action: action) {
                Image(.navigationBack)
                    .renderingMode(.original)
                    .resizable()
                    .frame(width: 24, height: 24)
                    .flipsForRightToLeftLayoutDirection(true)
                    .accessibilityHidden(true)
                    .padding(.leading, 8)
                    .frame(width: 44, height: 44, alignment: .leading)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("뒤로가기")
        }
    }
}
