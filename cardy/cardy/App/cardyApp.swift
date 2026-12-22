//
//  cardyApp.swift
//  cardy
//
//  Created by Seoyoung Lee on 12/21/26.
//

import SwiftUI

@main
struct cardyApp: App {
    private let cardRepository = LocalCardRepository(cards: [])

    var body: some Scene {
        WindowGroup {
            RootView(cardRepository: cardRepository)
        }
    }
}

#Preview {
    RootView(cardRepository: LocalCardRepository(cards: []))
}
