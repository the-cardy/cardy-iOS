//
//  cardyUITests.swift
//  cardyUITests
//
//  Created by Seoyoung Lee on 12/21/26.
//

import XCTest

final class cardyUITests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.

        // In UI tests it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false

        // In UI tests it’s important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    @MainActor
    func testStartsWithOnboardingAndReturnsFromAddCard() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-registeredCardIDs", "()"]
        app.launch()

        let addCardButton = app.buttons["내 카드 추가하기"]
        XCTAssertTrue(addCardButton.waitForExistence(timeout: 5))
        addCardButton.tap()

        XCTAssertTrue(app.staticTexts["추가할 카드를 골라 주세요"].waitForExistence(timeout: 5))
        app.navigationBars.firstMatch.buttons.firstMatch.tap()

        XCTAssertTrue(addCardButton.waitForExistence(timeout: 5))
    }

    @MainActor
    func testStartsWithMyCardsAndReturnsFromAddCard() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-registeredCardIDs", "(KB-001, SH-001)"]
        app.launch()

        let myCardsTitle = app.staticTexts["내 카드"]
        XCTAssertTrue(myCardsTitle.waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["노리2 체크카드(KB Pay)"].exists)
        XCTAssertTrue(app.staticTexts["신한카드 Mr.Life"].exists)
        XCTAssertFalse(app.buttons["내 카드 추가하기"].exists)

        app.buttons["내 카드 추가"].tap()

        XCTAssertTrue(app.staticTexts["추가할 카드를 골라 주세요"].waitForExistence(timeout: 5))
        app.navigationBars.firstMatch.buttons.firstMatch.tap()

        XCTAssertTrue(myCardsTitle.waitForExistence(timeout: 5))
    }

    @MainActor
    func testOpensLegalLinksInBrowser() {
        let app = XCUIApplication()
        let browser = XCUIApplication(bundleIdentifier: "com.apple.mobilesafari")
        app.launchArguments = ["-registeredCardIDs", "()"]
        app.launch()

        openLegalLink("이용약관", in: app, browser: browser)
        XCTAssertTrue(app.buttons["내 카드 추가하기"].isHittable)

        app.terminate()
        app.launchArguments = ["-registeredCardIDs", "(SH-001)"]
        app.launch()

        for title in ["개인정보처리방침", "이용약관"] {
            openLegalLink(title, in: app, browser: browser)
            XCTAssertTrue(app.staticTexts["내 카드"].waitForExistence(timeout: 5))
        }
    }

    @MainActor
    private func openLegalLink(_ title: String, in app: XCUIApplication, browser: XCUIApplication) {
        let link = app.links[title]
        let element = link.exists ? link : app.buttons[title]
        XCTAssertTrue(element.waitForExistence(timeout: 5))
        element.tap()
        XCTAssertTrue(browser.wait(for: .runningForeground, timeout: 10))
        app.activate()
    }

    @MainActor
    func testShowsRetryWhenStoredCardIDsCannotBeRead() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-registeredCardIDs", "invalid"]
        app.launch()

        let retryButton = app.buttons["다시 시도"]
        XCTAssertTrue(retryButton.waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["다시 시도해 주세요"].exists)
        XCTAssertFalse(app.buttons["내 카드 추가하기"].exists)

        retryButton.tap()
        XCTAssertTrue(retryButton.waitForExistence(timeout: 5))
    }

    @MainActor
    func testLaunchPerformance() throws {
        // This measures how long it takes to launch your application.
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
