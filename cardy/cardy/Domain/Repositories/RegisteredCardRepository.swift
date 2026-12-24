@MainActor
protocol RegisteredCardRepository {
    func fetchRegisteredCardIDs() async throws -> [String]
    @discardableResult
    func registerCards(ids: [String]) async throws -> [String]
    func removeCard(id: String) async throws -> [String]
}
