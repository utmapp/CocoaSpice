import XCTest
@testable import CocoaSpice

final class CocoaSpiceTests: XCTestCase {
    override func setUp() {
        XCTAssertTrue(CSMain.shared.spiceStart())
    }

    override func tearDown() {
        CSMain.shared.spiceStop()
    }

    func testConnect() throws {
        let connection = CSConnection(host: "127.0.0.1", port: "4444")
        connection.connect()
    }
}
