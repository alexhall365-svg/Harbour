import XCTest

final class LaunchTests: XCTestCase {
    func testAppOpens() {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.staticTexts["title"].waitForExistence(timeout: 10))
    }
}
