//
//  InMemoryRegisteredCardRepository.swift
//  cardy
//
//  Created by 김세령 on 12/25/26.
//

#if DEBUG
@MainActor
final class InMemoryRegisteredCardRepository: RegisteredCardRepository {
    private var registeredIDs: [String] = []

    func fetchRegisteredCardIDs() async throws -> [String] {
        registeredIDs
    }

    func registerCards(ids: [String]) async throws -> [String] {
        var knownIDs = Set(registeredIDs)
        registeredIDs.append(contentsOf: ids.filter { knownIDs.insert($0).inserted })
        return registeredIDs
    }

    func removeCard(id: String) async throws -> [String] {
        registeredIDs.removeAll { $0 == id }
        return registeredIDs
    }
}
#endif
