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
    func testOpensAddCardAndReturnsToRoot() throws {
        let app = XCUIApplication()
        app.launch()

        let rootBar = app.navigationBars["cardy"]
        XCTAssertTrue(rootBar.waitForExistence(timeout: 5))
        app.buttons["내 카드 추가"].tap()

        let addCardBar = app.navigationBars["내 카드 추가"]
        XCTAssertTrue(addCardBar.waitForExistence(timeout: 5))
        addCardBar.buttons["cardy"].tap()

        XCTAssertTrue(rootBar.waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["내 카드 추가"].exists)
    }

    @MainActor
    func testLaunchPerformance() throws {
        // This measures how long it takes to launch your application.
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
