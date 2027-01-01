//
//  RootView.swift
//  cardy
//
//  Created by Seoyoung Lee on 12/21/26.
//

import SwiftUI

struct RootView: View {
    private enum Destination: Hashable {
        case addCard
        case cardDetail(Card)
        case legalPage(ExternalURLHandler.LegalPage)
    }

    private let cardRepository: any CardRepository
    private let registeredCardRepository: any RegisteredCardRepository

    @State private var viewModel: RootViewModel
    @State private var path: [Destination] = []
    @State private var readAttempt = 0
    @State private var cardAwaitingRemoval: Card?
    @State private var isRemovingCard = false
    @State private var showRemovalError = false

    init(
        cardRepository: any CardRepository,
        registeredCardRepository: any RegisteredCardRepository
    ) {
        self.cardRepository = cardRepository
        self.registeredCardRepository = registeredCardRepository
        _viewModel = State(initialValue: RootViewModel(
            cardRepository: cardRepository,
            registeredCardRepository: registeredCardRepository
        ))
    }

    var body: some View {
        NavigationStack(path: $path) {
            Group {
                switch viewModel.screen {
                case .checkingRegistration:
                    CardyColor.Background.default.ignoresSafeArea()
                case .onboarding:
                    OnboardingView(onAddCard: openAddCard, onOpenLegalPage: openLegalPage)
                case .myCards(let cards):
                    MyCardsView(
                        cards: cards,
                        onAddCard: openAddCard,
                        onOpenCard: { path.append(.cardDetail($0)) },
                        onOpenLegalPage: openLegalPage
                    )
                case .addCard:
                    addCardView
                        .toolbar(.hidden, for: .navigationBar)
                case .readFailed:
                    VStack(spacing: 16) {
                        Text("다시 시도해 주세요")
                            .foregroundStyle(CardyColor.Text.primary)
                        Button("다시 시도") {
                            readAttempt += 1
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(CardyColor.Background.default.ignoresSafeArea())
                }
            }
            .navigationDestination(for: Destination.self) { destination in
                switch destination {
                case .addCard:
                    addCardView
                        .modifier(TopNavigationBar())
                case .cardDetail(let card):
                    CardDetailView(card: card, onRequestRemoval: { cardAwaitingRemoval = card })
                case .legalPage(let page):
                    LegalWebView(page: page)
                }
            }
        }
        .allowsHitTesting(cardAwaitingRemoval == nil)
        .accessibilityHidden(cardAwaitingRemoval != nil)
        .overlay {
            if let cardAwaitingRemoval {
                ConfirmationDialog(
                    title: "내 카드에서 삭제할까요?",
                    confirmTitle: "삭제",
                    confirmRole: .destructive,
                    isProcessing: isRemovingCard,
                    onCancel: { self.cardAwaitingRemoval = nil },
                    onConfirm: { removeCard(cardAwaitingRemoval) }
                )
            }
        }
        .alert("다시 시도해 주세요", isPresented: $showRemovalError) {
            Button("확인", role: .cancel) {}
        }
        .dynamicTypeSize(.large)
        .task(id: readAttempt) {
            await viewModel.loadStartScreen()
        }
    }

    private var addCardView: some View {
        AddCardView(
            viewModel: AddCardViewModel(
                cardRepository: cardRepository,
                registeredCardRepository: registeredCardRepository
            ),
            onRegistered: { cards in
                viewModel.showRegisteredCards(cards)
                path.removeAll()
            },
            onShowMyCards: { path.removeAll() }
        )
    }

    private func openLegalPage(_ page: ExternalURLHandler.LegalPage) {
        path.append(.legalPage(page))
    }

    private func openAddCard() {
        path.append(.addCard)
    }

    private func removeCard(_ card: Card) {
        guard !isRemovingCard else { return }
        isRemovingCard = true
        Task {
            defer {
                isRemovingCard = false
                cardAwaitingRemoval = nil
            }
            do {
                try await viewModel.removeCard(card)
                path.removeAll()
            } catch {
                showRemovalError = true
            }
        }
    }
}
