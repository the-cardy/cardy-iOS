//
//  CardRepository.swift
//  cardy
//
//  Created by Seoyoung Lee on 12/23/26.
//

protocol CardRepository {
    func fetchCards() async throws -> [Card]
}
