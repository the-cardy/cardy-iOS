//
//  TopNavigationBar.swift
//  cardy
//
//  Created by 김세령 on 12/25/26.
//

import SwiftUI

struct TopNavigationBar: ViewModifier {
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
                    BackButton()
                        .padding(.leading, 6)
                }
                .background {
                    CardyColor.Background.default.ignoresSafeArea(edges: .top)
                }
            }
    }

    private struct BackButton: View {
        @Environment(\.dismiss) private var dismiss

        var body: some View {
            Button {
                dismiss()
            } label: {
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
