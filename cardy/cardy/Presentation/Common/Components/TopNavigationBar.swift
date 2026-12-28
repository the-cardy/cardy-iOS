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
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden()
            .toolbar(.visible, for: .navigationBar)
            .toolbarBackground(CardyColor.Background.page, for: .navigationBar)
            .toolbar {
                let backItem = ToolbarItem(placement: .topBarLeading) {
                    BackButton()
                }

                if #available(iOS 26.0, *) {
                    backItem.sharedBackgroundVisibility(.hidden)
                } else {
                    backItem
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
                    .renderingMode(.template)
                    .flipsForRightToLeftLayoutDirection(true)
                    .foregroundStyle(CardyColor.Icon.default)
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("뒤로가기")
        }
    }
}
