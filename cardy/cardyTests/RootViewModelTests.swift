//
//  RootViewModelTests.swift
//  cardyTests
//
//  Created by 김세령 on 12/24/26.
//

import Foundation
import Testing
@testable import cardy

@MainActor
struct RootViewModelTests {
    @Test func opensAddCardWhenNoStoredCardIsInTheCatalog() async throws {
        let suite = "cardyTests.missingCards.\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let repository = UserDefaultsRegisteredCardRepository(defaults: defaults)
        try await repository.registerCards(ids: ["missing-card"])
        let viewModel = RootViewModel(
            cardRepository: LocalCardRepository(bundle: .main),
            registeredCardRepository: repository
        )

        await viewModel.loadStartScreen()

        #expect(viewModel.screen == .addCard)
        #expect(try await repository.fetchRegisteredCardIDs() == ["missing-card"])
    }

    @Test func retriesFailedReadAndShowsCardsInStoredOrder() async throws {
        let suiteName = "cardyTests.root.\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suiteName))
        defer { defaults.removePersistentDomain(forName: suiteName) }

        defaults.set("invalid", forKey: "registeredCardIDs")
        let registeredCardRepository = UserDefaultsRegisteredCardRepository(defaults: defaults)
        let viewModel = RootViewModel(
            cardRepository: LocalCardRepository(bundle: .main),
            registeredCardRepository: registeredCardRepository
        )

        await viewModel.loadStartScreen()
        #expect(viewModel.screen == .readFailed)

        let ids = ["KB-001", "missing-card", "SH-001"]
        defaults.set(ids, forKey: "registeredCardIDs")
        await viewModel.loadStartScreen()

        guard case .myCards(let cards) = viewModel.screen else {
            Issue.record("Expected the registered-card list after retry.")
            return
        }
        #expect(cards.map(\.id) == ["KB-001", "SH-001"])
        #expect(try await registeredCardRepository.fetchRegisteredCardIDs() == ids)
    }
}
