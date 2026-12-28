//
//  RegisteredCardRepository.swift
//  cardy
//
//  Created by Seoyoung Lee on 12/23/26.
//

@MainActor
protocol RegisteredCardRepository {
    func fetchRegisteredCardIDs() async throws -> [String]
    @discardableResult
    func registerCards(ids: [String]) async throws -> [String]
    func removeCard(id: String) async throws -> [String]
}
