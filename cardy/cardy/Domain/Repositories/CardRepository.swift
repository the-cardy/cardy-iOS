protocol CardRepository {
    func fetchCards() async throws -> [Card]
}
