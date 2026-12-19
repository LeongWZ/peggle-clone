import XCTest

final class ReleaseSmokeTests: XCTestCase {
    @MainActor
    func testDarkModeSwitchReflectsCurrentAppearance() {
        continueAfterFailure = false
        let device = XCUIDevice.shared
        let originalAppearance = device.appearance
        defer { device.appearance = originalAppearance }
        device.appearance = .dark

        let app = XCUIApplication()
        app.terminate()
        app.launch()
        let darkModeSwitch = app.switches.firstMatch
        XCTAssertTrue(darkModeSwitch.waitForExistence(timeout: 10))
        let switchIsOn = XCTNSPredicateExpectation(predicate: NSPredicate(format: "value == '1'"),
                                                    object: darkModeSwitch)
        XCTAssertEqual(XCTWaiter.wait(for: [switchIsOn], timeout: 5), .completed)

        device.appearance = .light
        let switchIsOff = XCTNSPredicateExpectation(predicate: NSPredicate(format: "value == '0'"),
                                                     object: darkModeSwitch)
        XCTAssertEqual(XCTWaiter.wait(for: [switchIsOff], timeout: 5), .completed)

        darkModeSwitch.tap()
        XCTAssertEqual(darkModeSwitch.value as? String, "1")
        darkModeSwitch.tap()
        XCTAssertEqual(darkModeSwitch.value as? String, "0")
    }

    @MainActor
    func testPlayAndSaveLevels() {
        continueAfterFailure = false
        let app = XCUIApplication()
        XCUIDevice.shared.orientation = .portrait
        defer { XCUIDevice.shared.orientation = .portrait }
        app.launch()

        XCTAssertTrue(app.staticTexts["Pinshot Foundry"].waitForExistence(timeout: 10))
        XCTAssertTrue(app.staticTexts["Dark Mode"].exists)
        XCTAssertEqual(app.switches.count, 1)
        app.buttons["Privacy Policy"].tap()
        XCTAssertTrue(app.alerts["Privacy Policy"].exists)
        app.alerts.buttons["Done"].tap()

        app.buttons["Play"].tap()
        app.staticTexts.containing(NSPredicate(format: "label BEGINSWITH %@", "Alpha")).firstMatch.tap()
        let returnShot = app.staticTexts["Return Shot"]
        XCTAssertTrue(returnShot.waitForExistence(timeout: 10))
        returnShot.tap()
        XCTAssertTrue(app.navigationBars["Game"].exists)
        XCTAssertFalse(app.staticTexts["Dark Mode"].exists)
        XCTAssertEqual(app.switches.count, 0)
        if UIDevice.current.userInterfaceIdiom == .phone {
            let board = app.otherElements["playfield"]
            XCTAssertTrue(board.exists)
            XCTAssertEqual(board.frame.width, app.frame.width, accuracy: 2)
            XCTAssertLessThanOrEqual(board.frame.minY - app.navigationBars["Game"].frame.maxY, 16)
            XCTAssertGreaterThan(board.frame.height, app.frame.height * 0.70)
        }
        capture("01 Game", from: app)

        if UIDevice.current.userInterfaceIdiom == .pad {
            XCUIDevice.shared.orientation = .landscapeLeft
            XCTAssertTrue(app.navigationBars["Game"].waitForExistence(timeout: 5))
            XCTAssertTrue(app.navigationBars["Game"].buttons.firstMatch.isHittable)
            XCUIDevice.shared.orientation = .portrait
        }

        app.terminate()
        app.launch()
        app.buttons["Level Designer"].tap()
        XCTAssertTrue(app.navigationBars["Level Designer"].exists)
        let board = app.otherElements["playfield"]
        XCTAssertTrue(board.exists)
        let onPhone = UIDevice.current.userInterfaceIdiom == .phone
        if onPhone {
            XCTAssertEqual(board.frame.width, app.frame.width, accuracy: 2)
            XCTAssertGreaterThan(board.frame.height, app.frame.height * 0.60)
        }
        for (button, x) in [("Blue peg", 0.3), ("Orange peg", 0.5), ("Green peg", 0.7)] {
            XCTAssertTrue(app.buttons[button].isHittable)
            app.buttons[button].tap()
            board.coordinate(withNormalizedOffset: CGVector(dx: x, dy: onPhone ? 0.88 : 0.5)).tap()
        }
        capture("02 Level Designer", from: app)

        app.buttons["Save"].tap()
        let nameField = app.alerts.textFields.firstMatch
        XCTAssertTrue(nameField.waitForExistence(timeout: 5))
        let levelName = "Foundry Test \(UUID().uuidString.prefix(8))"
        nameField.tap()
        nameField.typeText(levelName)
        app.alerts.buttons["Save as new"].tap()

        app.terminate()
        app.launch()
        app.buttons["Play"].tap()
        XCTAssertTrue(app.staticTexts[levelName].waitForExistence(timeout: 5))
    }

    private func capture(_ name: String, from app: XCUIApplication) {
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
