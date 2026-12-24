//
//  cardyApp.swift
//  cardy
//
//  Created by Seoyoung Lee on 12/21/26.
//

import Foundation
import SwiftUI

@main
struct cardyApp: App {
    private let cardRepository = LocalCardRepository(bundle: .main)
    private let registeredCardRepository: UserDefaultsRegisteredCardRepository

    init() {
        #if DEBUG
        if let suiteName = ProcessInfo.processInfo.environment["CARDY_UI_TEST_DEFAULTS_SUITE"],
           let defaults = UserDefaults(suiteName: suiteName) {
            registeredCardRepository = UserDefaultsRegisteredCardRepository(defaults: defaults)
            return
        }
        #endif
        registeredCardRepository = UserDefaultsRegisteredCardRepository()
    }

    private var showsOnboardingOnLaunch: Bool {
        #if DEBUG
        ProcessInfo.processInfo.environment["CARDY_SHOW_ONBOARDING"] == "1"
        #else
        false
        #endif
    }

    var body: some Scene {
        WindowGroup {
            RootView(
                cardRepository: cardRepository,
                registeredCardRepository: registeredCardRepository,
                showsOnboardingOnLaunch: showsOnboardingOnLaunch
            )
        }
    }
}

#Preview {
    RootView(
        cardRepository: LocalCardRepository(bundle: .main),
        registeredCardRepository: UserDefaultsRegisteredCardRepository()
    )
}
