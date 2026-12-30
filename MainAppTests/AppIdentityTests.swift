import XCTest

/// Runs inside the app, so Bundle.main is the app itself.
final class AppIdentityTests: XCTestCase {
    func testMinimumVersionIsIOS17() {
        XCTAssertEqual(Bundle.main.infoDictionary?["MinimumOSVersion"] as? String, "17.0")
    }

    func testRunsOnIPhoneAndIPad() {
        XCTAssertEqual(Bundle.main.infoDictionary?["UIDeviceFamily"] as? [Int], [1, 2])
    }

    func testHasNoExtensions() throws {
        let plugIns = try XCTUnwrap(Bundle.main.builtInPlugInsURL)
        let contents = (try? FileManager.default.contentsOfDirectory(atPath: plugIns.path)) ?? []
        XCTAssertEqual(contents.filter { $0.hasSuffix(".appex") }, [])
    }
}
