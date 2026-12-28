//
//  LocalCardRepository.swift
//  cardy
//
//  Created by Seoyoung Lee on 12/23/26.
//

import Foundation

struct LocalCardRepository: CardRepository {
    private let bundle: Bundle
    private let resourceName: String

    init(bundle: Bundle, resourceName: String = "CardCatalog") {
        self.bundle = bundle
        self.resourceName = resourceName
    }

    func fetchCards() async throws -> [Card] {
        guard let url = bundle.url(forResource: resourceName, withExtension: "json") else {
            throw CatalogError.missingResource(resourceName)
        }

        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(Catalog.self, from: data).cards
    }

    private struct Catalog: Decodable {
        let cards: [Card]
    }

    enum CatalogError: Error, Equatable {
        case missingResource(String)
    }
}
