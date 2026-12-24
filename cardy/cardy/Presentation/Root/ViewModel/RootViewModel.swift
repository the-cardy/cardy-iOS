//
//  RootViewModel.swift
//  cardy
//
//  Created by 김세령 on 12/24/26.
//

import Observation

@Observable
final class RootViewModel {
    enum Screen: Equatable {
        case checkingRegistration
        case onboarding
        case myCards([Card])
        case addCard
        case readFailed
    }

    private let cardRepository: any CardRepository
    private let registeredCardRepository: any RegisteredCardRepository

    private let showsOnboardingOnLaunch: Bool

    private(set) var screen: Screen

    init(
        cardRepository: any CardRepository,
        registeredCardRepository: any RegisteredCardRepository,
        showsOnboardingOnLaunch: Bool = false
    ) {
        self.cardRepository = cardRepository
        self.registeredCardRepository = registeredCardRepository
        self.showsOnboardingOnLaunch = showsOnboardingOnLaunch
        screen = showsOnboardingOnLaunch ? .onboarding : .checkingRegistration
    }

    func loadStartScreen() async {
        guard !showsOnboardingOnLaunch else { return }

        do {
            let registeredIDs = try await registeredCardRepository.fetchRegisteredCardIDs()
            guard !Task.isCancelled else { return }

            guard !registeredIDs.isEmpty else {
                screen = .onboarding
                return
            }

            let catalog = try await cardRepository.fetchCards()
            guard !Task.isCancelled else { return }

            let cards = registeredCards(ids: registeredIDs, catalog: catalog)
            screen = cards.isEmpty ? .addCard : .myCards(cards)
        } catch {
            guard !Task.isCancelled else { return }
            screen = .readFailed
        }
    }

    func showRegisteredCards(_ cards: [Card]) {
        screen = .myCards(cards)
    }

    func removeCard(_ card: Card) async throws {
        let catalog = try await cardRepository.fetchCards()
        let remainingIDs = try await registeredCardRepository.removeCard(id: card.id)
        let cards = registeredCards(ids: remainingIDs, catalog: catalog)
        screen = cards.isEmpty ? .addCard : .myCards(cards)
    }

    private func registeredCards(ids: [String], catalog: [Card]) -> [Card] {
        ids.compactMap { id in catalog.first { $0.id == id } }
    }
}
