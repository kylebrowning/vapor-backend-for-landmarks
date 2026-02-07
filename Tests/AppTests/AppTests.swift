@testable import App
import XCTVapor

final class AppTests: XCTestCase {
    func testLandmarksIndex() async throws {
        let app = try await Application.make(.testing)
        try await configure(app)
        defer { app.shutdown() }

        try await app.test(.GET, "landmarks") { res async in
            XCTAssertEqual(res.status, .ok)
        }
    }
}
