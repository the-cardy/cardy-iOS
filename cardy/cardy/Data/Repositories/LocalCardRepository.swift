struct LocalCardRepository: CardRepository {
    private let cards: [Card]

    init(cards: [Card]) {
        self.cards = cards
    }

    func fetchCards() async throws -> [Card] {
        cards
    }
}
