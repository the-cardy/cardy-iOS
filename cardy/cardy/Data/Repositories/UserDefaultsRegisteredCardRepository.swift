//
//  UserDefaultsRegisteredCardRepository.swift
//  cardy
//
//  Created by Seoyoung Lee on 12/23/26.
//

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

    @discardableResult
    func registerCards(ids: [String]) async throws -> [String] {
        var registeredIDs = try storedIDs()
        var knownIDs = Set(registeredIDs)
        let newIDs = ids.filter { knownIDs.insert($0).inserted }
        guard !newIDs.isEmpty else { return registeredIDs }

        registeredIDs.append(contentsOf: newIDs)
        defaults.set(registeredIDs, forKey: Self.storageKey)
        return registeredIDs
    }

    func removeCard(id: String) async throws -> [String] {
        let registeredIDs = try storedIDs()
        let remainingIDs = registeredIDs.filter { $0 != id }
        if remainingIDs.count != registeredIDs.count {
            defaults.set(remainingIDs, forKey: Self.storageKey)
        }
        return remainingIDs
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
