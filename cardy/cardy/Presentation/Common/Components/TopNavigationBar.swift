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
            .toolbarBackground(Color(.appCanvas), for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    BackButton()
                }
            }
    }

    private struct BackButton: View {
        @Environment(\.dismiss) private var dismiss

        var body: some View {
            Button {
                dismiss()
            } label: {
                Image(systemName: "chevron.backward")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(Color(.appText))
            }
            .accessibilityLabel("뒤로가기")
        }
    }
}
