//
//  cardyTests.swift
//  cardyTests
//
//  Created by Seoyoung Lee on 12/21/26.
//

import Testing
@testable import cardy

struct cardyTests {
    @MainActor
    @Test func addCardLoadsCardsFromInjectedRepository() async {
        let expected = [
            Card(
                id: "fixture-1",
                name: "테스트 카드",
                issuer: .init(id: "fixture-issuer", name: "테스트 카드사"),
                issuerSearchNames: nil,
                type: nil,
                baseline: nil,
                limitBasis: nil,
                summary: nil,
                benefits: [],
                notice: nil
            )
        ]
        let viewModel = AddCardViewModel(
            cardRepository: StubCardRepository(cards: expected),
            registeredCardRepository: EmptyRegisteredCardRepository()
        )

        await viewModel.loadCards()

        #expect(viewModel.cards == expected)
        #expect(!viewModel.loadFailed)
    }
}

private struct EmptyRegisteredCardRepository: RegisteredCardRepository {
    func fetchRegisteredCardIDs() async throws -> [String] {
        []
    }

    func registerCards(ids: [String]) async throws -> [String] {
        ids
    }

    func removeCard(id: String) async throws -> [String] {
        []
    }
}

private struct StubCardRepository: CardRepository {
    let cards: [Card]

    func fetchCards() async throws -> [Card] {
        cards
    }
}
