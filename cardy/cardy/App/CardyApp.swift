//
//  CardyApp.swift
//  cardy
//
//  Created by Seoyoung Lee on 12/21/26.
//

import Foundation
import SwiftUI
import UIKit

import FirebaseCore

@main
struct CardyApp: App {
    @UIApplicationDelegateAdaptor(FirebaseAppDelegate.self) private var firebaseAppDelegate

    private let cardRepository = LocalCardRepository(bundle: .main)
    private let registeredCardRepository: any RegisteredCardRepository

    init() {
        #if DEBUG
        let environment = ProcessInfo.processInfo.environment
        if environment["CARDY_ONBOARDING_PREVIEW"] == "1" {
            registeredCardRepository = InMemoryRegisteredCardRepository()
            return
        }
        if let suiteName = environment["CARDY_UI_TEST_DEFAULTS_SUITE"],
           let defaults = UserDefaults(suiteName: suiteName) {
            registeredCardRepository = UserDefaultsRegisteredCardRepository(defaults: defaults)
            return
        }
        #endif
        registeredCardRepository = UserDefaultsRegisteredCardRepository()
    }

    var body: some Scene {
        WindowGroup {
            RootView(
                cardRepository: cardRepository,
                registeredCardRepository: registeredCardRepository
            )
        }
    }
}

private final class FirebaseAppDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        #if DEBUG
        guard Bundle.main.url(forResource: "GoogleService-Info", withExtension: "plist") != nil else {
            return true
        }
        #endif
        FirebaseApp.configure()
        return true
    }
}

#Preview {
    RootView(
        cardRepository: LocalCardRepository(bundle: .main),
        registeredCardRepository: UserDefaultsRegisteredCardRepository()
    )
}
