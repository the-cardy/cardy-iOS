//
//  AddCardView.swift
//  cardy
//
//  Created by Seoyoung Lee on 12/23/26.
//

import SwiftUI

struct AddCardView: View {
    @State private var viewModel: AddCardViewModel
    @State private var readAttempt = 0
    @State private var showSaveError = false
    @FocusState private var isSearchFocused: Bool

    private let onRegistered: ([Card]) -> Void

    init(viewModel: AddCardViewModel, onRegistered: @escaping ([Card]) -> Void) {
        _viewModel = State(initialValue: viewModel)
        self.onRegistered = onRegistered
    }

    var body: some View {
        @Bindable var viewModel = viewModel

        GeometryReader { geometry in
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    Text(viewModel.hasRegisteredAllCards ? "카드를 모두 추가했어요" : "추가할 카드를 골라 주세요")
                        .typography(.title2)
                        .foregroundStyle(CardyColor.Text.primary)
                        .accessibilityAddTraits(.isHeader)

                    searchField(query: $viewModel.searchQuery)
                    results
                }
                .padding(.horizontal, 22)
                .padding(.top, 4)
                .padding(.bottom, 12)
                .frame(minHeight: geometry.size.height, alignment: .top)
                .background {
                    Color.clear
                        .contentShape(Rectangle())
                        .onTapGesture { isSearchFocused = false }
                }
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .background(CardyColor.Background.page.ignoresSafeArea())
        .safeAreaInset(edge: .bottom, spacing: 0) {
            if showsRegisterButton {
                registerButton
            }
        }
        .task(id: readAttempt) {
            await viewModel.loadCards()
        }
        .alert("다시 시도해 주세요", isPresented: $showSaveError) {
            Button("확인", role: .cancel) {}
        }
    }

    private func searchField(query: Binding<String>) -> some View {
        HStack(spacing: 8) {
            TextField(
                "카드사나 카드 이름 검색",
                text: query,
                prompt: Text("카드사나 카드 이름 검색").foregroundStyle(CardyColor.Text.tertiary)
            )
            .typography(.body3)
            .foregroundStyle(CardyColor.Text.brand)
            .focused($isSearchFocused)
            .submitLabel(.search)
            .onSubmit { isSearchFocused = false }
            .disabled(viewModel.loadFailed || viewModel.isSaving)

            if !viewModel.searchQuery.isEmpty {
                Button {
                    viewModel.searchQuery = ""
                } label: {
                    Image(.cardSearchClear)
                        .renderingMode(.template)
                        .resizable()
                        .frame(width: 17, height: 17)
                        .foregroundStyle(CardyColor.Icon.default)
                        .frame(width: 38, height: 41)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("검색어 지우기")
                .disabled(viewModel.isSaving)
            }
        }
        .padding(.leading, 14)
        .padding(.trailing, 3)
        .frame(minHeight: 41)
        .background(CardyColor.Background.muted, in: RoundedRectangle(cornerRadius: 10))
    }

    @ViewBuilder
    private var results: some View {
        let visibleCards = viewModel.visibleCards

        if viewModel.loadFailed {
            VStack(spacing: 12) {
                Text("다시 시도해 주세요")
                    .typography(.body3)
                    .foregroundStyle(CardyColor.Text.secondary)
                Button {
                    readAttempt += 1
                } label: {
                    Text("다시 시도")
                        .typography(.body2)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.top, 100)
        } else if visibleCards.isEmpty && !viewModel.cards.isEmpty {
            Text("검색 결과가 없어요")
                .typography(.body3)
                .foregroundStyle(CardyColor.Text.secondary)
                .frame(maxWidth: .infinity)
                .padding(.top, 100)
                .onTapGesture { isSearchFocused = false }
        } else if !viewModel.cards.isEmpty {
            if !viewModel.hasRegisteredAllCards {
                Text("여러 장 고를 수 있어요")
                    .typography(.caption1)
                    .foregroundStyle(CardyColor.Text.secondary)
            }

            VStack(spacing: 10) {
                ForEach(visibleCards, id: \.id) { card in
                    cardRow(card)
                }
            }
        }
    }

    @ViewBuilder
    private func cardRow(_ card: Card) -> some View {
        if viewModel.registeredIDs.contains(card.id) {
            AddCardRow(card: card, status: .registered)
                .accessibilityElement(children: .combine)
                .accessibilityIdentifier("registered-card-row-\(card.id)")
        } else {
            let isSelected = viewModel.selectedIDs.contains(card.id)
            Button {
                isSearchFocused = false
                viewModel.toggleSelection(for: card)
            } label: {
                AddCardRow(card: card, status: isSelected ? .selected : .available)
            }
            .buttonStyle(.plain)
            .accessibilityAddTraits(isSelected ? .isSelected : [])
            .accessibilityIdentifier("add-card-row-\(card.id)")
            .disabled(viewModel.isSaving)
        }
    }

    private var showsRegisterButton: Bool {
        !isSearchFocused && !viewModel.hasRegisteredAllCards && !viewModel.loadFailed
    }

    private var registerButton: some View {
        let count = viewModel.selectedCount

        return CTAButton(count == 0 ? "추가하기" : "\(count)장 추가하기") {
            Task { await registerSelection() }
        }
        .disabled(count == 0 || viewModel.isSaving)
        .padding(.horizontal, 22)
        .padding(.vertical, 8)
        .background(CardyColor.Background.page)
    }

    private func registerSelection() async {
        do {
            if let cards = try await viewModel.saveSelection() {
                onRegistered(cards)
            }
        } catch {
            showSaveError = true
        }
    }
}
