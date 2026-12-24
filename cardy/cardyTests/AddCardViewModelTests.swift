//
//  AddCardViewModelTests.swift
//  cardyTests
//
//  Created by 김세령 on 12/24/26.
//

import Foundation
import Testing
@testable import cardy

@MainActor
struct AddCardViewModelTests {
    @Test(arguments: [
        ("카", ["SH-001", "WR-001", "KB-001", "SH-002"]),
        ("신한", ["SH-001", "SH-002"]),
        ("KB카드", ["KB-001"]),
        ("국민카드 노리", ["KB-001"]),
        ("카드의 정석", ["WR-001"]),
        ("shopping", ["WR-001"]),
        ("MR. LIFE", ["SH-001"]),
        ("체크 카드", ["KB-001"]),
        ("!!", ["SH-001", "WR-001", "KB-001", "SH-002"]),
        ("현대카드", [])
    ])
    func searchesCatalog(query: String, expectedIDs: [String]) async {
        let viewModel = AddCardViewModel(cardRepository: LocalCardRepository(bundle: .main))

        await viewModel.loadCards()
        viewModel.searchQuery = query

        #expect(!viewModel.loadFailed)
        #expect(viewModel.visibleCards.map(\.id) == expectedIDs)
    }
}
