@testable import App
import XCTVapor

final class AppTests: XCTestCase {
    func testLandmarksIndex() async throws {
        let app = try await Application.make(.testing)
        try await configure(app)

        try await app.test(.GET, "landmarks") { res async in
            XCTAssertEqual(res.status, .ok)
        }
        try await app.asyncShutdown()
    }

    /// CustomErrorMiddleware must turn a ValidationsError into 400, not 500.
    func testValidationErrorReturns400() async throws {
        let app = try await Application.make(.testing)
        try await configure(app)

        try await app.test(.POST, "landmarks", beforeRequest: { req in
            try req.content.encode([
                "name": "", "location": "Test", "description": "Test",
                "imageName": "test", "category": "mountains",
            ])
        }) { res async throws in
            XCTAssertEqual(res.status, .badRequest)
        }
        try await app.asyncShutdown()
    }
}
