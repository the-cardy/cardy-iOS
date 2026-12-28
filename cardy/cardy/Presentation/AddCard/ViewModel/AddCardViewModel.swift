//
//  AddCardViewModel.swift
//  cardy
//
//  Created by Seoyoung Lee on 12/23/26.
//

import Foundation
import Observation

@Observable
final class AddCardViewModel {
    private let cardRepository: any CardRepository
    private let registeredCardRepository: any RegisteredCardRepository

    var searchQuery = ""
    private(set) var cards: [Card] = []
    private(set) var registeredIDs: Set<String> = []
    private(set) var selectedIDs: Set<String> = []
    private(set) var loadFailed = false
    private(set) var isSaving = false

    private var availableCards: [Card] {
        cards.filter { !registeredIDs.contains($0.id) }
    }

    var hasRegisteredAllCards: Bool {
        !cards.isEmpty && availableCards.isEmpty
    }

    var selectedCount: Int {
        selectedIDs.subtracting(registeredIDs).count
    }

    var visibleCards: [Card] {
        let sortedCards = availableCards + cards.filter { registeredIDs.contains($0.id) }
        let query = normalized(searchQuery)
        guard !query.isEmpty else { return sortedCards }

        return sortedCards.filter { card in
            let name = normalized(card.name)
            if name.contains(query) { return true }

            return (card.issuerSearchNames ?? []).contains { issuer in
                (normalized(issuer) + name).contains(query)
            }
        }
    }

    init(
        cardRepository: any CardRepository,
        registeredCardRepository: any RegisteredCardRepository
    ) {
        self.cardRepository = cardRepository
        self.registeredCardRepository = registeredCardRepository
    }

    func loadCards() async {
        do {
            let fetchedCards = try await cardRepository.fetchCards()
            let fetchedRegisteredIDs = try await registeredCardRepository.fetchRegisteredCardIDs()
            guard !Task.isCancelled else { return }
            cards = fetchedCards
            registeredIDs = Set(fetchedRegisteredIDs)
            selectedIDs.subtract(registeredIDs)
            loadFailed = false
        } catch {
            guard !Task.isCancelled else { return }
            loadFailed = true
        }
    }

    func toggleSelection(for card: Card) {
        guard !isSaving, !registeredIDs.contains(card.id) else { return }
        if !selectedIDs.insert(card.id).inserted {
            selectedIDs.remove(card.id)
        }
    }

    func saveSelection() async throws -> [Card]? {
        guard !isSaving else { return nil }
        let idsToSave = availableCards.filter { selectedIDs.contains($0.id) }.map(\.id)
        guard !idsToSave.isEmpty else { return nil }

        isSaving = true
        defer { isSaving = false }

        let savedIDs = try await registeredCardRepository.registerCards(ids: idsToSave)
        registeredIDs = Set(savedIDs)
        selectedIDs.removeAll()
        return savedIDs.compactMap { id in
            cards.first { $0.id == id }
        }
    }

    private func normalized(_ text: String) -> String {
        text.lowercased().precomposedStringWithCanonicalMapping.unicodeScalars
            .filter { CharacterSet.alphanumerics.contains($0) }
            .map(String.init)
            .joined()
    }
}
