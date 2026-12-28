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
    private let onShowMyCards: () -> Void

    init(
        viewModel: AddCardViewModel,
        onRegistered: @escaping ([Card]) -> Void,
        onShowMyCards: @escaping () -> Void
    ) {
        _viewModel = State(initialValue: viewModel)
        self.onRegistered = onRegistered
        self.onShowMyCards = onShowMyCards
    }

    var body: some View {
        @Bindable var viewModel = viewModel

        GeometryReader { geometry in
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    VStack(alignment: .leading, spacing: 22) {
                        Text(viewModel.hasRegisteredAllCards ? "카드를 모두 추가했어요" : "추가할 카드를 골라 주세요")
                            .typography(.title1)
                            .foregroundStyle(CardyColor.Text.primary)
                            .accessibilityAddTraits(.isHeader)

                        SearchField(
                            placeholder: "카드사나 카드 이름 검색",
                            query: $viewModel.searchQuery,
                            focus: $isSearchFocused,
                            isInputDisabled: viewModel.loadFailed || viewModel.isSaving,
                            isClearDisabled: viewModel.isSaving
                        )
                    }
                    .padding(.horizontal, 20)

                    results
                }
                .padding(.top, 11)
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
        .background(CardyColor.Background.default.ignoresSafeArea())
        .safeAreaInset(edge: .bottom, spacing: 0) {
            if !isSearchFocused && !viewModel.loadFailed {
                footer
            }
        }
        .task(id: readAttempt) {
            await viewModel.loadCards()
        }
        .alert("다시 시도해 주세요", isPresented: $showSaveError) {
            Button("확인", role: .cancel) {}
        }
    }

    @ViewBuilder
    private var results: some View {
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
        } else if hasNoSearchResults {
            VStack(spacing: 0) {
                Text("검색 결과가 없어요")
                Text("다음 업데이트에서 추가될 예정이에요")
            }
            .typography(.body1)
            .multilineTextAlignment(.center)
            .foregroundStyle(CardyColor.Text.tertiary)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 20)
            .padding(.top, isSearchFocused ? 40 : 181)
            .onTapGesture { isSearchFocused = false }
        } else if !viewModel.cards.isEmpty {
            if !viewModel.hasRegisteredAllCards {
                Text("내 지갑 속 카드를 골라 보세요")
                    .typography(.body2)
                    .foregroundStyle(CardyColor.Text.tertiary)
                    .padding(.horizontal, 21)
                    .padding(.top, 22)
            }

            VStack(spacing: 6) {
                ForEach(viewModel.visibleCards, id: \.id) { card in
                    cardRow(card)
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, viewModel.hasRegisteredAllCards ? 60 : 18)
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

    private var hasNoSearchResults: Bool {
        !viewModel.cards.isEmpty && viewModel.visibleCards.isEmpty
    }

    private var footer: some View {
        Group {
            if viewModel.hasRegisteredAllCards {
                CTAButton("내 카드 보기", action: onShowMyCards)
            } else {
                let count = viewModel.selectedCount
                CTAButton(count == 0 || hasNoSearchResults ? "추가하기" : "\(count)장 추가하기") {
                    Task { await registerSelection() }
                }
                .disabled(count == 0 || hasNoSearchResults || viewModel.isSaving)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 8)
        .background(CardyColor.Background.default)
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
