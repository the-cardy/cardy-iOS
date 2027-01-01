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
        let backButton = app.buttons["뒤로가기"]
        XCTAssertTrue(backButton.isHittable)
        XCTAssertEqual(backButton.frame.minX - app.frame.minX, 6, accuracy: 1)
        XCTAssertEqual(backButton.frame.width, 44, accuracy: 1)
        XCTAssertEqual(backButton.frame.height, 44, accuracy: 1)
        backButton.tap()

        XCTAssertTrue(addCardButton.waitForExistence(timeout: 5))

        addCardButton.tap()
        XCTAssertTrue(backButton.waitForExistence(timeout: 5))
        app.swipeRight()
        XCTAssertTrue(backButton.isHittable)
        swipeBackFromEdge(in: app)
        XCTAssertTrue(addCardButton.waitForExistence(timeout: 5))
    }

    @MainActor
    func testOnboardingPreviewStartsEmptyOnEveryLaunchAndPreservesSavedCards() {
        let app = appWithIsolatedRegistration()
        let addCard = app.buttons["내 카드 추가하기"]
        let mrLife = app.buttons["my-card-SH-001"]
        let nori = app.buttons["my-card-KB-001"]

        app.launch()
        XCTAssertTrue(addCard.waitForExistence(timeout: 5))
        addCard.tap()
        let mrLifeChoice = app.buttons["add-card-row-SH-001"]
        XCTAssertTrue(mrLifeChoice.waitForExistence(timeout: 5))
        mrLifeChoice.tap()
        app.buttons["1장 추가하기"].tap()
        XCTAssertTrue(mrLife.waitForExistence(timeout: 5))
        app.terminate()

        app.launchEnvironment["CARDY_ONBOARDING_PREVIEW"] = "1"
        app.launch()
        XCTAssertTrue(addCard.waitForExistence(timeout: 5))
        addCard.tap()
        XCTAssertTrue(app.buttons["add-card-row-SH-001"].waitForExistence(timeout: 5))
        app.buttons["add-card-row-KB-001"].tap()
        app.buttons["1장 추가하기"].tap()
        XCTAssertTrue(nori.waitForExistence(timeout: 5))
        XCTAssertFalse(mrLife.exists)
        app.terminate()

        app.launch()
        XCTAssertTrue(addCard.waitForExistence(timeout: 5))
        addCard.tap()
        XCTAssertTrue(app.buttons["add-card-row-KB-001"].waitForExistence(timeout: 5))
        app.terminate()

        app.launchEnvironment.removeValue(forKey: "CARDY_ONBOARDING_PREVIEW")
        app.launch()
        XCTAssertTrue(mrLife.waitForExistence(timeout: 5))
        XCTAssertFalse(nori.exists)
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
        app.buttons["뒤로가기"].tap()

        XCTAssertTrue(myCardsTitle.waitForExistence(timeout: 5))
    }

    @MainActor
    func testSearchFieldAcceptsInputAfterTappingSearchIcon() {
        let app = appWithIsolatedRegistration()
        app.launch()
        app.buttons["내 카드 추가하기"].tap()

        let search = app.textFields["카드사나 카드 이름 검색"]
        let mrLife = app.buttons["add-card-row-SH-001"]
        let nori = app.buttons["add-card-row-KB-001"]
        let register = app.buttons["추가하기"]
        XCTAssertTrue(mrLife.waitForExistence(timeout: 5))
        XCTAssertTrue(nori.exists)
        XCTAssertTrue(register.exists)

        search.coordinate(withNormalizedOffset: CGVector(dx: 0, dy: 0.5))
            .withOffset(CGVector(dx: -21, dy: 0)).tap()
        XCTAssertTrue(register.waitForNonExistence(timeout: 3))
        search.typeText("mr life")
        XCTAssertEqual(search.value as? String, "mr life")
        XCTAssertTrue(mrLife.exists)
        XCTAssertFalse(nori.exists)

        app.buttons["검색어 지우기"].tap()
        XCTAssertTrue(nori.exists)
        search.typeText("nori")
        XCTAssertEqual(search.value as? String, "nori")

        search.typeText("\n")
        XCTAssertTrue(register.waitForExistence(timeout: 5))
        app.buttons["검색어 지우기"].tap()
        search.coordinate(withNormalizedOffset: CGVector(dx: 0.7, dy: 0))
            .withOffset(CGVector(dx: 0, dy: -7)).tap()
        XCTAssertTrue(register.waitForNonExistence(timeout: 3))
        search.typeText("kb")
        XCTAssertTrue(nori.exists)
        XCTAssertFalse(mrLife.exists)
        search.typeText("\n")
        XCTAssertTrue(register.waitForExistence(timeout: 5))
    }

    @MainActor
    func testSearchSelectionAndRegistrationSurviveAppRelaunch() {
        let app = appWithIsolatedRegistration()
        app.launch()
        app.buttons["내 카드 추가하기"].tap()

        let kbRow = app.buttons["add-card-row-KB-001"]
        let shRow = app.buttons["add-card-row-SH-001"]
        let clearSearch = app.buttons["검색어 지우기"]
        XCTAssertTrue(kbRow.waitForExistence(timeout: 5))
        XCTAssertFalse(app.buttons["추가하기"].isEnabled)
        XCTAssertFalse(clearSearch.exists)
        capture(app, name: "Card add — initial")

        kbRow.tap()
        let search = app.textFields["카드사나 카드 이름 검색"]
        search.tap()
        search.typeText("missing")
        XCTAssertTrue(app.staticTexts["검색 결과가 없어요"].exists)
        XCTAssertTrue(app.staticTexts["다음 업데이트에서 추가될 예정이에요"].exists)
        XCTAssertFalse(app.buttons["1장 추가하기"].exists)
        app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.52)).tap()
        let disabledRegister = app.buttons["추가하기"]
        XCTAssertTrue(disabledRegister.waitForExistence(timeout: 5))
        XCTAssertFalse(disabledRegister.isEnabled)
        capture(app, name: "Card add — no results")
        clearSearch.tap()
        XCTAssertFalse(clearSearch.exists)
        XCTAssertTrue(kbRow.exists)
        XCTAssertTrue(app.buttons["1장 추가하기"].isEnabled)
        search.tap()
        search.typeText("mr life")
        XCTAssertTrue(shRow.exists)
        XCTAssertFalse(kbRow.exists)
        shRow.tap()

        let register = app.buttons["2장 추가하기"]
        XCTAssertTrue(register.waitForExistence(timeout: 5))
        clearSearch.tap()
        capture(app, name: "Card add — selected")
        register.tap()
        assertAddedCards(app)

        app.buttons["내 카드 추가"].tap()
        let registeredMrLife = app.descendants(matching: .any)
            .matching(identifier: "registered-card-row-SH-001").firstMatch
        let registeredNori = app.descendants(matching: .any)
            .matching(identifier: "registered-card-row-KB-001").firstMatch
        XCTAssertTrue(registeredMrLife.waitForExistence(timeout: 5))
        XCTAssertTrue(registeredNori.exists)
        XCTAssertTrue(registeredMrLife.label.contains("추가됨"))
        XCTAssertFalse(shRow.exists)
        XCTAssertFalse(kbRow.exists)

        registeredMrLife.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)).tap()
        XCTAssertFalse(app.buttons["추가하기"].isEnabled)
        app.buttons["add-card-row-WR-001"].tap()
        registeredNori.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)).tap()
        XCTAssertTrue(app.buttons["1장 추가하기"].exists)
        XCTAssertFalse(app.buttons["2장 추가하기"].exists)
        capture(app, name: "Card add — registered cards stay unselectable")
        app.buttons["1장 추가하기"].tap()
        XCTAssertTrue(app.buttons["my-card-WR-001"].waitForExistence(timeout: 5))
        assertAddedCards(app)

        app.terminate()
        app.launch()
        assertAddedCards(app)
        XCTAssertTrue(app.buttons["my-card-WR-001"].exists)

        app.buttons["내 카드 추가"].tap()
        XCTAssertTrue(app.buttons["add-card-row-SH-002"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.buttons["add-card-row-SH-001"].exists)
        capture(app, name: "Card add — previously registered")

        app.terminate()
        app.launchArguments = ["-registeredCardIDs", "(SH-001, WR-001, KB-001, SH-002)"]
        app.launch()
        app.buttons["내 카드 추가"].tap()
        XCTAssertTrue(app.staticTexts["카드를 모두 추가했어요"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.buttons["추가하기"].exists)
        XCTAssertTrue(app.textFields["카드사나 카드 이름 검색"].isEnabled)
        let showMyCards = app.buttons["내 카드 보기"]
        XCTAssertTrue(showMyCards.isHittable)
        capture(app, name: "Card add — all registered")
        showMyCards.tap()
        XCTAssertTrue(app.staticTexts["내 카드"].waitForExistence(timeout: 5))
        XCTAssertFalse(showMyCards.exists)
    }

    @MainActor
    private func assertAddedCards(_ app: XCUIApplication) {
        XCTAssertTrue(app.staticTexts["내 카드"].waitForExistence(timeout: 5))
        let mrLife = app.staticTexts["신한카드 Mr.Life"]
        let nori = app.staticTexts["노리2 체크카드(KB Pay)"]
        XCTAssertTrue(mrLife.exists)
        XCTAssertTrue(nori.exists)
        XCTAssertLessThan(mrLife.frame.minY, nori.frame.minY)
    }

    @MainActor
    private func capture(_ app: XCUIApplication, name: String) {
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }

    @MainActor
    func testCardDetailRemovalAndAddingAgainAfterLastCard() {
        let app = appWithIsolatedRegistration()
        app.launch()
        XCTAssertTrue(app.buttons["내 카드 추가하기"].waitForExistence(timeout: 5))
        capture(app, name: "MVP — onboarding")
        app.buttons["내 카드 추가하기"].tap()
        let addMrLife = app.buttons["add-card-row-SH-001"]
        let addNori = app.buttons["add-card-row-KB-001"]
        XCTAssertTrue(addMrLife.waitForExistence(timeout: 5))
        capture(app, name: "MVP — add cards")
        addNori.tap()
        addMrLife.tap()
        app.buttons["2장 추가하기"].tap()
        assertAddedCards(app)

        app.terminate()
        app.launch()
        let mrLife = app.buttons["my-card-SH-001"]
        XCTAssertTrue(mrLife.waitForExistence(timeout: 5))
        assertAddedCards(app)
        capture(app, name: "MVP — my cards after relaunch")
        mrLife.tap()

        let detailTitle = app.staticTexts["카드 혜택"]
        XCTAssertTrue(detailTitle.waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["지난달 실적이 30만원 이상이면 받을 수 있어요"].exists)
        XCTAssertTrue(app.staticTexts["이 카드의 혜택"].exists)
        XCTAssertTrue(app.staticTexts["정률 할인"].exists)
        XCTAssertTrue(app.staticTexts["공과금·통신"].exists)
        XCTAssertTrue(app.staticTexts["월 최대 3,000원"].firstMatch.exists)
        capture(app, name: "Card detail — Mr.Life")
        app.buttons["뒤로가기"].tap()
        XCTAssertTrue(mrLife.waitForExistence(timeout: 5))
        mrLife.tap()
        XCTAssertTrue(detailTitle.waitForExistence(timeout: 5))
        swipeBackFromEdge(in: app)
        XCTAssertTrue(mrLife.waitForExistence(timeout: 5))
        mrLife.tap()
        XCTAssertTrue(detailTitle.waitForExistence(timeout: 5))

        let removeCard = app.buttons["이 카드 삭제하기"]
        let confirmation = app.staticTexts["내 카드에서 삭제할까요?"]
        let noticeSource = app.staticTexts["2026.12.23 카드사 공식 안내 기준이에요."]
        for _ in 0..<4 where !removeCard.isHittable {
            app.swipeUp()
        }
        XCTAssertTrue(noticeSource.isHittable)
        removeCard.tap()
        XCTAssertTrue(confirmation.waitForExistence(timeout: 5))
        capture(app, name: "Card detail — removal confirmation")
        app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.24)).tap()
        XCTAssertTrue(confirmation.exists)
        app.buttons["취소"].tap()
        XCTAssertTrue(detailTitle.waitForExistence(timeout: 5))
        XCTAssertFalse(confirmation.exists)

        removeCard.tap()
        app.buttons["삭제"].tap()
        let nori = app.buttons["my-card-KB-001"]
        XCTAssertTrue(nori.waitForExistence(timeout: 5))
        XCTAssertFalse(mrLife.exists)

        app.terminate()
        app.launch()
        XCTAssertTrue(nori.waitForExistence(timeout: 5))
        XCTAssertFalse(mrLife.exists)
        nori.tap()
        XCTAssertTrue(detailTitle.waitForExistence(timeout: 5))
        let extraBenefit = app.staticTexts["KB Pay 결제"]
        for _ in 0..<6 where !extraBenefit.isHittable {
            app.swipeUp()
        }
        XCTAssertTrue(extraBenefit.isHittable)
        XCTAssertTrue(app.staticTexts["추가 2%"].isHittable)
        for _ in 0..<3 where !removeCard.isHittable {
            app.swipeUp()
        }
        removeCard.tap()
        app.buttons["삭제"].tap()

        XCTAssertTrue(addNori.waitForExistence(timeout: 5))
        XCTAssertFalse(app.buttons["뒤로가기"].exists)
        swipeBackFromEdge(in: app)
        XCTAssertTrue(addNori.exists)
        capture(app, name: "Card add — after removing the last card")
        addNori.tap()
        app.buttons["1장 추가하기"].tap()
        XCTAssertTrue(nori.waitForExistence(timeout: 5))

        app.terminate()
        app.launch()
        XCTAssertTrue(nori.waitForExistence(timeout: 5))
        XCTAssertFalse(mrLife.exists)
        XCTAssertFalse(app.buttons["내 카드 추가하기"].exists)
    }

    @MainActor
    private func appWithIsolatedRegistration() -> XCUIApplication {
        let app = XCUIApplication()
        app.launchEnvironment["CARDY_UI_TEST_DEFAULTS_SUITE"] = "cardyUITests.\(UUID().uuidString)"
        return app
    }

    @MainActor
    func testOpensLegalLinksInApp() {
        let app = XCUIApplication()
        app.launchArguments = ["-registeredCardIDs", "()"]
        app.launch()

        openLegalLink("이용약관", in: app)
        XCTAssertTrue(app.buttons["내 카드 추가하기"].waitForExistence(timeout: 5))

        app.terminate()
        app.launchArguments = ["-registeredCardIDs", "(SH-001)"]
        app.launch()

        for title in ["개인정보처리방침", "이용약관"] {
            openLegalLink(title, in: app)
            XCTAssertTrue(app.staticTexts["내 카드"].waitForExistence(timeout: 5))
        }
    }

    @MainActor
    private func openLegalLink(_ title: String, in app: XCUIApplication) {
        let link = app.buttons[title]
        XCTAssertTrue(link.waitForExistence(timeout: 5))
        link.tap()
        XCTAssertTrue(app.staticTexts[title].waitForExistence(timeout: 5))
        XCTAssertTrue(app.webViews.firstMatch.waitForExistence(timeout: 5))
        XCTAssertEqual(app.state, .runningForeground)
        XCTAssertTrue(app.buttons["뒤로가기"].isHittable)
        swipeBackFromEdge(in: app)
    }

    @MainActor
    private func swipeBackFromEdge(in app: XCUIApplication) {
        let edge = app.coordinate(withNormalizedOffset: CGVector(dx: 0.01, dy: 0.56))
        let end = app.coordinate(withNormalizedOffset: CGVector(dx: 0.70, dy: 0.56))
        edge.press(forDuration: 0.05, thenDragTo: end)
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
