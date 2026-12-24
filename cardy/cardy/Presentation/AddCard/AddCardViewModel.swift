import Foundation
import Observation

@Observable
final class AddCardViewModel {
    private let cardRepository: any CardRepository

    var searchQuery = ""
    private(set) var cards: [Card] = []
    private(set) var loadFailed = false

    var visibleCards: [Card] {
        let query = normalized(searchQuery)
        guard !query.isEmpty else { return cards }

        return cards.filter { card in
            let name = normalized(card.name)
            if name.contains(query) { return true }

            return (card.issuerSearchNames ?? []).contains { issuer in
                (normalized(issuer) + name).contains(query)
            }
        }
    }

    init(cardRepository: any CardRepository) {
        self.cardRepository = cardRepository
    }

    func loadCards() async {
        do {
            let fetchedCards = try await cardRepository.fetchCards()
            guard !Task.isCancelled else { return }
            cards = fetchedCards
            loadFailed = false
        } catch {
            guard !Task.isCancelled else { return }
            loadFailed = true
        }
    }

    private func normalized(_ text: String) -> String {
        text.lowercased().precomposedStringWithCanonicalMapping.unicodeScalars
            .filter { CharacterSet.alphanumerics.contains($0) }
            .map(String.init)
            .joined()
    }
}
