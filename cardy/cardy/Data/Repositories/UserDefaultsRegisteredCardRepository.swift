import Foundation

@MainActor
struct UserDefaultsRegisteredCardRepository: RegisteredCardRepository {
    private static let storageKey = "registeredCardIDs"
    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    func fetchRegisteredCardIDs() async throws -> [String] {
        try storedIDs()
    }

    func registerCards(ids: [String]) async throws {
        var registeredIDs = try storedIDs()
        var knownIDs = Set(registeredIDs)
        let newIDs = ids.filter { knownIDs.insert($0).inserted }
        guard !newIDs.isEmpty else { return }

        registeredIDs.append(contentsOf: newIDs)
        defaults.set(registeredIDs, forKey: Self.storageKey)
    }

    private func storedIDs() throws -> [String] {
        guard let storedValue = defaults.object(forKey: Self.storageKey) else {
            return []
        }
        guard let ids = storedValue as? [String] else {
            throw StorageError.invalidStoredIDs
        }
        return ids
    }

    private enum StorageError: Error {
        case invalidStoredIDs
    }
}
