import Fluent
import FluentSQLiteDriver
import Vapor

public func configure(_ app: Application) async throws {
    app.databases.use(.sqlite(.file("db.sqlite")), as: .sqlite)

    // Clear default error middleware and use our custom one
    app.middleware = .init()
    app.middleware.use(CustomErrorMiddleware())

    // Register migrations
    app.migrations.add(CreateLandmark())
    app.migrations.add(SeedLandmarks())

    try await app.autoMigrate()

    try routes(app)
}
