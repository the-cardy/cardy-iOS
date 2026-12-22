import Observation

@Observable
final class AddCardViewModel {
    private let cardRepository: any CardRepository

    private(set) var cards: [Card] = []
    private(set) var loadFailed = false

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
}
