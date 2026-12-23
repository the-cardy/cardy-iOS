@MainActor
protocol RegisteredCardRepository {
    func fetchRegisteredCardIDs() async throws -> [String]
    func registerCards(ids: [String]) async throws
}
