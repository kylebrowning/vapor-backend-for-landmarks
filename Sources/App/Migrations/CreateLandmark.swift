import Fluent

struct CreateLandmark: AsyncMigration {
    func prepare(on database: Database) async throws {
        try await database.schema("landmarks")
            .id()
            .field("name", .string, .required)
            .field("location", .string, .required)
            .field("description", .string, .required)
            .field("image_name", .string, .required)
            .field("is_featured", .bool, .required, .custom("DEFAULT FALSE"))
            .field("category", .string, .required)
            .create()
    }

    func revert(on database: Database) async throws {
        try await database.schema("landmarks").delete()
    }
}
