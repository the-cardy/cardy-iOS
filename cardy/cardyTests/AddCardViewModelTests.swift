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

    @Test func keepsSelectionAcrossSearchAndPersistsCatalogOrder() async throws {
        let suite = "cardyTests.selection.\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let repository = UserDefaultsRegisteredCardRepository(defaults: defaults)
        try await repository.registerCards(ids: ["SH-002"])
        let viewModel = AddCardViewModel(
            cardRepository: LocalCardRepository(bundle: .main),
            registeredCardRepository: repository
        )

        await viewModel.loadCards()
        #expect(viewModel.visibleCards.map(\.id) == ["SH-001", "WR-001", "KB-001", "SH-002"])

        let nori = try #require(viewModel.cards.first { $0.id == "KB-001" })
        let mrLife = try #require(viewModel.cards.first { $0.id == "SH-001" })
        let sol = try #require(viewModel.cards.first { $0.id == "SH-002" })
        viewModel.toggleSelection(for: sol)
        #expect(viewModel.selectedIDs.isEmpty)
        viewModel.toggleSelection(for: nori)
        viewModel.searchQuery = "mr life"
        viewModel.toggleSelection(for: mrLife)
        #expect(viewModel.visibleCards.map(\.id) == ["SH-001"])
        #expect(viewModel.selectedIDs == ["SH-001", "KB-001"])
        viewModel.searchQuery = ""
        #expect(viewModel.selectedIDs.count == 2)
        viewModel.searchQuery = "현대카드"

        defaults.set("invalid", forKey: "registeredCardIDs")
        await #expect(throws: (any Error).self) {
            try await viewModel.saveSelection()
        }
        #expect(viewModel.selectedIDs.count == 2)
        #expect(viewModel.searchQuery == "현대카드")
        #expect(!viewModel.isSaving)
        defaults.set(["SH-002"], forKey: "registeredCardIDs")

        let savedCards = try #require(await viewModel.saveSelection())
        #expect(savedCards.map(\.id) == ["SH-002", "SH-001", "KB-001"])
        #expect(try await repository.fetchRegisteredCardIDs() == ["SH-002", "SH-001", "KB-001"])
        #expect(viewModel.selectedIDs.isEmpty)
    }
}
