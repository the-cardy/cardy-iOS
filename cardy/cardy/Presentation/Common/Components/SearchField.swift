//
//  SearchField.swift
//  cardy
//
//  Created by 김세령 on 12/28/26.
//

import SwiftUI

struct SearchField: View {
    let placeholder: String
    @Binding var query: String
    let focus: FocusState<Bool>.Binding
    var isInputDisabled = false
    var isClearDisabled = false

    var body: some View {
        HStack(spacing: 9) {
            Image(.cardSearch)
                .renderingMode(.original)
                .resizable()
                .frame(width: 24, height: 24)
                .contentShape(Rectangle())
                .onTapGesture(perform: focusInput)
                .accessibilityHidden(true)

            TextField(
                placeholder,
                text: $query,
                prompt: Text(placeholder).foregroundStyle(CardyColor.Text.tertiary)
            )
            .typography(.body1)
            .foregroundStyle(CardyColor.Text.primary)
            .focused(focus)
            .submitLabel(.search)
            .onSubmit { focus.wrappedValue = false }
            .disabled(isInputDisabled)

            if !query.isEmpty {
                Button {
                    query = ""
                } label: {
                    Image(.cardSearchClear)
                        .renderingMode(.original)
                        .resizable()
                        .frame(width: 24, height: 24)
                        .accessibilityHidden(true)
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("검색어 지우기")
                .disabled(isClearDisabled)
            }
        }
        .padding(.leading, 14)
        .padding(.trailing, 4)
        .frame(minHeight: 52)
        .background {
            RoundedRectangle(cornerRadius: 15)
                .fill(CardyColor.Background.subtle)
                .onTapGesture(perform: focusInput)
        }
    }

    private func focusInput() {
        guard !isInputDisabled else { return }
        focus.wrappedValue = true
    }
}
