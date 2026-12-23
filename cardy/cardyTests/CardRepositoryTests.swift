import Foundation
import Testing
@testable import cardy

@MainActor
struct CardRepositoryTests {
    private let fixtureBundle = Bundle(for: FixtureBundleMarker.self)

    @Test func decodesCatalogFieldsAndOptionalBenefitDetails() async throws {
        let repository = LocalCardRepository(bundle: fixtureBundle, resourceName: "CardCatalog.fixture")
        let cards = try await repository.fetchCards()

        #expect(cards.map(\.id) == ["fixture-1", "fixture-2", "fixture-3"])
        let card = try #require(cards.first)
        #expect(card.name == "테스트 카드 A")
        #expect(card.issuer == Card.Issuer(id: "fixture-issuer", name: "테스트 카드사"))
        #expect(card.benefits == [
            Card.Benefit(
                id: "fixture-benefit-1",
                category: "카페",
                title: "테스트 할인",
                eligibleMerchants: ["테스트 가맹점"],
                conditions: "테스트 조건",
                sourceURL: "https://example.com/fixture",
                verifiedOn: "2026-12-23"
            ),
            Card.Benefit(
                id: "fixture-benefit-2",
                category: "교통",
                title: "테스트 적립",
                eligibleMerchants: nil,
                conditions: nil,
                sourceURL: "https://example.com/fixture",
                verifiedOn: "2026-12-23"
            )
        ])
    }

    @Test func rejectsFixtureWithMissingRequiredBenefitField() async throws {
        let repository = LocalCardRepository(
            bundle: fixtureBundle,
            resourceName: "CardCatalog.missing-source.fixture"
        )

        do {
            _ = try await repository.fetchCards()
            Issue.record("Expected a missing sourceURL decoding error.")
        } catch DecodingError.keyNotFound(let key, _) {
            #expect(key.stringValue == "sourceURL")
        }
    }

    @Test func appBundleLoadsCatalogWithoutTestFixtures() async throws {
        let repository = LocalCardRepository(bundle: .main)

        let cards = try await repository.fetchCards()
        let benefits = cards.flatMap(\.benefits)

        #expect(cards.map(\.id) == ["SH-001", "WR-001", "KB-001", "SH-002"])
        #expect(cards.map { $0.benefits.count } == [5, 5, 11, 6])
        #expect(Set(benefits.map(\.id)).count == benefits.count)
        #expect(Bundle.main.url(forResource: "CardCatalog.fixture", withExtension: "json") == nil)
        #expect(Bundle.main.url(forResource: "CardCatalog.missing-source.fixture", withExtension: "json") == nil)
    }

    @Test func registersFixtureCardIDsInOrderAndReadsThemFromNewRepository() async throws {
        let catalog = LocalCardRepository(bundle: fixtureBundle, resourceName: "CardCatalog.fixture")
        let ids = try await catalog.fetchCards().map(\.id)
        try #require(ids.count == 3)

        let suiteName = "cardyTests.registeredCards.\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suiteName))
        defer { defaults.removePersistentDomain(forName: suiteName) }
        let repository = UserDefaultsRegisteredCardRepository(defaults: defaults)

        #expect(try await repository.fetchRegisteredCardIDs() == [])
        try await repository.registerCards(ids: [ids[1], ids[0], ids[1]])
        #expect(try await repository.fetchRegisteredCardIDs() == [ids[1], ids[0]])
        try await repository.registerCards(ids: [ids[0], ids[2], ids[2]])
        try await repository.registerCards(ids: [ids[1], ids[0], ids[2]])

        let reopenedDefaults = try #require(UserDefaults(suiteName: suiteName))
        let reopenedRepository = UserDefaultsRegisteredCardRepository(defaults: reopenedDefaults)
        #expect(try await reopenedRepository.fetchRegisteredCardIDs() == [ids[1], ids[0], ids[2]])
    }
}

private final class FixtureBundleMarker {}
