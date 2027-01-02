import XCTest

final class FamilyTreeUITests: XCTestCase {
    private var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
        let openTree = app.buttons["Sign Up"]
        XCTAssertTrue(openTree.waitForExistence(timeout: 10))
        openTree.tap()
        XCTAssertTrue(app.buttons["family-node-John Doe"].waitForExistence(timeout: 5))
    }

    func testLeafCardsAreReadOnly() {
        XCTAssertFalse(app.buttons["family-node-Emily Doe"].exists)
        XCTAssertTrue(app.descendants(matching: .any)["family-node-Emily Doe"].exists)
        app.buttons["family-node-Robert Doe"].tap()
        XCTAssertTrue(app.descendants(matching: .any)["family-node-Sam Doe"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.buttons["family-node-Sam Doe"].exists)
        XCTAssertFalse(app.buttons["family-node-Sara Doe"].exists)
        let image = XCTAttachment(screenshot: app.screenshot())
        image.lifetime = .keepAlways
        add(image)
    }

    func testSubtreeCanExpandAndCollapse() {
        let parent = app.buttons["family-node-Robert Doe"]
        parent.tap()
        let child = app.descendants(matching: .any)["family-node-Sam Doe"]
        XCTAssertTrue(child.waitForExistence(timeout: 5))
        parent.tap()
        XCTAssertFalse(child.exists)
        XCTAssertTrue(app.descendants(matching: .any)["family-node-Emily Doe"].exists)
    }

    func testCollapsedRootStaysCollapsedAfterBackgrounding() {
        app.buttons["family-node-John Doe"].tap()
        XCTAssertFalse(app.buttons["family-node-Robert Doe"].exists)
        XCUIDevice.shared.press(.home)
        app.activate()
        XCTAssertTrue(app.buttons["family-node-John Doe"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.buttons["family-node-Robert Doe"].exists)
    }
}
