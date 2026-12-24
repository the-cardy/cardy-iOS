//
//  AddCardViewModelTests.swift
//  cardyTests
//
//  Created by 김세령 on 12/24/26.
//

import Foundation
import Testing
@testable import cardy

@MainActor
struct AddCardViewModelTests {
    @Test func reloadsRegistrationBeforeAllowingSelection() async throws {
        let suite = "cardyTests.existingCards.\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let repository = UserDefaultsRegisteredCardRepository(defaults: defaults)
        try await repository.registerCards(ids: ["SH-001"])
        let viewModel = AddCardViewModel(
            cardRepository: LocalCardRepository(bundle: .main),
            registeredCardRepository: repository
        )

        await viewModel.loadCards()
        let existing = try #require(viewModel.cards.first { $0.id == "SH-001" })
        let newCard = try #require(viewModel.cards.first { $0.id == "WR-001" })

        #expect(viewModel.registeredIDs.contains(existing.id))
        #expect(viewModel.visibleCards.last?.id == existing.id)
        viewModel.toggleSelection(for: existing)
        #expect(viewModel.selectedCount == 0)
        viewModel.toggleSelection(for: newCard)
        #expect(viewModel.selectedCount == 1)

        _ = try await repository.removeCard(id: existing.id)
        try await repository.registerCards(ids: [newCard.id])
        await viewModel.loadCards()
        #expect(viewModel.registeredIDs == [newCard.id])
        #expect(viewModel.selectedCount == 0)
        viewModel.toggleSelection(for: existing)
        #expect(viewModel.selectedCount == 1)
    }

    @Test(arguments: [
        ("카", ["SH-001", "WR-001", "KB-001", "SH-002"]),
        ("신한", ["SH-001", "SH-002"]),
        ("KB카드", ["KB-001"]),
        ("국민카드 노리", ["KB-001"]),
        ("카드의 정석", ["WR-001"]),
        ("shopping", ["WR-001"]),
        ("MR. LIFE", ["SH-001"]),
        ("체크 카드", ["KB-001"]),
        ("!!", ["SH-001", "WR-001", "KB-001", "SH-002"]),
        ("현대카드", [])
    ])
    func searchesCatalog(query: String, expectedIDs: [String]) async throws {
        let suite = "cardyTests.search.\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let viewModel = AddCardViewModel(
            cardRepository: LocalCardRepository(bundle: .main),
            registeredCardRepository: UserDefaultsRegisteredCardRepository(defaults: defaults)
        )

        await viewModel.loadCards()
        viewModel.searchQuery = query

        #expect(!viewModel.loadFailed)
        #expect(viewModel.visibleCards.map(\.id) == expectedIDs)
    }
}
