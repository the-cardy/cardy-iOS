//
//  cardyApp.swift
//  cardy
//
//  Created by Seoyoung Lee on 12/21/26.
//

import SwiftUI

@main
struct cardyApp: App {
    private let cardRepository = LocalCardRepository(bundle: .main)

    var body: some Scene {
        WindowGroup {
            RootView(cardRepository: cardRepository)
        }
    }
}

#Preview {
    RootView(cardRepository: LocalCardRepository(bundle: .main))
}
